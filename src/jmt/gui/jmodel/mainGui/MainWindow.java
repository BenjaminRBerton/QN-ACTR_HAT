/**
  * Copyright (C) 2006, Laboratorio di Valutazione delle Prestazioni - Politecnico di Milano

  * This program is free software; you can redistribute it and/or modify
  * it under the terms of the GNU General Public License as published by
  * the Free Software Foundation; either version 2 of the License, or
  * (at your option) any later version.

  * This program is distributed in the hope that it will be useful,
  * but WITHOUT ANY WARRANTY; without even the implied warranty of
  * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  * GNU General Public License for more details.

  * You should have received a copy of the GNU General Public License
  * along with this program; if not, write to the Free Software
  * Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
  */

/**
 * 2013. Modified for QN-Java project
 * 
 * [2013-06-28] add statusBar for Clock display 
 * 
 */

package jmt.gui.jmodel.mainGui;

import java.awt.BorderLayout;
import java.awt.Dimension;

import javax.swing.*;
import javax.swing.border.BevelBorder;

import agents.cb.Agent;
import jmt.framework.gui.components.JMTFrame;
import jmt.framework.gui.components.JMTMenuBar;
import jmt.framework.gui.components.JMTToolBar;
import jmt.framework.gui.layouts.MultiBorderLayout;
import jmt.gui.common.resources.JMTImageLoader;
import jmt.gui.jmodel.controller.GraphMouseListner;
import jmt.gui.jmodel.controller.Mediator;

import org.jgraph.JGraph;

import qnactr.replay.ReplayPlayer;
import qnactr.sim.GlobalUtilities;
import qnactr.sim.QnactrSimulation;

import com.ingescape.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * MainWindow contains the main window of the jmodel project, it implements the
 * Singleton pattern. no need to create more then 1 main window!
 *

 * @author Federico Granata, Bertoli Marco
 * Date: 3-giu-2003
 * Time: 14.09.14

 */
public class MainWindow extends JMTFrame implements AgentEventListener, WebSocketEventListener{
	/**
	 * 
	 */

	/**
	 * Added by Berton July 17th to add Ingescape
	 */
	private static Logger _logger = LoggerFactory.getLogger(MainWindow.class);
    private Agent cognitiveAgent;

	/**
	 *
	 */
	private static final long serialVersionUID = 1L;

	private static final String TITLE = "JSIMgraph - Advanced queueing network design tool";

	protected Mediator mediator;// mediator between components of the application
	protected JMTToolBar toolbar;//main toolbar
	protected JMTMenuBar menu;//main menu
	protected GraphMouseListner ml;//mouse listener of the JGraph
	protected JScrollPane scroll;//panel that contains the JGraph component

	protected JPanel mainPane;//panel that contains the "scroll"
	
	//QN-Java
	protected JPanel statusPanel;
	public JLabel statusLabel;

	public static boolean advanced = false;

	/** Creates the new Main window of the application.
	 *
	 */
	public MainWindow() {

		super(true);

		this.setIconImage(JMTImageLoader.loadImage("JMODELIcon").getImage());
		setTitle(TITLE);
		mediator = new Mediator(null, this);
		Mediator.advanced = advanced;

		//menu = new Menu(mediator);
		menu = mediator.createMenu();
		setJMenuBar(menu);



		toolbar = mediator.createToolbar();
		getContentPane().setLayout(new MultiBorderLayout());
		getContentPane().add(toolbar, BorderLayout.NORTH);
		getContentPane().add(mediator.getComponentBar(), BorderLayout.NORTH);
		mainPane = new JPanel(new BorderLayout());
		getContentPane().add(mainPane, BorderLayout.CENTER);



		ml = new GraphMouseListner(mediator);
		mediator.setMouseListner(ml);

		scroll = new JScrollPane();
		mainPane.add(scroll, BorderLayout.CENTER);
		centerWindow(800, 600);


		//QN-Java
		statusPanel = new JPanel();
		statusPanel.setBorder(new BevelBorder(BevelBorder.LOWERED));
		this.add(statusPanel, BorderLayout.SOUTH);
		statusPanel.setPreferredSize(new Dimension(this.getWidth(), 28));
		statusPanel.setLayout(new BoxLayout(statusPanel, BoxLayout.X_AXIS));
		statusLabel = new JLabel("Clock (s): ");
		statusLabel.setHorizontalAlignment(SwingConstants.LEFT);
		statusPanel.add(statusLabel);
		statusPanel.add(Box.createHorizontalGlue());
		JButton openReplay = new JButton("Open Run Replay…");
		openReplay.addActionListener(event -> ReplayPlayer.chooseRecording(this));
		statusPanel.add(openReplay);
		//statusLabel.setText("setText"); // use such codes to change lable text
		GlobalUtilities.mainWin = this;

		setVisible(true);

		//JOptionPane.showMessageDialog(null, "MainWindow()", "MainWindow.java", JOptionPane.INFORMATION_MESSAGE); // CAO

		//QN-Java test
		//TestGUI.createAndShowGUI();
		if (QnactrSimulation.entitiesViewerEnable) QnactrSimulation.createAndShowEntitiesViewerGUI();
		if (QnactrSimulation.taskVisualization2DEnable) QnactrSimulation.createAndShowTaskVisualization2DViewerGUI();
		if (QnactrSimulation.actrLiveDiagramEnable) QnactrSimulation.createAndShowActrLiveDiagramViewerGUI();
		if (QnactrSimulation.taskVisualization3DEnable) QnactrSimulation.createAndShowTaskVisualization3DViewerGUI();

		// added by Yelly, 
		// to skip all selection steps to simplify tests
		mediator.openModel_simple_test();
		mediator.startSimulation();

        // Start agent in a new thread
        new Thread(() -> {
            try{
                Thread.sleep(2000); // wait for 2 seconds to let simulation start
                Agent.getInstance().start(this, mediator);
                _logger.info("Agent started");
            } catch (InterruptedException e){
                _logger.error("Error while starting cognitive agent: {}", e.toString());
            }
        }).start();	}

	@Override
	public void handleAgentEvent(com.ingescape.Agent agent, AgentEvent event, String uuid, String name, Object eventData) {
		_logger.debug("**received agent event for {} ({}): {} with data {}", name, uuid, event, eventData);
	}

	@Override
	public void handleWebSocketEvent(WebSocketEvent event, Throwable t) {
		if (t != null) { // (event == WebSocketEvent.IGS_WEB_SOCKET_FAILED)
			_logger.error("**received web socket event {} with exception {}", event, t.toString());
		}
		else {
			_logger.debug("**received web socket event {}", event);
		}
	}

	/** Sets the new Graph inside the scroll panel.
	 *
	 * @param newGraph
	 */
	public void setGraph(JGraph newGraph) {
		// 23/07/03 - Massimo Cattai //////////////////////////////////////////
		//removeEditor();
		mainPane.remove(scroll);
		// Old Code - remove(scroll);
		// 23/07/03 - end /////////////////////////////////////////////////////
		scroll = new JScrollPane(newGraph);
		// 23/07/03 - Massimo Cattai //////////////////////////////////////////
		mainPane.add(scroll, BorderLayout.CENTER);
		// Old Code - getContentPane().add(scroll);
		// 23/07/03 - end /////////////////////////////////////////////////////
		getContentPane().validate();
	}

	/* (non-Javadoc)
	 * @see jmt.framework.gui.components.JMTFrame#canBeClosed()
	 */
	@Override
	public boolean canBeClosed() {
		return !mediator.checkForSave("<html>Save changes before closing?</html>");
	}

	/* (non-Javadoc)
	 * @see jmt.framework.gui.components.JMTFrame#doClose()
	 */
	@Override
	protected void doClose() {
        if (cognitiveAgent != null) {
            cognitiveAgent.stop();
        }
		// Ends simulation process if active
		mediator.stopSimulation();
		// Disposes resultsWindow (if present) and mainwindow
		if (mediator.getResultsWindow() != null) {
			mediator.getResultsWindow().dispose();
		}
		if (mediator.getPAProgressWindow() != null) {
			mediator.getPAProgressWindow().stopAnimation();
			mediator.getPAProgressWindow().dispose();
		}
	}

	/** Removes the current graph from the main window.
	 *
	 */
	public void removeGraph() {
		mainPane.remove(scroll);
		getContentPane().repaint();
	}

	public JScrollPane getScroll() {
		return scroll;
	}

	/** main function it activates the application .
	 *
	 * @param args
	 */
	public static void main(String[] args) {
		if (args != null && args.length > 0 && "--replay".equals(args[0])) {
			ReplayPlayer.main(java.util.Arrays.copyOfRange(args, 1, args.length));
			return;
		}
		if ((args != null && args.length > 0) && (args[0] != null) && (args[0].equals("trek"))) {
			advanced = true;
		}
		
		//JOptionPane.showMessageDialog(null, "MainWindow.java main", "CAO debug", JOptionPane.ERROR_MESSAGE); // CAO
		SwingUtilities.invokeLater(() -> {
			MainWindow window = new MainWindow();
		});

	}


	/**
	 * Updates this window title adding the file name
	 * @param filename the file name or null to remove it.
	 */
	public void updateTitle(String filename) {
		if (filename != null) {
			setTitle(TITLE + " - " + filename);
		} else {
			setTitle(TITLE);
		}
	}
}
