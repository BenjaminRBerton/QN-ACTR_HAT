package qnactr.replay;

import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.io.BufferedReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Builds seek checkpoints while reading the file, with no checkpoint work during recording. */
record ReplayData(List<ReplayData.Event> events, List<ReplayData.Checkpoint> checkpoints,
                  List<Integer> traceIndices, double duration, String incompleteReason) {
  private static final int CHECKPOINT_INTERVAL = 4096;

  record Event(double time, String type, JsonElement data) {
    static Event parse(JsonObject json) {
      return new Event(json.get("time").getAsDouble(), json.get("type").getAsString(), json.get("data"));
    }
  }

  record Checkpoint(int nextIndex, double time, List<Event> state) {}

  static ReplayData load(Path path) throws IOException {
    List<Event> events = new ArrayList<>();
    List<Checkpoint> checkpoints = new ArrayList<>();
    List<Integer> traceIndices = new ArrayList<>();
    Map<String, Event> state = new LinkedHashMap<>();
    checkpoints.add(new Checkpoint(0, 0, List.of()));
    double time = 0;
    String incompleteReason = "Recording ended without a footer";
    try (BufferedReader reader = Files.newBufferedReader(path)) {
      validateHeader(reader.readLine());
      String line;
      while ((line = reader.readLine()) != null) {
        try {
          JsonObject json = JsonParser.parseString(line).getAsJsonObject();
          Event event = Event.parse(json);
          if (!Double.isFinite(event.time) || event.time < time) {
            throw new IllegalArgumentException("Invalid event time");
          }
          if ("end".equals(event.type)) {
            JsonObject footer = event.data.getAsJsonObject();
            incompleteReason = footer.get("complete").getAsBoolean() ? null
                : footer.get("reason").getAsString();
            // Older recordings may have used the keep-awake event as their end time.
            if (event.time < RunReplayRecorder.KEEP_AWAKE_TIME) time = event.time;
            break;
          }
          if (json.get("sequence").getAsLong() != events.size()) {
            throw new IllegalArgumentException("Missing event");
          }
          updateState(state, event);
          if ("trace".equals(event.type)) traceIndices.add(events.size());
          events.add(event);
          time = event.time;
          if (events.size() % CHECKPOINT_INTERVAL == 0) {
            checkpoints.add(new Checkpoint(events.size(), time, List.copyOf(state.values())));
          }
        } catch (RuntimeException error) {
          incompleteReason = "Invalid event on line " + (events.size() + 2);
          break;
        }
      }
    }
    return new ReplayData(events, checkpoints, traceIndices, time, incompleteReason);
  }

  private static void validateHeader(String line) throws IOException {
    try {
      Event header = Event.parse(JsonParser.parseString(line).getAsJsonObject());
      if (!"header".equals(header.type)
          || header.data.getAsJsonObject().get("version").getAsInt() != RunReplayRecorder.VERSION) {
        throw new IllegalArgumentException();
      }
    } catch (RuntimeException error) {
      throw new IOException("This file is not a supported QN-ACTR run replay", error);
    }
  }

  private static void updateState(Map<String, Event> state, Event event) {
    switch (event.type) {
      case "scene.put" -> state.put("scene:" + event.data.getAsJsonObject().get("id").getAsString(), event);
      case "scene.remove" -> state.remove("scene:" + event.data.getAsString());
      case "actr.gaze-reset" -> {
        state.remove("actr.gaze");
        state.remove("actr.utilization");
      }
      case "actr.audio-reset" -> {
        // Preserve the module snapshot, but apply the reset after it until another update.
        state.put(event.type, event);
      }
      case "actr.audio" -> {
        state.remove("actr.audio-reset");
        state.put(event.type, event);
      }
      default -> {
        if (event.type.startsWith("actr.")) state.put(event.type, event);
      }
    }
  }

  Checkpoint checkpoint(double time, int through) {
    int first = 0;
    int last = checkpoints.size();
    while (first + 1 < last) {
      int middle = (first + last) / 2;
      Checkpoint checkpoint = checkpoints.get(middle);
      if (checkpoint.time <= time && checkpoint.nextIndex <= through) first = middle;
      else last = middle;
    }
    return checkpoints.get(first);
  }

  int lastAt(double time) {
    int first = 0;
    int last = events.size();
    while (first < last) {
      int middle = (first + last) / 2;
      if (events.get(middle).time <= time) first = middle + 1;
      else last = middle;
    }
    return first - 1;
  }
}
