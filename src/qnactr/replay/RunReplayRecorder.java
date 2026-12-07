package qnactr.replay;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.time.Instant;
import java.util.UUID;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.TimeUnit;
import jmt.engine.simEngine.SimSystem;
import qnactr.sim.GlobalUtilities;

/** Nonblocking producer for immutable viewer events. One writer owns the file. */
public final class RunReplayRecorder implements AutoCloseable {
  private static final TypeAdapter<Double> DECIMAL = new TypeAdapter<>() {
    @Override public void write(JsonWriter out, Double value) throws IOException {
      if (value == null) out.nullValue();
      else if (Double.isFinite(value)) out.value(value);
      else out.value("unavailable");
    }

    @Override public Double read(JsonReader in) throws IOException {
      if (in.peek() == JsonToken.NUMBER) return in.nextDouble();
      in.skipValue();
      return Double.NaN;
    }
  };

  static final Gson JSON = new GsonBuilder()
      .registerTypeAdapter(double.class, DECIMAL)
      .registerTypeAdapter(Double.class, DECIMAL)
      .create();
  static final int VERSION = 1;
  // JMT schedules keep-awake events at Double.MAX_VALUE and rounds queue times to milliseconds.
  static final double KEEP_AWAKE_TIME = GlobalUtilities.round(Double.MAX_VALUE, 3);
  static volatile Path lastResultsDirectory;

  private record Event(long sequence, double time, String type, Object data) {}
  private record Header(int version, String started) {}
  private record Footer(boolean complete, String reason) {}

  private final ArrayBlockingQueue<Event> queue = new ArrayBlockingQueue<>(8192);
  private final Thread writer;
  private final Thread shutdownHook;
  private volatile boolean accepting = true;
  private volatile boolean closing;
  private volatile String incompleteReason;
  private long sequence;
  private double time;

  public RunReplayRecorder(Path trace) {
    String started = Instant.now().toString();
    Path path = trace.resolveSibling("replay-" + started.replace(':', '-')
        + "-" + UUID.randomUUID().toString().substring(0, 8) + ".jsonl");
    lastResultsDirectory = path.toAbsolutePath().getParent();
    writer = new Thread(() -> write(path, started), "QN-ACTR replay writer");
    writer.setDaemon(true);
    shutdownHook = new Thread(() -> {
      markIncomplete("Application exited before the run ended");
      stopWriter();
    }, "QN-ACTR replay shutdown");
    Runtime.getRuntime().addShutdownHook(shutdownHook);
    writer.start();
  }

  public boolean isAccepting() {
    return accepting;
  }

  public synchronized void record(String type, Object snapshot) {
    if (!accepting) return;
    double now = SimSystem.clock();
    if (now >= KEEP_AWAKE_TIME) return;
    time = Math.max(time, now);
    if (!queue.offer(new Event(sequence++, time, type, snapshot))) {
      incompleteReason = "Recording queue filled";
      accepting = false;
      closing = true;
    }
  }

  private void write(Path path, String started) {
    try (BufferedWriter out = Files.newBufferedWriter(path, StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE)) {
      writeLine(out, new Event(-1, 0, "header", new Header(VERSION, started)));
      long lastFlush = System.nanoTime();
      while (!closing || !queue.isEmpty()) {
        Event event = queue.poll(200, TimeUnit.MILLISECONDS);
        if (event != null) writeLine(out, event);
        long now = System.nanoTime();
        if (now - lastFlush >= TimeUnit.SECONDS.toNanos(1)) {
          out.flush();
          lastFlush = now;
        }
      }
      writeLine(out, new Event(sequence, time, "end",
          new Footer(incompleteReason == null, incompleteReason)));
      System.out.println("Replay saved to " + path
          + (incompleteReason == null ? "" : " (incomplete: " + incompleteReason + ")"));
    } catch (IOException | InterruptedException | RuntimeException error) {
      System.err.println("Replay recording stopped at " + path + ": " + error);
    } finally {
      accepting = false;
    }
  }

  private static void writeLine(BufferedWriter out, Event event) throws IOException {
    out.write(JSON.toJson(event));
    out.newLine();
  }

  public synchronized void markIncomplete(String reason) {
    if (incompleteReason == null) incompleteReason = reason;
  }

  @Override public void close() {
    stopWriter();
    try {
      Runtime.getRuntime().removeShutdownHook(shutdownHook);
    } catch (IllegalStateException ignored) {
      // Shutdown has started and the hook will also wait for the writer.
    }
  }

  private void stopWriter() {
    synchronized (this) {
      accepting = false;
      double now = SimSystem.clock();
      if (!closing && now < KEEP_AWAKE_TIME) time = Math.max(time, now);
      closing = true;
    }
    try {
      // The simulation has already stopped. Allow the writer to drain its queue.
      writer.join(2_000);
    } catch (InterruptedException error) {
      Thread.currentThread().interrupt();
    }
  }
}
