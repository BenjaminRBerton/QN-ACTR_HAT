package qnactr.replay;

import java.awt.BorderLayout;
import java.awt.Component;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import java.util.concurrent.ExecutionException;
import javax.swing.AbstractListModel;
import javax.swing.BorderFactory;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JFileChooser;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JList;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JSlider;
import javax.swing.JSplitPane;
import javax.swing.ListSelectionModel;
import javax.swing.SwingUtilities;
import javax.swing.SwingWorker;
import javax.swing.Timer;
import javax.swing.filechooser.FileNameExtensionFilter;
import qnactr.GUI.ActrLiveDiagram;
import qnactr.GUI.TaskVisualization2D;

public final class ReplayPlayer extends JPanel {
  private static final int TIMELINE_STEPS = 100_000;
  private static final Double[] SPEEDS = {0.25, 0.5, 1.0, 2.0, 4.0};

  private final ActrLiveDiagram diagram = new ActrLiveDiagram();
  private final TaskVisualization2D scene = new TaskVisualization2D();
  private final JSlider timeline = new JSlider(0, TIMELINE_STEPS, 0);
  private final JList<String> trace = new JList<>();
  private final JButton play = new JButton("Play");
  private final JButton previous = new JButton("Previous event");
  private final JButton next = new JButton("Next event");
  private final JLabel position = new JLabel();
  private final JLabel status = new JLabel();
  private final JComboBox<Double> speed = new JComboBox<>(SPEEDS);
  private final Timer timer = new Timer(33, event -> tick());

  private final ReplayData data;
  private int index = -1;
  private double time;
  private long lastTick;
  private boolean updatingControls;

  private ReplayPlayer(ReplayData data) {
    super(new BorderLayout());
    this.data = data;

    diagram.setBorder(BorderFactory.createTitledBorder("ACT-R Live Diagram"));
    scene.setBorder(BorderFactory.createTitledBorder("TaskVisualization2DViewer"));
    JSplitPane views = new JSplitPane(JSplitPane.HORIZONTAL_SPLIT, diagram, scene);
    views.setResizeWeight(0.42);
    diagram.setMinimumSize(new Dimension(200, 200));
    scene.setMinimumSize(new Dimension(200, 200));

    trace.setFont(new Font(Font.MONOSPACED, Font.PLAIN, 12));
    trace.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
    trace.setPrototypeCellValue("0000.000 s  Production or manual action");
    trace.setModel(new AbstractListModel<>() {
      @Override public int getSize() {
        return data.traceIndices().size();
      }

      @Override public String getElementAt(int row) {
        ReplayData.Event event = data.events().get(data.traceIndices().get(row));
        return formatTime(event.time()) + "  " + event.data().getAsString().replace("\t", " ");
      }
    });
    trace.addListSelectionListener(event -> {
      int row = trace.getSelectedIndex();
      if (!updatingControls && !event.getValueIsAdjusting() && row >= 0) {
        pause();
        int selected = data.traceIndices().get(row);
        seek(data.events().get(selected).time(), selected);
      }
    });
    JScrollPane tracePane = new JScrollPane(trace);
    tracePane.setBorder(BorderFactory.createTitledBorder("Trace events"));
    tracePane.setPreferredSize(new Dimension(600, 135));
    JSplitPane content = new JSplitPane(JSplitPane.VERTICAL_SPLIT, views, tracePane);
    content.setResizeWeight(0.82);
    add(content, BorderLayout.CENTER);

    play.addActionListener(event -> togglePlayback());
    previous.addActionListener(event -> step(-1));
    next.addActionListener(event -> step(1));
    speed.setSelectedItem(1.0);
    speed.getAccessibleContext().setAccessibleName("Playback speed multiplier");
    timeline.getAccessibleContext().setAccessibleName("Simulation time");
    timeline.addChangeListener(event -> {
      if (updatingControls) return;
      pause();
      if (!timeline.getValueIsAdjusting()) {
        double target = data.duration() * timeline.getValue() / TIMELINE_STEPS;
        seek(target, data.lastAt(target));
      }
    });
    status.setText(data.incompleteReason() == null ? "" : "Partial recording. " + data.incompleteReason());
    JPanel controls = new JPanel(new FlowLayout(FlowLayout.LEFT));
    controls.add(play);
    controls.add(previous);
    controls.add(next);
    controls.add(new JLabel("Speed ×"));
    controls.add(speed);
    controls.add(position);
    controls.add(status);
    JPanel transport = new JPanel(new BorderLayout());
    transport.add(timeline, BorderLayout.NORTH);
    transport.add(controls, BorderLayout.SOUTH);
    add(transport, BorderLayout.SOUTH);

    seek(0, data.lastAt(0));
    setPreferredSize(new Dimension(1280, 900));
    SwingUtilities.invokeLater(() -> views.setDividerLocation(0.42));
  }

  private void togglePlayback() {
    if (timer.isRunning()) {
      pause();
      return;
    }
    if (time >= data.duration()) seek(0, data.lastAt(0));
    lastTick = System.nanoTime();
    play.setText("Pause");
    timer.start();
  }

  private void pause() {
    timer.stop();
    play.setText("Play");
  }

  private void tick() {
    long now = System.nanoTime();
    double multiplier = (Double) speed.getSelectedItem();
    double target = Math.min(data.duration(), time + (now - lastTick) / 1e9 * multiplier);
    lastTick = now;
    advance(target, data.lastAt(target));
    if (time >= data.duration()) pause();
  }

  private void step(int direction) {
    pause();
    int target = index + direction;
    if (target < -1 || target >= data.events().size()) return;
    double targetTime = target == -1 ? 0 : data.events().get(target).time();
    if (direction > 0) advance(targetTime, target);
    else seek(targetTime, target);
  }

  private void seek(double targetTime, int targetIndex) {
    // Restore the state before the visible heatmap window, then rebuild the actual trail.
    double historyStart = targetTime - TaskVisualization2D.HEATMAP_HISTORY_SECONDS;
    ReplayData.Checkpoint checkpoint = data.checkpoint(historyStart, targetIndex + 1);
    diagram.resetReplay();
    scene.resetReplay();
    setViewTime(checkpoint.time());
    for (ReplayData.Event event : checkpoint.state()) apply(event, true);
    index = checkpoint.nextIndex() - 1;
    advance(targetTime, targetIndex);
  }

  private void advance(double targetTime, int targetIndex) {
    while (index < targetIndex) {
      ReplayData.Event event = data.events().get(++index);
      if ("trace".equals(event.type())) continue;
      setViewTime(event.time());
      apply(event, false);
    }
    setViewTime(targetTime);
    time = targetTime;
    diagram.repaint();
    scene.repaint();
    updateControls();
  }

  private void setViewTime(double time) {
    diagram.setReplayTime(time);
    scene.setReplayTime(time);
  }

  private void apply(ReplayData.Event event, boolean checkpoint) {
    if ("scene.put".equals(event.type())) {
      scene.applyReplayObject(RunReplayRecorder.JSON.fromJson(event.data(), TaskVisualization2D.SceneObject.class));
    } else if ("scene.remove".equals(event.type())) {
      scene.removeReplayObject(event.data().getAsString());
    } else {
      diagram.applyReplayEvent(event.type(), event.data(), RunReplayRecorder.JSON, checkpoint);
    }
  }

  private void updateControls() {
    updatingControls = true;
    try {
      int sliderPosition = data.duration() == 0 ? 0 : (int) Math.round(time / data.duration() * TIMELINE_STEPS);
      timeline.setValue(sliderPosition);
      position.setText(formatTime(time) + " / " + formatTime(data.duration())
          + "    Event " + (index + 1) + " / " + data.events().size());
      play.setEnabled(data.duration() > 0);
      previous.setEnabled(index >= 0);
      next.setEnabled(index + 1 < data.events().size());
      int row = java.util.Collections.binarySearch(data.traceIndices(), index);
      if (row < 0) row = -row - 2;
      if (row != trace.getSelectedIndex()) {
        trace.setSelectedIndex(row);
        if (row >= 0) trace.ensureIndexIsVisible(row);
      }
    } finally {
      updatingControls = false;
    }
  }

  private static String formatTime(double seconds) {
    return String.format(Locale.ROOT, "%.3f s", seconds);
  }

  @Override public void removeNotify() {
    pause();
    super.removeNotify();
  }

  public static void chooseRecording(Component owner) {
    JFileChooser chooser = new JFileChooser();
    Path results = RunReplayRecorder.lastResultsDirectory;
    if (results == null) results = Path.of("QN workspace", "HMI_1", "Results");
    if (Files.isDirectory(results)) chooser.setCurrentDirectory(results.toFile());
    chooser.setDialogTitle("Open QN-ACTR run replay");
    chooser.setFileFilter(new FileNameExtensionFilter("Run replay files (*.jsonl)", "jsonl"));
    if (chooser.showOpenDialog(owner) == JFileChooser.APPROVE_OPTION) {
      openRecording(owner, chooser.getSelectedFile().toPath());
    }
  }

  private static void openRecording(Component owner, Path path) {
    new SwingWorker<ReplayData, Void>() {
      @Override protected ReplayData doInBackground() throws Exception {
        return ReplayData.load(path);
      }

      @Override protected void done() {
        try {
          ReplayPlayer player = new ReplayPlayer(get());
          JFrame window = new JFrame("QN-ACTR Run Replay — " + path.getFileName());
          window.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
          window.setContentPane(player);
          window.pack();
          window.setLocationByPlatform(true);
          window.setVisible(true);
        } catch (InterruptedException error) {
          Thread.currentThread().interrupt();
        } catch (ExecutionException | RuntimeException error) {
          Throwable cause = error.getCause() == null ? error : error.getCause();
          JOptionPane.showMessageDialog(owner, cause.getMessage(), "Could not open replay", JOptionPane.ERROR_MESSAGE);
        }
      }
    }.execute();
  }

  public static void main(String[] args) {
    SwingUtilities.invokeLater(() -> {
      if (args.length == 0) chooseRecording(null);
      else openRecording(null, Path.of(args[0]));
    });
  }
}
