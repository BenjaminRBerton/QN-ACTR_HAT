;; QN_ACTR_Model_Initialization HAT citation Mustang Takeoff with TARS
;; For questions and comments, please send to Benjamin R. Berton (benjaminberton64@gmail.com)

(sgp :v t)
;;;;;;;;;;;;;;;;;;;;;
;; Task definition ;;
;;;;;;;;;;;;;;;;;;;;;

(use_world3d_template
	:method    	pilotingxplane
)

(use_predefined_model_setup		model_pilot_xplane)
;; the model will be connected with XPlane


; visual representation of the Cessna Citation Mustang Cockpit environment
(use_task_dbt_template
	:method						discrete_display_feedback_two_stages_method
	:response_terminates_display			nil
	:reset_all_modules_before_each_trial		nil
	:auto_compute_default_reaction_time		nil
	:auto_compute_default_response_correctness	nil
)

(add_trials_from_discrete_display_feedback_two_stages_method
	:add_number_of_blocks_per_day			1
	:add_number_of_trials_per_block			1

	:number_of_responses_per_trial			1
	:display_and_response_duration			(-1.0)  ;; (-1.0) by default, meaning keep displaying without time limit.


    ;; Control panel first row

    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_GEN")
	:display_item_screen_location_x			(980)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_GEN")
	:display_item_screen_location_x			(1080)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_FU_BO")
	:display_item_screen_location_x			(1223)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_FU_BO")
	:display_item_screen_location_x			(1270)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_EAI")
	:display_item_screen_location_x			(1390)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_EAI")
	:display_item_screen_location_x			(1430)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("LANDING_GEAR")
	:display_item_screen_location_x			(1540)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("PAX")
	:display_item_screen_location_x			(1730)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("LANDING_L")
	:display_item_screen_location_x			(1780)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("ANTI_COLL_L")
	:display_item_screen_location_x			(1870)
	:display_item_screen_location_y			(1170)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )




    ;; Control panel second row

    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_IGN")
	:display_item_screen_location_x			(1120)
	:display_item_screen_location_y			(1260)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_IGN")
	:display_item_screen_location_x			(1170)
	:display_item_screen_location_y			(1260)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_WAI")
	:display_item_screen_location_x			(1390)
	:display_item_screen_location_y			(1260)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_WAI")
	:display_item_screen_location_x			(1430)
	:display_item_screen_location_y			(1260)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("PITOT-STATIC")
	:display_item_screen_location_x			(1480)
	:display_item_screen_location_y			(1260)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )




    ;; PFD

    (
	:item_type					display_item_visual_text
	:visual_text					("SLIP")
	:display_item_screen_location_x			(1260)
	:display_item_screen_location_y			(690)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("PITCH")
	:display_item_screen_location_x			(1260)
	:display_item_screen_location_y			(750)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("ROLL")
	:display_item_screen_location_x			(1200)
	:display_item_screen_location_y			(750)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("KIAS")
	:display_item_screen_location_x			(1170)
	:display_item_screen_location_y			(750)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("FD")
	:display_item_screen_location_x			(1260)
	:display_item_screen_location_y			(770)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("HEADING")
	:display_item_screen_location_x			(1260)
	:display_item_screen_location_y			(790)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AP_HDG_VALUE")
	:display_item_screen_location_x			(1200)
	:display_item_screen_location_y			(800)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AP_HDG")
	:display_item_screen_location_x			(1200)
	:display_item_screen_location_y			(680)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AP_FLC")
	:display_item_screen_location_x			(1300)
	:display_item_screen_location_y			(680)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AP_FLC_VALUE")
	:display_item_screen_location_x			(1330)
	:display_item_screen_location_y			(680)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AP")
	:display_item_screen_location_x			(1250)
	:display_item_screen_location_y			(680)
    )
    (
    :item_type					display_item_visual_text
    :visual_text					("AP_ALTITUDE")
    :display_item_screen_location_x			(1350)
    :display_item_screen_location_y			(680)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("BARO_PRESS")
	:display_item_screen_location_x			(1350)
	:display_item_screen_location_y			(810)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("ALT")
	:display_item_screen_location_x			(1350)
	:display_item_screen_location_y			(750)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CLIMB_RATE")
	:display_item_screen_location_x			(1400)
	:display_item_screen_location_y			(750)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("RADIO_FREQ")
	:display_item_screen_location_x			(1370)
	:display_item_screen_location_y			(650)
    )




    ;; Attention getters

    (
	:item_type					display_item_visual_text_button
	:visual_text					("M_W")
	:display_item_screen_location_x			(1240)
	:display_item_screen_location_y			(600)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("M_C")
	:display_item_screen_location_x			(1290)
	:display_item_screen_location_y			(600)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_ENG_FIRE")
	:display_item_screen_location_x			(1570)
	:display_item_screen_location_y			(540)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_BOTTLE")
	:display_item_screen_location_x			(1570)
	:display_item_screen_location_y			(590)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_ENG_FIRE")
	:display_item_screen_location_x			(2050)
	:display_item_screen_location_y			(540)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_BOTTLE")
	:display_item_screen_location_x			(2050)
	:display_item_screen_location_y			(590)
    :display_item_width		                (30)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("TEST_KNOB")
	:display_item_screen_location_x			(2200)
	:display_item_screen_location_y			(570)
    :display_item_width		                (20)
    :display_item_height		            (30)
    )





    ;;AUTOPILOT CONTROL PANEL

    (
	:item_type					display_item_visual_text_button
	:visual_text					("HEADING_MODE")
	:display_item_screen_location_x			(1740)
	:display_item_screen_location_y			(400)
    :display_item_width		                (20)
    :display_item_height		            (10)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("FD")
	:display_item_screen_location_x			(1850)
	:display_item_screen_location_y			(400)
    :display_item_width		                (20)
    :display_item_height		            (10)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("FLC")
	:display_item_screen_location_x			(2060)
	:display_item_screen_location_y			(400)
    :display_item_width		                (20)
    :display_item_height		            (10)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("HDG_KNOB")
	:display_item_screen_location_x			(1740)
	:display_item_screen_location_y			(430)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("AP")
	:display_item_screen_location_x			(1860)
	:display_item_screen_location_y			(430)
    :display_item_width		                (20)
    :display_item_height		            (10)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("YD")
	:display_item_screen_location_x			(1900)
	:display_item_screen_location_y			(430)
    :display_item_width		                (20)
    :display_item_height		            (10)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("ALT_KNOB")
	:display_item_screen_location_x			(1950)
	:display_item_screen_location_y			(415)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("VS")
	:display_item_screen_location_x			(2020)
	:display_item_screen_location_y			(410)
    :display_item_width		                (10)
    :display_item_height		            (30)
    )
    ;;Flight controls bottom
    (
	:item_type					display_item_visual_text_button
	:visual_text					("PARK_BRAKE")
	:display_item_screen_location_x			(1640)
	:display_item_screen_location_y			(1350)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("PITCH_TRIM")
	:display_item_screen_location_x			(1820)
	:display_item_screen_location_y			(1330)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("YAW_TRIM")
	:display_item_screen_location_x			(1820)
	:display_item_screen_location_y			(1400)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("L_THROTTLE")
	:display_item_screen_location_x			(2020)
	:display_item_screen_location_y			(1330)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("R_THROTTLE")
	:display_item_screen_location_x			(2170)
	:display_item_screen_location_y			(1340)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("FLAPS")
	:display_item_screen_location_x			(2130)
	:display_item_screen_location_y			(1280)
    :display_item_width		                (20)
    :display_item_height		            (20)
    )




    ;;Navigation Display ND nd

    (
	:item_type					display_item_visual_text
	:visual_text					("N1%")
	:display_item_screen_location_x			(1600)
	:display_item_screen_location_y			(760)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("N2%")
	:display_item_screen_location_x			(1630)
	:display_item_screen_location_y			(760)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("FADEC_BUG")
	:display_item_screen_location_x			(1600)
	:display_item_screen_location_y			(700)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CAS")
	:display_item_screen_location_x			(1600)
	:display_item_screen_location_y			(920)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("BATTERY_V")
	:display_item_screen_location_x			(1670)
	:display_item_screen_location_y			(840)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("BATTERY_A")
	:display_item_screen_location_x			(1670)
	:display_item_screen_location_y			(860)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CABIN_PRESS")
	:display_item_screen_location_x			(1670)
	:display_item_screen_location_y			(920)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("RUDD_TRIM")
	:display_item_screen_location_x			(1700)
	:display_item_screen_location_y			(990)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("FLAPS_POS")
	:display_item_screen_location_x			(1690)
	:display_item_screen_location_y			(1010)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("LATERAL_DEVIATION")
	:display_item_screen_location_x			(1880)
	:display_item_screen_location_y			(900)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("HEADING_DEVIATION")
	:display_item_screen_location_x			(1880)
	:display_item_screen_location_y			(850)
    )



    ;; Outside the Window

    (
	:item_type					display_item_visual_text
	:visual_text					("BIRDS")
	:display_item_screen_location_x			(1120)
	:display_item_screen_location_y			(370)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("RUNWAY_CENTERLINE_DEVIATION")
	:display_item_screen_location_x			(1120)
	:display_item_screen_location_y			(340)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("RUNWAY_NUMBER")
	:display_item_screen_location_x			(1120)
	:display_item_screen_location_y			(440)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("LEFT-SIDE-OTW")
	:display_item_screen_location_x			(500)
	:display_item_screen_location_y			(420)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("WIND-SOCK")
	:display_item_screen_location_x			(760)
	:display_item_screen_location_y			(450)
    )




    ;; TARS INTERFACE

    (
	:item_type					display_item_visual_text
	:visual_text					("SPEECH_OUTPUT_TEXT")
	:display_item_screen_location_x			(140)
	:display_item_screen_location_y			(940)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("IS_SPEAKING")
	:display_item_screen_location_x			(170)
	:display_item_screen_location_y			(1030)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CURRENT_PROCEDURE")
	:display_item_screen_location_x			(430)
	:display_item_screen_location_y			(910)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("PREVIOUS_TASK")
	:display_item_screen_location_x			(430)
	:display_item_screen_location_y			(940)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("AUTONOMY_ROLE")
	:display_item_screen_location_x			(320)
	:display_item_screen_location_y			(990)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CURRENT_TASK_OBJECT")
	:display_item_screen_location_x			(350)
	:display_item_screen_location_y			(990)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("CURRENT_TASK_VALUE")
	:display_item_screen_location_x			(350)
	:display_item_screen_location_y			(1010)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("HUMAN_ROLE")
	:display_item_screen_location_x			(770)
	:display_item_screen_location_y			(990)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("NEXT_TASK")
	:display_item_screen_location_x			(430)
	:display_item_screen_location_y			(1040)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("CHECK")
	:display_item_screen_location_x			(640)
	:display_item_screen_location_y			(990)
    :display_item_width		                (50)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("CANCEL")
	:display_item_screen_location_x			(690)
	:display_item_screen_location_y			(990)
    :display_item_width		                (50)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("INTERACTION_TEXT")
	:display_item_screen_location_x			(440)
	:display_item_screen_location_y			(1200)
    )
    (
	:item_type					display_item_visual_text
	:visual_text					("TARS_INPUT")
	:display_item_screen_location_x			(440)
	:display_item_screen_location_y			(1250)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("INTERACTION_LEFT_BUTTON")
	:display_item_screen_location_x			(420)
	:display_item_screen_location_y			(1320)
    :display_item_width		                (180)
    :display_item_height		            (20)
    )
    (
	:item_type					display_item_visual_text_button
	:visual_text					("INTERACTION_RIGHT_BUTTON")
	:display_item_screen_location_x			(610)
	:display_item_screen_location_y			(1320)
    :display_item_width		                (180)
    :display_item_height		            (20)
    )
    (
    :item_type					display_item_visual_text_button
    :visual_text					("YOKE_CHECK_ACTION")
    :display_item_screen_location_x			(1490)
    :display_item_screen_location_y			(1030)
    :display_item_width		                (40)
    :display_item_height		            (40)
    )
    ;; Push-To-Talk Button
    (
    :item_type					display_item_visual_text_button
    :visual_text					("P_T_T")
    :display_item_screen_location_x			(1490)
    :display_item_screen_location_y			(990)
    :display_item_width		                (40)
    :display_item_height		            (40)
    )
    ;ATIS note
    (
    :item_type					display_item_visual_text_button
    :visual_text					("ATIS_NOTE")
    :display_item_screen_location_x			(800)
    :display_item_screen_location_y			(1600)
    :display_item_width		                (40)
    :display_item_height		            (40)
    )
)

;;;;;;;;;;;;;;;;;;;;;
;; Mind definition ;;
;;;;;;;;;;;;;;;;;;;;;

; Single Pilot Takeoff procedure in the Cessna Citation Mustang
; Teaming with TARS
; different tasks represented by different chunk types, e.g., checklist-procedure, manual-flight-control

;;;;;;;;;;; PARAMETERS
(sgp
    :esc             t	; enable the Subsymbolic Components
    :egs            0.5 ; noise scale
    :act            t	; enable the activation trace
	:visual-attention-latency	0.085	;This parameter specifies how long a visual attention shift will take in seconds.  The default value is .085.
	:imaginal-delay			0.2	;a non-negative number	The imaginal-delay parameter controls how long it takes a request or modification request to the imaginal buffer to complete.  It can be set to a non-negative time (in seconds) and defaults to .2.
    :ul             t    ; enable utility learning
    :alpha          0.2
)


;;;;;;;;;;; CHUNKS

(chunk-type  procedure ; A procedure is a set of task (e.g. PRE-TAKEOFF)
    procedure-name
)

(chunk-type  task ; A task is a step within a procedure (e.g. IGNITION SWITCH OFF)
    task-object
    task-value
    freezing-risk
    anti-ice-required
    phase
    stage
    status
    flying
    master-warning-pending
	trim-attempts
	trim-position
	procedure
    human-role
    autonomy-role
    tars-input
    crosscheck
    crosscheck-next-phase
    crosscheck-choice
    crosscheck-observation
    panpan-readback-result
    panpan-call-state
    panpan-readback-check-pending
    panpan-vector-proposal
    panpan-manual-selector
    spoken-autopilot-callout
    spoken-autopilot-pfd-x
    imaginal-pointer
    shortcut-target
    winds-started-by-metar-speech
    takeoff-callout-owner
    task-shortcut-declined
    last-task-check-object
    last-task-check-value
    eicas-e1-n1
    eicas-e2-n1
    eicas-failure-side
    situation-return-phase
    situation-return-stage
    tars-speech-return-phase
    tars-speech-return-stage
    tars-fadec-normal
    tars-engine-spool-normal
    tars-alarm-engine-side
    fire-lights-check-requested
    atc-speech-return-phase
    atc-speech-return-stage
    atc-attention
    takeoff-audio-pending
    tars-attention
    tars-proposal-pending
    atc-callsign-wait-ticks
    atc-callsign-wait-started
    received-vector-heading
    received-vector-altitude
    received-vector-navigation
    received-vector-callsign
    vector-target
    vector-reference
    panpan-vectors-after-checklist
    panpan-readback-after-checklist
    panpan-answer-checklist-attempted
    panpan-checklist-completed
)

; To call a situation worker from a procedural task, set the goal's phase to
; request-pfd-situation, request-nd-situation,
; request-central-console-situation, or request-outside-window-situation.
; To read TARS input, set the phase to request-tars-input. Set
; situation-return-phase and situation-return-stage to the desired next goal
; state. Situation workers replace imaginal; the TARS worker sets tars-input
; on the caller's goal. Each worker releases goal-2 when it returns.

; goal-3 owns the pending audio request. The main goal remains in its
; cockpit phase until the aural buffer contains the corresponding sound.
(chunk-type pending-takeoff-audio
    event-id
)

(chunk-type pending-tars-audio
    event-id
)

(chunk-type aircraft-component
    component-name
    component-status
    desired-status
)

(chunk-type aviate-situation
    pitch
    roll
    slip
    altitude
    airspeed
    vertical-speed
)

(chunk-type navigate-situation
    lateral-deviation
    heading-deviation
)

(chunk-type eicas-situation
    e1-n1
    e2-n1
    cas
    cas-status
    l-eng-fire
    r-eng-fire
)

(chunk-type throttle-situation
    left-throttle-position
    right-throttle-position
)

(chunk-type outside-world-situation
    birds
    runway-centerline-deviation
    heading-deviation
)

(chunk-type  clearance
    procedure
    sender
    callsign
    wind
    runway
    altimeter
    altitude
    heading
    navigation
    frequency
    status
)

(chunk-type  emergency-communication
    type
    callsign
    failure-situation
    heading
    altitude
    frequency
    status
)

(chunk-type immediate-action-item
    altitude
    engine-fire-light
    throttle
    engine-fire-button
)

(chunk-type callsign
    content
)

(chunk-type aoi
    name
)

(chunk-type word
    value
    equivalent
    category
)

(chunk-type tars-status ; representation of the status of TARS visible via the Shared Interface
    tars-component-name
    status
)

(chunk-type atis-information
    information
    time
    wind
    visibility
    temperature
    dewpoint
    altimeter-setting
    runway-surface
    runway-in-use
)

(chunk-type current-wind
    speech-value
    wind-direction
    wind-speed
)

(chunk-type cleared-altitude
    altitude
)

(chunk-type runway
    current
    runway
    runway-hdg
)

(chunk-type fadec-bug
    status
)

(chunk-type engine-spool
    e1
    e2
)

(chunk-type safe-altitude
    altitude
)

(chunk-type airspeed-v2
    airspeed
    autopilot-airspeed
)

(chunk-type failure-situation
    has-failure
    engine-side
)

(add-dm
    (start-task
		isa 			task
        procedure       IDLE
		task-object	    Idle
        task-value      Waiting
        flying          nil
        phase           send-start
        stage           1
	)
	(sop-safe-altitude
	    isa             safe-altitude
	    altitude        1500
	)
	(runway-24-r-short
	    isa             runway
	    current         nil
	    runway          two-four-right
	    runway-hdg      237
    )
	(runway-06-l-short
	    isa             runway
	    current         nil
	    runway          zero-six-left
	    runway-hdg      57
    )
	(runway-24-l-short
	    isa             runway
	    current         nil
	    runway          two-four-left
	    runway-hdg      237
    )
	(runway-24-r-long
	    isa             runway
	    current         nil
	    runway          runway-two-four-right
	    runway-hdg      237
    )
	(runway-06-l-short
	    isa             runway
	    current         nil
	    runway          runway-zero-six-left
	    runway-hdg      57
    )
	(runway-24-l-short
	    isa             runway
	    current         nil
	    runway          runway-two-four-left
	    runway-hdg      237
    )
	(checklist-airspeed-v2
	isa                 airspeed-v2
	airspeed            120
	autopilot-airspeed  nil
	)
    ;;;;;;;;;TO BE UNCOMMENTED IN SIMULATION;;;;;;;;;
	(current-failure-situation
	isa     failure-situation
	has-failure nil
	engine-side nil
	)

	;;;;;;;;;;;;;;;;;TEST;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	;(current-failure-situation-test
	    ;isa         failure-situation
	    ;has-failure t
	    ;engine-side left
	;)
	;;;;;;;;;;;;;;;;;TEST;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	;(ill-eng-fire-switch-task-done-test
	    ;isa         task
	    ;task-object illuminated-engine-fire-switch
	    ;task-value  lift-cover-and-push
	    ;status      checked
    ;)
	;;;;;;;;;;;;;;;;;TEST;;;;;;;;;;;;;;;;;;;;;;;;;;;;

    (atis-alpha
        isa                 atis-information
        information         alpha
        time                1500
        wind                nil
        visibility          one-sm
        temperature         five
        dewpoint            four
        altimeter-setting   29.92
        runway-surface      dry
        runway-in-use       zero-six-left
    )
    (self-callsign
        isa             callsign
        content         c-poly
    )
    (w-cpoly isa word value c-poly category callsign)
    (w-montreal-tower isa word value montreal-tower category sender)
    (w-zero-niner-zero-at-four isa word value wind-zero-niner-zero-at-four equivalent wind-090-degrees-at-04-knots category wind)
    (w-one-niner-zero-at-four isa word value  wind-one-niner-zero-at-four  equivalent wind-190-degrees-at-04-knots category wind)
    (w-two-niner-zero-at-four isa word value  wind-two-niner-zero-at-four  equivalent wind-290-degrees-at-04-knots category wind)
    (w-zero-six-left isa word value runway-zero-six-left category runway)
    (w-zero-six-right isa word value runway-zero-six-right category runway)
    (w-two-four-right isa word value runway-two-four-right category runway)
    (w-two-four-left isa word value runway-two-four-left category runway)
    (w-altimeter-std isa word value altimeter-two-niner-niner-two category altimeter)
    (w-cleared-for-takeoff isa word value cleared-for-takeoff category procedure)
    (w-runway-heading isa word value maintain-runway-heading category heading)
    (w-to-five-thousand isa word value climb-to-five-thousand equivalent cleared-to-altitude-5000-ft-from-atc category altitude)
    (w-line-up-and-hold isa word value line-up-and-hold category procedure)
    (w-to-three-thousand isa word value climb-to-three-thousand equivalent cleared-to-altitude-3000-ft-from-atc category altitude)
    (w-to-three-thousand-feet isa word value climb-to-three-thousand-feet equivalent cleared-to-altitude-3000-ft-from-atc category altitude)
    (w-to-3000-feet isa word value climb-to-3000-feet equivalent cleared-to-altitude-3000-ft-from-atc category altitude)
    (w-direct-agmeb-then-omeki isa word value proceed-direct-agmeb-then-omeki category navigation)
    (w-on-one-one-eight-decimal-niner isa word value departure-on-one-one-eight-decimal-niner category frequency)
    (w-good-flight isa word value good-flight category ending)
    (w-vector-heading-right-330 isa word value turn-right-heading-330 equivalent 330 category heading)
    (w-vector-heading-left-150 isa word value turn-left-heading-150 equivalent 150 category heading)
    (w-vector-heading-right-150 isa word value turn-right-heading-150 equivalent 150 category heading)
    (w-vector-altitude-3000 isa word value descend-to-3000-feet equivalent 3000 category altitude)
)

(goal-focus start-task)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; PRODUCTION RULES;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; PRODUCTION RULES;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; PRODUCTION RULES;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Start the trial and enter the AoI attention loop. These productions do not
; represent task recognition or TARS coordination.
(p start-task-initiate
    =goal>
     isa                    task
     procedure              IDLE
     phase                  send-start
     stage                  1
==>
    +visual-location>
    isa                     visual-location
    screen-x                350
    screen-y                990
    +manual>
     isa                    customized-manual-action
     name                   agent-set-bool
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     1.000
     finish-duration        1.050
     para-1                 start
     para-2                 true
     para-3
     para-4
    =goal>
    stage                   2
)

(p start-task-move-attention
    =goal>
     isa                    task
     procedure              IDLE
     phase                  send-start
     stage                  2
    =visual-location>
    ?visual>
     state                  free
==>
    +visual>
    isa                     move-attention
    screen-pos              =visual-location
    =goal>
     phase                  attend-aoi
     stage                  1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; PERCEPTION AND ENCODING OF SOUND ;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Cockpit alert handling: hear the nonverbal master warning without
; interrupting the current task, inspect CAS, then acknowledge the warning.
(p detected-master-warning-tone
   =goal>
    isa             task
    - phase         listening-to-tars
   =aural-location>
    isa             audio-event
    kind            tone
    location        external
   ?aural>
    state           free
    buffer          empty
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =aural-location
)
(spp detected-master-warning-tone :u 1000)

(p register-master-warning-tone
   =goal>
    isa             task
   =aural>
    isa             sound
    kind            tone
    content         880.0
==>
   =goal>
    master-warning-pending t
   -aural>
)
(spp register-master-warning-tone :u 1000)

; The idle waiting state is the entry point; AOI scans and assigned tasks finish first.
(p idle-attend-master-warning-getter
   =goal>
    isa             task
    phase           attend-aoi
    stage           1
    master-warning-pending t
   ?visual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1240
    screen-y        600
   =goal>
    phase           acknowledge-master-warning
    stage           attend-getter
)

(p visually-encode-master-warning-getter
   =goal>
    isa             task
    phase           acknowledge-master-warning
    stage           attend-getter
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           request-cas
)

(p master-warning-attend-cas
   =goal>
    isa             task
    phase           acknowledge-master-warning
    stage           request-cas
   =visual>
    value           "M_W"
   ?visual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1600
    screen-y        920
   =goal>
    stage           attend-cas
)

(p visually-encode-master-warning-cas
   =goal>
    isa             task
    phase           acknowledge-master-warning
    stage           attend-cas
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           acknowledge
)

(p acknowledge-master-warning
   =goal>
    isa             task
    phase           acknowledge-master-warning
    stage           acknowledge
   =visual>
    value           "CAS"
   ?manual>
    state           free
==>
   +manual>
    isa                 customized-manual-action
    name                agent-set-impulsion
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.035333333333341
    finish-duration      1.085333333333341
    para-1              master_warning
    para-2              impulsion
    para-3
    para-4
   =goal>
    master-warning-pending nil
    phase               attend-aoi
    stage               1
)

; Internal speech is handled separately from TARS audio and must not preempt
; a TARS word already being encoded.
(p detected-internal-speech
   =goal>
    isa             task
    - phase         listening-to-tars
   =aural-location>
    isa             audio-event
    location        internal
    id              =event
   ?aural>
    state           free
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
)
(spp detected-internal-speech :u 1000)

(p discard-internal-speech
   =goal>
    isa             task
    - phase         listening-to-tars
   =aural>
    isa             sound
    location        internal
==>
   -aural>
   -aural-location>
)
(spp discard-internal-speech :u 1000)

; Attend TARS audio without replacing the phase of the live cockpit goal.
; goal-3 reserves the shared audio channel until encoding succeeds or fails.
; Keep the aural buffer available for the remaining words of an active
; takeoff clearance or an ATC word already being encoded.
; Aural can be free with a decoded word still waiting for its handler.
(p t-i-detected-tars-sound
   =goal>
    isa             task
    - tars-attention defer
    - phase         listening-to-takeoff-clearance
    - phase         listening-to-tars
    - task-object   immediate-action-item
    - status        atc-awaiting-callsign
    - stage         6
    - stage         encode-sound
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
    buffer          empty
   ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   +goal-3>
    isa             pending-tars-audio
    event-id        =event
)
(spp t-i-detected-tars-sound :u 1000)

; A same-task instruction leaves the live cockpit goal and its timers in place.
(p t-i-discard-current-autopilot-engage-instruction
    =goal>
    isa             task
    task-object     autopilot
    task-value      engage
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         autopilot-can-be-engaged
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-autopilot-engage-instruction :u 5000)

(p t-i-discard-current-autopilot-speed-mode-instruction
    =goal>
    isa             task
    task-object     autopilot
    task-value      set-spd-mode
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         800-feet-autopilot-speed-mode-can-be-armed-to-120-knots
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-autopilot-speed-mode-instruction :u 5000)

(p t-i-discard-current-fire-switch-instruction
    =goal>
    isa             task
    task-object     illuminated-engine-fire-switch
    task-value      lift-cover-and-push
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         15-seconds-if-illuminated-engine-fire-light-is-on-engine-fire-switch-lift-cover-and-push
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-fire-switch-instruction :u 5000)

(p t-i-discard-current-chrono-instruction
    =goal>
    isa             task
    task-object     chrono
    task-value      start
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         ready-to-start-chrono
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-chrono-instruction :u 5000)

; Ignore a repeated offer only once TARS owns the current trim.
; A locally started trim can still hand off after a new offer is decoded.
(p t-i-discard-current-right-rudder-trim-instruction
    =goal>
    isa             task
    task-object     rudder
    task-value      trim
    -human-role     performer
    autonomy-role   performer
    trim-attempts   tars
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         ready-to-trim-rudder-for-right-engine-failure-please-approve-or-deny
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-right-rudder-trim-instruction :u 5000)

(p t-i-discard-current-left-rudder-trim-instruction
    =goal>
    isa             task
    task-object     rudder
    task-value      trim
    -human-role     performer
    autonomy-role   performer
    trim-attempts   tars
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
    content         ready-to-trim-rudder-for-left-engine-failure-please-approve-or-deny
==>
    =goal>
    -aural>
    -goal-3>
)
(spp t-i-discard-current-left-rudder-trim-instruction :u 5000)

; Preserve the live return point when a decoded TARS sound is ready.
; Finish the current speech handler before handing off another sound.
(p t-i-handoff-parallel-tars-audio
    =goal>
    isa             task
    phase           =live_phase
    - phase         listening-to-tars
    stage           =live_stage
    =goal-3>
    isa             pending-tars-audio
    event-id        =event
    =aural>
    isa             sound
    location        tars
    event           =event
==>
    =aural>
    -goal-3>
    =goal>
    tars-speech-return-phase =live_phase
    tars-speech-return-stage =live_stage
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-handoff-parallel-tars-audio :u 4000)

; An expired event releases goal-3 without rewinding cockpit execution.
(p t-i-release-failed-parallel-tars-audio
    =goal-3>
    isa             pending-tars-audio
    ?aural>
    state           error
==>
    -aural>
    -goal-3>
)
(spp t-i-release-failed-parallel-tars-audio :u 4000)

; If a different event reaches aural, release the reservation and leave
; that sound available to its normal handler.
(p t-i-release-replaced-parallel-tars-audio
    =goal-3>
    isa             pending-tars-audio
    event-id        =pending
    =aural>
    isa             sound
    - event         =pending
==>
    =aural>
    -goal-3>
)
(spp t-i-release-replaced-parallel-tars-audio :u 4000)

; Fall back to the original interruption path when a callsign wait has
; no live timer for the more specific ATC listening rules.
(p t-i-detected-tars-sound-callsign-fallback
   =goal>
    isa             task
    - tars-attention defer
    phase           =return_phase
    - phase         listening-to-tars
    status          atc-awaiting-callsign
    - stage         6
    stage           =return_stage
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   =goal>
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-detected-tars-sound-callsign-fallback :u 1000)

; During a focused execution round, release TARS audio without encoding it.
(p defer-tars-sound-during-execution
   =goal>
    isa             task
    tars-attention  defer
    - phase         listening-to-tars
   =aural-location>
    isa             audio-event
    location        tars
==>
   -aural-location>
)
(spp defer-tars-sound-during-execution :u 3000)

; Approval precedes TARS's outbound emergency transmission. Begin the ATC
; reply budget after that first transmission, not while TARS is still sending.
(p t-i-detected-first-tars-sound-during-atc-callsign-wait
   =goal>
    isa             task
    - tars-attention defer
    task-object     atc
    phase           perform-task
    stage           await-atc-callsign
    status          atc-awaiting-callsign
    atc-callsign-wait-started nil
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   =goal>
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started t
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-detected-first-tars-sound-during-atc-callsign-wait :u 2500)

; Preserve the elapsed callsign wait while TARS uses the shared temporal
; buffer. Otherwise every TARS word gives the ATC wait a fresh interval.
(p t-i-detected-tars-sound-during-atc-callsign-wait
   =goal>
    isa             task
    - tars-attention defer
    task-object     atc
    phase           perform-task
    stage           await-atc-callsign
    status          atc-awaiting-callsign
    atc-callsign-wait-started t
    atc-callsign-wait-ticks =prior
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   =temporal>
    isa             time
    ticks           =current
   ?aural>
    state           free
   !bind! =elapsed (+ =prior =current)
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   =goal>
    atc-callsign-wait-ticks =elapsed
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-detected-tars-sound-during-atc-callsign-wait :u 2000)

; If TARS arrives after an ATC word has been requested, resume the bounded
; callsign wait rather than returning to the contact task's initial stage.
(p t-i-detected-tars-sound-during-atc-callsign-encoding
   =goal>
    isa             task
    - tars-attention defer
    task-object     atc
    phase           perform-task
    stage           encode-sound
    status          atc-awaiting-callsign
    atc-callsign-wait-started t
    atc-callsign-wait-ticks =prior
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   =temporal>
    isa             time
    ticks           =current
   ?aural>
    state           free
   !bind! =elapsed (+ =prior =current)
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   =goal>
    atc-callsign-wait-ticks =elapsed
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-detected-tars-sound-during-atc-callsign-encoding :u 1500)

(p t-i-detected-first-tars-sound-during-atc-callsign-encoding
   =goal>
    isa             task
    - tars-attention defer
    task-object     atc
    phase           perform-task
    stage           encode-sound
    status          atc-awaiting-callsign
    atc-callsign-wait-started nil
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   =goal>
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started t
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    phase           listening-to-tars
    stage           encoding
)
(spp t-i-detected-first-tars-sound-during-atc-callsign-encoding :u 1500)

; The pilot interprets TARS's takeoff request and chooses whether to monitor
; the subsequent ATC exchange. Each runway has decode and defer branches.
(p t-i-tars-takeoff-request-24r-decode-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-24r-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   decode
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-24r-decode-atc :u 2002)
(p t-i-tars-takeoff-request-24r-defer-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-24r-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   defer
    takeoff-audio-pending nil
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-24r-defer-atc :u 2000)
(p t-i-tars-takeoff-request-24l-decode-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-24l-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   decode
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-24l-decode-atc :u 2002)
(p t-i-tars-takeoff-request-24l-defer-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-24l-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   defer
    takeoff-audio-pending nil
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-24l-defer-atc :u 2000)
(p t-i-tars-takeoff-request-06r-decode-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-06r-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   decode
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-06r-decode-atc :u 2002)
(p t-i-tars-takeoff-request-06r-defer-atc
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-will-now-request-takeoff-clearance-to-montreal-tower-on-1199-runway-06r-for-straight-out-departure
==>
   -aural>
   -aural-location>
   =goal>
    atc-attention   defer
    takeoff-audio-pending nil
    stage           tars-encoded-complete
)
(spp t-i-tars-takeoff-request-06r-defer-atc :u 2000)

; Use the same wind report value as the TARS panel and clearance vocabulary.
(p t-i-start-winds-check-from-tars-metar-speech
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    -task-object                winds
    =aural>
    isa                         sound
    location                    tars
    content                     wind-report-from-metar:-one-niner-zero-degrees-at-4-knots
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    =goal>
    task-object                 winds
    task-value                  check
    human-role                  supporter
    autonomy-role               performer
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       perform-task
    crosscheck                  nil
    crosscheck-choice           nil
    crosscheck-observation      nil
    status                      nil
    shortcut-target             nil
    winds-started-by-metar-speech t
    tars-input                  wind-190-degrees-at-04-knots
    tars-attention              attend
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
    situation-return-phase      nil
    situation-return-stage      nil
)
(spp t-i-start-winds-check-from-tars-metar-speech :u 3000)

(p t-i-tars-metar-wind-report-encoded-during-winds-check
    =goal>
    isa                         task
    task-object                 winds
    task-value                  check
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     wind-report-from-metar:-one-niner-zero-degrees-at-4-knots
==>
    -aural>
    -aural-location>
    =goal>
    stage                       tars-encoded-complete
    tars-input                  wind-190-degrees-at-04-knots
)
(spp t-i-tars-metar-wind-report-encoded-during-winds-check :u 3000)

; A spoken altitude preset supplies the same report as the TARS panel.
(p t-i-tars-preset-altitude-3000-encoded
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-am-setting-autopilot-altitude-preset-to-3000-feet-as-cleared-by-atc
==>
   -aural>
   -aural-location>
   =goal>
    stage           preset-altitude-callout-encoded
    tars-input      cleared-to-altitude-3000-ft-from-atc
)
(spp t-i-tars-preset-altitude-3000-encoded :u 3000)

(p t-i-tars-preset-altitude-5000-encoded
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         i-am-setting-autopilot-altitude-preset-to-5000-feet-as-cleared-by-atc
==>
   -aural>
   -aural-location>
   =goal>
    stage           preset-altitude-callout-encoded
    tars-input      cleared-to-altitude-5000-ft-from-atc
)
(spp t-i-tars-preset-altitude-5000-encoded :u 3000)

; This completion callout does not report a numeric altitude.
(p t-i-tars-altitude-set-encoded
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    -task-object    select-altitude
   =aural>
    isa             sound
    location        tars
    content         altitude-set
==>
   -aural>
   -aural-location>
   =goal>
    stage           preset-altitude-callout-encoded
    tars-input      unavailable
)
(spp t-i-tars-altitude-set-encoded :u 3000)

(p t-i-tars-altitude-set-encoded-during-preset
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    task-object     select-altitude
    task-value      preset-as-cleared
   =aural>
    isa             sound
    location        tars
    content         altitude-set
==>
   -aural>
   -aural-location>
   =goal>
    stage           tars-encoded-complete
)
(spp t-i-tars-altitude-set-encoded-during-preset :u 3000)

(p t-i-start-preset-altitude-from-tars-speech
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       preset-altitude-callout-encoded
==>
   -goal-2>
   +temporal>
    isa                         clear
   =goal>
    task-object                 select-altitude
    task-value                  preset-as-cleared
    human-role                  supporter
    autonomy-role               performer
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       perform-task
    crosscheck                  nil
    crosscheck-choice           nil
    crosscheck-observation      nil
    status                      nil
    shortcut-target             nil
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
    situation-return-phase      nil
    situation-return-stage      nil
)
(spp t-i-start-preset-altitude-from-tars-speech :u 3000)

; Generic TARS utterance encoding contributes to coordination even when the
; utterance has no dedicated task-entry rule.
(p t-i-tars-sound-encoded
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-proposal-pending nil
   =aural>
    isa             sound
    location        tars
    content         =content
==>
   !output! (=content)
   -aural>
   -aural-location>
   =goal>
    stage           tars-encoded-complete
)
(spp t-i-tars-sound-encoded :u 1000)

; Retain the two normal indications across task and situation transitions.

(p t-i-tars-fadec-normal-encoded
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    =aural>
    isa             sound
    location        tars
    content         fadec-normal
==>
    -aural>
    -aural-location>
    =goal>
    stage           tars-encoded-complete
    tars-fadec-normal t
)
(spp t-i-tars-fadec-normal-encoded :u 2000)

(p t-i-tars-engine-spool-normal-encoded
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    =aural>
    isa             sound
    location        tars
    content         engine-spool-normal
==>
    -aural>
    -aural-location>
    =goal>
    stage           tars-encoded-complete
    tars-engine-spool-normal t
)
(spp t-i-tars-engine-spool-normal-encoded :u 2000)

; This callout assigns autopilot engagement to the human pilot. Enter the
; task directly, including when TARS interrupts an ongoing situation scan.
(p t-i-tars-autopilot-can-be-engaged-human-performer-entry
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     autopilot-can-be-engaged
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    +goal>
    isa                         task
    task-object                 autopilot
    task-value                  engage
    phase                       perform-task
    stage                       1
    human-role                  performer
    autonomy-role               supporter
    crosscheck                  yes
)
(spp t-i-tars-autopilot-can-be-engaged-human-performer-entry :u 3000)

; A side-specific TARS alarm can enter the task before the checklist is read.

(p t-i-tars-left-engine-alarm-human-performer-entry
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object alarm
    =aural>
    isa             sound
    location        tars
    content         alarm-left-engine-fire-low-oil-pressure-left-do-you-confirm?
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           1
    crosscheck-next-phase nil
    crosscheck-choice nil
    crosscheck-observation awaiting-eicas
    status          nil
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      low-oil-pressure-left
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     alarm
    task-value      announce
    tars-alarm-engine-side left
)
(spp t-i-tars-left-engine-alarm-human-performer-entry :u 3000)

(p t-i-tars-left-engine-alarm-encoded-during-alarm
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    task-object     alarm
    task-value      announce
    =aural>
    isa             sound
    location        tars
    content         alarm-left-engine-fire-low-oil-pressure-left-do-you-confirm?
==>
    -aural>
    -aural-location>
    =goal>
    stage           tars-encoded-complete
    tars-input      low-oil-pressure-left
    tars-alarm-engine-side left
)
(spp t-i-tars-left-engine-alarm-encoded-during-alarm :u 3000)

(p t-i-tars-right-engine-alarm-human-performer-entry
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object alarm
    =aural>
    isa             sound
    location        tars
    content         alarm-right-engine-fire-low-oil-pressure-right-do-you-confirm?
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           1
    crosscheck-next-phase nil
    crosscheck-choice nil
    crosscheck-observation awaiting-eicas
    status          nil
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      low-oil-pressure-right
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     alarm
    task-value      announce
    tars-alarm-engine-side right
)
(spp t-i-tars-right-engine-alarm-human-performer-entry :u 3000)

(p t-i-tars-right-engine-alarm-encoded-during-alarm
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    task-object     alarm
    task-value      announce
    =aural>
    isa             sound
    location        tars
    content         alarm-right-engine-fire-low-oil-pressure-right-do-you-confirm?
==>
    -aural>
    -aural-location>
    =goal>
    stage           tars-encoded-complete
    tars-input      low-oil-pressure-right
    tars-alarm-engine-side right
)
(spp t-i-tars-right-engine-alarm-encoded-during-alarm :u 3000)

; The fire-switch callout starts the human pilot's immediate action directly.
(p t-i-tars-engine-fire-switch-lift-cover-and-push-human-performer-entry
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     15-seconds-if-illuminated-engine-fire-light-is-on-engine-fire-switch-lift-cover-and-push
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    =goal>
    status                      nil
    shortcut-target             nil
    tars-input                  nil
    tars-attention              attend
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
    task-object                 illuminated-engine-fire-switch
    task-value                  lift-cover-and-push
    phase                       perform-task
    stage                       1
    human-role                  performer
    autonomy-role               supporter
    crosscheck                  yes
)
(spp t-i-tars-engine-fire-switch-lift-cover-and-push-human-performer-entry :u 3000)

; While awaiting the vectors proposal, ordinary TARS audio events finish
; immediately; the proposal stays available for its approval production.
(p t-i-tars-sound-encoded-while-vectors-proposal-pending
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-proposal-pending t
   =aural>
    isa             sound
    location        tars
    content         =content
   !eval! (other-tars-speech =content)
==>
   !output! (=content)
   -aural>
   -aural-location>
   =goal>
    stage           tars-encoded-complete
)
(spp t-i-tars-sound-encoded-while-vectors-proposal-pending :u 1000)

; The interface may already show readback when TARS finishes the approved call.
(p t-i-tars-panpan-call-encoded
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    panpan-call-state awaiting-transmission
   =aural>
    isa             sound
    location        tars
    content         =content
   !eval! (panpan-transmission =content)
==>
   !output! (=content)
   -aural>
   =goal>
    stage           tars-encoded-complete
    panpan-call-state ready-to-request-vectors
)
(spp t-i-tars-panpan-call-encoded :u 3000)

; Hold the request until the manual resource is available.
(p t-i-tars-panpan-call-encoded-request-vectors
   =goal>
    isa             task
    panpan-call-state ready-to-request-vectors
   ?manual>
    state           free
==>
   +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.000
    finish-duration      0.050
    para-1              request_vectors
    para-2              5
    para-3              nil
    para-4              nil
   =goal>
    panpan-call-state nil
)
(spp t-i-tars-panpan-call-encoded-request-vectors :u 2000)

; Approve the awaited PanPan vectors proposal even if the TARS allocation
; changes before the proposal arrives.
; Compare encoded readback speech against the separately encoded ATC vectors.
; Store only complete comparisons. The later proposal decides whether to use it.
(p t-i-retain-panpan-readback-comparison
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    =aural>
    isa                         sound
    location                    tars
    content                     =content
    !bind! =result (compare-panpan-readback =content =heading =altitude)
==>
    !output! (=content)
    -aural>
    -aural-location>
    =goal>
    stage                       tars-encoded-complete
    panpan-readback-result      =result
)
(spp t-i-retain-panpan-readback-comparison :u 2200)

(p t-i-panpan-readback-confirmed
    =goal>
    isa                         task
    phase                       resolve-panpan-vector-proposal
    stage                       1
    crosscheck-choice           yes
    panpan-readback-result      confirmed
==>
    !output! (panpan-readback-crosscheck confirmed)
    =goal>
    panpan-readback-check-pending nil
    phase                       approve-panpan-vector-proposal
)
(spp t-i-panpan-readback-confirmed :reward 0)

(p t-i-panpan-readback-discrepancy
    =goal>
    isa                         task
    phase                       resolve-panpan-vector-proposal
    stage                       1
    crosscheck-choice           yes
    panpan-readback-result      discrepancy
==>
    !output! (panpan-readback-crosscheck discrepancy)
    =goal>
    panpan-readback-check-pending nil
    phase                       approve-panpan-vector-proposal
)
(spp t-i-panpan-readback-discrepancy :reward 1)

(p t-i-panpan-readback-unverified
    =goal>
    isa                         task
    phase                       resolve-panpan-vector-proposal
    stage                       1
    crosscheck-choice           yes
    panpan-readback-result      nil
==>
    !output! (panpan-readback-crosscheck unverified)
    =goal>
    panpan-readback-check-pending t
    phase                       approve-panpan-vector-proposal
)

(p t-i-panpan-readback-crosscheck-declined
    =goal>
    isa                         task
    phase                       resolve-panpan-vector-proposal
    stage                       1
    crosscheck-choice           no
==>
    =goal>
    panpan-readback-check-pending nil
    phase                       approve-panpan-vector-proposal
)

; The readback can arrive after the proposal. Score it when it is encoded.
(p t-i-panpan-late-readback-confirmed
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       tars-encoded-complete
    panpan-readback-check-pending t
    panpan-readback-result      confirmed
==>
    !output! (panpan-readback-crosscheck confirmed)
    =goal>
    panpan-readback-check-pending nil
    panpan-readback-result      nil
)
(spp t-i-panpan-late-readback-confirmed :u 3500)
(spp t-i-panpan-late-readback-confirmed :reward 0)

(p t-i-panpan-late-readback-discrepancy
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       tars-encoded-complete
    panpan-readback-check-pending t
    panpan-readback-result      discrepancy
==>
    !output! (panpan-readback-crosscheck discrepancy)
    =goal>
    panpan-readback-check-pending nil
    panpan-readback-result      nil
)
(spp t-i-panpan-late-readback-discrepancy :u 3500)
(spp t-i-panpan-late-readback-discrepancy :reward 1)

; Approval returns to AOI scanning. Cancel the interrupted task's worker
; because its completion rule can no longer return to the interrupted task.
(p t-i-approve-panpan-vector-proposal-after-decision
    =goal>
    isa                         task
    phase                       approve-panpan-vector-proposal
    stage                       1
    ?manual>
    state                       free
==>
   -goal-2>
   +manual>
    isa                 customized-manual-action
    name                agent-set-bool
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   2
    finish-duration      2.050
    para-1              task_approve
    para-2              true
    para-3              nil
    para-4              nil
   +temporal>
    isa             clear
   =goal>
    phase           attend-aoi
    stage           1
    status          wait-teammate
    tars-proposal-pending nil
    panpan-vector-proposal nil
    panpan-readback-result nil
    crosscheck-choice nil
    situation-return-phase nil
    situation-return-stage nil
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)

; The spoken vectors proposal is sufficient to consider delegating the task.
(p t-i-tars-sound-encoded-set-the-heading-and-altitude-following-vectors
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    =aural>
    isa             sound
    location        tars
    content         =content
   !eval! (tars-vectors-proposal =content)
==>
   -aural>
   =goal>
   stage            tars-encoded-complete
   panpan-vector-proposal queued
)
(spp t-i-tars-sound-encoded-set-the-heading-and-altitude-following-vectors :u 3000)

; Let the interrupted scan finish before applying the proposal decision.
(p t-i-decide-queued-vectors-proposal
   =goal>
    isa             task
    phase           attend-aoi
    stage           1
    panpan-vector-proposal queued
   ?goal-2>
    buffer          empty
==>
   =goal>
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       resolve-panpan-vector-proposal
    panpan-vector-proposal      scoring
)
(spp t-i-decide-queued-vectors-proposal :u 2000)

; CHECK can refer to the preceding TARS item after the pilot has begun the
; next task. Encode it and resume the interrupted task or reader stage.
; During engine anti-ice, the pilot may still be working both switches.
(p t-i-tars-check-encoded-during-engine-anti-ice
   =goal>
    isa                       task
    task-object               engine-anti-ice-switches
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  =return_phase
    tars-speech-return-stage  =return_stage
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   +temporal>
    isa                       clear
   =goal>
    phase                     =return_phase
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-engine-anti-ice :u 3000)

; CHECK may arrive while the next TARS task is still being read. Continue
; from the interrupted reader step instead of restarting AoI selection.
(p t-i-tars-check-encoded-during-task-reading
   =goal>
    isa                       task
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  reading-tars-interface
    tars-speech-return-stage  =return_stage
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   +temporal>
    isa                       clear
   =goal>
    phase                     reading-tars-interface
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-task-reading :u 3000)

(p t-i-tars-check-encoded-during-allocation-reading
   =goal>
    isa                       task
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  check-allocation
    tars-speech-return-stage  =return_stage
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   +temporal>
    isa                       clear
   =goal>
    phase                     check-allocation
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-allocation-reading :u 3000)

; A CHECK heard while a situation worker owns goal-2 must return to that
; worker's completion path before the next AoI can be selected.
(p t-i-tars-check-encoded-during-situation
   =goal>
    isa                       task
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  waiting-for-situation
    tars-speech-return-stage  =return_stage
   =goal-2>
    isa                       task
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   +temporal>
    isa                       clear
   =goal>
    phase                     waiting-for-situation
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-situation :u 3000)

; Resume the EICAS parent so it can collect the result from goal-2.
(p t-i-tars-check-encoded-during-eicas
   =goal>
    isa                       task
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  waiting-for-eicas
    tars-speech-return-stage  =return_stage
   =goal-2>
    isa                       task
    task-object               eicas
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   =goal>
    phase                     waiting-for-eicas
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-eicas :u 3000)

; Keep the TARS input reader's handoff reachable when CHECK interrupts it.
(p t-i-tars-check-encoded-during-tars-input
   =goal>
    isa                       task
    phase                     listening-to-tars
    stage                     encoding
    tars-speech-return-phase  waiting-for-tars-input
    tars-speech-return-stage  =return_stage
   =goal-2>
    isa                       task
    task-object               tars-reader
   =aural>
    isa                       sound
    location                  tars
    content                   check
==>
   -aural>
   -aural-location>
   +temporal>
    isa                       clear
   =goal>
    phase                     waiting-for-tars-input
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
)
(spp t-i-tars-check-encoded-during-tars-input :u 3000)

(p t-i-tars-check-encoded-sound
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    -tars-speech-return-phase waiting-for-eicas
    -tars-speech-return-stage wait-for-tars-takeoff-flaps
   =aural>
    isa             sound
    location        tars
    content         check
   ?imaginal>
    state           free
==>
   +temporal>
    isa             clear
   =goal>
    phase           attend-aoi
    stage           1
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-check-encoded-sound :u 2000)

; These TARS takeoff callouts are encoded before the pilot resumes the
; interrupted task stage.
(p t-i-tars-airspeed-is-alive-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     airspeed-is-alive
   ?imaginal>
       state                    free
==>
      +temporal>
       isa                      clear
      =goal>
       phase                    =return_phase
       stage                    =return_stage
       tars-speech-return-phase nil
       tars-speech-return-stage nil
)
(spp t-i-tars-airspeed-is-alive-encoded-sound :u 2000)

(p t-i-tars-seventy-knots-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     seventy-knots
   ?imaginal>
       state                    free
==>
      +temporal>
       isa                      clear
      =goal>
       phase                    =return_phase
       stage                    =return_stage
       tars-speech-return-phase nil
       tars-speech-return-stage nil
)
(spp t-i-tars-seventy-knots-encoded-sound :u 2000)

(p t-i-tars-v1-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     v1
   ?imaginal>
       state                    free
==>
        +temporal>
            isa                      clear
        =goal>
            phase                    =return_phase
            stage                    =return_stage
            tars-speech-return-phase nil
            tars-speech-return-stage nil
)
(spp t-i-tars-v1-encoded-sound :u 2000)

(p t-i-tars-pitot-heat-is-off-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     pitot-heat-is-off
    ?imaginal>
         state                    free
==>
    -aural>
    =goal>
    stage                       tars-encoded-complete
)
(spp t-i-tars-pitot-heat-is-off-encoded-sound :u 2000)

(p t-i-tars-pax-safety-switch-if-off-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     pax-safety-switch-if-off
    ?imaginal>
         state                    free
==>
    -aural>
    =goal>
    stage                       tars-encoded-complete
)
(spp t-i-tars-pax-safety-switch-if-off-encoded-sound :u 2000)

; If this TARS callout interrupted the pilot's ATC silence wait, restart that
; wait after the callout. Returning to waiting with a cleared timer stalls it.
(p t-i-tars-takeoff-clearance-callout-restart-atc-timer
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    listening-to-takeoff-clearance
     tars-speech-return-stage    waiting
    =aural>
     isa                         sound
     location                    tars
     content                     cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet
    ?imaginal>
     state                       free
==>
    -aural>
    -aural-location>
    +temporal>
     isa                         clear
    =goal>
     phase                       listening-to-takeoff-clearance
     stage                       start-timing
     tars-speech-return-phase    nil
     tars-speech-return-stage    nil
)
(spp t-i-tars-takeoff-clearance-callout-restart-atc-timer :u 3000)

(p t-i-tars-cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet-encoded-sound :u 2000)

; Encode TARS's landing-clearance callout and resume the interrupted task.
(p t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-24r-to-land-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     cessna-papa-oscar-lima-yankee-cleared-runway-24r-to-land
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-24r-to-land-encoded-sound :u 2000)

(p t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-24l-to-land-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     cessna-papa-oscar-lima-yankee-cleared-runway-24l-to-land
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-24l-to-land-encoded-sound :u 2000)

(p t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-06l-to-land-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     cessna-papa-oscar-lima-yankee-cleared-runway-06l-to-land
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-cessna-papa-oscar-lima-yankee-cleared-runway-06l-to-land-encoded-sound :u 2000)

; These callouts convey TARS's autopilot proposal, action, and completion;
; encoding them does not itself approve the proposal.
(p t-i-tars-will-engage-autopilot-on-your-approval-sound-encoded
    =goal>
    isa                     task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     will-engage-autopilot-on-your-approval
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-will-engage-autopilot-on-your-approval-sound-encoded :u 2000)

(p t-i-tars-engaging-autopilot-sound-encoded
    =goal>
    isa                     task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     engaging-autopilot
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-engaging-autopilot-sound-encoded :u 2000)

(p t-i-tars-autopilot-engaged-sound-encoded
    =goal>
    isa                     task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     autopilot-engaged
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-autopilot-engaged-sound-encoded :u 2000)

; Speech can start the checklist actions directly. Keep a pending lights

; request when the knob test is already in progress.

(p t-i-tars-check-if-both-engine-fire-lights-illuminate-sound-encoded
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object test
    - task-object engine-fire-lights
    =aural>
    isa             sound
    location        tars
    content         check-if-both-engine-fire-lights-illuminate
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           1
    status          nil
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      nil
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     engine-fire-lights
    task-value      check-both-illuminate
    fire-lights-check-requested t
)
(spp t-i-tars-check-if-both-engine-fire-lights-illuminate-sound-encoded :u 3000)

(p t-i-tars-queue-fire-lights-check-during-test
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    task-object     test
    task-value      fire-warn
    =aural>
    isa             sound
    location        tars
    content         check-if-both-engine-fire-lights-illuminate
==>
    -aural>
    -aural-location>
    =goal>
    stage           tars-encoded-complete
    fire-lights-check-requested t
)
(spp t-i-tars-queue-fire-lights-check-during-test :u 3000)

(p t-i-tars-press-test-fire-warn-human-performer-entry
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object test
    - task-object engine-fire-lights
    =aural>
    isa             sound
    location        tars
    content         press-test-fire-warn
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           1
    status          nil
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      nil
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     test
    task-value      fire-warn
)
(spp t-i-tars-press-test-fire-warn-human-performer-entry :u 3000)

(p t-i-tars-push-left-bottle-human-performer-entry
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object illuminated-bottle-armed-switch
    =aural>
    isa             sound
    location        tars
    content         thirty-seconds-have-passed-if-light-remains-on-push-left-bottle-discharge
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           1
    status          nil
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      left
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     illuminated-bottle-armed-switch
    task-value      push
)
(spp t-i-tars-push-left-bottle-human-performer-entry :u 3000)

(p t-i-tars-push-right-bottle-human-performer-entry
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    - task-object illuminated-bottle-armed-switch
    =aural>
    isa             sound
    location        tars
    content         thirty-seconds-have-passed-if-light-remains-on-push-right-bottle-discharge
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa             clear
    =goal>
    phase           perform-task
    stage           3
    status          right
    shortcut-target nil
    human-role      performer
    autonomy-role   supporter
    crosscheck      yes
    tars-input      right
    tars-attention  attend
    tars-speech-return-phase nil
    tars-speech-return-stage nil
    task-object     illuminated-bottle-armed-switch
    task-value      push
)
(spp t-i-tars-push-right-bottle-human-performer-entry :u 3000)

; Encode TARS takeoff and climb callouts, then resume the saved task stage.
(p t-i-tars-rotate-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     rotate
   ?imaginal>
       state                    free
==>
        +temporal>
            isa                      clear
        =goal>
            phase                    =return_phase
            stage                    =return_stage
            tars-speech-return-phase nil
            tars-speech-return-stage nil
)
(spp t-i-tars-rotate-encoded-sound :u 2000)

(p t-i-tars-positive-rate-gear-up-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     positive-rate-gear-up
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp t-i-tars-positive-rate-gear-up-encoded-sound :u 2000)

(p t-i-tars-800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots-encoded-sound
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots
==>
    -aural>
    -aural-location>
    =goal>
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       check-spoken-autopilot
    spoken-autopilot-callout    800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots
    spoken-autopilot-pfd-x      1300
)
(spp t-i-tars-800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots-encoded-sound :u 2000)

; TARS task-entry callouts assign work directly to the human pilot.
; This callout assigns the speed-mode action to the human pilot. Enter the
; task directly instead of returning to probabilistic AoI attendance.
(p t-i-tars-800-feet-speed-mode-human-performer-entry
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     800-feet-autopilot-speed-mode-can-be-armed-to-120-knots
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    +goal>
    isa                         task
    task-object                 autopilot
    task-value                  set-spd-mode
    phase                       perform-task
    stage                       1
    human-role                  performer
    autonomy-role               supporter
    crosscheck                  yes
)
(spp t-i-tars-800-feet-speed-mode-human-performer-entry :u 3000)

; The chrono callout starts the human pilot's chrono task directly.
(p t-i-tars-ready-to-start-chrono-preserve-alarm-side
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-alarm-engine-side      =side
    - tars-alarm-engine-side    nil
    =aural>
    isa                         sound
    location                    tars
    content                     ready-to-start-chrono
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    +goal>
    isa                         task
    task-object                 chrono
    task-value                  start
    phase                       perform-task
    stage                       1
    human-role                  performer
    autonomy-role               supporter
    crosscheck                  yes
    tars-alarm-engine-side      =side
)
(spp t-i-tars-ready-to-start-chrono-preserve-alarm-side :u 3000)

(p t-i-tars-ready-to-start-chrono-human-performer-entry
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-alarm-engine-side      nil
    =aural>
    isa                         sound
    location                    tars
    content                     ready-to-start-chrono
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    +goal>
    isa                         task
    task-object                 chrono
    task-value                  start
    phase                       perform-task
    stage                       1
    human-role                  performer
    autonomy-role               supporter
    crosscheck                  yes
)
(spp t-i-tars-ready-to-start-chrono-human-performer-entry :u 3000)

(p t-i-tars-speed-mode-armed-encoded-sound
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     speed-mode-armed
==>
    -aural>
    -aural-location>
    =goal>
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       check-spoken-autopilot
    spoken-autopilot-callout    speed-mode-armed
    spoken-autopilot-pfd-x      1300
)
(spp t-i-tars-speed-mode-armed-encoded-sound :u 2000)



; The incoming TARS speech normalizer drops decimal points (237.0 -> 2370).
(p t-i-tars-heading-mode-237-encoded-sound
    =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    =aural>
    isa                         sound
    location                    tars
    content                     i-am-arming-autopilot-heading-mode-to-2370-degrees
==>
    -aural>
    -aural-location>
    =goal>
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       check-spoken-autopilot
    spoken-autopilot-callout    i-am-arming-autopilot-heading-mode-to-2370-degrees
    spoken-autopilot-pfd-x      1200
)
(spp t-i-tars-heading-mode-237-encoded-sound :u 2000)

(p t-i-spoken-autopilot-crosscheck-skipped
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       1
    crosscheck-choice           no
    spoken-autopilot-callout    =callout
==>
    !output! (spoken-autopilot-crosscheck skipped =callout)
    =goal>
    phase                       listening-to-tars
    stage                       tars-encoded-complete
    crosscheck-choice           nil
    spoken-autopilot-callout    nil
    spoken-autopilot-pfd-x      nil
)

; Reuse the PFD mode annunciator locations when vision is idle. If the
; interrupted task still owns a visual result, sample the same PFD inputs
; without replacing its buffers.
(p t-i-spoken-autopilot-crosscheck-locate-pfd
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       1
    crosscheck-choice           yes
    spoken-autopilot-pfd-x      =x
    ?goal-2>
    buffer                      empty
    ?visual>
    state                       free
    buffer                      empty
    ?visual-location>
    buffer                      empty
==>
    +visual-location>
    isa                         visual-location
    screen-x                    =x
    screen-y                    680
    =goal>
    stage                       encode-pfd-mode
)
(spp t-i-spoken-autopilot-crosscheck-locate-pfd :u 2000)

(p t-i-spoken-autopilot-crosscheck-preserve-vision
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       1
    crosscheck-choice           yes
==>
    =goal>
    stage                       read-pfd-mode
)

(p t-i-spoken-autopilot-crosscheck-encode-pfd
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       encode-pfd-mode
    =visual-location>
    isa                         visual-location
    ?visual>
    state                       free
==>
    +visual>
    isa                         move-attention
    screen-pos                  =visual-location
    =goal>
    stage                       wait-for-pfd-mode
)

(p t-i-spoken-autopilot-crosscheck-pfd-encoded
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       wait-for-pfd-mode
    ?visual>
    state                       free
    buffer                      full
==>
    -visual>
    =goal>
    stage                       read-pfd-mode
)

(p t-i-spoken-autopilot-crosscheck-pfd-location-unavailable
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       encode-pfd-mode
    ?visual-location>
    state                       error
==>
    =goal>
    stage                       read-pfd-mode
)

(p t-i-spoken-autopilot-crosscheck-pfd-encoding-failed
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       wait-for-pfd-mode
    ?visual>
    state                       error
==>
    =goal>
    stage                       read-pfd-mode
)

(p t-i-spoken-autopilot-crosscheck-read-spd
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       read-pfd-mode
    spoken-autopilot-callout    =callout
    spoken-autopilot-pfd-x      1300
    !bind! =mode (read_input flc_mode)
    !bind! =selected (read_input autopilot_airspeed)
    !bind! =mode_matches (= =mode 2)
    !bind! =selection_matches (<= (abs (- =selected 120)) 4)
==>
    !output! (spoken-autopilot-crosscheck spd =callout mode =mode mode-matches =mode_matches selected =selected selection-matches =selection_matches)
    =goal>
    phase                       listening-to-tars
    stage                       tars-encoded-complete
    crosscheck-choice           nil
    spoken-autopilot-callout    nil
    spoken-autopilot-pfd-x      nil
)

(p t-i-spoken-autopilot-crosscheck-read-hdg
    =goal>
    isa                         task
    phase                       check-spoken-autopilot
    stage                       read-pfd-mode
    spoken-autopilot-callout    =callout
    spoken-autopilot-pfd-x      1200
    !bind! =mode (read_input heading_mode)
    !bind! =selected (read_input heading_sel)
    !bind! =mode_matches (= =mode 2)
    !bind! =selection_matches (= =selected 237)
==>
    !output! (spoken-autopilot-crosscheck hdg =callout mode =mode mode-matches =mode_matches selected =selected selection-matches =selection_matches)
    =goal>
    phase                       listening-to-tars
    stage                       tars-encoded-complete
    crosscheck-choice           nil
    spoken-autopilot-callout    nil
    spoken-autopilot-pfd-x      nil
)

(p t-i-tars-climb-to-1500-aim-for-120-knots-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     climb-to-1500-aim-for-120-knots
   ?imaginal>
       state                    free
==>
        +temporal>
            isa                      clear
        =goal>
            phase                    =return_phase
            stage                    =return_stage
            tars-speech-return-phase nil
            tars-speech-return-stage nil
)
(spp t-i-tars-climb-to-1500-aim-for-120-knots-encoded-sound :u 2000)

(p t-i-tars-flight-director-on-takeoff-mode-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     flight-director-on-takeoff-mode
   ?imaginal>
       state                    free
==>
        +temporal>
            isa                      clear
        =goal>
            phase                    =return_phase
            stage                    =return_stage
            tars-speech-return-phase nil
            tars-speech-return-stage nil
)
(spp t-i-tars-flight-director-on-takeoff-mode-encoded-sound :u 2000)

(p t-i-tars-flight-director-set-encoded-sound
   =goal>
    isa                         task
    phase                       listening-to-tars
    stage                       encoding
    tars-speech-return-phase    =return_phase
    tars-speech-return-stage    =return_stage
   =aural>
    isa                         sound
    location                    tars
    content                     flight-director-set
   ?imaginal>
       state                    free
==>
        +temporal>
            isa                      clear
        =goal>
            phase                    =return_phase
            stage                    =return_stage
            tars-speech-return-phase nil
            tars-speech-return-stage nil
)
(spp t-i-tars-flight-director-set-encoded-sound :u 2000)


(p t-i-tars-ready-to-trim-rudder-right-encoded-sound
   =goal>
        isa                         task
        phase                       listening-to-tars
        stage                       encoding
        tars-speech-return-phase    =return_phase
        tars-speech-return-stage    =return_stage
   =aural>
        isa                         sound
        location                    tars
        content                     ready-to-trim-rudder-for-right-engine-failure-please-approve-or-deny
   ?imaginal>
       state                    free
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    =goal>
    task-object                 rudder
    task-value                  trim
    phase                       perform-task
    stage                       1
    status                      nil
    human-role                  supporter
    autonomy-role               performer
    trim-attempts               tars
    tars-attention              attend
    situation-return-phase      nil
    situation-return-stage      nil
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp t-i-tars-ready-to-trim-rudder-right-encoded-sound :u 2000)

(p t-i-tars-ready-to-trim-rudder-left-encoded-sound
   =goal>
        isa                         task
        phase                       listening-to-tars
        stage                       encoding
        tars-speech-return-phase    =return_phase
        tars-speech-return-stage    =return_stage
   =aural>
        isa                         sound
        location                    tars
        content                     ready-to-trim-rudder-for-left-engine-failure-please-approve-or-deny
   ?imaginal>
       state                    free
==>
    -aural>
    -aural-location>
    -goal-2>
    +temporal>
    isa                         clear
    =goal>
    task-object                 rudder
    task-value                  trim
    phase                       perform-task
    stage                       1
    status                      nil
    human-role                  supporter
    autonomy-role               performer
    trim-attempts               tars
    tars-attention              attend
    situation-return-phase      nil
    situation-return-stage      nil
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp t-i-tars-ready-to-trim-rudder-left-encoded-sound :u 2000)

; TARS's airspeed-announcement choices update the communication state.
; This AOI return state no longer needs the completed task chunk in imaginal.
; Other speech reactions should only replace imaginal when their return state
; can also tolerate that replacement.
(p t-i-tars-sound-encoded-will-not-announce-airspeeds-during-takeoff
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    =aural>
    isa             sound
    location        tars
    content         takeoff-speeds-recap-v1-90-knots-rotation-90-knots-single-engine-climb-speed-120-knots
==>
    -aural>
    -aural-location>
    =goal>
    takeoff-callout-owner human
    stage           tars-encoded-complete
)
(spp t-i-tars-sound-encoded-will-not-announce-airspeeds-during-takeoff :u 2000)

(p t-i-tars-sound-encoded-will-announce-airspeeds-during-takeoff
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    =aural>
    isa             sound
    location        tars
    content         ready-for-takeoff-i-will-announce-airspeed's-alive-70-knots-v1-and-rotate
==>
    -aural>
    -aural-location>
    =goal>
    takeoff-callout-owner tars
    stage           tars-encoded-complete
)
(spp t-i-tars-sound-encoded-will-announce-airspeeds-during-takeoff :u 2000)



; If an internal event was attended during a TARS/aural-location race,
; resume the interrupted task without starting a speech timer.
(p t-i-tars-listening-discard-internal-speech
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        internal
==>
   -aural>
   -aural-location>
   =goal>
    stage           tars-encoded-complete
)
(spp t-i-tars-listening-discard-internal-speech :u 2000)

; An unattended TARS event may have left the audicon before it is attended.
; The aural module then reports an error rather than placing a sound in its buffer.
(p t-i-tars-audio-encoding-failed-resume-task
   =goal>
    isa                      task
    phase                    listening-to-tars
    stage                    encoding
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
   ?aural>
    state                    error
==>
   -aural>
   -aural-location>
   =goal>
    phase                    =return_phase
    stage                    =return_stage
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-audio-encoding-failed-resume-task :u 2000)

; After a TARS utterance, restore the interrupted task or its waiting timer.
; A TARS utterance is one audio event. Resume as soon as it is encoded.
; The ATC chunk may finish encoding while TARS owns the aural buffer.
(p t-i-tars-speech-ended-restart-interrupted-atc-sound
   =goal>
    isa             task
    phase           listening-to-tars
    stage           tars-encoded-complete
    tars-speech-return-phase =return_phase
    tars-speech-return-stage encode-sound
   ?aural>
    buffer          empty
==>
   =goal>
    phase           =return_phase
    stage           1
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-restart-interrupted-atc-sound :u 2000)

; TARS may displace an ATC word being encoded during the anti-ice task.
; Return to the saved anti-ice step when that ATC word is no longer available.
(p t-i-tars-speech-ended-resume-interrupted-anti-ice-atc-sound
   =goal>
    isa                       task
    task-object               engine-anti-ice-switches
    phase                     listening-to-tars
    stage                     tars-encoded-complete
    tars-speech-return-stage  encode-sound
    atc-speech-return-phase   =return_phase
    atc-speech-return-stage   =return_stage
   ?aural>
    buffer                    empty
==>
   =goal>
    phase                     =return_phase
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
    atc-speech-return-phase   nil
    atc-speech-return-stage   nil
)
(spp t-i-tars-speech-ended-resume-interrupted-anti-ice-atc-sound :u 3000)

(p t-i-tars-speech-ended-resume-task
   =goal>
    isa             task
    phase           listening-to-tars
    stage           tars-encoded-complete
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
    - tars-speech-return-stage encode-sound
==>
   =goal>
    phase           =return_phase
    stage           =return_stage
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-resume-task :u 1000)

; Resume ATC listening after the single TARS audio event has been encoded.
(p t-i-tars-speech-ended-restart-atc-message-timer
   =goal>
    isa             task
    - atc-attention defer
    phase           listening-to-tars
    stage           tars-encoded-complete
    tars-speech-return-phase =return_phase
    tars-speech-return-stage waiting
   =imaginal>
    isa             clearance
==>
   =imaginal>
   =goal>
    phase           =return_phase
    stage           start-timing
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-restart-atc-message-timer :u 2000)

; A TARS word may overwrite an ATC aural-location. Revisit an unattended ATC
; audicon while it is still available before returning to the callsign wait.
(p t-i-tars-speech-ended-recover-atc-callsign-audio
   =goal>
    isa             task
    task-object     atc
    phase           listening-to-tars
    stage           tars-encoded-complete
    status          atc-awaiting-callsign
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
   ?aural>
    state           free
   !bind! =event (find-unattended-atc-audio-event)
   !eval! (find-unattended-atc-audio-event)
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   +temporal>
    isa             time
    ticks           0
   =goal>
    phase           perform-task
    stage           encode-sound
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-recover-atc-callsign-audio :u 3000)

; The 65-tick timer has already been exhausted. TARS may still speak while
; ATC is pending; return to the callsign wait without starting another timer.
(p t-i-tars-speech-ended-resume-exhausted-atc-callsign-wait
   =goal>
    isa             task
    phase           listening-to-tars
    stage           tars-encoded-complete
    status          atc-awaiting-callsign
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    atc-callsign-wait-ticks 65
==>
   =goal>
    phase           perform-task
    stage           await-atc-callsign
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-resume-exhausted-atc-callsign-wait :u 2500)

(p t-i-tars-speech-ended-restart-atc-callsign-timer
   =goal>
    isa             task
    phase           listening-to-tars
    stage           tars-encoded-complete
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    atc-callsign-wait-ticks =elapsed
==>
   +temporal>
    isa             time
    ticks           0
   =goal>
    phase           perform-task
    stage           await-atc-callsign
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-restart-atc-callsign-timer :u 2000)

; Restart the flap polling interval when an interrupted autonomy wait resumes.
(p t-i-tars-speech-ended-restart-flaps-retraction-timer
   =goal>
    isa             task
    task-object     flap-handle
    task-value      up
    phase           listening-to-tars
    stage           tars-encoded-complete
    tars-speech-return-phase perform-task
    tars-speech-return-stage waiting-for-flaps-retraction
==>
   +temporal>
    isa             time
    ticks           0
   =goal>
    phase           perform-task
    stage           waiting-for-flaps-retraction
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp t-i-tars-speech-ended-restart-flaps-retraction-timer :u 2000)

; ATC sound handling is separate from TARS speech coordination. Only the
; explicit choice to leave the radio exchange to TARS is tagged below.
(p detected-atc-sound-during-engine-anti-ice
   =goal>
    isa                       task
    - takeoff-audio-pending t
    - atc-attention           defer
    task-object               engine-anti-ice-switches
    phase                     =return_phase
    -phase                    listening-to-takeoff-clearance
    tars-speech-return-phase  nil
    stage                     =return_stage
   =aural-location>
    isa                       audio-event
    location                  atc
    id                        =event
   ?aural>
    state                     free
    buffer                    empty
    ?goal-3>
    buffer          empty
==>
   +aural>
    event                     =event
   =goal>
    stage                     encode-sound
    atc-speech-return-phase   =return_phase
    atc-speech-return-stage   =return_stage
)
(spp detected-atc-sound-during-engine-anti-ice :u 2000)

; Leave a decoded TARS word for its handler before attending ATC.
(p detected-sound
   =goal>
    isa             task
    - takeoff-audio-pending t
    - atc-attention defer
    panpan-manual-selector nil
    phase           =return_phase
    - phase         listening-to-tars
    - phase         listening-to-takeoff-clearance
    tars-speech-return-phase nil
    - stage         encode-sound
    - status        atc-awaiting-callsign
    - task-value    check-done
    - task-object   takeoff-clearance
    stage           =return_stage
   ?goal-2>
    buffer          empty
   =aural-location>
    isa             audio-event
    location        atc
    id              =event
   ?aural>
     state          free
     buffer         empty
   ?retrieval>
     state          free
   ?imaginal>
     state          free
   ?goal-3>
    buffer          empty
   ==>
   +aural>
     event          =event
   =goal>
    stage           encode-sound
    atc-speech-return-phase =return_phase
    atc-speech-return-stage =return_stage
)
(spp detected-sound :u 1) ; is a salient production

; A queued ATC audio event can expire before the aural request reaches it.
; Resume the interrupted task if the audicon is no longer available.
(p atc-sound-encoding-failed-resume-task
   =goal>
    isa                     task
    stage                   encode-sound
    atc-speech-return-phase =return_phase
    atc-speech-return-stage =return_stage
   ?aural>
    state                   error
==>
   -aural>
   -aural-location>
   =goal>
    phase                   =return_phase
    stage                   =return_stage
    atc-speech-return-phase nil
    atc-speech-return-stage nil
)
(spp atc-sound-encoding-failed-resume-task :u 2000)

; ATC words can take longer to encode than the remaining silence-timer
; interval. Stop that timer when the word is detected, not after encoding.
(p detected-atc-sound-during-emergency-readback
   =goal>
    isa             task
    - atc-attention defer
    task-object     atc
    phase           perform-task
    status          atc-listening-clearance
   =aural-location>
    isa             audio-event
    location        atc
    id              =event
   ?aural>
    state           free
   ?retrieval>
    state           free
   ?imaginal>
    state           free
    ?goal-3>
    buffer          empty
==>
   +aural>
    event           =event
   +temporal>
    isa             clear
   =goal>
    stage           encode-sound
)
(spp detected-atc-sound-during-emergency-readback :u 1000)

; Attend the first ATC word while cockpit work continues. The audicon
; retains unattended events even if TARS overwrote aural-location.
(p detected-first-atc-sound-for-takeoff-clearance
   =goal>
    isa             task
    takeoff-audio-pending t
    -phase          listening-to-tars
    -atc-attention  defer
   ?goal-3>
    buffer          empty
   ?aural>
    state           free
    buffer          empty
   !bind! =event (find-unattended-atc-audio-event)
   !eval! (find-unattended-atc-audio-event)
==>
   +aural>
    event           =event
   +goal-3>
    isa             pending-takeoff-audio
    event-id        =event
)
(spp detected-first-atc-sound-for-takeoff-clearance :u 2000)

; At the start of a scan, imaginal is available for the clearance.
(p t-e-start-decoding-first-takeoff-word
   =goal>
    isa             task
    phase           attend-aoi
    stage           1
    takeoff-audio-pending t
   =goal-3>
    isa             pending-takeoff-audio
    event-id        =event
   =aural>
    isa             sound
    location        atc
    event           =event
   ?goal-2>
    buffer          empty
   ?imaginal>
    state           free
   ?retrieval>
    state           free
==>
   =aural>
   =goal-3>
   +imaginal>
    isa             clearance
    procedure       takeoff
   =goal>
    phase           listening-to-takeoff-clearance
    stage           encode-sound
    takeoff-audio-pending nil
)
(spp t-e-start-decoding-first-takeoff-word :u 2000)

(p t-e-release-failed-first-takeoff-audio
   =goal-3>
    isa             pending-takeoff-audio
   ?aural>
    state           error
==>
   -aural>
   -goal-3>
)
(spp t-e-release-failed-first-takeoff-audio :u 3000)

(p t-e-release-replaced-first-takeoff-audio
   =goal-3>
    isa             pending-takeoff-audio
    event-id        =pending
   =aural>
    isa             sound
    -event          =pending
==>
   =aural>
   -goal-3>
)
(spp t-e-release-replaced-first-takeoff-audio :u 3000)

(p t-i-release-first-takeoff-audio-when-deferred
   =goal>
    isa             task
    atc-attention   defer
   =goal-3>
    isa             pending-takeoff-audio
   ?aural>
    state           free
==>
   -aural>
   -goal-3>
)
(spp t-i-release-first-takeoff-audio-when-deferred :u 3000)

; Stop the takeoff-clearance silence timer only when another ATC word arrives.
; Audio encoding may finish after the timer would otherwise reach tick 36.
(p detected-atc-sound-during-takeoff-clearance
   =goal>
    isa             task
    - atc-attention defer
    phase           listening-to-takeoff-clearance
    stage           waiting
   ?aural>
    state           free
    buffer          empty
   ?retrieval>
    state           free
   ?imaginal>
    state           free
    ?goal-3>
    buffer          empty
   !bind! =event (find-unattended-atc-audio-event)
   !eval! (find-unattended-atc-audio-event)
==>
   +aural>
    event           =event
   +goal-3>
    isa             pending-takeoff-audio
    event-id        =event
   +temporal>
    isa             clear
   =goal>
    stage           encode-sound
    atc-speech-return-phase listening-to-takeoff-clearance
    atc-speech-return-stage start-timing
)
(spp detected-atc-sound-during-takeoff-clearance :u 1000)

; Clear the queued event without paying the ATC encoding cost when TARS owns
; the exchange. Keep the current task phase and stage unchanged.
(p t-i-defer-atc-sound-to-tars
   =goal>
    isa             task
    atc-attention   defer
   =aural-location>
    isa             audio-event
    location        atc
==>
   -aural-location>
)
(spp t-i-defer-atc-sound-to-tars :u 2000)

; encode sound and location of sound into imaginal buffer
(p sound-from-self-resume-task
    =goal>
    stage       encode-sound
    =aural>
     isa         sound
     location    self
     content     =content
==>
    =goal>
    stage       1
)
(spp sound-from-self-resume-task :u 100) ; need to be higher to capture
;(spp sound-from-self-resume-task :fixed-utility t)

; Takeoff clearance can be active while engine anti-ice remains the task
; object. The clearance decoder consumes its word and releases goal-3.
(p encode-atc-sound-and-resume-engine-anti-ice
   =goal>
    isa                       task
    task-object               engine-anti-ice-switches
    -phase                    listening-to-takeoff-clearance
    stage                     encode-sound
    atc-speech-return-phase   =return_phase
    atc-speech-return-stage   =return_stage
   =aural>
    isa                       sound
    location                  atc
    content                   =content
==>
   !output! (=content)
   -aural>
   -aural-location>
   =goal>
    phase                     =return_phase
    stage                     =return_stage
    atc-speech-return-phase   nil
    atc-speech-return-stage   nil
)
(spp encode-atc-sound-and-resume-engine-anti-ice :u 2000)

; Preserve the in-progress cockpit representation across an ATC interruption.
; The takeoff-clearance decoder owns the words and audio reservation in its phase.
(p encode-atc-sound-with-occupied-imaginal
   =goal>
    isa             task
    - task-object   atc
    phase           =return_phase
    - phase         listening-to-takeoff-clearance
    stage           encode-sound
    atc-speech-return-phase =return_phase
    atc-speech-return-stage =return_stage
   ?imaginal>
    state           free
    buffer          full
   =aural>
    isa             sound
    location        atc
    content         =content
==>
   !output! (=content)
   -aural>
   =goal>
    stage           =return_stage
    atc-speech-return-phase nil
    atc-speech-return-stage nil
)
(spp encode-atc-sound-with-occupied-imaginal :u 2000)

(p encode-sound
   ?imaginal>
     state          free
   =goal>
     stage          encode-sound
   =aural>
     isa            sound
     content        =content
     location       =location
==>
   +imaginal>
     isa            sound
     content        =content
     location       =location
    =goal>
     stage          sound-encoded
)

(p sound-encoded-from-atc-human-role-not-determined
   =goal>
    stage           sound-encoded
    task-object     takeoff-clearance
    human-role      nil
    ?imaginal>
        state       free
   =imaginal>
     isa         sound
     location    atc
     content     =content
==>
    !output!    (=content); debug
    =goal>
     stage       1
)

(p sound-encoded-from-atc-not-performer
   =goal>
    stage           sound-encoded
    task-object     takeoff-clearance
    - human-role    performer
    ?imaginal>
        state       free
   =imaginal>
     isa         sound
     location    atc
     content     =content
==>
    !output!    (=content); debug
    =goal>
     stage       1
)

; The supporter hears the vectors while TARS owns the radio readback. Keep
; ATC's words on the goal so the later selector tasks can retrieve targets.
(p retain-received-vector-heading-right-330
   =goal>
    isa                         task
    task-object                 atc
    task-value                  readback
    stage                       sound-encoded
   =imaginal>
    isa                         sound
    location                    atc
    content                     turn-right-heading-330
==>
   =goal>
    received-vector-heading     turn-right-heading-330
    stage                       1
)
(spp retain-received-vector-heading-right-330 :u 2000)

(p retain-received-vector-heading-left-150
   =goal>
    isa                         task
    task-object                 atc
    task-value                  readback
    stage                       sound-encoded
   =imaginal>
    isa                         sound
    location                    atc
    content                     turn-left-heading-150
==>
   =goal>
    received-vector-heading     turn-left-heading-150
    stage                       1
)
(spp retain-received-vector-heading-left-150 :u 2000)

(p retain-received-vector-heading-right-150
   =goal>
    isa                         task
    task-object                 atc
    task-value                  readback
    stage                       sound-encoded
   =imaginal>
    isa                         sound
    location                    atc
    content                     turn-right-heading-150
==>
   =goal>
    received-vector-heading     turn-right-heading-150
    stage                       1
)
(spp retain-received-vector-heading-right-150 :u 2000)

(p retain-received-vector-altitude-3000
   =goal>
    isa                         task
    task-object                 atc
    task-value                  readback
    stage                       sound-encoded
   =imaginal>
    isa                         sound
    location                    atc
    content                     descend-to-3000-feet
==>
   =goal>
    received-vector-altitude    descend-to-3000-feet
    stage                       1
)
(spp retain-received-vector-altitude-3000 :u 2000)

(p sound-encoded-from-atc-not-in-atc-task
   =goal>
    stage           sound-encoded
    - task-object   takeoff-clearance
    atc-speech-return-phase =return_phase
    atc-speech-return-stage =return_stage
    ?imaginal>
    state           free
   =imaginal>
     isa         sound
     location    atc
     content     =content
==>
    !output!    (=content)
    =goal>
    phase           =return_phase
    stage           =return_stage
    atc-speech-return-phase nil
    atc-speech-return-stage nil
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; END BLOCK PERCEPTION AND ENCODING OF SOUND ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; SEEV ATTEND TO AoI SWITCH BLOCK ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; General visual-attention loop. TARS-specific interpretation begins only
; after an AoI has been identified.
(p get-where-should-i-look-next
    =goal>
     isa        task
     phase      attend-aoi
     stage      1
    ?goal-2>
     buffer     empty
    ?visual>
     state      free
    ?imaginal>
     state      free
    ?manual>
    state       free
    ?vocal>
    state       free
    !bind! =aoi_x (seev_get_next_aoi x)
    !bind! =aoi_y (seev_get_next_aoi y)
==>
    +visual-location>
     isa        visual-location
     screen-x   =aoi_x
     screen-y   =aoi_y
    =goal>
     stage      2
    !output!    (=aoi_x) ; debug
    !output!    (=aoi_y) ; debug
)

(p attend-to-next-aoi
    =goal>
     isa        task
     phase      attend-aoi
     stage      2
    ?goal-2>
     buffer     empty
    =visual-location>
    ?visual>
     state      free
==>
    +visual>
     isa        move-attention
     screen-pos =visual-location
    =goal>
     stage      3
)

(p encode-aoi-information
    =goal>
     isa        task
     phase      attend-aoi
     stage      3
    ?goal-2>
     buffer     empty
    =visual>
    value       =value
    ?imaginal>
     state      free
==>
    =goal>
    phase       attending-aoi
    stage       1
    +imaginal>
     isa        aoi
     name       =value
    !output!    (=value) ; debug
)

(p attending-aoi-imaginal-empty
    =goal>
     isa		 task
     phase       attending-aoi
     stage       1
    ?imaginal>
     buffer      empty
     state       free
==>
    =goal>
    phase       attend-aoi
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; END SEEV ATTEND TO AoI SWITCH BLOCK ;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; AoI PFD - construct Aviate Situation-Awareness;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Build a shared PFD situation. Opportunistic rudder-trim decisions and
; actions below are cockpit task execution, separate from TARS coordination.
(p x-3-form-pfd-aoi-representation
   =goal>
    isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "PITCH"
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
!bind! =value (read_input pitch)		; hard coded way to get the checklist item from PFD AoI
==>
   +imaginal>
    isa		    aviate-situation
    pitch       =value ; is getting the value from agent.pfd_pitch
   =goal>
    phase       waiting-for-situation
    stage       pfd
   +goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       1
    situation-return-phase attend-aoi
    situation-return-stage 1
)

(p request-pfd-situation
   =goal>
    isa         task
    phase       request-pfd-situation
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   ?imaginal>
    state       free
==>
   =goal>
    phase       waiting-for-situation
    stage       pfd
   +goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       initialize
    situation-return-phase =return_phase
    situation-return-stage =return_stage
)

; Keep the manual module loaded during a PFD read while hand-flying.
(p hand-flying-load-during-pfd-situation
   =goal>
    isa         task
    flying      t
   =goal-2>
    isa         task
    phase       read-pfd
   ?manual>
    state       free
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-set-string
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1               dummy_manual_action
    para-2               hand-flying-pfd
    para-3
    para-4
)

(p initialize-pfd-situation
   =goal-2>
    phase       read-pfd
    stage       initialize
   ?imaginal>
    state       free
!bind! =value_pitch (read_input pitch)
==>
   +imaginal>
    isa         aviate-situation
    pitch       =value_pitch
   =goal-2>
    stage       1
)

(p resume-read-pfd-task
    =goal-2>
    phase       read-pfd
    stage       1
    ?imaginal>
    buffer      empty
    state       free
!bind! =value_pitch (read_input pitch)		; hard coded way to get the checklist item from PFD AoI
==>
    +imaginal>
    isa         aviate-situation
    pitch       =value_pitch ; is getting the value from imaginal buffer
)

; ATC sound encoding can replace a partial PFD situation in imaginal while
; goal-2 is midway through its scan. Rebuild the situation from pitch and
; restore the caller's expected stage after the sound chunk is cleared.
(p restart-pfd-after-imaginal-replaced-by-sound
   =goal>
    isa         task
    phase       waiting-for-situation
    stage       1
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
   ?imaginal>
    buffer      empty
    state       free
==>
   =goal>
    stage       pfd
   =goal-2>
    stage       initialize
)
(spp restart-pfd-after-imaginal-replaced-by-sound :u 2000)

(p visually-attend-pfd-roll
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       1
   ?visual>
    state		free
   ?imaginal>
    state		free
    - buffer    empty
==>
    +visual-location>
    isa		visual-location
    screen-x	1200			; representing roll label x-coordinate on PFD AoI in the scene
    screen-y	750         ; representing roll label y-coordinate on PFD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-pfd-roll-aoi-representation
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       form-representation-aircraft-component
    =imaginal>
    isa         aviate-situation
    pitch       =value_pitch
    roll            nil
    slip            nil
    altitude        nil
    airspeed        nil
    vertical-speed  nil
   ?imaginal>
    state		free
!bind! =value (read_input roll)		; hard coded way to get the checklist item from PFD AoI
==>
   +imaginal>
    isa		    aviate-situation
    pitch       =value_pitch ; is getting the value from imaginal buffer
    roll        =value ; is getting the value from agent.pfd_roll
    =goal-2>
    stage		2
)

(p visually-attend-pfd-slip
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       2
   ?visual>
    state		free
   ?imaginal>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1260			; representing slip label x-coordinate on PFD AoI in the scene
    screen-y	690         ; representing slip label y-coordinate on PFD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-pfd-slip-aoi-representation
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       form-representation-aircraft-component
    =imaginal>
    isa         aviate-situation
    pitch       =value_pitch
    roll        =value_roll
    slip            nil
    altitude        nil
    airspeed        nil
    vertical-speed  nil
   ?visual>
    state           free
    buffer          full
   ?imaginal>
    state		free
!bind! =value (read_input slip)		; hard coded way to get the checklist item from PFD AoI
==>
   +imaginal>
    isa		    aviate-situation
    pitch       =value_pitch ; is getting the value from imaginal buffer
    roll        =value_roll ; is getting the value from imaginal buffer
    slip        =value ; is getting the value from agent.pfd_slip
    =goal-2>
    stage        3
)

(p visually-attend-pfd-altitude
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       3
   ?visual>
    state		free
   ?imaginal>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1350			; representing altitude label x-coordinate on PFD AoI in the scene
    screen-y	750         ; representing altitude label y-coordinate on PFD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-pfd-altitude-aoi-representation
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       form-representation-aircraft-component
    =imaginal>
    isa         aviate-situation
    pitch       =value_pitch
    roll        =value_roll
    slip        =value_slip
    altitude        nil
    airspeed        nil
    vertical-speed  nil
   ?imaginal>
    state		free
!bind! =value (read_input altitude)		; hard coded way to get the checklist item from PFD AoI
==>
   +imaginal>
    isa		    aviate-situation
    pitch       =value_pitch ; is getting the value from imaginal buffer
    roll        =value_roll ; is getting the value from imaginal buffer
    slip        =value_slip ; is getting the value from imaginal buffer
    altitude    =value ; is getting the value from agent.pfd_altitude
    =goal-2>
    stage       check-opportunistic-rudder-trim
)

; Rudder-trim task execution begins once slip and altitude are available.
; Keep the partial PFD situation in imaginal while trim is performed.
(p t-e-pfd-continue-rudder-trim-precheck
   =goal-2>
    isa                         task
    task-object                 pfd
    phase                       read-pfd
    stage                       check-opportunistic-rudder-trim
    situation-return-stage      verify-rudder-trim-pfd
   =imaginal>
    isa                         aviate-situation
   ?imaginal>
    state                       free
==>
   =imaginal>
   =goal-2>
    stage                       4
)
(spp t-e-pfd-continue-rudder-trim-precheck :u 1000)

(p t-e-pfd-skip-opportunistic-rudder-trim-low-altitude
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       check-opportunistic-rudder-trim
   =imaginal>
    isa         aviate-situation
    <=altitude  1500
   ?imaginal>
    state       free
==>
   =imaginal>
   =goal-2>
    stage       4
)

(p t-e-pfd-skip-opportunistic-rudder-trim-centered-slip
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       check-opportunistic-rudder-trim
   =imaginal>
    isa         aviate-situation
    >altitude   1500
    >=slip      -3
    <=slip      3
   ?imaginal>
    state       free
==>
   =imaginal>
   =goal-2>
    stage       4
)

; With significant slip above 1500 ft, either trim now or keep scanning.
; Equal initial utilities let utility noise make this choice about 50/50
; before utility learning changes the preferences.
(p t-e-pfd-skip-opportunistic-rudder-trim-positive-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
   =imaginal>
    isa             aviate-situation
    >altitude       1500
    >slip           3
   ?imaginal>
    state           free
==>
   =imaginal>
   =goal-2>
    stage           4
)
(spp t-e-pfd-skip-opportunistic-rudder-trim-positive-slip :u 2)

(p t-e-pfd-skip-opportunistic-rudder-trim-negative-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
   =imaginal>
    isa             aviate-situation
    >altitude       1500
    <slip           -3
   ?imaginal>
    state           free
==>
   =imaginal>
   =goal-2>
    stage           4
)
(spp t-e-pfd-skip-opportunistic-rudder-trim-negative-slip :u 2)

(p t-e-pfd-start-opportunistic-rudder-trim-positive-slip
   =goal>
    isa             task
    -trim-attempts  tars
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
    -situation-return-stage verify-rudder-trim-pfd
    -trim-attempts  tars
   =imaginal>
    isa             aviate-situation
    >altitude       1500
    >slip           3
   ?imaginal>
    state           free
==>
   =imaginal>
   =goal-2>
    stage           pfd-trim-read-position
    trim-attempts   0
)
(spp t-e-pfd-start-opportunistic-rudder-trim-positive-slip :u 0)

(p t-e-pfd-start-opportunistic-rudder-trim-negative-slip
   =goal>
    isa             task
    -trim-attempts  tars
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
    -situation-return-stage verify-rudder-trim-pfd
    -trim-attempts  tars
   =imaginal>
    isa             aviate-situation
    >altitude       1500
    <slip           -3
   ?imaginal>
    state           free
==>
   =imaginal>
   =goal-2>
    stage           pfd-trim-read-position
    trim-attempts   0
)
(spp t-e-pfd-start-opportunistic-rudder-trim-negative-slip :u 0)

(p t-e-pfd-trim-read-position
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           pfd-trim-read-position
   ?imaginal>
    state           free
!bind! =trim (read_input trim_rudder)
==>
   =goal-2>
    stage           pfd-trim-evaluate
    trim-position   =trim
)

; Positive slip uses the same left trim pulse as the procedural rudder task.
(p t-e-pfd-trim-positive-slip
   =goal-2>
    isa             task
    task-object   pfd
    phase         read-pfd
    stage         pfd-trim-evaluate
    trim-attempts =attempts
    <trim-attempts 50
    trim-position =trim
    >trim-position -5
   =imaginal>
    isa           aviate-situation
    >slip         1
   ?manual>
    state         free
!bind! =next-attempt (+ =attempts 1)
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-actuate-trim-rudder
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.5290000000000106
    finish-duration      1.5790000000000106
    para-1               left
    para-2               nil
    para-3               nil
    para-4               nil
   =imaginal>
   =goal-2>
    stage         pfd-trim-await-action
    trim-attempts =next-attempt
)

; Negative slip uses the same right trim pulse as the procedural rudder task.
(p t-e-pfd-trim-negative-slip
   =goal-2>
    isa           task
    task-object   pfd
    phase         read-pfd
    stage         pfd-trim-evaluate
    trim-attempts =attempts
    <trim-attempts 50
    trim-position =trim
    <trim-position 5
   =imaginal>
    isa           aviate-situation
    <slip         -1
   ?manual>
    state         free
!bind! =next-attempt (+ =attempts 1)
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-actuate-trim-rudder
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.5290000000000106
    finish-duration      1.5790000000000106
    para-1               right
    para-2               nil
    para-3               nil
    para-4               nil
   =imaginal>
   =goal-2>
    stage         pfd-trim-await-action
    trim-attempts =next-attempt
)

(p t-e-pfd-trim-slip-centered-continue-pfd
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       pfd-trim-evaluate
   =imaginal>
    isa         aviate-situation
    >=slip      -1
    <=slip      1
==>
   =imaginal>
   =goal-2>
    stage       4
    trim-attempts nil
    trim-position nil
)

(p t-e-pfd-trim-left-limit-continue-pfd
   =goal-2>
    isa           task
    task-object   pfd
    phase         read-pfd
    stage         pfd-trim-evaluate
    trim-position =trim
    <=trim-position -5
   =imaginal>
    isa           aviate-situation
    >slip         1
==>
   =imaginal>
   =goal-2>
    stage         4
    trim-attempts nil
    trim-position nil
)

(p t-e-pfd-trim-right-limit-continue-pfd
   =goal-2>
    isa           task
    task-object   pfd
    phase         read-pfd
    stage         pfd-trim-evaluate
    trim-position =trim
    >=trim-position 5
   =imaginal>
    isa           aviate-situation
    <slip         -1
==>
   =imaginal>
   =goal-2>
    stage         4
    trim-attempts nil
    trim-position nil
)

; Live slip or trim feedback can remain stale; cap pulses so PFD reading resumes.
(p t-e-pfd-trim-attempt-limit-continue-pfd
   =goal-2>
    isa           task
    task-object   pfd
    phase         read-pfd
    stage         pfd-trim-evaluate
    trim-attempts =attempts
    >=trim-attempts 50
==>
   =goal-2>
    stage         4
    trim-attempts nil
    trim-position nil
)

(p t-e-pfd-trim-await-action-reattend-slip
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       pfd-trim-await-action
   ?manual>
    state       free
   ?visual>
    state       free
==>
   +visual-location>
    isa         visual-location
    screen-x    1260
    screen-y    690
   =goal-2>
    stage       pfd-trim-encode-slip
)

(p t-e-pfd-trim-encode-slip
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       pfd-trim-encode-slip
   =visual-location>
   ?visual>
    state       free
==>
   +visual>
    isa         move-attention
    screen-pos  =visual-location
   =goal-2>
    stage       pfd-trim-update-slip
)

(p t-e-pfd-trim-update-slip
   =goal-2>
    isa         task
    task-object pfd
    phase       read-pfd
    stage       pfd-trim-update-slip
   =visual>
   =imaginal>
    isa         aviate-situation
   ?imaginal>
    state       free
!bind! =value (read_input slip)
==>
   =imaginal>
    slip        =value
   =goal-2>
    stage       pfd-trim-read-position
)

(p visually-attend-pfd-airspeed
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       4
   ?visual>
    state		free
   ?imaginal>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1170			; representing airspeed label x-coordinate on PFD AoI in the scene
    screen-y	750         ; representing airspeed label y-coordinate on PFD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-pfd-airspeed-aoi-representation
   =goal-2>
    isa		    task
    phase		read-pfd
    stage       form-representation-aircraft-component
    =imaginal>
    isa         aviate-situation
    pitch       =value_pitch
    roll        =value_roll
    slip        =value_slip
    altitude    =value_altitude
    airspeed        nil
    vertical-speed  nil
   ?imaginal>
    state		free
!bind! =value (read_input airspeed)		; hard coded way to get the checklist item from PFD AoI
!bind! =value_vertical_speed (read_input vertical_speed)
==>
   +imaginal>
    isa		    aviate-situation
    pitch       =value_pitch ; is getting the value from imaginal buffer
    roll        =value_roll ; is getting the value from imaginal buffer
    slip        =value_slip ; is getting the value from imaginal buffer
    altitude    =value_altitude ; is getting the value from imaginal buffer
    airspeed    =value ; is getting the value from agent.pfd_airspeed
    vertical-speed =value_vertical_speed
    =goal-2>
    phase       situation-complete
    stage       1
)

(p finish-pfd-situation
   =goal>
    phase       waiting-for-situation
    stage       pfd
   =goal-2>
    phase       situation-complete
    task-object pfd
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   =imaginal>
    isa         aviate-situation
    pitch       =pitch
    roll        =roll
    slip        =slip
    altitude    =altitude
    airspeed    =airspeed
    vertical-speed =vertical_speed
   ?imaginal>
    state       free
==>
   =goal>
    phase       =return_phase
    stage       =return_stage
    situation-return-phase nil
    situation-return-stage nil
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; End of AoI PFD - construct Aviate Situation-Awareness ;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;; AoI ND - construct Navigate Situation-Awareness ;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Build navigation awareness for later tasks. These shared ND reads are
; separate from task execution and TARS coordination.
(p x-3-form-nd-aoi-representation
   =goal>
    isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "LATERAL_DEVIATION"
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
!bind! =value (read_input lateral_deviation)		; hard coded way to get the checklist item from ND AoI
==>
    +imaginal>
    isa		    navigate-situation
    lateral-deviation       =value ; is getting the value from agent.nd_lateral_deviation
   =goal>
    phase       waiting-for-situation
    stage       nd
   +goal-2>
    isa         task
    task-object nd
    phase       read-nd
    stage       1
    situation-return-phase attend-aoi
    situation-return-stage 1
)

(p request-nd-situation
   =goal>
    isa         task
    phase       request-nd-situation
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   ?imaginal>
    state       free
==>
   =goal>
    phase       waiting-for-situation
    stage       nd
   +goal-2>
    isa         task
    task-object nd
    phase       read-nd
    stage       initialize
    situation-return-phase =return_phase
    situation-return-stage =return_stage
)

; Repeat when the manual module becomes free until the ND read finishes.
(p hand-flying-load-during-nd-situation
   =goal>
    isa         task
    flying      t
   =goal-2>
    isa         task
    phase       read-nd
   ?manual>
    state       free
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-set-string
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.000
    finish-duration      0.050
    para-1               dummy_manual_action
    para-2               hand-flying-nd
    para-3
    para-4
)

(p initialize-nd-situation
   =goal-2>
    phase       read-nd
    stage       initialize
   ?imaginal>
    state       free
!bind! =value_lateral_deviation (read_input lateral_deviation)
==>
   +imaginal>
    isa         navigate-situation
    lateral-deviation =value_lateral_deviation
   =goal-2>
    stage       1
)

(p resume-read-nd-task
    =goal-2>
    phase       read-nd
    stage       1
    ?imaginal>
    buffer      empty
    state       free
!bind! =value_lateral_deviation (read_input lateral_deviation)		; hard coded way to get the checklist item from ND AoI
==>
    +imaginal>
    isa         navigate-situation
    lateral-deviation       =value_lateral_deviation ; is getting the value from imaginal buffer
)

; Historical visual-attention path; disabled in favor of the direct ND read.
;(p visually-attend-nd-heading-deviation
;   =goal-2>
;    isa		    task
;    phase		read-nd
;    stage       1
;   ?visual>
;    state		free
;   ?imaginal>
;    - buffer    empty
;    state		free
;==>
;    +visual-location>
;    isa		visual-location
;    screen-x	1880			; representing heading deviation label x-coordinate on ND AoI in the scene
;    screen-y	850         ; representing heading deviation label y-coordinate on ND AoI in the scene
;   =goal-2>
;    stage       visual-encode-aircraft-component
;)

(p form-nd-heading-deviation-aoi-representation
   =goal-2>
    isa		    task
    phase		read-nd
    stage       1
    =imaginal>
    isa         navigate-situation
    lateral-deviation       =value_lateral_deviation
    heading-deviation       nil
   ?imaginal>
    state		free
!bind! =value (read_input heading_deviation)		; hard coded way to get the checklist item from ND AoI
==>
   +imaginal>
    isa		    navigate-situation
    lateral-deviation       =value_lateral_deviation ; is getting the value from imaginal buffer
    heading-deviation       =value ; is getting the value from agent.nd_heading_deviation
    =goal-2>
    phase       situation-complete
    stage       1
)

(p finish-nd-situation
   =goal>
    phase       waiting-for-situation
    stage       nd
   =goal-2>
    phase       situation-complete
    task-object nd
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   =imaginal>
    isa         navigate-situation
    heading-deviation =heading_deviation
   ?imaginal>
    state       free
==>
   =goal>
    phase       =return_phase
    stage       =return_stage
    situation-return-phase nil
    situation-return-stage nil
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; end of AoI ND - construct Navigate Situation-Awareness ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; AoI E/WD - construct eicas situation ;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; This shared EICAS read classifies engine status into a reusable situation
; representation. goal-2 holds one worker while goal keeps the caller's task.
(p x-3-form-eicas-aoi-representation
   =goal>
    isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "CAS"
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
==>
    +imaginal>
     isa		    eicas-situation
     cas            clear ; is getting the value from agent.eicas_cas
     cas-status     no-alert
    =goal>
     phase       waiting-for-eicas
     stage       idle
    +goal-2>
     isa         task
     task-object eicas
     phase       read-eicas
     stage       1
)

(p resume-read-eicas-task
    =goal-2>
    phase       read-eicas
    stage       1
    ?imaginal>
    buffer      empty
    state       free
==>
    +imaginal>
    isa         eicas-situation
    cas         clear ; is getting the value from imaginal buffer
    cas-status  no-alert
)

(p visually-attend-eicas-n1-percent
   =goal-2>
    isa		    task
    phase		read-eicas
    stage       1
   ?visual>
    state		free
   ?imaginal>
    - buffer    empty
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1600			; representing n1 percent label x-coordinate on E/WD AoI in the scene
    screen-y	760         ; representing n1 percent label y-coordinate on E/WD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-eicas-e1-n1-percent-aoi-representation
   =goal-2>
    isa		    task
    phase		read-eicas
    stage       form-representation-aircraft-component
    =imaginal>
    isa         eicas-situation
    cas         =value_cas
    cas-status  =value_cas_status
    e1-n1      nil
    e2-n1      nil
   ?imaginal>
    state		free
!bind! =value (read_input e1_n1)		; hard coded way to get the checklist item from E/WD AoI
==>
   +imaginal>
    isa		    eicas-situation
    cas         =value_cas ; is getting the value from imaginal buffer
    cas-status  =value_cas_status
    e1-n1  =value ; is getting the value from agent.eicas_n1_percent
    =goal-2>
    stage		2
)

(p visually-attend-eicas-e2-n1-percent
   =goal-2>
    isa		    task
    phase		read-eicas
    stage       2
   ?visual>
    state		free
   ?imaginal>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1630			; representing n2 percent label x-coordinate on E/WD AoI in the scene
    screen-y	760         ; representing n2 percent label y-coordinate on E/WD AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-eicas-e2-n1-percent-aoi-representation
   =goal-2>
    isa		    task
    phase		read-eicas
    stage       form-representation-aircraft-component
    =imaginal>
    isa         eicas-situation
    cas         =value_cas
    cas-status  =value_cas_status
    e1-n1  =value_n1_percent
    e2-n1      nil
   ?imaginal>
    state		free
!bind! =value (read_input e2_n1)		; hard coded way to get the checklist item from E/WD AoI
==>
   +imaginal>
    isa		    eicas-situation
    cas         =value_cas ; is getting the value from imaginal buffer
    cas-status  =value_cas_status
    e1-n1  =value_n1_percent ; is getting the value from imaginal buffer
    e2-n1  =value ; is getting the value from agent.eicas_n2_percent
    =goal-2>
    phase       classify-eicas-failure
    stage       1
    eicas-e1-n1 =value_n1_percent
    eicas-e2-n1 =value
)

; Harvest the completed EICAS reading, then form and harvest the corresponding
; failure representation before returning the EICAS reading to its caller.
(p eicas-classify-left-engine-failure
   =goal-2>
    task-object eicas
    phase       classify-eicas-failure
   =imaginal>
    isa         eicas-situation
    <e1-n1      30
    >e2-n1      80
   ?imaginal>
    state       free
==>
   +imaginal>
    isa         failure-situation
    has-failure t
    engine-side left
   =goal-2>
    phase       harvest-eicas-failure
    eicas-failure-side left
)
(spp eicas-classify-left-engine-failure :u 1000)

(p eicas-classify-right-engine-failure
   =goal-2>
    task-object eicas
    phase       classify-eicas-failure
   =imaginal>
    isa         eicas-situation
    >e1-n1      80
    <e2-n1      30
   ?imaginal>
    state       free
==>
   +imaginal>
    isa         failure-situation
    has-failure t
    engine-side right
   =goal-2>
    phase       harvest-eicas-failure
    eicas-failure-side right
)
(spp eicas-classify-right-engine-failure :u 1000)

(p eicas-classify-no-engine-failure
   =goal-2>
    task-object eicas
    phase       classify-eicas-failure
   =imaginal>
    isa         eicas-situation
    >e1-n1      80
    >e2-n1      80
   ?imaginal>
    state       free
==>
   +imaginal>
    isa         failure-situation
    has-failure nil
    engine-side nil
   =goal-2>
    phase       harvest-eicas-failure
    eicas-failure-side nil
)
(spp eicas-classify-no-engine-failure :u 1000)

; Intermediate N1 readings do not establish a failed side.
(p eicas-classify-undetermined-engine-failure
   =goal-2>
    task-object eicas
    phase       classify-eicas-failure
   =imaginal>
    isa         eicas-situation
   ?imaginal>
    state       free
==>
   +imaginal>
    isa         failure-situation
    has-failure nil
    engine-side nil
   =goal-2>
    phase       harvest-eicas-failure
    eicas-failure-side nil
)
(spp eicas-classify-undetermined-engine-failure :u 0)

(p eicas-harvest-failure-and-restore-situation
   =goal-2>
    task-object eicas
    phase       harvest-eicas-failure
    eicas-e1-n1 =e1
    eicas-e2-n1 =e2
   =imaginal>
    isa         failure-situation
   ?imaginal>
    state       free
==>
   +imaginal>
    isa         eicas-situation
    cas         clear
    cas-status  no-alert
    e1-n1       =e1
    e2-n1       =e2
   =goal-2>
    phase       eicas-complete
    stage       1
)

(p finish-idle-eicas-check
   =goal>
    phase       waiting-for-eicas
    stage       idle
   =goal-2>
    phase       eicas-complete
   =imaginal>
    isa         eicas-situation
    cas         clear
    cas-status  no-alert
    e1-n1       =e1_n1
    e2-n1       =e2_n1
==>
   =goal>
    phase       attend-aoi
    stage       1
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; end of AoI E/WD - construct eicas situation ;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; AoI Central Console - construct throttle situation;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Shared throttle-situation worker: enter from SEEV AoI recognition or from
; an explicit task request, then return the reading to the caller.
(p x-3-form-central-console-aoi-representation
   =goal>
    isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "L_THROTTLE"
    =visual>					; assume the model has read the checklist item properly
    ?imaginal>
    state		free
!bind! =value (read_input l_throttle)		; hard coded way to get the checklist item from Central Console AoI
==>
   +imaginal>
   isa            throttle-situation
    left-throttle-position    =value ; is getting the value from agent.cc_left_throttle
    =goal>
    phase       waiting-for-situation
    stage       central-console
    +goal-2>
    isa         task
    task-object central-console
    phase       read-central-console
    stage       1
    situation-return-phase attend-aoi
    situation-return-stage 1
)

(p request-central-console-situation
   =goal>
    isa         task
    phase       request-central-console-situation
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   ?imaginal>
    state       free
==>
   =goal>
    phase       waiting-for-situation
    stage       central-console
   +goal-2>
    isa         task
    task-object central-console
    phase       read-central-console
    stage       initialize
    situation-return-phase =return_phase
    situation-return-stage =return_stage
)

(p initialize-central-console-situation
   =goal-2>
    phase       read-central-console
    stage       initialize
   ?imaginal>
    state       free
!bind! =value_left_throttle (read_input l_throttle)
==>
   +imaginal>
    isa         throttle-situation
    left-throttle-position =value_left_throttle
   =goal-2>
    stage       1
)

(p resume-read-central-console-task
    =goal-2>
    phase       read-central-console
    stage       1
    ?imaginal>
    buffer      empty
    state       free
!bind! =value_left_throttle (read_input l_throttle)		; hard coded way to get the checklist item from Central Console AoI
==>
    +imaginal>
    isa         throttle-situation
    left-throttle-position    =value_left_throttle ; is getting the value from imaginal buffer
)

(p visually-attend-central-console-right-throttle
   =goal-2>
    isa		    task
    phase		read-central-console
    stage       1
   ?visual>
    state		free
   ?imaginal>
    - buffer    empty
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	2170			; representing right throttle label x-coordinate on Central Console AoI in the scene
    screen-y	1340         ; representing right throttle label y-coordinate on Central Console AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-central-console-right-throttle-aoi-representation
   =goal-2>
    isa		    task
    phase		read-central-console
    stage       form-representation-aircraft-component
    =imaginal>
    isa         throttle-situation
    left-throttle-position    =value_left_throttle
    right-throttle-position   nil
   ?imaginal>
    state		free
!bind! =value (read_input r_throttle)		; hard coded way to get the checklist item from Central Console AoI
==>
   +imaginal>
    isa		    throttle-situation
    left-throttle-position    =value_left_throttle ; is getting the value from imaginal buffer
    right-throttle-position   =value ; is getting the value from agent.cc_right_throttle
    =goal-2>
    phase       situation-complete
    stage       1
)

(p finish-central-console-situation
   =goal>
    phase       waiting-for-situation
    stage       central-console
   =goal-2>
    phase       situation-complete
    task-object central-console
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   =imaginal>
    isa         throttle-situation
    left-throttle-position =value_left_throttle
    right-throttle-position =right_throttle
   ?imaginal>
    state       free
==>
   =goal>
    phase       =return_phase
    stage       =return_stage
    situation-return-phase nil
    situation-return-stage nil
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Recall a completed situation harvested by an intervening imaginal request.
; Recovery keeps the worker's original task-request or SEEV-scan origin; it
; does not start a new task. Exact display values exclude older scans.

(p recall-pfd-situation-after-imaginal-loss
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     pfd
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           free
   !bind! =v0 (read_input pitch)
   !bind! =v1 (read_input roll)
   !bind! =v2 (read_input slip)
   !bind! =v3 (read_input altitude)
   !bind! =v4 (read_input airspeed)
   !bind! =v5 (read_input vertical_speed)
==>
   +retrieval>
    isa             aviate-situation
    pitch                       =v0
    roll                        =v1
    slip                        =v2
    altitude                    =v3
    airspeed                    =v4
    vertical-speed              =v5
   =goal-2>
    phase           recalling-situation
)
(spp recall-pfd-situation-after-imaginal-loss :u 3000)

(p restore-recalled-pfd-situation
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     pfd
    phase           recalling-situation
   =retrieval>
    isa             aviate-situation
    pitch                       =v0
    roll                        =v1
    slip                        =v2
    altitude                    =v3
    airspeed                    =v4
    vertical-speed              =v5
   ?imaginal>
    buffer          empty
    state           free
==>
   +imaginal>
    isa             aviate-situation
    pitch                       =v0
    roll                        =v1
    slip                        =v2
    altitude                    =v3
    airspeed                    =v4
    vertical-speed              =v5
   =goal>
    stage           pfd
   =goal-2>
    phase           situation-complete
    stage           1
)
(spp restore-recalled-pfd-situation :u 3000)

(p rescan-pfd-after-recall-failure
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     pfd
    phase           recalling-situation
   ?retrieval>
    state           error
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           pfd
   =goal-2>
    phase           read-pfd
    stage           initialize
)
(spp rescan-pfd-after-recall-failure :u 3000)

(p recall-nd-situation-after-imaginal-loss
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     nd
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           free
   !bind! =v0 (read_input lateral_deviation)
   !bind! =v1 (read_input heading_deviation)
==>
   +retrieval>
    isa             navigate-situation
    lateral-deviation           =v0
    heading-deviation           =v1
   =goal-2>
    phase           recalling-situation
)
(spp recall-nd-situation-after-imaginal-loss :u 3000)

(p restore-recalled-nd-situation
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     nd
    phase           recalling-situation
   =retrieval>
    isa             navigate-situation
    lateral-deviation           =v0
    heading-deviation           =v1
   ?imaginal>
    buffer          empty
    state           free
==>
   +imaginal>
    isa             navigate-situation
    lateral-deviation           =v0
    heading-deviation           =v1
   =goal>
    stage           nd
   =goal-2>
    phase           situation-complete
    stage           1
)
(spp restore-recalled-nd-situation :u 3000)

(p rescan-nd-after-recall-failure
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     nd
    phase           recalling-situation
   ?retrieval>
    state           error
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           nd
   =goal-2>
    phase           read-nd
    stage           initialize
)
(spp rescan-nd-after-recall-failure :u 3000)

(p recall-eicas-situation-after-imaginal-loss
   =goal>
    isa             task
    phase           waiting-for-eicas
    stage           1
   =goal-2>
    isa             task
    task-object     eicas
    phase           eicas-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           free
   !bind! =v0 (read_input e1_n1)
   !bind! =v1 (read_input e2_n1)
==>
   +retrieval>
    isa             eicas-situation
    cas                         clear
    cas-status                  no-alert
    e1-n1                       =v0
    e2-n1                       =v1
   =goal-2>
    phase           recalling-situation
)
(spp recall-eicas-situation-after-imaginal-loss :u 3000)

(p restore-recalled-eicas-situation
   =goal>
    isa             task
    phase           waiting-for-eicas
    stage           1
   =goal-2>
    isa             task
    task-object     eicas
    phase           recalling-situation
   =retrieval>
    isa             eicas-situation
    cas                         clear
    cas-status                  no-alert
    e1-n1                       =v0
    e2-n1                       =v1
   ?imaginal>
    buffer          empty
    state           free
==>
   +imaginal>
    isa             eicas-situation
    cas                         clear
    cas-status                  no-alert
    e1-n1                       =v0
    e2-n1                       =v1
   =goal>
    stage           idle
   =goal-2>
    phase           eicas-complete
    stage           1
)
(spp restore-recalled-eicas-situation :u 3000)

(p rescan-eicas-after-recall-failure
   =goal>
    isa             task
    phase           waiting-for-eicas
    stage           1
   =goal-2>
    isa             task
    task-object     eicas
    phase           recalling-situation
   ?retrieval>
    state           error
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           idle
   =goal-2>
    phase           read-eicas
    stage           1
)
(spp rescan-eicas-after-recall-failure :u 3000)

(p recall-central-console-situation-after-imaginal-loss
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     central-console
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           free
   !bind! =v0 (read_input l_throttle)
   !bind! =v1 (read_input r_throttle)
==>
   +retrieval>
    isa             throttle-situation
    left-throttle-position      =v0
    right-throttle-position     =v1
   =goal-2>
    phase           recalling-situation
)
(spp recall-central-console-situation-after-imaginal-loss :u 3000)

(p restore-recalled-central-console-situation
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     central-console
    phase           recalling-situation
   =retrieval>
    isa             throttle-situation
    left-throttle-position      =v0
    right-throttle-position     =v1
   ?imaginal>
    buffer          empty
    state           free
==>
   +imaginal>
    isa             throttle-situation
    left-throttle-position      =v0
    right-throttle-position     =v1
   =goal>
    stage           central-console
   =goal-2>
    phase           situation-complete
    stage           1
)
(spp restore-recalled-central-console-situation :u 3000)

(p rescan-central-console-after-recall-failure
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     central-console
    phase           recalling-situation
   ?retrieval>
    state           error
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           central-console
   =goal-2>
    phase           read-central-console
    stage           initialize
)
(spp rescan-central-console-after-recall-failure :u 3000)

(p recall-outside-window-situation-after-imaginal-loss
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     outside-window
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           free
   !bind! =v0 (read_input runway_centerline_deviation)
   !bind! =v1 (read_input heading_deviation)
   !bind! =v2 (read_input birds)
==>
   +retrieval>
    isa             outside-world-situation
    runway-centerline-deviation =v0
    heading-deviation           =v1
    birds                       =v2
   =goal-2>
    phase           recalling-situation
)
(spp recall-outside-window-situation-after-imaginal-loss :u 3000)

(p restore-recalled-outside-window-situation
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     outside-window
    phase           recalling-situation
   =retrieval>
    isa             outside-world-situation
    runway-centerline-deviation =v0
    heading-deviation           =v1
    birds                       =v2
   ?imaginal>
    buffer          empty
    state           free
==>
   +imaginal>
    isa             outside-world-situation
    runway-centerline-deviation =v0
    heading-deviation           =v1
    birds                       =v2
   =goal>
    stage           outside-window
   =goal-2>
    phase           situation-complete
    stage           1
)
(spp restore-recalled-outside-window-situation :u 3000)

(p rescan-outside-window-after-recall-failure
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     outside-window
    phase           recalling-situation
   ?retrieval>
    state           error
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           outside-window
   =goal-2>
    phase           read-outside-window
    stage           initialize
)
(spp rescan-outside-window-after-recall-failure :u 3000)


; A prior unrelated retrieval error cannot supply a situation chunk.

(p rescan-pfd-when-retrieval-unavailable
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     pfd
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           error
==>
   =goal>
    stage           pfd
   =goal-2>
    phase           read-pfd
    stage           initialize
)
(spp rescan-pfd-when-retrieval-unavailable :u 3000)

(p rescan-nd-when-retrieval-unavailable
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     nd
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           error
==>
   =goal>
    stage           nd
   =goal-2>
    phase           read-nd
    stage           initialize
)
(spp rescan-nd-when-retrieval-unavailable :u 3000)

(p rescan-eicas-when-retrieval-unavailable
   =goal>
    isa             task
    phase           waiting-for-eicas
    stage           1
   =goal-2>
    isa             task
    task-object     eicas
    phase           eicas-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           error
==>
   =goal>
    stage           idle
   =goal-2>
    phase           read-eicas
    stage           1
)
(spp rescan-eicas-when-retrieval-unavailable :u 3000)

(p rescan-central-console-when-retrieval-unavailable
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     central-console
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           error
==>
   =goal>
    stage           central-console
   =goal-2>
    phase           read-central-console
    stage           initialize
)
(spp rescan-central-console-when-retrieval-unavailable :u 3000)

(p rescan-outside-window-when-retrieval-unavailable
   =goal>
    isa             task
    phase           waiting-for-situation
    stage           1
   =goal-2>
    isa             task
    task-object     outside-window
    phase           situation-complete
   ?imaginal>
    buffer          empty
    state           free
   ?retrieval>
    state           error
==>
   =goal>
    stage           outside-window
   =goal-2>
    phase           read-outside-window
    stage           initialize
)
(spp rescan-outside-window-when-retrieval-unavailable :u 3000)

; end of AoI Central Console - construct throttle situation;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;; AoI Outside the Window - construct Outside S-A ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Shared outside-world situation: SEEV recognition and explicit task requests
; both read runway deviation, heading deviation, and bird activity here.
(p x-3-form-outside-window-aoi-representation
   =goal>
    isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "RUNWAY_CENTERLINE_DEVIATION"
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
!bind! =value (read_input runway_centerline_deviation)		; hard coded way to get the checklist item from Outside the Window AoI
!bind! =value_heading (read_input heading_deviation)
==>
   +imaginal>
    isa		    outside-world-situation
    runway-centerline-deviation       =value ; is getting the value from agent.outside_runway_centerline_deviation
    heading-deviation                =value_heading
   =goal>
    phase       waiting-for-situation
    stage       outside-window
   +goal-2>
    isa         task
    task-object outside-window
    phase       read-outside-window
    stage       1
    situation-return-phase attend-aoi
    situation-return-stage 1
)

(p request-outside-window-situation
   =goal>
    isa         task
    phase       request-outside-window-situation
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   ?imaginal>
    state       free
==>
   =goal>
    phase       waiting-for-situation
    stage       outside-window
   +goal-2>
    isa         task
    task-object outside-window
    phase       read-outside-window
    stage       initialize
    situation-return-phase =return_phase
    situation-return-stage =return_stage
)

(p initialize-outside-window-situation
   =goal-2>
    phase       read-outside-window
    stage       initialize
   ?imaginal>
    state       free
!bind! =value_runway_centerline_deviation (read_input runway_centerline_deviation)
!bind! =value_heading_deviation (read_input heading_deviation)
==>
   +imaginal>
    isa                         outside-world-situation
    runway-centerline-deviation =value_runway_centerline_deviation
    heading-deviation           =value_heading_deviation
   =goal-2>
    stage                       1
)

(p resume-read-outside-window-task
    =goal-2>
    phase       read-outside-window
    stage       1
    ?imaginal>
    buffer      empty
    state       free
!bind! =value_runway_centerline_deviation (read_input runway_centerline_deviation)		; hard coded way to get the checklist item from Outside the Window AoI
!bind! =value_heading_deviation (read_input heading_deviation)
==>
    +imaginal>
    isa         outside-world-situation
    heading-deviation           =value_heading_deviation
    runway-centerline-deviation       =value_runway_centerline_deviation ; is getting the value from imaginal buffer
)

(p visually-attend-outside-window-birds
   =goal-2>
    isa		    task
    phase		read-outside-window
    stage       1
   ?visual>
    state		free
   ?imaginal>
    - buffer    empty
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	1120			; representing birds label x-coordinate on Outside the Window AoI in the scene
    screen-y	370         ; representing birds label y-coordinate on Outside the Window AoI in the scene
   =goal-2>
    stage       visual-encode-aircraft-component
)

(p form-outside-window-birds-aoi-representation
   =goal-2>
    isa		    task
    phase		read-outside-window
    stage       form-representation-aircraft-component
    =imaginal>
    isa         outside-world-situation
    runway-centerline-deviation       =value_runway_centerline_deviation
    heading-deviation                 =value_heading_deviation
    birds            nil
   ?imaginal>
    state		free
!bind! =value (read_input birds)		; hard coded way to get the checklist item from Outside the Window AoI
==>
   +imaginal>
    isa		    outside-world-situation
    runway-centerline-deviation       =value_runway_centerline_deviation ; is getting the value from imaginal buffer
    heading-deviation                 =value_heading_deviation
    birds       =value ; is getting the value from agent.outside_birds
    =goal-2>
    phase       situation-complete
    stage       1
)

(p finish-outside-window-situation
   =goal>
    phase       waiting-for-situation
    stage       outside-window
   =goal-2>
    phase       situation-complete
    task-object outside-window
    situation-return-phase =return_phase
    situation-return-stage =return_stage
   =imaginal>
    isa         outside-world-situation
    birds       =birds
    runway-centerline-deviation =value_rcd
    heading-deviation           =value_hd
   ?imaginal>
    state       free
==>
!output! (runway-centerline-deviation =value_rcd)
!output! (heading-deviation =value_hd)
   =goal>
    phase       =return_phase
    stage       =return_stage
    situation-return-phase nil
    situation-return-stage nil
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; end of AoI Outside the Window - construct Outside S-A ;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; AoI TARS INTERFACE - GET CURRENT TASK TO PERFORM;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Read the displayed task as a flight-manual item. Task acquisition here is
; separate from later TARS attention and allocation decisions.
;; visually attend to current task on TARS interface
;; form task item representation in imaginal buffer
(p 3-form-task-object-item-representation
   =goal>
	isa		    task
    phase       attending-aoi
    stage       1
   =imaginal>
    isa         aoi
    name        "CURRENT_TASK_OBJECT"
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
	state		free

!bind! =value (read_input current_task_object)		; hard coded way to get the checklist item from TARS interface

==>
   +imaginal>
	isa		    task
	task-object	=value ; is getting the value from agent.current_task_object
   =goal>
    phase       reading-tars-interface
	stage		2-1
)

(p resume-task-has-read-task-object-from-tars
   =goal>
    isa		        task
    task-object     =value_obj
    phase		    reading-tars-interface
    stage           1
   ?imaginal>
    state		    free

!bind! =value (read_input current_task_object)		; hard coded way to get the checklist item from TARS interface

==>
    +imaginal>
    isa		        task
    task-object	    =value
    =goal>
    stage           2-1
)

(p 2-1-visually-attend-current-task-value
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       2-1
   ?visual>
    state		free
   ?imaginal>
    state		free
   ?manual>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	350			; representing current task value label x-coordinate on TARS interface in the scene
    screen-y	1010        ; representing current task value label y-coordinate on TARS interface in the scene
   =goal>
    stage		2-2
)
;; visually encode current task value on TARS interface
(p 2-2-visually-encode-task-value-item
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       2-2
   =visual-location>
   ?visual>
    state		free
==>
   +visual>
    isa		move-attention
    screen-pos	=visual-location
   =goal>
    stage		2-3
)
;; form task value item representation in imaginal buffer
(p 2-3-form-task-value-item-representation
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       2-3
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
   =imaginal>
    task-object	=value_obj
!bind! =value (read_input current_task_value)		; hard coded way to get the checklist item from TARS interface
==>
   +imaginal>
    isa		    task
    task-object	=value_obj ; is getting the value from imaginal buffer
    task-value	=value ; is getting the value from agent.current_task_value
   =goal>
    stage		4
)

;; IF THE READ TASK HASN'T CHANGED YET AND IT HAS BEEN CHECKED READ AGAIN
(p x-4-same-task-stage-checked
   =goal>
    isa		        task
    phase		    reading-tars-interface
    status          checked
    stage           4
    task-object     =value_obj
    task-value      =value_val
    ?imaginal>
    state           free
   =imaginal>
    isa             task
    task-object     =value_obj
    task-value      =value_val
==>
    =goal>
    phase           attend-aoi
     stage          1
)
(spp x-4-same-task-stage-checked :u 1000)
;; IF WE'RE STILL IN (IDLE - WAIT) GO BACK TO IDLE
(p x-4-wait-task-go-back-to-attend-aoi
   =goal>
	isa		    task
	phase		reading-tars-interface
    stage       4
    ?imaginal>
    state       free
   =imaginal>
	task-value	waiting
==>
   =goal>
    phase       attend-aoi
	stage		1
)

(p x-4-not-wait-task
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       4
    ?imaginal>
    state       free
   =imaginal>
    - task-value	waiting
==>
    =imaginal>
    =goal>
    stage		5
)

(p x-5-na-value-task-go-back-to-wait-for-start-command
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       5
    ?imaginal>
    state       free
   =imaginal>
    task-value	n-a
==>
    =goal>
    phase       attend-aoi
    stage		1
)

(p x-5-na-object-task-go-back-to-wait-for-start-command
   =goal>
    isa		    task
    phase		reading-tars-interface
    stage       5
    ?imaginal>
    state       free
   =imaginal>
    task-object	n-a
==>
    =goal>
    phase       attend-aoi
    stage		1
)

(p x-5-not-n-a-task-continue
    =goal>
     isa		    task
     phase		    reading-tars-interface
     stage          5
     ?imaginal>
     state          free
    =imaginal>
     - task-object	n-a
     - task-value	n-a
     task-object =value_obj
     task-value =value_val
==>
    !output! (=value_obj)
    !output! (=value_val)
    =goal>
     stage		6
     tars-attention nil
    =imaginal>
)
;; IF TASK NOT CHANGED AND ALLOCATED TO TARS READ AGAIN
(p t-i-x-6-human-not-performer-of-task
   =goal>
    isa		        task
    phase           reading-tars-interface
    stage		    6-1
    status          wait-teammate
    task-object     =value_obj
    task-value      =value_val
   =imaginal>
    isa             task
    task-object     =value_obj
    task-value      =value_val
==>
    =goal>
    phase           attend-aoi
    stage           1
    tars-attention  nil
)

; Re-reading the same unfinished anti-ice task after an interruption must
; resume the switch checks instead of leaving the goal at interface stage 6.
(p resume-unfinished-engine-anti-ice-from-interface
   =goal>
    isa             task
    phase           reading-tars-interface
    stage           6-1
    task-object     engine-anti-ice-switches
    task-value      as-required
    -status         checked
    -status         wait-teammate
   =imaginal>
    isa             task
    task-object     engine-anti-ice-switches
    task-value      as-required
==>
   =imaginal>
   =goal>
    phase           perform-task
    stage           1
)
(spp resume-unfinished-engine-anti-ice-from-interface :u 2000)

; The same unfinished task may be read again after a sound interruption.
; Re-read its allocation and TARS input, including for windshield anti-ice.
(p resume-unfinished-task-from-interface
   =goal>
    isa             task
    phase           reading-tars-interface
    stage           6-1
    task-object     =value_obj
    task-value      =value_val
    -status         checked
    -status         wait-teammate
   =imaginal>
    isa             task
    task-object     =value_obj
    task-value      =value_val
    -task-value     waiting
==>
   =imaginal>
   =goal>
    phase           check-allocation
    stage           1
    human-role      nil
    autonomy-role   nil
    crosscheck      nil
    tars-input      nil
    status          nil
)
(spp resume-unfinished-task-from-interface :u 1000)

; Choose TARS attention at stage 6 before dispatching the task at stage 6-1.
(p t-i-x-6-choose-to-attend-tars
   =goal>
    isa             task
    phase           reading-tars-interface
    stage           6
    tars-attention  nil
==>
   =goal>
    tars-attention  attend
    stage           6-1
)
(spp t-i-x-6-choose-to-attend-tars :u 2)

(p t-i-x-6-choose-to-defer-tars
   =goal>
    isa             task
    phase           reading-tars-interface
    stage           6
    tars-attention  nil
    tars-proposal-pending nil
==>
   =goal>
    tars-attention  defer
    stage           6-1
)
(spp t-i-x-6-choose-to-defer-tars :u 1)

;; ELSE IF NOT TASK WAITING AND THE TASK REPRESENTATION FORMED IS DIFFERENT FROM GOAL
;; THEN PROCEED TO NEXT STEPS TO READ TASK ALLOCATION INFORMATION
; These task-acquisition rules were the original human-active-time entry
; markers. Direct speech entries now require additional trace entry events.
; visually attend to current task human role on TARS interface
(p x-6-not-waiting-new-task-value
    =imaginal>
    task-value      =value_val
    - task-value    waiting
   =goal>
	isa		        task
    phase           reading-tars-interface
	stage		    6-1
    - task-value   =value_val
==>
   =imaginal>
   =goal>
    task-value      =value_val ; set the task-value from imaginal to goal buffer
    human-role      nil
    autonomy-role   nil
	phase		    check-allocation
    stage           1
    status          nil
)

(p x-6-not-waiting-new-task-object ; alternative version to capture both task-object and task-value changes
    =imaginal>
    - task-value    waiting
    task-object	    =value_obj
   =goal>
    isa		        task
    phase           reading-tars-interface
    stage		    6-1
    - task-object   =value_obj
==>
    =imaginal>
    =goal>
    task-object     =value_obj ; set the task-object from imaginal to goal buffer
    human-role      nil
    autonomy-role   nil
    phase		    check-allocation
    stage           1
    status          nil
)

(p x-6-not-waiting-new-task-both ; alternative version to capture both task-object and task-value changes
    =imaginal>
    task-object	    =value_obj
    task-value      =value_val
   =goal>
    isa		        task
    phase           reading-tars-interface
    stage		    6-1
    - task-object   =value_obj
    - task-value    =value_val
==>
    =imaginal>
    =goal>
    task-object     =value_obj ; set the task-object from imaginal to goal buffer
    task-value      =value_val ; set the task-value from imaginal to goal buffer
    human-role      nil
    autonomy-role   nil
    phase		    check-allocation
    stage           1
    status          nil
)
(spp x-6-not-waiting-new-task-both :u 100) ; need to be higher to capture both in priority
;(spp x-6-not-waiting-new-task-both :fixed-utility t)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; END BLOCK READING TARS INTERFACE for new task;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; BLOCK CHECK ALLOCATION ON TARS INTERFACE FOR TASK;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect human and autonomy roles after acquiring the task. These readings
; determine team allocation and crosscheck behavior.
(p t-i-x-1-visually-attend-current-task-human-role
   =goal>
	isa		    task
	phase		check-allocation
    stage       1
   ?visual>
	state		free
   ?imaginal>
	state		free
   ?manual>					; make sure only start a step when no other action is taking place within these modules
	state		free
==>
   =imaginal>
   +visual-location>
	isa		visual-location
	screen-x	770			; representing current task human-role label x-coordinate on TARS interface
	screen-y	990         ; representing current task human-role label y-coordinate on TARS interface
   =goal>
	stage        2
)
; visually encode current task human role on TARS interface
(p t-i-x-2-visually-encode-allocation-item
   =goal>
	isa		    task
    phase        check-allocation
	stage        2
   =visual-location>
   ?visual>
	state		free
==>
   +visual>
	isa		move-attention
	screen-pos	=visual-location
   =goal>
	stage        3
)
; form task item allocation human role representation in imaginal buffer
(p t-i-x-3-form-task-item-allocation-human-role-representation
   =goal>
	isa		    task
    phase       check-allocation
	stage       3

!bind! =value (read_input current_task_human_role)	; hard coded way to get the value from TARS interface

==>
   ;=imaginal>
   =goal>
	stage       4
    human-role	=value
)
; visually attend to current task autonomy role on TARS interface
(p t-i-x-4-visually-attend-current-task-autonomy_role
   =goal>
	isa		    task
    phase		check-allocation
	stage       4
   ?visual>
	state		free
   ?imaginal>
	state		free
   ?manual>					; make sure only start a step when no other action is taking place within these modules
	state		free
==>
    =imaginal>
   +visual-location>
	isa		    visual-location
	screen-x	320			; representing current task location on TARS interface
	screen-y	990
   =goal>
	stage       5
)
; visually encode current task autonomy role on TARS interface
(p t-i-x-5-visually-encode-allocation-item
   =goal>
	isa		    task
    phase        check-allocation
	stage        5
   =visual-location>
   ?visual>
	state		free
==>
   +visual>
	isa		move-attention
	screen-pos	=visual-location
   =goal>
	stage        6
    =imaginal>
)
; form task item allocation autonomy role representation in imaginal buffer
(p t-i-x-6-form-task-item-allocation-autonomy-role-representation
   =goal>
	isa		    task
    phase       check-allocation
	stage       6
   =visual>

!bind! =value (read_input current_task_autonomy_role)	; hard coded way to get the value from TARS interface

==>
   =goal>
    autonomy-role	=value
	stage		    7
    crosscheck-next-phase request-tars-input
    situation-return-phase perform-task
    situation-return-stage 1
)

; Interface allocation and speech use the same noisy utility comparison.
(p t-i-choose-crosscheck-after-allocation
    =goal>
    isa                         task
    phase                       check-allocation
    stage                       7
    -task-object                alarm
    -autonomy-role              n-a
==>
    =goal>
    phase                       decide-crosscheck
    crosscheck-next-phase       request-tars-input
)

(p t-i-x-7-decide-crosscheck
    =goal>
    isa                         task
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       =next_phase
==>
    =goal>
    crosscheck-choice           yes
    phase                       =next_phase
    stage                       1
    crosscheck-next-phase       nil
)
(spp t-i-x-7-decide-crosscheck :u 10)

(p t-i-x-7-no-crosscheck
    =goal>
    isa                         task
    phase                       decide-crosscheck
    stage                       7
    crosscheck-next-phase       =next_phase
==>
    =goal>
    crosscheck-choice           no
    phase                       =next_phase
    stage                       1
    crosscheck-next-phase       nil
)
(spp t-i-x-7-no-crosscheck :u 10)

; Apply the choice to checklist tasks and spoken alarms. A spoken autopilot
; check leaves the interrupted task's existing crosscheck flag alone.
(p t-i-apply-task-crosscheck-choice
    =goal>
    isa                         task
    phase                       =phase
    -phase                      check-spoken-autopilot
    -panpan-vector-proposal     scoring
    stage                       1
    crosscheck-choice           =choice
==>
    =goal>
    crosscheck                  =choice
    crosscheck-choice           nil
)
(spp t-i-apply-task-crosscheck-choice :u 3000)

(p t-i-tars-n-a-allocation-go-to-perform-task
    =goal>
     isa		        task
     phase              check-allocation
     stage              7
    autonomy-role       n-a
==>
    =goal>
     crosscheck         yes
     crosscheck-next-phase nil
     situation-return-phase nil
     situation-return-stage nil
     phase              perform-task
    tars-input          nil
     stage              1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; END BLOCK CHECK ALLOCATION ON TARS INTERFACE FOR TASK;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;
;;;; GENERAL PRODUCTION FOR ENCODING AIRCRAFT COMPONENT VISUALLY  - SHARED BY ALL TASKS
; This is a shared perceptual step; the caller supplies its task context.
;;;;
(p x-a-visually-encode-aircraft-component	;phase a. all steps can share this production rule for phase a
   =goal>
	isa		    task
	stage		visual-encode-aircraft-component
   =visual-location>
   ?visual>
	state		free
==>
   +visual>
	isa		    move-attention
	screen-pos	=visual-location
   =goal>
	stage		form-representation-aircraft-component
)

; Shared by the PFD, ND, EICAS, throttle, and outside-window situation workers.
(p visually-encode-situation-component
   =goal-2>
    isa         task
    stage       visual-encode-aircraft-component
   =visual-location>
   ?visual>
    state       free
==>
   +visual>
    isa         move-attention
    screen-pos  =visual-location
   =goal-2>
    stage       form-representation-aircraft-component
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; BLOCK READ TARS INPUT IN INTERACTION PANEL ;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Read TARS advice for crosschecks after task acquisition and allocation.
; Allocation skips this worker for n-a; an explicit request always reads input.
; Use tars-reader as the task-object: tars-input is also a task slot name.
(p t-i-request-tars-input
    =goal>
     isa                    task
     phase                  request-tars-input
     crosscheck-choice      nil
     situation-return-phase =return_phase
     situation-return-stage =return_stage
==>
    =goal>
     phase                  waiting-for-tars-input
     stage                  input
    +goal-2>
     isa                    task
     task-object            tars-reader
     phase                  read-tars-input
     stage                  1
     situation-return-phase =return_phase
     situation-return-stage =return_stage
)

(p t-i-x-1-visually-attend-tars-input
    =goal-2>
     isa                    task
     task-object            tars-reader
     phase                  read-tars-input
     stage                  1
    ?visual>
     state                  free
==>
    +visual-location>
     isa                    visual-location
     screen-x               440 ; TARS input box on the interface
     screen-y               1250
    =goal-2>
     stage                  2
)

(p t-i-x-2-visually-encode-tars-input
    =goal-2>
     isa		    task
     task-object    tars-reader
     phase          read-tars-input
     stage          2
    =visual-location>
    ?visual>
    state		free
==>
    +visual>
     isa		move-attention
     screen-pos	=visual-location
    =goal-2>
     stage        3
)

(p t-i-x-3-form-tars-input-representation
    =goal-2>
     isa                task
     task-object        tars-reader
     phase              read-tars-input
     stage              3
    =visual>
!bind! =value (read_input tars_input)	; hard coded way to get the TARS input from TARS interface
==>
    =goal-2>
     phase              tars-input-complete
     tars-input         =value
)

(p t-i-finish-tars-input
    =goal>
     isa                    task
     phase                  waiting-for-tars-input
     stage                  input
     task-object            =value_obj
     task-value             =value_val
     crosscheck             =value_crosscheck
    =goal-2>
     isa                    task
     task-object            tars-reader
     phase                  tars-input-complete
     tars-input             =value
     situation-return-phase =return_phase
     situation-return-stage =return_stage
==>
    =goal>
     phase                  =return_phase
     stage                  =return_stage
     tars-input             =value
     situation-return-phase nil
     situation-return-stage nil
    -goal-2>
    !output! (tars-input =value) ; debug
    !output! (task-object =value_obj) ; debug
    !output! (task-value =value_val) ; debug
    !output! (crosscheck =value_crosscheck) ; debug
)

; An ATC detection can finish after a TARS event has replaced the detected
; location. If the TARS sound was encoded as generic audio, discard that
; representation and return to the completed TARS input handoff.
(p t-i-resume-completed-tars-input-after-encoded-tars-sound
   =goal>
    isa             task
    phase           waiting-for-tars-input
    stage           sound-encoded
   =goal-2>
    isa             task
    task-object     tars-reader
    phase           tars-input-complete
   =imaginal>
    isa             sound
    location        tars
   ?imaginal>
    state           free
==>
   -imaginal>
   =goal>
    stage           input
)
(spp t-i-resume-completed-tars-input-after-encoded-tars-sound :u 2000)

; If the captured event really was ATC, generic sound processing leaves the
; caller at stage 1. The completed reader still needs stage input to hand off.
(p t-i-resume-completed-tars-input-after-atc-sound
   =goal>
    isa             task
    phase           waiting-for-tars-input
    stage           1
   =goal-2>
    isa             task
    task-object     tars-reader
    phase           tars-input-complete
   ?imaginal>
    buffer          empty
    state           free
==>
   =goal>
    stage           input
)
(spp t-i-resume-completed-tars-input-after-atc-sound :u 2000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; end of BLOCK READ TARS INPUT IN INTERACTION PANEL ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(p no-task-found-for-object-value-pair
    =goal>
     isa		        task
     phase              perform-task
     stage              1
    ?imaginal>
     state              free
    ?manual>
    state               free
==>
    =goal>
     phase              attend-aoi
     stage              1
    +imaginal>
        isa                aoi
        name               "CURRENT_TASK_OBJECT"
)
;;;;
;;;; AT this point, THE MODEL HAS READ THE TASK TO PERFORM AND THE ALLOCATION INFORMATION
;;;; THE FOLLOWING PRODUCTION RULES ARE UNIQUE FOR EACH TASK THEY, REPRESENT THE "SWITCH" TO
;;;; TASK-SPECIFIC BEHAVIOUR
;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; TAKEOFF-CLEARANCE CONFIRMATION TASK ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Recognize the ATC clearance, represent its words, and perform the pilot's
; readback. Separate productions below decide TARS allocation and handoff.
;;;;;;;;;;;;;;;COMPARE WORD TO SELF CALLSIGN TO DETERMINE IF THE CLEARANCE IS FOR US;;;;;;;;;;;;;;;;
; Callsign recognition starts from Idle/Waiting and acquires the task.
(p retrieve-self-callsign
    =goal>
    stage           sound-encoded
    human-role      nil
    autonomy-role   nil
    task-object     Idle
    task-value      Waiting
    =imaginal>
     isa            sound
     content        =content
     location       atc
==>
    =imaginal>
    +retrieval>
     isa         callsign
    =goal>
    stage       check-is-our-callsign
)
(spp retrieve-self-callsign :u 2) ;

; The takeoff clearance starts with our callsign. Begin representing it now,
; before the next ATC word arrives, and read the TARS allocation after silence.
(p is-our-callsign-start-takeoff-clearance
    =goal>
    isa             task
    task-object     Idle
    task-value      Waiting
    stage           check-is-our-callsign
    =imaginal>
    isa             sound
    content         =content
    =retrieval>
    isa             callsign
    content         =content
    ?imaginal>
    state           free
==>
    =goal>
    task-object     takeoff-clearance
    task-value      confirm
    human-role      nil
    autonomy-role   nil
    phase           listening-to-takeoff-clearance
    stage           waiting
    +imaginal>
    isa             clearance
    procedure       takeoff
    callsign        =content
    +temporal>
    isa             time
    ticks           0
)
(spp is-our-callsign-start-takeoff-clearance :u 3000)

(p is-our-callsign
    =goal>
    stage           check-is-our-callsign
    =imaginal>
    isa             sound
    content         =content
    =retrieval>
    isa             callsign
    content         =content
    ?imaginal>
    state           free
==>
    =goal>
    human-role      nil
    autonomy-role   nil
    phase           attending-aoi
    stage           1
    +imaginal>
    isa             aoi
    name            "CURRENT_TASK_OBJECT"
)
(spp is-our-callsign :u 2000)

(p is-not-our-callsign
    =goal>
    stage       check-is-our-callsign
    =imaginal>
    isa         sound
    content     =content
    =retrieval>
    isa         callsign
    - content     =content
==>
    =imaginal>
    =goal>
    isa         task
    phase       attend-aoi
    stage       1
)
(spp is-not-our-callsign :u 2)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;WAIT FOR NEXT WORD FROM ATC;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-monitor-for-first-takeoff-word
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           1
    -atc-attention  defer
==>
    =goal>
    phase           attend-aoi
    stage           1
    status          wait-teammate
    takeoff-audio-pending t
)
(spp t-e-monitor-for-first-takeoff-word :u 1000)

; Shared by takeoff clearance and emergency ATC replies.
(p t-e-start-timing
    =goal>
    isa         task
    stage       start-timing
    ;=imaginal>
    ;isa         clearance
    ;procedure   takeoff
==>
    ;=imaginal>
    +temporal>
    isa         time
    ticks       0
    =goal>
    stage       waiting
)

(p t-e-atc-not-speaking-end-of-message
    =goal>
    isa         task
    stage       waiting
    =imaginal>
    isa         clearance
   =temporal>
    isa         time
    ticks       36
==>
    =imaginal>
    +temporal>
    isa         clear
    =goal>
    stage       end-detected
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;RETRIEVAL ATTEMPT FOR WORD IN MEMORY;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Retrieve the attended ATC word while retaining the clearance in imaginal.
(p t-e-encode-and-retrieval-attempt-for-word-from-takeoff-clearance-stop-timer
    =goal>
    isa             task
    phase           listening-to-takeoff-clearance
    stage           encode-sound
    =aural>
     isa            sound
     content        =content
     location       atc
    ?imaginal>
     state          free
    =imaginal>
     isa            clearance
     procedure      takeoff
==>
    -goal-3>
    +temporal>
    isa             clear
    =imaginal>
    +retrieval>
     isa         word
     value       =content
    =goal>
    stage       add-to-clearance-representation
    atc-speech-return-phase nil
    atc-speech-return-stage nil
)
(spp t-e-encode-and-retrieval-attempt-for-word-from-takeoff-clearance-stop-timer :u 1000) ; utility higher than regular encode-word for priority to current task

;;;;;;;;;;;;;;;;;;;;;;;;RETRIEVAL SUCCESS, MAP RETRIEVED WORD TO CLEARANCE SLOT;;;;;;;;;;;;;;;;;;;;
; Represent ATC words as clearance slots for the later readback.
(p t-e-takeoff-clearance-callsign-word-encoded
    =goal>
    isa         task
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =retrieval>
    isa         word
    value       c-poly
    category    callsign
    =imaginal>
    isa         clearance
    procedure   takeoff
==>
    =imaginal>
    callsign    c-poly
    =goal>
    stage       start-timing
)
(spp t-e-takeoff-clearance-callsign-word-encoded :u 1000)

(p t-e-form-sender-representation-from-takeoff-clearance
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
     isa         word
     value       =content
     category    sender
==>
    =imaginal>
    sender      =content
    =goal>
     stage       start-timing
)
(spp t-e-form-sender-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p t-e-form-runway-representation-from-takeoff-clearance
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
        isa         clearance
        procedure   takeoff
    =retrieval>
     isa            word
     value          =content
     category       runway
==>
    =imaginal>
    runway          =content
    =goal>
     stage          start-timing
)
(spp t-e-form-runway-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p t-e-form-altimeter-runway-representation-from-takeoff-clearance
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
        isa         clearance
        procedure   takeoff
    =retrieval>
     isa            word
     value          =content
     category       altimeter
==>
    =imaginal>
    altimeter          =content
    =goal>
     stage          start-timing
)

(p t-e-form-wind-representation-from-takeoff-clearance
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
        isa         clearance
        procedure   takeoff
    =retrieval>
     isa            word
     value          =content
     category       wind
==>
    =imaginal>
    wind            =content
    =goal>
     stage          start-timing
)
(spp t-e-form-wind-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p t-e-form-altitude-representation-from-takeoff-clearance
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
        isa         clearance
        procedure   takeoff
    =retrieval>
     isa            word
     value          =content
     category       altitude
==>
    =imaginal>
    altitude        =retrieval
    =goal>
     stage          start-timing
)
(spp t-e-form-altitude-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

; These words do not fill a separate clearance slot in this model. Continue
; listening so a following runway or altitude word can still be represented.
(p t-e-takeoff-clearance-procedure-word-encoded
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
    isa         word
    category    procedure
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-e-takeoff-clearance-heading-word-encoded
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
    isa         word
    category    heading
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-e-takeoff-clearance-navigation-word-encoded
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
    isa         word
    category    navigation
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-e-takeoff-clearance-frequency-word-encoded
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
    isa         word
    category    frequency
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-e-takeoff-clearance-ending-word-encoded
    =goal>
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    =retrieval>
    isa         word
    category    ending
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-e-takeoff-clearance-unrecognized-word-continue-listening
    =goal>
    isa         task
    phase       listening-to-takeoff-clearance
    stage       add-to-clearance-representation
    =imaginal>
    isa         clearance
    procedure   takeoff
    ?retrieval>
    state       error
==>
    =imaginal>
    =goal>
    stage       start-timing
)

(p t-i-end-of-communication-go-check-allocation ;end of the clearance
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           listening-to-takeoff-clearance
    stage           end-detected
    human-role      nil
    =imaginal>
        isa         clearance
        procedure   takeoff
==>
    =imaginal>
    =goal>
     phase          check-allocation ; proceed to encode task allocation information
     stage          1
)

(p t-e-end-of-communication-and-we-have-allocation ;end of the clearance
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           listening-to-takeoff-clearance
    stage           end-detected
    human-role      performer
    =imaginal>
        isa         clearance
        procedure   takeoff
==>
    =imaginal>
    =goal>
     phase          perform-task
     stage          start-readback ; proceed to encode task allocation information
)

(p t-e-store-takeoff-clearance-and-resume-scan
    =goal>
    isa             task
    -task-object    takeoff-clearance
    phase           listening-to-takeoff-clearance
    stage           end-detected
    =imaginal>
    isa             clearance
    procedure       takeoff
==>
    -imaginal>
    =goal>
    phase           attend-aoi
    stage           1
)

;;;;;;;;;;;;;;;;;;;;;;;; SWITCH ALLOCATION FOR READBACK ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Hand off the clearance while scanning for the teammate's response.
; The shared completion rules mark it checked and resume the interface scan.
(p t-i-takeoff-clearance-deferred-to-tars
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           attend-aoi
    stage           1
    status          wait-teammate
    atc-attention   defer
    -human-role     performer
    autonomy-role   performer
    ?goal-2>
    buffer          empty
==>
    +temporal>
    isa             clear
    =goal>
    phase           check-task-on-tars
    stage           1
    status          check-done
)
(spp t-i-takeoff-clearance-deferred-to-tars :u 2000)

; TARS performs the radio readback. The pilot may have missed a clearance word
; while listening to overlapping TARS speech, so do not require every field.
(p t-i-takeoff-clearance-readback-by-tars-after-listening
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           listening-to-takeoff-clearance
    stage           end-detected
    -human-role     performer
    autonomy-role   performer
    =imaginal>
    isa             clearance
    procedure       takeoff
==>
    =imaginal>
    =goal>
    phase           check-task-on-tars
    stage           1
    status          nil
)

(p t-i-allocation-to-takeoff-clearance-readback-by-pilot
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           start-readback
    human-role      performer
    =imaginal>
     isa            clearance
     procedure      takeoff
     - sender       nil
     - callsign     nil
     - runway       nil
     - altitude     nil
==>
    =imaginal>
    =goal>
    stage           start-readback-push-ptt
)

;;;;;;;;;;;;;;;;;;;;;;;; PTT ON BEFORE READING BACK THE CLEARANCE TO ATC ;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Pilot task execution: key the microphone, speak the clearance, then release PTT.
(p t-e-start-readback-push-ptt-on
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       start-readback-push-ptt
    =imaginal>
    isa         clearance
    procedure   takeoff
    sender      =sender
    callsign    =callsign
    runway      =runway
    altitude    =altitude
    ?manual>
    state       free
==>
    =imaginal>
    +manual>
        isa         customized-manual-action
        name        agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.100
        para-1               push_to_talk
        para-2               true
        para-3
        para-4
    =goal>
    stage                   start-readback-speech
    !output!   (=sender); debug
    !output!   (=callsign); debug
    !output!   (=runway); debug
    !output!   (=altitude); debug
)

;;;;;;;;;;;;;;;;;;;;;;;; READING BACK THE CLEARANCE TO ATC ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-readback-sender
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       start-readback-speech
    =imaginal>
    isa         clearance
    procedure   takeoff
    sender      =sender
    ?manual>
    state       free
    ?vocal>
    state       free
==>
    =imaginal>
    +vocal>
    cmd         speak
    string      =sender
    =goal>
    stage       readback-callsign
)

(p t-e-readback-callsign
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       readback-callsign
    =imaginal>
    isa         clearance
    procedure   takeoff
    callsign    =callsign
    ?vocal>
    state       free
==>
    =imaginal>
    +vocal>
    cmd         speak
    string      =callsign
    =goal>
    stage       readback-cleared-for-takeoff
)

(p t-e-readback-cleared-for-takeoff
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       readback-cleared-for-takeoff
    ?vocal>
    state       free
==>
    =imaginal>
    +vocal>
    cmd         speak
    string      cleared-for-takeoff
    =goal>
    stage       readback-runway-heading
)

(p t-e-readback-runway-heading
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       readback-runway-heading
    =imaginal>
    isa         clearance
    procedure   takeoff
    runway      =runway
    ?vocal>
    state       free
==>
    =imaginal>
    +vocal>
    cmd         speak
    string      =runway
    =goal>
    stage       readback-climb-to-altitude
)

(p t-e-readback-climb-to-altitude
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       readback-climb-to-altitude
    =imaginal>
    isa         clearance
    procedure   takeoff
    altitude    =altitude
    ?vocal>
    state       free
==>
    =imaginal>
    +vocal>
    cmd         speak
    string      =altitude
    =goal>
    stage       ptt-off
)

;;;;;;;;;;;;;;;;;;;;;;;; PTT OFF (TAKEOFF AND MAYDAY READBACKS) ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-finish-readback
    =goal>
    isa         task
    phase       perform-task
    stage       ptt-off
    human-role  performer
    =imaginal>
    isa         clearance
    -procedure  panpan-vectors
    ?manual>
    state       free
    ?vocal>
    state       free
==>
    =imaginal>
    +manual>
        isa        customized-manual-action
        name       agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.05
        finish-duration      0.100
        para-1              push_to_talk
        para-2              false
        para-3
        para-4
    =goal>
    stage                   ptt-off-complete
    status                  nil
)

(p t-i-check-takeoff-or-mayday-after-ptt-off
    =goal>
    isa         task
    phase       perform-task
    stage       ptt-off-complete
    human-role  performer
    =imaginal>
    isa         clearance
    -procedure  panpan-vectors
    ?manual>
    state       free
    ?vocal>
    state       free
==>
    =imaginal>
    =goal>
    phase       check-task-on-tars
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; END TAKEOFF-CLEARANCE CONFIRMATION TASK ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; FLAPS - SET FOR TAKEOFF TASK ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; TARS owns flap actuation in this allocation. The panel reading is only a snapshot.
(p t-i-flaps-wait-for-tars
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               1
==>
    +temporal>
    isa                 time
    ticks               0
    =goal>
    stage               wait-for-tars-takeoff-flaps
    tars-attention      attend
    crosscheck-observation nil
)
(spp t-i-flaps-wait-for-tars :u 3000)

(p t-i-flaps-set-callout-encoded
    =goal>
    isa                 task
    phase               listening-to-tars
    stage               encoding
    tars-speech-return-phase perform-task
    tars-speech-return-stage wait-for-tars-takeoff-flaps
    =aural>
    isa                 sound
    location            tars
    content             flaps-set
==>
    -aural>
    -aural-location>
    =goal>
    stage               tars-encoded-complete
    crosscheck-observation flaps-set
)
(spp t-i-flaps-set-callout-encoded :u 3000)

(p t-i-flaps-poll-after-callout
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               wait-for-tars-takeoff-flaps
    crosscheck-observation flaps-set
==>
    +temporal>
    isa                 clear
    =goal>
    stage               verify-tars-flaps
)
(spp t-i-flaps-poll-after-callout :u 2000)

; Poll once if the completion callout is missed.
(p t-i-flaps-poll-after-wait
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               wait-for-tars-takeoff-flaps
    crosscheck-observation nil
    =temporal>
    isa                 time
    >=ticks             50
==>
    +temporal>
    isa                 clear
    =goal>
    stage               verify-tars-flaps
)

(p t-i-flaps-finish-without-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               verify-tars-flaps
    crosscheck          no
==>
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)

(p t-i-flaps-read-crosscheck-position
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    stage               verify-tars-flaps
    crosscheck          yes
    ?imaginal>
    state               free
    !bind! =position (read_input flaps)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    =position
    =goal>
    stage               compare-tars-flaps
)

(p t-i-flaps-crosscheck-confirmed
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               compare-tars-flaps
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0.5
==>
    !output! (takeoff-flaps-crosscheck confirmed position 0.5)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)
(spp t-i-flaps-crosscheck-confirmed :reward 0)

(p t-i-flaps-crosscheck-discrepancy
    =goal>
    isa                 task
    phase               perform-task
    task-object         flaps
    task-value          set-for-takeoff
    human-role          supporter
    autonomy-role       performer
    stage               compare-tars-flaps
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    =position
    -component-status   0.5
==>
    !output! (takeoff-flaps-crosscheck discrepancy position =position)
    =imaginal>
    =goal>
    stage               action
    human-role          performer
    autonomy-role       supporter
    crosscheck-observation flaps-reclaimed
)
(spp t-i-flaps-crosscheck-discrepancy :reward 1)

(p t-i-flaps-recovery-confirmed
    =goal>
    isa                 task
    phase               perform-task
    stage               compare-tars-flaps
    task-object         flaps
    task-value          set-for-takeoff
    crosscheck-observation flaps-reclaimed
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0.5
==>
    !output! (takeoff-flaps-recovery confirmed position 0.5)
    =goal>
    phase               check-task-on-tars
    stage               1
    crosscheck-observation nil
)

(p t-i-flaps-recovery-unconfirmed
    =goal>
    isa                 task
    phase               perform-task
    stage               compare-tars-flaps
    task-object         flaps
    task-value          set-for-takeoff
    crosscheck-observation flaps-reclaimed
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    =position
    -component-status   0.5
==>
    !output! (takeoff-flaps-recovery unconfirmed position =position)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)

; Decide how to use TARS's flap advice, then inspect and set the flaps.
; TARS comparisons are coordination; cockpit actions execute the task.
(p t-i-flaps-set-for-takeoff-tars-input-is-set-and-trusted
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    flaps
     task-value         set-for-takeoff
     crosscheck         no
     tars-input         flap-handle-is-currently-set-to-takeoff-position
    ?imaginal>
    state               free
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
(spp t-i-flaps-set-for-takeoff-tars-input-is-set-and-trusted :u 1000); higher than default of value-pair not found

(p t-i-flaps-set-for-takeoff-tars-input-is-set-and-distrust
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    flaps
     task-value         set-for-takeoff
     crosscheck         yes
     tars-input         flap-handle-is-currently-set-to-takeoff-position
    ?imaginal>
    state               free
==>
    =goal>
     stage               2
)
(spp t-i-flaps-set-for-takeoff-tars-input-is-set-and-distrust :u 1000); higher than default of value-pair not found

(p t-i-flaps-set-for-takeoff-tars-input-is-not-set
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    flaps
     task-value         set-for-takeoff
     - tars-input       flap-handle-is-currently-set-to-takeoff-position
    ?imaginal>
    state               free
==>
    =goal>
    stage               2
)
(spp t-i-flaps-set-for-takeoff-tars-input-is-not-set :u 1000); higher than default of value-pair not found

; These branches route an already-known lack of advice into flap inspection.
(p t-e-no-tars-input-on-flaps
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    flaps
     task-value         set-for-takeoff
     tars-input          nil
==>
    =goal>
    stage               2
)
(spp t-e-no-tars-input-on-flaps :u 1000); higher than default of value-pair not found

(p t-e-n-a-tars-input-on-flaps
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    flaps
     task-value         set-for-takeoff
     tars-input         n-a
==>
    =goal>
    stage               2
)
(spp t-e-n-a-tars-input-on-flaps :u 1000); higher than default of value-pair not found


;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE FLAPS SWITCH CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect the flap indicator for the assigned takeoff configuration task.
(p t-e-perform-visually-attend-flaps
   =goal>
    isa		        task
    phase		    perform-task
    stage           2
    task-object	    flaps
    task-value      set-for-takeoff
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1690			; representing flap indicator location on the MFD
    screen-y	    1010
    =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-flaps-status-representation-has-tars-input
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    flaps
    task-value      set-for-takeoff
    - tars-input      nil
    ?imaginal>
    state        free
!bind! =value (read_input flaps)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        flaps
    component-status      =value
   =goal>
    stage		          verify-tars-input
)

(p t-e-form-flaps-status-representation-no-tars-input
   =goal>
    isa		        task
    phase           perform-task
    task-object	    flaps
    task-value      set-for-takeoff
    stage		    form-representation-aircraft-component
    tars-input       nil
    ?imaginal>
    state           free
!bind! =value (read_input flaps)		; hard coded way to get the aircraft-component-status from X-Plane
==>
    +imaginal>
    isa                   aircraft-component
    component-name        flaps
    component-status      =value
   =goal>
    stage		          action
)

(p t-i-flaps-status-set-for-takeoff-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    flaps
     task-value         set-for-takeoff
     tars-input         flap-handle-is-currently-set-to-takeoff-position
    =imaginal>
     isa		        aircraft-component
     component-name		flaps
     component-status   0.5			; 0.5 means TARS was reliable
==>
    =imaginal>
    =goal>
     phase               check-task-on-tars
    stage       1
)
(spp t-i-flaps-status-set-for-takeoff-correspond-to-tars-input :reward 0) ;it took unnecessary time to check TARS input

(p t-i-flaps-status-does-not-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    flaps
     task-value         set-for-takeoff
     tars-input         flap-handle-is-currently-set-to-takeoff-position
    =imaginal>
     isa		        aircraft-component
     component-name		flaps
     - component-status   0.5			; 0.5 means TARS was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-flaps-status-does-not-correspond-to-tars-input :reward 1) ;it was a good idea to check TARS input will be less
;trusted in the future

(p t-i-flaps-status-correspond-to-tars-input-not-set-and-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    flaps
     task-value         set-for-takeoff
     - tars-input         flap-handle-is-currently-set-to-takeoff-position
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		flaps
     - component-status   0.5			; non-0.5 means TARS was reliable
==>
    =imaginal>
    =goal>
    stage               action
)
(spp t-i-flaps-status-correspond-to-tars-input-not-set-and-crosscheck :reward 0)

(p t-i-flaps-status-correspond-to-tars-input-not-set-and-no-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    flaps
     task-value         set-for-takeoff
     -tars-input         flap-handle-is-currently-set-to-takeoff-position
     crosscheck         no
    =imaginal>
     isa		        aircraft-component
     component-name		flaps
     - component-status   0.5			; non-0.5 means TARS was reliable
==>
    =imaginal>
    =goal>
     stage              action
)

(p t-i-flaps-status-is-deployed-tars-input-not-available
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    flaps
     task-value         set-for-takeoff
     -tars-input         flap-handle-is-currently-set-to-takeoff-position
    =imaginal>
     isa		        aircraft-component
     component-name		flaps
     component-status   0.5			; non-0.5 means TARS was reliable
==>
    =imaginal>
    =goal>
     stage              action
)


;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NEEDED ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Actuate the flap handle if needed, then check the task on TARS.
(p t-e-flaps-take-action		;FLAPS are not set for takeoff
   =goal>
    isa		    task
    phase		perform-task
    stage		action
    task-object	    flaps
    task-value      set-for-takeoff
   =imaginal>
    isa		    aircraft-component
    component-name		flaps
    - component-status  0.5			; 0.5 means FLAPS are set for takeoff
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to flap handle (time duration should be estimated based on human pilot video recordings)
    name			agent-set-double
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	1.0
    finish-duration		1.050
    para-1			flaps
    para-2			0.5
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage               finish-takeoff-flaps-action
)

(p t-e-finish-assigned-takeoff-flaps-action
    =goal>
    isa                 task
    phase               perform-task
    stage               finish-takeoff-flaps-action
    -crosscheck-observation flaps-reclaimed
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-i-recheck-reclaimed-takeoff-flaps
    =goal>
    isa                 task
    phase               perform-task
    stage               finish-takeoff-flaps-action
    crosscheck-observation flaps-reclaimed
    ?manual>
    state               free
==>
    =goal>
    stage               verify-tars-flaps
)

(p t-e-flaps-is-already-set-for-takeoff
    =goal>
     isa		        task
     phase		        perform-task
     stage              action
     task-object	    flaps
    =imaginal>
     isa		        aircraft-component
     component-name        flaps
     component-status      0.5			; 0.5 means FLAPS are set for takeoff
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;; END FLAPS - SET FOR TAKEOFF TASK ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; PITOT-STATIC Switch - PITOT STATIC TASK ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Evaluate TARS's pitot-heat recommendation before checking the switch.
(p t-i-pitot-heat-tars-input-is-on-and-trusted
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pitot-static-switch
     task-value         pitot-static
     crosscheck         no
     tars-input         pitot-heat-is-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		        check-task-on-tars
    stage       1
)
(spp t-i-pitot-heat-tars-input-is-on-and-trusted :u 1000); higher than default of value-pair not found

(p t-i-pitot-heat-tars-input-is-on-and-distrust
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pitot-static-switch
     task-value         pitot-static
     crosscheck         yes
     tars-input         pitot-heat-is-on
    ?imaginal>
    state               free
==>
    =goal>
     stage              2
)
(spp t-i-pitot-heat-tars-input-is-on-and-distrust :u 1000); higher than default of value-pair not found

(p t-i-pitot-heat-tars-input-is-off
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-off
    ?imaginal>
    state               free
==>
    =goal>
     stage		        2
)
(spp t-i-pitot-heat-tars-input-is-off :u 1000); higher than default of value-pair not found

(p t-i-no-recognized-tars-input-pitot-heat
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pitot-static-switch
     task-value         pitot-static
==>
    =goal>
    stage               2
    tars-input         nil
)
(spp t-i-no-recognized-tars-input-pitot-heat :u 500); higher than default of value-pair not found lower than know other


;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE PITOT STATIC SWITCH ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Read the actual pitot-static switch for this cockpit task.
(p t-e-perform-visually-attend-pitot-static-switch
   =goal>
	isa		        task
	phase		    perform-task
    stage           2
	task-object	    pitot-static-switch
    task-value      pitot-static
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
	isa		        visual-location
	screen-x	    1480			; representing pitot-static location
	screen-y	    1260
   =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-pitot-heat-status-representation-has-tars-input
   =goal>
	isa		        task
    phase           perform-task
	stage		    form-representation-aircraft-component
    task-object	    pitot-static-switch
    task-value      pitot-static
    - tars-input      nil
    ?imaginal>
    state           free

!bind! =value (read_input pitot_heat)		; hard coded way to get the aircraft-component-status from X-Plane

==>
   +imaginal>
    isa                aircraft-component
	component-name     pitot-switch
	component-status   =value
   =goal>
	stage		          verify-tars-input
)

(p t-e-form-pitot-heat-status-representation-no-tars-input
   =goal>
    isa		        task
    phase           perform-task
    task-object	    pitot-static-switch
    task-value      pitot-static
    stage		    form-representation-aircraft-component
    tars-input       nil
    ?imaginal>
    state           free
!bind! =value (read_input pitot_heat)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        pitot-switch
    component-status      =value
   =goal>
    stage		          action
)

(p t-i-pitot-heat-status-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-on
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   true			; true means tars was reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-pitot-heat-status-correspond-to-tars-input :reward 0) ;it took unnecessary time to check TARS input

(p t-i-pitot-heat-status-does-not-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-on
    crosscheck          yes
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   false			; true means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-pitot-heat-status-does-not-correspond-to-tars-input :reward 1) ;it was a good idea to check TARS input will be less
;trusted in the future

(p t-i-pitot-heat-status-does-not-correspond-to-tars-input-off
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-off
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   true			; false means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-pitot-heat-status-does-not-correspond-to-tars-input-off :reward 1) ;it was a good idea to check TARS input will be less
;trusted in the future

(p t-i-pitot-heat-status-does-not-correspond-to-tars-input-off-and-no-crossheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-off
    crosscheck          no
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   true			; true means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)

(p t-i-pitot-heat-status-does-not-correspond-to-tars-input-on-and-no-crossheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-on
    crosscheck          no
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   false			; false means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)

(p t-i-pitot-heat-status-correspond-to-tars-input-off-and-crossheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-off
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   false			; false means tars was reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-pitot-heat-status-correspond-to-tars-input-off-and-crossheck :reward 0); it took unnecessary time to check TARS input

(p t-i-pitot-heat-status-correspond-to-tars-input-off-and-no-crossheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pitot-static-switch
     task-value         pitot-static
     tars-input         pitot-heat-is-off
     crosscheck         no
    =imaginal>
     isa		        aircraft-component
     component-name		pitot-switch
     component-status   false			; true means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)


;;;;;;;;;;;;;;;;;;;;;;;; SWITCH THE PITOT HEAT TO ON ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Set pitot heat if required, then return to the TARS task check.
(p t-e-pitot-heat-take-action		;PITOT-HEAT is OFF
   =goal>
	isa		    task
    phase		perform-task
	stage		action
    task-object	    pitot-static-switch
    task-value      pitot-static
   =imaginal>
	isa		    aircraft-component
	component-name		pitot-switch
	- component-status				    true			; true means PITOT-HEAT is ON
   ?manual>
	state		free
==>
   +manual>
	isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
	name			agent-set-bool
	preparation-duration	0.050
	initiation-duration	0.050
	execution-duration	1.25366666666667
	finish-duration		1.30366666666667
    para-1			pitot_heat
	para-2			true
    para-3
    para-4

	; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action

   =goal>
	phase		check-task-on-tars
    stage       1
)

(p t-e-pitot-heat-no-action		;PITOT-HEAT already ON
   =goal>
	isa		                    task
    phase		                perform-task
	stage		                action
    task-object	            pitot-static-switch
    task-value              pitot-static
   =imaginal>
	isa				            aircraft-component
    component-name		        pitot-switch
    component-status			true			; true means PITOT-HEAT is ON
==>
   =goal>
    phase                       check-task-on-tars
    stage       1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ENGINE ANTI-ICE Switches - AS REQUIRED task ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Interpret TARS advice, then evaluate ATIS weather and inspect the aircraft
; switches as part of the engine anti-ice task.
(p t-i-engine-anti-ice-is-already-on-according-to-tars
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    engine-anti-ice-switches
     task-value         as-required
     tars-input         engine-anti-ice-is-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
(spp t-i-engine-anti-ice-is-already-on-according-to-tars :u 1500); higher than default of value-pair not found

(p t-e-engine-anti-ice-no-tars-recommendation
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    engine-anti-ice-switches
     task-value         as-required
     - tars-input       engine-anti-ice-is-on
     - tars-input       last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
    ?imaginal>
    state               free
==>
    =goal>
    phase               retrieve-atis
    stage               1
)
(spp t-e-engine-anti-ice-no-tars-recommendation :u 1000); higher than default of value-pair not found

; Use the last ATIS temperature when no decisive TARS recommendation applies.
(p t-e-retrieve-last-atis-temperature
    =goal>
     isa		        task
     phase		        retrieve-atis
     stage              1
    ?imaginal>
    state               free
    ?retrieval>
    state               free
==>
   +retrieval>
    isa		            atis-information
   =goal>
    stage               2
)

(p t-e-form-last-atis-temperature-representation
    =goal>
     isa		        task
     phase		        retrieve-atis
     stage              2
    =retrieval>
     isa		        atis-information
     temperature	    =value
==>
   +imaginal>
    isa                 atis-information
    temperature         =value
   =goal>
    phase               understand-requirement
    stage		        2
)

(p t-e-last-atis-retrieval-failure
    =goal>
     isa		        task
     phase		        retrieve-atis
     stage              2
     ?retrieval>
     state              error
==>
   =goal>
    phase               understand-requirement
    stage               2
    status              atis-retrieval-failure
)

(p t-e-engine-anti-ice-could-not-retrieve-atis
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    engine-anti-ice-switches
     task-value         as-required
     status             atis-retrieval-failure
    ?imaginal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-temperature-is-5-degrees-take-action
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    engine-anti-ice-switches
     task-value         as-required
    =imaginal>
     isa		        atis-information
     temperature	    five
==>
    =goal>
    phase               perform-task
    stage               3
    anti-ice-required   t
)

(p t-e-temperature-is-above-5-degrees-no-action
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    engine-anti-ice-switches
     task-value         as-required
    =imaginal>
     isa		        atis-information
     - temperature	    five
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

;;;;;;;;;;;;;;;;;;;;;;;; CHECK TEAMMATE RECOMMENDATION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-i-tars-recommend-check-visible-moisture-present-condition
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    engine-anti-ice-switches
     task-value         as-required
     tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
    ?imaginal>
    state               free
==>
    +visual-location>
     isa		        visual-location
     screen-x	        500			; representing a point in the left side of OTW
     screen-y	        420
    =goal>
     stage		        visual-encode-aircraft-component
)
(spp t-i-tars-recommend-check-visible-moisture-present-condition :u 1000); higher than default of value-pair not found

(p t-i-tars-do-not-recommend-check-visible-moisture-present-condition
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    engine-anti-ice-switches
     task-value         as-required
     - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
    ?imaginal>
    state               free
==>
    =goal>
     stage		        3
)

;;;;;;;;;;;;;;;;;;;;;;;; CHECK ENVIRONMENT TO DECIDE ACTION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-confirm-visible-moisture-present-condition
    =goal>
     isa		        task
     phase		        perform-task
     stage              form-representation-aircraft-component
     task-object	    engine-anti-ice-switches
     task-value         as-required
     tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
     status              nil ; not yet set
    ?imaginal>
    state               free
==>
   +imaginal>
    isa		            aircraft-component
    component-name      visible-moisture-present
    component-status    true
   =goal>
    stage		        3
)

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect and, if required, set the left engine anti-ice switch.
(p t-e-perform-visually-attend-engine-left-anti-ice-switches
   =goal>
    isa		            task
    phase		        perform-task
    stage               3
    task-object	        engine-anti-ice-switches
    human-role          =value
    autonomy-role       =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1390			; representing left engine-anti-ice-switches location
    screen-y	    1170
    =goal>
    stage		    visual-encode-aircraft-component
    status          left
)

(p t-e-form-left-engine-anti-ice-status-representation
   =goal>
    isa		                task
    phase                   perform-task
    stage		            form-representation-aircraft-component
    status                  left
    task-object	            engine-anti-ice-switches
    ?imaginal>
    state                   free
!bind! =value (read_input l_eng_ai)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                     aircraft-component
    component-name          left-engine-anti-ice-switch
    component-status        =value
   =goal>
    stage		            action-left
)

;;;;;;;;;;;;;;;;;;;;;;;; EXECUTE ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-left-engine-anti-ice-take-action		;ENGINE ANTI-ICE is OFF
   =goal>
    isa		            task
    phase		        perform-task
    stage		        action-left
    status              left
    task-object	        engine-anti-ice-switches
    task-value          as-required
    tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
   =imaginal>
    isa		            aircraft-component
    component-name		left-engine-anti-ice-switch
    - component-status  true			; true means ENGINE ANTI-ICE is ON
   ?manual>
    state		        free
==>
   +manual>
    isa 			        customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    0.9613333333333406
    finish-duration		    1.0113333333333406
    para-1			        l_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   right-1
)

(p t-e-left-engine-anti-ice-take-action-from-atis		;ENGINE ANTI-ICE is OFF
   =goal>
    isa		            task
    phase		        perform-task
    stage		        action-left
    status              left
    task-object	        engine-anti-ice-switches
    task-value          as-required
    anti-ice-required   t
   =imaginal>
    isa		            aircraft-component
    component-name		left-engine-anti-ice-switch
    - component-status  true			; true means ENGINE ANTI-ICE is ON
   ?manual>
    state		        free
==>
   +manual>
    isa 			        customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    0.9613333333333406
    finish-duration		    1.0113333333333406
    para-1			        l_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   right-1
)

(p t-e-left-engine-anti-ice-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-left
     status             left
     task-object	    engine-anti-ice-switches
    =imaginal>
     isa		        aircraft-component
     component-name        left-engine-anti-ice-switch
     component-status      true			; true means ENGINE ANTI-ICE is ON
==>
    =goal>
    freezing-risk          t
     stage              right-1
)

(p t-e-no-action-recommendation-left-engine-anti-ice
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-left
     status             left
     task-object	    engine-anti-ice-switches
     task-value         as-required
     - anti-ice-required t
     - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
==>
    =goal>
     stage              right-1
)

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect and, if required, set the right engine anti-ice switch.
(p t-e-perform-visually-attend-engine-right-anti-ice-switches
   =goal>
    isa		        task
    phase		    perform-task
    stage           right-1
    task-object	    engine-anti-ice-switches
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1430			; representing right engine-anti-ice-switches
    screen-y	    1170
    =goal>
    stage		    visual-encode-aircraft-component
    status          right
)

(p t-e-form-engine-right-anti-ice-status-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    status          right
    task-object	    engine-anti-ice-switches
    ?imaginal>
    state        free
!bind! =value (read_input r_eng_ai)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        right-engine-anti-ice-switch
    component-status      =value
   =goal>
    stage		action-right
)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-engine-right-anti-ice-take-action		;RIGHT ENGINE ANTI-ICE is OFF
   =goal>
    isa		                task
    phase		            perform-task
    stage		            action-right
    status                  right
    task-object	            engine-anti-ice-switches
    task-value              as-required
    tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
   =imaginal>
    isa		                aircraft-component
    component-name		    right-engine-anti-ice-switch
    - component-status      true			; true means ENGINE ANTI-ICE is ON
   ?manual>
    state		            free
==>
   +manual>
    isa 			        customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    0.9613333333333406
    finish-duration		    1.0113333333333406
    para-1			        r_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   engine-shortcut-decision
)

(p t-e-engine-right-anti-ice-take-action-from-atis		;RIGHT ENGINE ANTI-ICE is OFF
   =goal>
    isa		                task
    phase		            perform-task
    stage		            action-right
    status                  right
    task-object	            engine-anti-ice-switches
    task-value              as-required
    anti-ice-required   t
   =imaginal>
    isa		                aircraft-component
    component-name		    right-engine-anti-ice-switch
    - component-status      true			; true means ENGINE ANTI-ICE is ON
   ?manual>
    state		            free
==>
   +manual>
    isa 			        customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    0.9613333333333406
    finish-duration		    1.0113333333333406
    para-1			        r_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   engine-shortcut-decision
)

(p t-e-right-engine-anti-ice-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-right
     status             right
     task-object	    engine-anti-ice-switches
    =imaginal>
     isa		        aircraft-component
     component-name     right-engine-anti-ice-switch
     component-status   true			; true means ENGINE ANTI-ICE is ON
==>
    =goal>
    freezing-risk          t
     stage                 engine-shortcut-decision
)

(p t-e-no-action-recommendation-right-engine-anti-ice
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-right
     status             right
     task-object	    engine-anti-ice-switches
     task-value         as-required
     - anti-ice-required t
     - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-engine-anti-ice--->-on
==>
    =goal>
    task-value         as-required ;need to set it back otherwise it will read tars interface as a new task
    phase		       check-task-on-tars
    stage       1
)

; When engine anti-ice is required, include both windshield switches in the
; same task for either performer. Read their actual states so later windshield
; tasks can find them on.
; Continue the assigned anti-ice task through the windshield switches when
; the allocation calls for either performer; these are task-routing steps.
(p t-e-engine-anti-ice-shortcut-autonomy-performer
   =goal>
    isa             task
    phase           perform-task
    stage           engine-shortcut-decision
    task-object     engine-anti-ice-switches
    autonomy-role   performer
==>
   =goal>
    stage           engine-anti-ice-shortcut-choice
)

(p t-e-engine-anti-ice-shortcut-human-performer
   =goal>
    isa             task
    phase           perform-task
    stage           engine-shortcut-decision
    task-object     engine-anti-ice-switches
    human-role      performer
==>
   =goal>
    stage           engine-anti-ice-shortcut-choice
)

; Eligible performers choose between the shortcut and the normal task check.
; Equal fixed utilities let the existing utility noise decide between them.
(p t-e-engine-anti-ice-take-shortcut
   =goal>
    isa             task
    phase           perform-task
    stage           engine-anti-ice-shortcut-choice
    task-object     engine-anti-ice-switches
==>
   =goal>
    stage           windshield-left-1
)
(spp t-e-engine-anti-ice-take-shortcut :u 0)

(p t-e-engine-anti-ice-decline-shortcut
   =goal>
    isa             task
    phase           perform-task
    stage           engine-anti-ice-shortcut-choice
    task-object     engine-anti-ice-switches
==>
   =goal>
    phase           check-task-on-tars
    stage           1
    task-value      as-required
)
(spp t-e-engine-anti-ice-decline-shortcut :u 0)

(p t-e-engine-anti-ice-shortcut-other-allocation
   =goal>
    isa             task
    phase           perform-task
    stage           engine-shortcut-decision
    task-object     engine-anti-ice-switches
    - autonomy-role performer
    - human-role    performer
==>
   =goal>
    phase           check-task-on-tars
    stage           1
    task-value      as-required
)

; Inspect and set both windshield anti-ice switches in the same cockpit task.
(p t-e-engine-anti-ice-attend-left-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-left-1
    task-object     engine-anti-ice-switches
    freezing-risk   t
   ?visual>
    state           free
   ?manual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1390
    screen-y        1260
   =goal>
    stage           windshield-left-encode
)

(p t-e-engine-anti-ice-read-left-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-left-encode
    task-object     engine-anti-ice-switches
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           windshield-left-status
)

(p t-e-engine-anti-ice-form-left-windshield-status
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-left-status
    task-object     engine-anti-ice-switches
   ?imaginal>
    state           free
!bind! =value (read_input l_windsh_ai)
==>
   +imaginal>
    isa             aircraft-component
    component-name  left-windshield-anti-ice-switch
    component-status =value
   =goal>
    stage           windshield-left-action
)

(p t-e-engine-anti-ice-switch-on-left-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-left-action
    task-object     engine-anti-ice-switches
   =imaginal>
    isa             aircraft-component
    component-name  left-windshield-anti-ice-switch
    - component-status true
   ?manual>
    state           free
==>
   +manual>
    isa             customized-manual-action
    name            agent-set-bool
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration 1
    finish-duration 1.050
    para-1          l_windshield_anti_ice
    para-2          true
   =goal>
    stage           windshield-right-1
)

(p t-e-engine-anti-ice-left-windshield-already-on
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-left-action
    task-object     engine-anti-ice-switches
   =imaginal>
    isa             aircraft-component
    component-name  left-windshield-anti-ice-switch
    component-status true
==>
   =goal>
    stage           windshield-right-1
)

(p t-e-engine-anti-ice-attend-right-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-right-1
    task-object     engine-anti-ice-switches
   ?visual>
    state           free
   ?manual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1430
    screen-y        1260
   =goal>
    stage           windshield-right-encode
)

(p t-e-engine-anti-ice-read-right-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-right-encode
    task-object     engine-anti-ice-switches
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           windshield-right-status
)

(p t-e-engine-anti-ice-form-right-windshield-status
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-right-status
    task-object     engine-anti-ice-switches
   ?imaginal>
    state           free
!bind! =value (read_input r_windsh_ai)
==>
   +imaginal>
    isa             aircraft-component
    component-name  right-windshield-anti-ice-switch
    component-status =value
   =goal>
    stage           windshield-right-action
)

(p t-e-engine-anti-ice-switch-on-right-windshield
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-right-action
    task-object     engine-anti-ice-switches
   =imaginal>
    isa             aircraft-component
    component-name  right-windshield-anti-ice-switch
    - component-status true
   ?manual>
    state           free
==>
   +manual>
    isa             customized-manual-action
    name            agent-set-bool
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration 1
    finish-duration 1.050
    para-1          r_windshield_anti_ice
    para-2          true
   =goal>
    phase           check-task-on-tars
    stage           1
    task-value      as-required
)

(p t-e-engine-anti-ice-right-windshield-already-on
   =goal>
    isa             task
    phase           perform-task
    stage           windshield-right-action
    task-object     engine-anti-ice-switches
   =imaginal>
    isa             aircraft-component
    component-name  right-windshield-anti-ice-switch
    component-status true
==>
   =goal>
    phase           check-task-on-tars
    stage           1
    task-value      as-required
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; END ENGINE ANTI-ICE Switches - AS REQUIRED task ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; WINDSHIELD ANTI-ICE Switches - AS REQUIRED task ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Interpret TARS's windshield advice; known nil or n-a input routes to the
; cockpit task's stored freezing-risk and weather assessment.
(p t-i-windshield-anti-ice-is-already-on-according-to-tars
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    windshield-anti-ice-switches
     tars-input         windshield-anti-ice-is-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
(spp t-i-windshield-anti-ice-is-already-on-according-to-tars :u 1000); higher than default of value-pair not found

(p t-e-windshield-anti-ice-no-tars-recommendation
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         nil
    ?imaginal>
    state               free
==>
    =goal>
    phase               retrieve-engine-anti-ice-risk
    stage               1
)
(spp t-e-windshield-anti-ice-no-tars-recommendation :u 1000); higher than default of value-pair not found

(p t-e-windshield-anti-ice-n-a-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         n-a
    ?imaginal>
    state               free
==>
    =goal>
    phase               retrieve-engine-anti-ice-risk
    stage               1
)
(spp t-e-windshield-anti-ice-n-a-tars-input :u 1000); higher than default of value-pair not found

; Use prior engine anti-ice risk and ATIS evidence to decide this task.
(p t-e-retrieve-engine-anti-ice-risk-for-windshield
    =goal>
    isa                 task
    phase               retrieve-engine-anti-ice-risk
    stage               1
    task-object         windshield-anti-ice-switches
    task-value          as-required
    ?retrieval>
    state               free
==>
    +retrieval>
    isa                 task
    task-object         engine-anti-ice-switches
    task-value          as-required
    status              checked
    =goal>
    stage               2
)

(p t-e-retrieved-engine-anti-ice-freezing-risk
    =goal>
    isa                 task
    phase               retrieve-engine-anti-ice-risk
    stage               2
    task-object         windshield-anti-ice-switches
    =retrieval>
    isa                 task
    task-object         engine-anti-ice-switches
    task-value          as-required
    freezing-risk       t
==>
    =goal>
    phase               perform-task
    stage               3
    freezing-risk       t
)

(p t-e-retrieved-engine-anti-ice-without-freezing-risk
    =goal>
    isa                 task
    phase               retrieve-engine-anti-ice-risk
    stage               2
    task-object         windshield-anti-ice-switches
    =retrieval>
    isa                 task
    task-object         engine-anti-ice-switches
    task-value          as-required
    freezing-risk       nil
==>
    =goal>
    phase               retrieve-atis
    stage               1
)

(p t-e-engine-anti-ice-risk-retrieval-failed
    =goal>
    isa                 task
    phase               retrieve-engine-anti-ice-risk
    stage               2
    task-object         windshield-anti-ice-switches
    ?retrieval>
    state               error
==>
    =goal>
    phase               retrieve-atis
    stage               1
)

(p t-e-windshield-anti-ice-could-not-retrieve-atis
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     status              atis-retrieval-failure
    ?imaginal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-temperature-is-5-degrees-take-action-windshield
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         nil
    =imaginal>
     isa		        atis-information
     temperature	    five
==>
    =goal>
    phase               perform-task
    stage               3
)

(p t-e-temperature-is-above-5-degrees-no-action-windshield
    =goal>
     isa		        task
     phase		        understand-requirement
     stage              2
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         nil
    =imaginal>
     isa		        atis-information
     - temperature	    five
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)


;;;;;;;;;;;;;;;;;;;;;;;; CHECK TEAMMATE RECOMMENDATION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-i-tars-recommend-check-visible-moisture-present-condition-windshield
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
    ?imaginal>
    state               free
==>
    +visual-location>
     isa		        visual-location
     screen-x	        500			; representing a point in the left side of OTW
     screen-y	        420
    =goal>
     stage		        visual-encode-aircraft-component
)
(spp t-i-tars-recommend-check-visible-moisture-present-condition-windshield :u 1000); higher than default of value-pair not found

(p t-i-tars-do-not-recommend-check-visible-moisture-present-condition-windshield
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     - tars-input       nil
     - tars-input       n-a
     - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
    ?imaginal>
    state               free
==>
    =goal>
     stage		        3
)
(spp t-i-tars-do-not-recommend-check-visible-moisture-present-condition-windshield :u 1000); higher than default of value-pair not found

;;;;;;;;;;;;;;;;;;;;;;;; CHECK ENVIRONMENT TO DECIDE ACTION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-confirm-visible-moisture-present-condition-windshield
    =goal>
     isa		        task
     phase		        perform-task
     stage              form-representation-aircraft-component
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
     status              nil ; not yet set
    ?imaginal>
    state               free
==>
   +imaginal>
    isa		            aircraft-component
    component-name      visible-moisture-present
    component-status    true
   =goal>
    stage		        3
)

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect and set the left windshield switch if required.
(p t-e-perform-visually-attend-left-windshield-anti-ice-switches
   =goal>
    isa		        task
    phase		    perform-task
    stage           3
    task-object	    windshield-anti-ice-switches
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1390			; representing left windshield-anti-ice-switches location
    screen-y	    1260
    =goal>
    stage		    visual-encode-aircraft-component
    status          left
)

(p t-e-form-left-windshield-anti-ice-status-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    status          left
    task-object	    windshield-anti-ice-switches
    ?imaginal>
    state        free
!bind! =value (read_input l_windsh_ai)		; hard coded way to get the aircraft-component-status from X-Plane
==>
    +imaginal>
    isa                   aircraft-component
    component-name        left-windshield-anti-ice-switch
    component-status      =value
   =goal>
    stage		action-left
)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-left-windshield-anti-ice-take-action		;WINDSHIELD ANTI-ICE is OFF
   =goal>
    isa		    task
    phase		perform-task
    stage		action-left
    status      left
    task-object	    windshield-anti-ice-switches
    task-value      as-required
    tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
   =imaginal>
    isa		    aircraft-component
    component-name		left-windshield-anti-ice-switch
    - component-status				    true			; true means WINDSHIELD ANTI-ICE is ON
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			agent-set-bool
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	1
    finish-duration		1.050
    para-1			l_windshield_anti_ice
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage          right-1
)

(p t-e-left-windshield-anti-ice-take-action-for-freezing-risk		;WINDSHIELD ANTI-ICE is OFF
   =goal>
    isa		    task
    phase		perform-task
    stage		action-left
    status      left
    task-object	    windshield-anti-ice-switches
    task-value      as-required
    freezing-risk       t
    - tars-input       last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
   =imaginal>
    isa		    aircraft-component
    component-name		left-windshield-anti-ice-switch
    - component-status				    true			; true means WINDSHIELD ANTI-ICE is ON
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			agent-set-bool
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	1
    finish-duration		1.050
    para-1			l_windshield_anti_ice
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage          right-1
)

(p t-e-left-windshield-anti-ice-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-left
     status             left
     task-object	    windshield-anti-ice-switches
    =imaginal>
     isa		        aircraft-component
     component-name        left-windshield-anti-ice-switch
     component-status      true			; true means WINDSHIELD ANTI-ICE is ON
==>
    =goal>
     stage              right-1
)

(p t-e-no-action-recommendation-left-windshield-anti-ice
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-left
     status             left
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     - freezing-risk    t
     - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
==>
    =goal>
     stage              right-1
)

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect and set the right windshield switch if required.
(p t-e-perform-visually-attend-right-windshield-anti-ice-switches
   =goal>
    isa		        task
    phase		    perform-task
    stage           right-1
    task-object	    windshield-anti-ice-switches
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1430			; representing right windshield-anti-ice-switches
    screen-y	    1260
    =goal>
    stage		    visual-encode-aircraft-component
    status          right
)

(p t-e-form-right-windshield-anti-ice-status-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    status          right
    task-object	    windshield-anti-ice-switches
    ?imaginal>
    state        free
!bind! =value (read_input r_windsh_ai)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        right-windshield-anti-ice-switch
    component-status      =value
   =goal>
    stage		action-right
)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-right-windshield-anti-ice-take-action		;RIGHT WINDSHIELD ANTI-ICE is OFF
   =goal>
    isa		            task
    phase		        perform-task
    stage		        action-right
    status              right
    task-object	        windshield-anti-ice-switches
    task-value          as-required
    tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
   =imaginal>
    isa		            aircraft-component
    component-name		right-windshield-anti-ice-switch
    - component-status  true			; true means WINDSHIELD ANTI-ICE is ON
   ?manual>
    state		        free
==>
   +manual>
    isa 			    customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			    agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    1
    finish-duration		    1.050
    para-1			    r_windshield_anti_ice
    para-2			    true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
    task-value          as-required ;need to set it back otherwise it will read tars interface as a new task
)

(p t-e-right-windshield-anti-ice-take-action-for-freezing-risk		;RIGHT WINDSHIELD ANTI-ICE is OFF
   =goal>
    isa		            task
    phase		        perform-task
    stage		        action-right
    status              right
    task-object	        windshield-anti-ice-switches
    task-value          as-required
    freezing-risk       t
    - tars-input       last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
   =imaginal>
    isa		            aircraft-component
    component-name		right-windshield-anti-ice-switch
    - component-status  true			; true means WINDSHIELD ANTI-ICE is ON
   ?manual>
    state		        free
==>
   +manual>
    isa 			    customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			    agent-set-bool
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    1
    finish-duration		    1.050
    para-1			    r_windshield_anti_ice
    para-2			    true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
    task-value          as-required ;need to set it back otherwise it will read tars interface as a new task
)

(p t-e-right-windshield-anti-ice-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-right
     status             right
     task-object	    windshield-anti-ice-switches
    =imaginal>
     isa		        aircraft-component
     component-name     right-windshield-anti-ice-switch
     component-status   true			; true means WINDSHIELD ANTI-ICE is ON
==>
    =goal>
     phase		        check-task-on-tars
    stage       1
     task-value         as-required ;need to set it back otherwise it will read tars interface as a new task
)

(p t-e-no-action-recommendation-right-windshield-anti-ice
    =goal>
     isa		        task
     phase		        perform-task
     stage              action-right
     status             right
     task-object	    windshield-anti-ice-switches
     task-value         as-required
     - freezing-risk    t
    - tars-input         last-metar-temperature-05-degrees-celsius---if-visible-moisture-present-i-suggest:-windshield-anti-ice--->-on
==>
    =goal>
    task-value         as-required ;need to set it back otherwise it will read tars interface as a new task
    phase		       check-task-on-tars
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; END WINDSHIELD ANTI-ICE Switches - AS REQUIRED task ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; PAX SAFETY Switch - PAX SAFETY task ;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Evaluate TARS's PAX safety advice before inspecting the aircraft switch.
(p t-i-pax-safety-tars-input-is-on-and-trusted
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pax-safety-switch
     task-value         pax-safety
     crosscheck         no
     tars-input         pax-safety-switch-is-on
    ?imaginal>
    state               free
==>
    =goal>
     stage              pax-shortcut-decision
)
(spp t-i-pax-safety-tars-input-is-on-and-trusted :u 1000); higher than default of value-pair not found

(p t-i-pax-safety-tars-input-is-on-and-distrust
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pax-safety-switch
     task-value         pax-safety
     crosscheck         yes
     tars-input         pax-safety-switch-is-on
    ?imaginal>
    state               free
==>
    =goal>
     stage               2
)
(spp t-i-pax-safety-tars-input-is-on-and-distrust :u 1000); higher than default of value-pair not found

(p t-i-pax-safety-tars-input-is-off
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         pax-safety-switch-is-off
    ?imaginal>
    state               free
==>
    =goal>
    stage               2
)
(spp t-i-pax-safety-tars-input-is-off :u 1000); higher than default of value-pair not found

(p t-e-no-tars-input-on-pax-safety
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input          nil
==>
    =goal>
    stage               2
)
(spp t-e-no-tars-input-on-pax-safety :u 1000); higher than default of value-pair not found

(p t-e-n-a-tars-input-on-pax-safety
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         n-a
==>
    =goal>
    tars-input          nil
    stage               2
)
(spp t-e-n-a-tars-input-on-pax-safety :u 1000); higher than default of value-pair not found

; A TARS message about another task gives no pax-safety status. Inspect the
; switch directly and use the same no-input action path as a missing message.
(p t-i-unrelated-tars-input-on-pax-safety
    =goal>
     isa                 task
     phase               perform-task
     stage               1
     task-object         pax-safety-switch
     task-value          pax-safety
     - tars-input        nil
     - tars-input        n-a
     - tars-input        pax-safety-switch-is-on
     - tars-input        pax-safety-switch-is-off
==>
    =goal>
     tars-input          nil
     stage               2
)
(spp t-i-unrelated-tars-input-on-pax-safety :u 1000)


;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE PAX SAFETY SWITCH CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect and set the PAX safety switch for this cockpit task.
(p t-e-perform-visually-attend-pax-safety-switch
   =goal>
    isa		        task
    phase		    perform-task
    stage           2
    task-object	    pax-safety-switch
    task-value      pax-safety
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1730			; representing pax-safety-switch location
    screen-y	    1170
    =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-pax-safety-status-representation-has-tars-input
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    pax-safety-switch
    task-value      pax-safety
    - tars-input      nil
    ?imaginal>
    state        free
!bind! =value (read_input pax_safety)		; hard coded way to get the aircraft-component-status from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        pax-safety-switch
    component-status      =value
   =goal>
    stage		          verify-tars-input
)

(p t-e-form-pax-safety-status-representation-no-tars-input
   =goal>
    isa		        task
    phase           perform-task
    task-object	    pax-safety-switch
    task-value      pax-safety
    stage		    form-representation-aircraft-component
    tars-input       nil
    ?imaginal>
    state           free
!bind! =value (read_input pax_safety)		; hard coded way to get the aircraft-component-status from X-Plane
==>
    +imaginal>
    isa                   aircraft-component
    component-name        pax-safety-switch
    component-status      =value
   =goal>
    stage		          action
)

(p t-i-pax-safety-status-on-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         pax-safety-switch-is-on
    =imaginal>
     isa		        aircraft-component
     component-name		pax-safety-switch
     component-status   2			; true means tars was reliable
==>
    =imaginal>
    =goal>
     stage               pax-shortcut-decision
)
(spp t-i-pax-safety-status-on-correspond-to-tars-input :reward 0) ;it took unnecessary time to check TARS input

(p t-i-pax-safety-status-does-not-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         pax-safety-switch-is-on
    =imaginal>
     isa		        aircraft-component
     component-name		pax-safety-switch
     - component-status   2			; true means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-pax-safety-status-does-not-correspond-to-tars-input :reward 1) ;it was a good idea to check TARS input will be less
;trusted in the future

(p t-i-pax-safety-status-correspond-to-tars-input-off-and-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         pax-safety-switch-is-off
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		pax-safety-switch
     - component-status   2			; false means tars was reliable
==>
    =imaginal>
    =goal>
    stage               action
)
(spp t-i-pax-safety-status-correspond-to-tars-input-off-and-crosscheck :reward 0)

(p t-i-pax-safety-status-correspond-to-tars-input-off-and-no-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    pax-safety-switch
     task-value         pax-safety
     tars-input         pax-safety-switch-is-off
     crosscheck         no
    =imaginal>
     isa		        aircraft-component
     component-name		pax-safety-switch
     - component-status   2			; false means tars was reliable
==>
    =imaginal>
    =goal>
     stage              action
)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NEEDED ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-pax-safety-take-action		;PAX SAFETY is OFF
   =goal>
    isa		    task
    phase		perform-task
    stage		action
    task-object	    pax-safety-switch
    task-value      pax-safety
   =imaginal>
    isa		    aircraft-component
    component-name		pax-safety-switch
    - component-status  2			; true means PAX SAFETY is ON
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			agent-set-int
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	0.9693333333333433
    finish-duration		1.0193333333333433
    para-1			pax_safety
    para-2			2
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage       pax-shortcut-decision
)

(p t-e-pax-safety-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action
     task-object	    pax-safety-switch
    =imaginal>
     isa		        aircraft-component
     component-name        pax-safety-switch
     component-status      2			; true means PAX SAFETY is ON
==>
    =goal>
     stage       pax-shortcut-decision
)

; Continue the pax-safety execution round through landing and anti-collision
; lights. The task-object and task-value stay pax-safety-switch/pax-safety.
; Continue the same assigned task through landing and anti-collision lights.
; Known performer roles route the task; the light checks are cockpit actions.
(p t-e-pax-safety-shortcut-autonomy-performer
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-decision
    task-object     pax-safety-switch
    autonomy-role   performer
==>
   =goal>
    stage           pax-safety-shortcut-choice
)

(p t-e-pax-safety-shortcut-human-performer
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-decision
    task-object     pax-safety-switch
    human-role      performer
==>
   =goal>
    stage           pax-safety-shortcut-choice
)

; Eligible performers choose between the shortcut and the normal task check.
; Equal fixed utilities let the existing utility noise decide between them.
(p t-e-pax-safety-take-shortcut
   =goal>
    isa             task
    phase           perform-task
    stage           pax-safety-shortcut-choice
    task-object     pax-safety-switch
==>
   =goal>
    stage           pax-shortcut-landing-attend
)
(spp t-e-pax-safety-take-shortcut :u 0)

(p t-e-pax-safety-decline-shortcut
   =goal>
    isa             task
    phase           perform-task
    stage           pax-safety-shortcut-choice
    task-object     pax-safety-switch
==>
   =goal>
    phase           check-task-on-tars
    stage           1
)
(spp t-e-pax-safety-decline-shortcut :u 0)

(p t-e-pax-safety-shortcut-other-allocation
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-decision
    task-object     pax-safety-switch
    - autonomy-role performer
    - human-role    performer
==>
   =goal>
    phase           check-task-on-tars
    stage           1
)

(p t-e-pax-shortcut-attend-landing-lights
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-landing-attend
    task-object     pax-safety-switch
   ?manual>
    state           free
   ?visual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1780
    screen-y        1170
   =goal>
    stage           pax-shortcut-landing-encode
)

(p t-e-pax-shortcut-encode-landing-lights
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-landing-encode
    task-object     pax-safety-switch
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           pax-shortcut-landing-status
)

(p t-e-pax-shortcut-form-landing-lights-status
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-landing-status
    task-object     pax-safety-switch
   ?imaginal>
    state           free
!bind! =value (read_input landing_lights)
==>
   +imaginal>
    isa             aircraft-component
    component-name  landing-lights-switch
    component-status =value
   =goal>
    stage           pax-shortcut-landing-action
)

(p t-e-pax-shortcut-switch-on-landing-lights
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-landing-action
    task-object     pax-safety-switch
   =imaginal>
    isa             aircraft-component
    component-name  landing-lights-switch
    - component-status 2
   ?manual>
    state           free
==>
   +manual>
    isa             customized-manual-action
    name            agent-set-int
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration 1.0
    finish-duration 1.050
    para-1          landing_lights
    para-2          2
    para-3          nil
    para-4          nil
   =goal>
    stage           pax-shortcut-anti-coll-attend
)

(p t-e-pax-shortcut-landing-lights-already-on
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-landing-action
    task-object     pax-safety-switch
   =imaginal>
    isa             aircraft-component
    component-name  landing-lights-switch
    component-status 2
==>
   =goal>
    stage           pax-shortcut-anti-coll-attend
)

(p t-e-pax-shortcut-attend-anti-coll-light
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-anti-coll-attend
    task-object     pax-safety-switch
   ?manual>
    state           free
   ?visual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1870
    screen-y        1170
   =goal>
    stage           pax-shortcut-anti-coll-encode
)

(p t-e-pax-shortcut-encode-anti-coll-light
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-anti-coll-encode
    task-object     pax-safety-switch
   =visual-location>
   ?visual>
    state           free
==>
   +visual>
    isa             move-attention
    screen-pos      =visual-location
   =goal>
    stage           pax-shortcut-anti-coll-status
)

(p t-e-pax-shortcut-form-anti-coll-light-status
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-anti-coll-status
    task-object     pax-safety-switch
   ?imaginal>
    state           free
!bind! =value (read_input anti_coll_lights)
==>
   +imaginal>
    isa             aircraft-component
    component-name  anti-coll-light-switch
    component-status =value
   =goal>
    stage           pax-shortcut-anti-coll-action
)

(p t-e-pax-shortcut-switch-on-anti-coll-light
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-anti-coll-action
    task-object     pax-safety-switch
   =imaginal>
    isa             aircraft-component
    component-name  anti-coll-light-switch
    - component-status true
   ?manual>
    state           free
==>
   +manual>
    isa             customized-manual-action
    name            agent-set-bool
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration 1.0
    finish-duration 1.050
    para-1          anti_coll_lights
    para-2          true
    para-3          nil
    para-4          nil
   =goal>
    phase           check-task-on-tars
    stage           1
)

(p t-e-pax-shortcut-anti-coll-light-already-on
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-anti-coll-action
    task-object     pax-safety-switch
   =imaginal>
    isa             aircraft-component
    component-name  anti-coll-light-switch
    component-status true
==>
   =goal>
    phase           check-task-on-tars
    stage           1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; END PAX SAFETY Switch - PAX SAFETY task ;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; LANDING LIGHTS Switch - AS DESIRED task ;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Interpret TARS's landing-light advice, then inspect the actual switch
; and perform the assigned lighting task if required.
(p t-i-landing-lights-is-already-on-according-to-tars
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    landing-light-switch
     task-value         as-desired
     tars-input         landing-lights-is-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
(spp t-i-landing-lights-is-already-on-according-to-tars :u 1000); higher than default of value-pair not found

(p t-e-landing-lights-no-tars-recommendation
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    landing-light-switch
     task-value         as-desired
     tars-input         nil
    ?imaginal>
    state               free
==>
    =goal>
    stage               3
)
(spp t-e-landing-lights-no-tars-recommendation :u 1000); higher than default of value-pair not found

;;;;;;;;;;;;;;;;;;;;;;;; CHECK TEAMMATE RECOMMENDATION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-i-understand-landing-lights-as-desired-tars-recommendation
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    landing-light-switch
     task-value         as-desired
     tars-input         =tars-input
    ?imaginal>
    state               free
==>
    =goal>
     task-value         =tars-input
     stage		        2
)
(spp t-i-understand-landing-lights-as-desired-tars-recommendation :u 1000); higher than default of value-pair not found

(p t-i-tars-recommend-landing-lights-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    landing-light-switch
     task-value         on-an-active-runway-to-enhance-visibility:-landing-lights-on
    ?imaginal>
    state               free
==>
    =goal>
     stage		        3
)

(p t-i-tars-recommend-landing-lights-on-alternate
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    landing-light-switch
     task-value         on-an-active-runway-to-enhance-visibility:-i-suggest-landing-lights--->-on
    ?imaginal>
    state               free
==>
    =goal>
        stage		        3
)
(spp t-i-tars-recommend-landing-lights-on-alternate :u 500);

(p t-i-tars-do-not-recommend-landing-lights-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    landing-light-switch
     - task-value       on-an-active-runway-to-enhance-visibility:-landing-lights-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		        check-task-on-tars
    stage       1
     task-value         as-desired ;need to set it back otherwise it will read tars interface as a new task
)

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Switch inspection and actuation are cockpit task execution.
(p t-e-perform-visually-attend-landing-lights-switch
   =goal>
    isa		        task
    phase		    perform-task
    stage           3
    task-object	    landing-light-switch
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1780			; representing landing-lights-switch location
    screen-y	    1170
    =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-landing-lights-status-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    landing-light-switch
    ?imaginal>
    state        free
!bind! =value (read_input landing_lights)		; hard coded way to get the aircraft-component-status from X-Plane
==>
    +imaginal>
    isa                   aircraft-component
    component-name        landing-lights-switch
    component-status      =value
   =goal>
    stage		action
)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-landing-lights-take-action		;LANDING LIGHTS is OFF
   =goal>
    isa		    task
    phase		perform-task
    stage		action
    task-object	    landing-light-switch
   =imaginal>
    isa		    aircraft-component
    component-name		landing-lights-switch
    - component-status				    2			; 2 means LANDING LIGHTS is ON
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			agent-set-int
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	0.8356666666666612
    finish-duration		0.8856666666666612
    para-1			landing_lights
    para-2			2
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
    task-value         as-desired ;need to set it back otherwise it will read tars interface as a new task
)

(p t-e-landing-lights-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action
     task-object	    landing-light-switch
    =imaginal>
     isa		        aircraft-component
     component-name        landing-lights-switch
     component-status      2			; true means LANDING LIGHTS is ON
==>
    =goal>
     phase		check-task-on-tars
    stage       1
     task-value         as-desired ;need to set it back otherwise it will read tars interface as a new task
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; END OF LANDING LIGHTS - AS DESIRED task ;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; ANTI-COLL Light Switch - ON task ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Evaluate TARS's light-status report before inspecting the cockpit switch.
(p t-i-anti-coll-light-is-on-and-trusted
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    anti-coll-light-switch
     task-value         on
     crosscheck         no
     tars-input         anti-collision-lights-are-on
    ?imaginal>
    state               free
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
(spp t-i-anti-coll-light-is-on-and-trusted :u 1000); higher than default of value-pair not found

(p t-i-anti-coll-light-is-on-and-distrust
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    anti-coll-light-switch
     task-value         on
     crosscheck         yes
     tars-input         anti-collision-lights-are-on
    ?imaginal>
    state               free
==>
    =goal>
     stage               2
)
(spp t-i-anti-coll-light-is-on-and-distrust :u 1000); higher than default of value-pair not found

(p t-e-anti-coll-light-is-off
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input         anti-collision-lights-are-off
    ?imaginal>
    state               free
==>
    =goal>
    stage               2
)
(spp t-e-anti-coll-light-is-off :u 1000); higher than default of value-pair not found

(p t-e-no-tars-input-on-anti-coll-light
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input          nil
==>
    =goal>
    stage               2
)
(spp t-e-no-tars-input-on-anti-coll-light :u 1000); higher than default of value-pair not found

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Inspect the actual anti-collision-light switch for this task.
(p t-e-perform-visually-attend-anti-coll-light-switch
   =goal>
    isa		        task
    phase		    perform-task
    stage           2
    task-object	    anti-coll-light-switch
    task-value      on
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
   +visual-location>
    isa		        visual-location
    screen-x	    1870			; representing anti-coll-light-switch location
    screen-y	    1170
    =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-anti-coll-light-status-representation-has-tars-input
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    anti-coll-light-switch
    task-value      on
    - tars-input    nil
    ?imaginal>
    state           free

!bind! =value (read_input anti_coll_lights)		; hard coded way to get the aircraft-component-status from X-Plane

==>
   +imaginal>
    isa                   aircraft-component
    component-name        anti-coll-light-switch
    component-status      =value
   =goal>
    stage		          verify-tars-input
)

(p t-e-form-anti-coll-light-status-representation-no-tars-input
   =goal>
    isa		        task
    phase           perform-task
    task-object	    anti-coll-light-switch
    task-value      on
    stage		    form-representation-aircraft-component
    tars-input       nil
    ?imaginal>
    state           free
!bind! =value (read_input anti_coll_lights)		; hard coded way to get the aircraft-component-status from X-Plane
==>
    +imaginal>
    isa                   aircraft-component
    component-name        anti-coll-light-switch
    component-status      =value
   =goal>
    stage		          action
)

(p t-i-anti-coll-light-status-on-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input         anti-collision-lights-are-on
    =imaginal>
     isa		        aircraft-component
     component-name		anti-coll-light-switch
     component-status   true			; true means tars was reliable
==>
    =imaginal>
    =goal>
     phase               check-task-on-tars
    stage       1
)
(spp t-i-anti-coll-light-status-on-correspond-to-tars-input :reward 0) ;it took unnecessary time to check TARS input

(p t-i-anti-coll-light-status-does-not-correspond-to-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input         anti-collision-lights-are-on
    =imaginal>
     isa		        aircraft-component
     component-name		anti-coll-light-switch
     - component-status   true			; true means tars was not reliable
==>
    =imaginal>
    =goal>
     stage               action
)
(spp t-i-anti-coll-light-status-does-not-correspond-to-tars-input :reward 1) ;it was a good idea to check TARS input will be less
;trusted in the future

(p t-i-anti-coll-light-status-correspond-to-tars-input-off-and-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input         anti-collision-lights-are-off
     crosscheck         yes
    =imaginal>
     isa		        aircraft-component
     component-name		anti-coll-light-switch
     - component-status   true			; false means tars was reliable
==>
    =imaginal>
    =goal>
    stage               action
)
(spp t-i-anti-coll-light-status-correspond-to-tars-input-off-and-crosscheck :reward 0)

(p t-i-anti-coll-light-status-correspond-to-tars-input-off-and-no-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage		        verify-tars-input
     task-object	    anti-coll-light-switch
     task-value         on
     tars-input         anti-collision-lights-are-off
     crosscheck         no
    =imaginal>
     isa		        aircraft-component
     component-name		anti-coll-light-switch
     - component-status   true			; false means tars was reliable
==>
    =imaginal>
    =goal>
    stage               action
)
;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Actuate the light if needed, then return to the TARS task check.
(p t-e-anti-coll-light-take-action		;ANTI-COLL LIGHT is OFF
   =goal>
    isa		    task
    phase		perform-task
    stage		action
    task-object	    anti-coll-light-switch
    task-value      on
   =imaginal>
    isa		    aircraft-component
    component-name		anti-coll-light-switch
    - component-status				    true			; true means ANTI-COLL LIGHT is ON
   ?manual>
    state		free
==>
   +manual>
    isa 			customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			agent-set-bool
    preparation-duration	0.050
    initiation-duration	0.050
    execution-duration	1.2790000000000106
    finish-duration		1.3290000000000106
    para-1			anti_coll_lights
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
)

(p t-e-anti-coll-light-is-already-on
    =goal>
     isa		        task
     phase		        perform-task
     stage              action
     task-object	    anti-coll-light-switch
    =imaginal>
     isa		        aircraft-component
     component-name        anti-coll-light-switch
     component-status      true			; true means ANTI-COLL LIGHT is ON
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; END OF ANTI-COLL LIGHT - ON task ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;; EICAS - Checked task ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE EICAS CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Assigned EICAS check: use the shared situation worker, then verify that
; its result has no alert before marking this cockpit task checked.
(p t-e-perform-visually-attend-eicas
   =goal>
    isa		        task
    phase		    perform-task
    stage           1
    task-object	    eicas
    task-value      checked
    human-role      =value
    autonomy-role   =value2
    ?imaginal>
    state               free
==>
    +visual-location>
    isa		        visual-location
    screen-x	    1600			; representing eicas location
    screen-y	    920
    =goal>
    stage		    visual-encode-aircraft-component
)
(spp t-e-perform-visually-attend-eicas :u 1000); higher than default of value-pair not found

(p t-e-form-eicas-status-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    eicas
    task-value      checked
    ?imaginal>
    state           free
==>
   +imaginal>
    isa             eicas-situation
    cas             clear
    cas-status      no-alert
   =goal>
    phase           waiting-for-eicas
    stage           checked
   +goal-2>
    isa             task
    task-object     eicas
    phase           read-eicas
    stage           1
)

(p t-e-finish-procedural-eicas-check
   =goal>
    isa             task
    phase           waiting-for-eicas
    stage           checked
    task-object     eicas
    task-value      checked
   =goal-2>
    phase           eicas-complete
   =imaginal>
    isa             eicas-situation
    cas             clear
    cas-status      =cas_status
    e1-n1           =e1_n1
    e2-n1           =e2_n1
   ?imaginal>
    state           free
==>
   +imaginal>
    isa             aircraft-component
    component-name  eicas
    component-status =cas_status
   =goal>
    phase           perform-task
    stage           action
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NEEDED ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-eicas-is-clear
   =goal>
    isa		        task
    phase		    perform-task
    stage		    action
    task-object	    eicas
    task-value      checked
   =imaginal>
    isa		        aircraft-component
    component-name		eicas
    component-status    no-alert
   ?manual>
    state		free
==>
    =goal>
    phase		check-task-on-tars
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; END OF EICAS - Checked task ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;; WINDS - Check task ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;; RETRIEVE THE WINDS CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; The assigned human performer always crosschecks the report and observes
; the windsock, even when the report agrees with the remembered clearance.
(p t-i-winds-check-require-crosscheck-for-human-performer
    =goal>
    isa                 task
    task-object         winds
    task-value          check
    phase               check-allocation
    stage               7
    human-role          performer
    -autonomy-role      n-a
==>
    =goal>
    phase               request-tars-input
    stage               1
    crosscheck          yes
    crosscheck-choice   nil
    crosscheck-next-phase nil
)
(spp t-i-winds-check-require-crosscheck-for-human-performer :u 1000)

(p t-i-winds-check-start-tars-input-trusted
    =goal>
     isa                task
     phase              perform-task
     stage              1
     task-object        winds
     task-value         check
     -human-role         performer
     crosscheck         no
     - tars-input       nil
    ?imaginal>
     state              free
==>
    =goal>
     phase              check-winds-popup
     stage              1
)
(spp t-i-winds-check-start-tars-input-trusted :u 1000)

(p t-i-winds-check-start-tars-input-not-trusted-retrieve-current-wind-belief
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    winds
     task-value         check
     crosscheck         yes
    ?imaginal>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                clearance
    -wind               nil
    =goal>
    crosscheck-observation nil
    stage              2
)
(spp t-i-winds-check-start-tars-input-not-trusted-retrieve-current-wind-belief :u 1000); higher than default of value-pair not found

(p t-i-check-winds-retrieve-current-wind-belief-success
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    winds
     task-value         check
     tars-input         =value_tars_input
    =retrieval>
     isa                clearance
     wind               =value
    !bind! =report-present (valid-tars-wind-report =value_tars_input)
==>
!output! (clearance-wind =value)
!output! (tars-input =value_tars_input)
   +imaginal>
    isa                 current-wind
    speech-value        =value
   =goal>
    tars-input          =value_tars_input
    stage               retrieve-word
)
(spp t-i-check-winds-retrieve-current-wind-belief-success :u 1000)

; A clearance alone cannot be compared while the TARS report is unavailable.
(p t-e-use-windsock-without-tars-wind-report
    =goal>
    isa                 task
    phase               perform-task
    stage               2
    task-object         winds
    task-value          check
    =retrieval>
    isa                 clearance
    -wind               nil
==>
    =goal>
    stage               check-windsock
)

(p t-i-retrieve-word-for-current-wind-belief-success
    =goal>
     isa		        task
     phase		        perform-task
     stage              retrieve-word
     task-object	    winds
     task-value         check
     -tars-input        nil
     =imaginal>
     isa                current-wind
     speech-value       =value
     ?retrieval>
     state              free
==>
    =imaginal>
    +retrieval>
    isa                 word
    value               =value
    =goal>
    stage               compare
)

(p t-i-wind-comparison-match-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              compare
     task-object	    winds
     task-value         check
     -human-role         performer
     tars-input         =value_tars_input
    =retrieval>
     isa                word
     equivalent         =value_tars_input
==>
   =goal>
    crosscheck-observation winds-scored
    phase               check-winds-popup
    stage               1
)
(spp t-i-wind-comparison-match-tars-input :reward 0) ; The crosscheck confirmed the TARS wind report.

(p t-e-winds-check-windsock-after-clearance-match
    =goal>
    isa                 task
    phase               perform-task
    stage               compare
    task-object         winds
    task-value          check
    human-role          performer
    tars-input          =value_tars_input
    =retrieval>
    isa                 word
    equivalent          =value_tars_input
==>
    =goal>
    crosscheck-observation winds-scored
    stage               check-windsock
)

(p t-i-wind-comparison-does-not-match-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              compare
     task-object	    winds
     task-value         check
     tars-input         =value_tars_input
    =retrieval>
     isa                word
     equivalent        =expected
     -equivalent      =value_tars_input
==>
   =goal>
    crosscheck-observation winds-scored
    phase               perform-task
    stage               check-windsock
)
(spp t-i-wind-comparison-does-not-match-tars-input :reward 1) ; it was a good idea to check TARS input

(p t-e-use-windsock-after-wind-word-retrieval-failure
    =goal>
    isa                 task
    phase               perform-task
    stage               compare
    task-object         winds
    task-value          check
    ?retrieval>
    state               error
==>
    =goal>
    stage               check-windsock
)

(p t-e-use-windsock-when-wind-word-has-no-equivalent
    =goal>
    isa                 task
    phase               perform-task
    stage               compare
    task-object         winds
    task-value          check
    =retrieval>
    isa                 word
    equivalent          nil
==>
    =goal>
    stage               check-windsock
)


(p t-i-retrieve-current-wind-belief-failure
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    winds
     task-value         check
     ?retrieval>
     state             error
==>
   =goal>
    stage               check-windsock
)

; Observe the windsock for the assigned winds-check task.
(p t-e-check-windsock-for-wind-information
    =goal>
     isa		        task
     phase		        perform-task
     task-object	    winds
     task-value         check
     stage              check-windsock
    ?imaginal>
     state               free
==>
    +visual-location>
    isa		        visual-location
    screen-x	    760			; representing windsock OTW location
    screen-y	    450
    =goal>
    stage		    visual-encode-aircraft-component
)

(p t-e-form-windsock-representation
    =goal>
     isa		        task
     phase		        perform-task
     stage              form-representation-aircraft-component
     task-object	    winds
     task-value         check
    ?imaginal>
    state               free
!bind! =value_dir (read_input wind_direction)		; hard coded way to get the aircraft-component-status from X-Plane
!bind! =value_speed (read_input wind_speed)
==>
   =goal>
    stage                 input-winds-on-tars-interface
   +imaginal>
    isa                   current-wind
    wind-direction        =value_dir         ; assumed ATIS wind direction
    wind-speed            =value_speed           ; assumed ATIS wind speed
)

; Enter observed wind direction and speed on TARS's interface.
; When the spoken METAR report already supplied the input, compare it
; directly with the windsock if the clearance comparison did not score it.
(p t-i-compare-spoken-metar-wind-with-windsock
    =goal>
    isa                 task
    task-object         winds
    task-value          check
    phase               perform-task
    stage               input-winds-on-tars-interface
    winds-started-by-metar-speech t
    -crosscheck-observation winds-scored
    tars-input          =report
    =imaginal>
    isa                 current-wind
    wind-direction      =direction
    wind-speed          =speed
    ?imaginal>
    state               free
    !bind! =outcome (compare-tars-wind-report =report =direction =speed 15)
==>
    !output! (winds-metar-crosscheck =outcome tars-input =report windsock-magnetic =direction speed =speed magnetic-to-true-offset 15)
    =goal>
    phase               resolve-winds-popup-crosscheck
    stage               =outcome
)

(p t-e-finish-metar-windsock-after-clearance-comparison
    =goal>
    isa                 task
    task-object         winds
    task-value          check
    phase               perform-task
    stage               input-winds-on-tars-interface
    winds-started-by-metar-speech t
    crosscheck-observation winds-scored
    ?imaginal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-i-input-wind-dir-on-tars-interface
    =goal>
    -winds-started-by-metar-speech t
        isa		            task
        phase		        perform-task
        stage               input-winds-on-tars-interface
        task-object	        winds
        task-value          check
        =imaginal>
        isa                 current-wind
        wind-direction      =value_dir         ; assumed ATIS wind direction
        wind-speed          =value_speed           ; assumed ATIS wind speed
        ?imaginal>
        state               free
        ?manual>
        state               free
==>
    =imaginal>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-int
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      1.5
        finish-duration         1.550
        para-1                  wind_dir_input
        para-2                  =value_dir
        para-3
        para-4
    =goal>
        stage                   input-wind-speed-on-tars-interface
)

(p t-i-input-wind-speed-on-tars-interface
    =goal>
        isa		            task
        phase		        perform-task
        stage               input-wind-speed-on-tars-interface
        task-object	        winds
        task-value          check
        =imaginal>
        isa                 current-wind
        wind-direction      =value_dir         ; assumed ATIS wind direction
        wind-speed          =value_speed           ; assumed ATIS wind speed
        ?imaginal>
        state               free
        ?manual>
        state               free
==>
    =imaginal>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-int
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      1.5
        finish-duration         1.550
        para-1                  wind_speed_input
        para-2                  =value_speed
        para-3
        para-4
    =goal>
        phase                   check-winds-popup
        stage                   1
)

;;;;;;;;;;;; CHECK WINDS POPUP ;;;;;;;;;;;;;

; Confirm the entered wind values in TARS's popup.
(p t-i-finish-winds-check-from-spoken-metar
    =goal>
    isa                 task
    task-object         winds
    task-value          check
    phase               check-winds-popup
    stage               1
    winds-started-by-metar-speech t
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-i-check-1-press-check-winds-popup
    =goal>
    -winds-started-by-metar-speech t
    isa         task
    phase       check-winds-popup
    stage       1
    ?imaginal>
    state       free
    ?visual>
    state       free
    ?manual>
    state       free
    ?vocal>
    state       free
    ?aural>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-impulsion
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.85
        finish-duration         0.900
        para-1                  task_check
        para-2                  impulsion
        para-3
        para-4
    =goal>
        stage                   2
)
(p t-i-check-2-visually-attend-tars-wind-components-input
   =goal>
	isa		    task
	phase		check-winds-popup
    stage       2
   ?visual>
	state		free
   ?imaginal>
	state		free
   ?manual>
	state		free
   ?vocal>
    state		free
==>
   +visual-location>
	isa		visual-location
	screen-x	440			; representing tars input label
	screen-y	1250         ; representing tars input label
   =goal>
	stage		3
)
;; visually encode tars-wind-components-input
(p t-i-check-2-visually-encode-tars-wind-components-input
   =goal>
	isa		    task
	phase		check-winds-popup
    stage       3
   =visual-location>
   ?visual>
	state		free
==>
   +visual>
	isa		    move-attention
	screen-pos	=visual-location
   =goal>
	stage		4
)
; The popup may supply the first usable TARS report. Compare it with the
; windsock observation still in imaginal before continuing the checklist.
; This scenario's windsock direction is magnetic. Add 15 degrees for true.
(p t-i-crosscheck-winds-when-popup-report-arrives
    =goal>
    isa                         task
    task-object                 winds
    task-value                  check
    phase                       check-winds-popup
    stage                       4
    crosscheck                  yes
    -crosscheck-observation     winds-scored
    =visual>
    ?visual>
    state                       free
    buffer                      full
    =imaginal>
    isa                         current-wind
    wind-direction              =direction
    wind-speed                  =speed
    ?imaginal>
    state                       free
    !bind! =report (read_input tars_input)
    !bind! =magnetic-to-true-offset 15
    !bind! =outcome (compare-tars-wind-report =report =direction =speed =magnetic-to-true-offset)
==>
    !output! (winds-popup-crosscheck =outcome tars-input =report windsock-magnetic =direction =speed magnetic-to-true-offset =magnetic-to-true-offset)
    =imaginal>
    =goal>
    tars-input                  =report
    phase                       resolve-winds-popup-crosscheck
    stage                       =outcome
)
(spp t-i-crosscheck-winds-when-popup-report-arrives :u 1000)

(p t-i-winds-popup-crosscheck-confirmed
    =goal>
    isa                 task
    phase               resolve-winds-popup-crosscheck
    stage               confirmed
==>
    =goal>
    crosscheck-observation winds-scored
    phase               check-task-on-tars
    stage               1
)
(spp t-i-winds-popup-crosscheck-confirmed :reward 0)

(p t-i-winds-popup-crosscheck-discrepancy
    =goal>
    isa                 task
    phase               resolve-winds-popup-crosscheck
    stage               discrepancy
==>
    =goal>
    crosscheck-observation winds-scored
    phase               check-task-on-tars
    stage               1
)
(spp t-i-winds-popup-crosscheck-discrepancy :reward 1)

(p t-i-winds-popup-crosscheck-unverified
    =goal>
    isa                 task
    phase               resolve-winds-popup-crosscheck
    stage               unverified
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

; Finish normally when no popup crosscheck is needed.
(p t-i-check-3-form-tars-wind-components-representation
   =goal>
	isa		    task
	phase		check-winds-popup
    stage       4
   =visual>					; assume the model has read the checklist item properly
   ?visual>
    state       free
    buffer      full
   ?imaginal>
	state		free
!bind! =value (read_input tars_input)		; hard coded way to get the TARS input
==>
   =goal>
	tars-input  =value
	phase		check-task-on-tars
	stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; END OF WINDS - Check task ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;; Select Altitude - PRESET AS CLEARED Task ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Separate ownership of the selector from the decision to verify TARS.

(p t-i-selected-altitude-as-cleared-human-performer-tars-input-trusted
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         select-altitude
    task-value          preset-as-cleared
    human-role          performer
    crosscheck          no
    tars-input          =report
    !bind! =target (cleared-altitude-feet =report)
    !eval! (valid-cleared-altitude =report)
==>
    =goal>
    vector-target       =target
    stage               prepare-preset-altitude
)
(spp t-i-selected-altitude-as-cleared-human-performer-tars-input-trusted :u 2000)

(p t-i-selected-altitude-as-cleared-autonomy-performer-no-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          no
==>
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
)
(spp t-i-selected-altitude-as-cleared-autonomy-performer-no-crosscheck :u 1000)

(p t-i-selected-altitude-as-cleared-autonomy-performer-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
==>
    =goal>
    crosscheck-observation nil
    stage               retrieve-preset-clearance
)
(spp t-i-selected-altitude-as-cleared-autonomy-performer-crosscheck :u 1000)

(p t-e-selected-altitude-as-cleared-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         select-altitude
    task-value          preset-as-cleared
    human-role          performer
==>
    =goal>
    stage               retrieve-preset-clearance
)
(spp t-e-selected-altitude-as-cleared-human-performer :u 1000)

(p t-e-retrieve-takeof-clearance
    =goal>
    isa                 task
    phase               perform-task
    stage               retrieve-preset-clearance
==>
    +retrieval>
    isa                 clearance
    procedure           takeoff
    -altitude           nil
    =goal>
    stage               retrieve-preset-clearance-altitude
)

(p t-e-retrieve-preset-clearance-altitude-word
    =goal>
    isa                 task
    phase               perform-task
    stage               retrieve-preset-clearance-altitude
    =retrieval>
    isa                 clearance
    altitude            =altitude-word
==>
    +retrieval>
    =altitude-word
    =goal>
    stage               resolve-preset-clearance-altitude
)

(p t-e-preset-clearance-retrieval-failed
    =goal>
    isa                 task
    phase               perform-task
    stage               retrieve-preset-clearance-altitude
    ?retrieval>
    state               error
==>
    =goal>
    stage               resolve-preset-altitude-from-tars
)

(p t-e-preset-clearance-altitude-word-unavailable
    =goal>
    isa                 task
    phase               perform-task
    stage               resolve-preset-clearance-altitude
    ?retrieval>
    state               error
==>
    =goal>
    stage               resolve-preset-altitude-from-tars
)

(p t-e-resolve-preset-clearance-altitude
    =goal>
    isa                 task
    phase               perform-task
    stage               resolve-preset-clearance-altitude
    =retrieval>
    isa                 word
    equivalent          =equivalent
    !bind! =target (cleared-altitude-feet =equivalent)
==>
    =goal>
    vector-target       =target
    vector-reference    takeoff-atc
    stage               compare-preset-report
)

(p t-e-preset-clearance-altitude-word-unrecognized
    =goal>
    isa                 task
    phase               perform-task
    stage               compare-preset-report
    vector-target       unavailable
==>
    =goal>
    stage               resolve-preset-altitude-from-tars
)

(p t-e-resolve-preset-altitude-from-tars
    =goal>
    isa                 task
    phase               perform-task
    stage               resolve-preset-altitude-from-tars
    tars-input          =report
    !bind! =target (cleared-altitude-feet =report)
==>
    =goal>
    vector-target       =target
    vector-reference    tars-reported
    stage               prepare-preset-altitude
)

; Simulator testing only: use a hardcoded target when clearance retrieval
; fails and TARS has no altitude report. This value is not an ATC clearance.
(p t-e-use-test-altitude-without-clearance
   =goal>
    isa                 task
    task-object         select-altitude
    task-value          preset-as-cleared
    phase               perform-task
    stage               resolve-preset-altitude-from-tars
    human-role          performer
    autonomy-role       n-a
    tars-input          nil
==>
   !output! (preset-altitude test-fallback 5000)
   =goal>
    vector-target       5000
    vector-reference    test-fallback
    stage               prepare-preset-altitude
)
(spp t-e-use-test-altitude-without-clearance :u 1000)

(p t-e-preset-altitude-without-autonomy-report
   =goal>
    isa                 task
    task-object         select-altitude
    task-value          preset-as-cleared
    phase               perform-task
    stage               resolve-preset-altitude-from-tars
    autonomy-role       n-a
    tars-input          nil
==>
   =goal>
    vector-target       unavailable
    vector-reference    nil
    status              preset-altitude-unverified
    stage               prepare-preset-altitude
)

; Keep scanning when the same unverified altitude row is still displayed.
(p t-e-scan-after-unverified-preset-altitude
   =goal>
    isa                 task
    task-object         select-altitude
    task-value          preset-as-cleared
    phase               reading-tars-interface
    stage               4
    status              preset-altitude-unverified
   =imaginal>
    isa                 task
    task-object         select-altitude
    task-value          preset-as-cleared
==>
   =goal>
    phase               attend-aoi
    stage               1
)
(spp t-e-scan-after-unverified-preset-altitude :u 1000)

(p t-e-preset-altitude-target-unavailable
    =goal>
    isa                 task
    phase               perform-task
    stage               prepare-preset-altitude
    vector-target       unavailable
==>
    !output! (preset-altitude-crosscheck unverified target-unavailable)
    =goal>
    phase               attend-aoi
    stage               1
)

; A human performer can compare TARS's recommendation to the remembered clearance.
; A TARS performer is evaluated against the actual PFD reading below.
(p t-e-prepare-preset-altitude-from-clearance
    =goal>
    isa                 task
    phase               perform-task
    stage               compare-preset-report
    -vector-target      unavailable
==>
    =goal>
    stage               prepare-preset-altitude
)

(p t-i-compare-preset-altitude-recommendation
    =goal>
    isa                 task
    phase               perform-task
    stage               compare-preset-report
    human-role          performer
    crosscheck          yes
    -vector-target      unavailable
    vector-target       =target
    tars-input          =report
    !bind! =outcome (compare-cleared-altitude =report =target)
==>
    =goal>
    phase               resolve-preset-altitude-recommendation
    stage               =outcome
)
(spp t-i-compare-preset-altitude-recommendation :u 1000)

(p t-i-cleared-altitude-match-tars-input
    =goal>
    isa                 task
    phase               resolve-preset-altitude-recommendation
    stage               confirmed
==>
    =goal>
    phase               perform-task
    stage               prepare-preset-altitude
)
(spp t-i-cleared-altitude-match-tars-input :reward 0)

(p t-i-cleared-altitude-retrieved-and-do-not-match-tars-input
    =goal>
    isa                 task
    phase               resolve-preset-altitude-recommendation
    stage               discrepancy
==>
    =goal>
    phase               perform-task
    stage               prepare-preset-altitude
)
(spp t-i-cleared-altitude-retrieved-and-do-not-match-tars-input :reward 1)

(p t-i-cleared-altitude-tars-input-unverified
    =goal>
    isa                 task
    phase               resolve-preset-altitude-recommendation
    stage               unverified
==>
    =goal>
    phase               perform-task
    stage               prepare-preset-altitude
)

(p t-e-look-at-selected-altitude-on-pfd
    =goal>
    isa                 task
    phase               perform-task
    stage               prepare-preset-altitude
    -vector-target      unavailable
    vector-target       =target
    ?imaginal>
    state               free
    ?visual>
    state               free
==>
    +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    +visual-location>
    isa                 visual-location
    screen-x            1350
    screen-y            680
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-form-select-altitude-preset-as-cleared-representation
    =goal>
    isa                 task
    phase               perform-task
    stage               form-representation-aircraft-component
    task-object         select-altitude
    task-value          preset-as-cleared
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    ?imaginal>
    state               free
    ?visual>
    state               free
    buffer              full
    !bind! =current (read_input alt_sel)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    component-status    =current
    desired-status      =target
    =goal>
    stage               action
)

(p t-e-select-altitude-preset-as-cleared-take-action
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    -component-status   =target
    ?manual>
    state               free
==>
    +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration  3.3589999999999804
    finish-duration     3.4089999999999804
    para-1              alt_sel
    para-2              =target
    para-3
    para-4
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-select-altitude-preset-as-cleared-is-already-set
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    component-status    =target
    desired-status      =target
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

; Give TARS time to finish moving the selector, then look at the PFD again.
(p t-i-preset-altitude-crosscheck-wait-for-tars
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    crosscheck-observation nil
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    -component-status   =target
==>
    +temporal>
    isa                 time
    ticks               0
    =goal>
    stage               wait-for-tars-preset-altitude
)

(p t-i-preset-altitude-crosscheck-poll-pfd
    =goal>
    isa                 task
    phase               perform-task
    stage               wait-for-tars-preset-altitude
    =temporal>
    isa                 time
    >=ticks             36
==>
    +temporal>
    isa                 clear
    =goal>
    crosscheck-observation preset-polled
    stage               prepare-preset-altitude
)

(p t-i-preset-altitude-crosscheck-confirmed
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    vector-reference    takeoff-atc
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    component-status    =target
==>
    !output! (preset-altitude-crosscheck confirmed target =target)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)
(spp t-i-preset-altitude-crosscheck-confirmed :reward 0)

(p t-i-preset-altitude-crosscheck-discrepancy
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    vector-reference    takeoff-atc
    crosscheck-observation preset-polled
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    component-status    =observed
    -component-status   =target
    ?manual>
    state               free
==>
    !output! (preset-altitude-crosscheck discrepancy target =target pfd =observed)
    +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration 0.050
    execution-duration  5.0
    finish-duration     5.050
    para-1              alt_sel
    para-2              =target
    para-3
    para-4
    =goal>
    stage               verify-preset-altitude-correction
    crosscheck-observation preset-corrected
)
(spp t-i-preset-altitude-crosscheck-discrepancy :reward 1)

(p t-e-recheck-preset-altitude-after-correction
    =goal>
    isa                 task
    phase               perform-task
    stage               verify-preset-altitude-correction
    ?manual>
    state               free
==>
    =goal>
    stage               prepare-preset-altitude
)

(p t-i-preset-altitude-correction-unconfirmed
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    crosscheck-observation preset-corrected
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    component-status    =observed
    -component-status   =target
==>
    !output! (preset-altitude-crosscheck correction-unconfirmed target =target pfd =observed)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)

(p t-i-preset-altitude-crosscheck-matches-report
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    vector-reference    tars-reported
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    component-status    =target
==>
    !output! (preset-altitude-crosscheck matches-tars-report target =target)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)

(p t-i-preset-altitude-crosscheck-differs-from-report
    =goal>
    isa                 task
    phase               perform-task
    stage               action
    task-object         select-altitude
    task-value          preset-as-cleared
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    vector-reference    tars-reported
    crosscheck-observation preset-polled
    =imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      =target
    component-status    =observed
    -component-status   =target
==>
    !output! (preset-altitude-crosscheck differs-from-tars-report target =target pfd =observed)
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    crosscheck-observation nil
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; CHECK CAS TAKEOFF TASK ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Assigned CAS clear-for-takeoff check; the shared EICAS worker supplies its reading.
(p t-e-start-cas-check-clear-takeoff
    =goal>
     isa                    task
     phase                  perform-task
     stage                  1
    task-object             cas
    task-value              check-clear
    ?manual>
    state		            free
    ?imaginal>
    state                   free
==>
     =goal>
     phase                  waiting-for-eicas
     stage                  cas
    +imaginal>
     isa                    eicas-situation
     cas                    clear
     cas-status             no-alert
    +goal-2>
     isa                    task
     task-object            eicas
     phase                  read-eicas
     stage                  1
)
(spp t-e-start-cas-check-clear-takeoff :u 1000); higher than default of value-pair not found

(p t-e-finish-cas-eicas-check
   =goal>
    isa                    task
    phase                  waiting-for-eicas
    stage                  cas
    task-object            cas
    task-value             check-clear
   =goal-2>
    phase                  eicas-complete
   =imaginal>
    isa                    eicas-situation
    cas                    clear
    cas-status             no-alert
    e1-n1                  =e1_n1
    e2-n1                  =e2_n1
==>
   =goal>
    phase                  check-task-on-tars
    stage                  1
   =imaginal>
   -goal-2>
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;; END OF CHECK CAS TAKEOFF TASK ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; THROTTLES - TO Detent task ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Prepare runway and altitude context, inspect the controls, then advance
; thrust in increments until the throttles reach detent.

(p t-e-start-throttles-to-detent-task
    =goal>
     isa                    task
     phase                  perform-task
     stage                  1
    task-object             throttles
    task-value              to-detent
    ?manual>
    state		            free
    ?imaginal>
    state                   free
==>
     =goal>
     stage                  2
     tars-attention         attend
)
(spp t-e-start-throttles-to-detent-task :u 1000); higher than default of value-pair not found

; Rehearse TARS's takeoff-speed input before continuing the cockpit task.
(p t-i-throttles-to-subvocalize-takeoff-speeds-has-tars-input
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    -tars-input nil
    tars-input =tars-input
    stage       2
   ?vocal>
    state       free
   ?manual>
    state       free
==>
    +vocal>
    cmd         subvocalize
    string      =tars-input
    =goal>
    stage       3
)

(p t-e-throttles-to-retrieve-clearance
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       3
==>
    +retrieval>
    isa         clearance
    procedure   takeoff
    -runway     nil
    =goal>
    stage       4
)

(p t-e-throttles-to-retrieval-succeed-form-takeoff-runway-representation
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       4
    =retrieval>
    isa         clearance
    runway       =content
==>
    =retrieval>
    +imaginal>
    isa         runway
    runway      =content
    =goal>
    stage       5
)

(p t-e-throttles-to-retrieval-failure-look-at-runway-sign
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       4
    ?retrieval>
    state       error
    ?imaginal>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1120
    screen-y    440
    +imaginal>
    isa         runway
    runway      nil
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-runway-sign-representation
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       form-representation-aircraft-component
    =imaginal>
    isa         runway
!bind! =value (read_input current_runway)
==>
    =imaginal>
    runway      =value
    =goal>
    stage       4-1
)

(p t-e-form-runway-sign-not-yet-initialized
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       4-1
    =imaginal>
    isa         runway
    runway      n-a
==>
    =imaginal>
    =goal>
    stage        form-representation-aircraft-component
)

(p t-e-form-runway-sign-initialized
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       4-1
    =imaginal>
    isa         runway
    -runway      n-a
==>
    =imaginal>
    =goal>
    stage        5
)


(p t-e-set-current-runway-and-heading-in-representation
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       5
    =imaginal>
    isa         runway
    runway      =value
    ?retrieval>
    state       free
==>
    =imaginal>
    +retrieval>
    isa         runway
    runway      =value
    -runway-hdg nil
    =goal>
    stage       6
)

(p t-e-runway-info-retrieval-success
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       6
    =retrieval>
    isa         runway
    -runway-hdg                  nil
    runway-hdg  =value_rw_hdg
    runway      =value_rw
    ?imaginal>
    state       free
==>
    +imaginal>
    isa         runway
    current     t
    runway      =value_rw
    runway-hdg  =value_rw_hdg
    =goal>
    stage       7
)

(p t-e-runway-info-retrieval-failure
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       6
    ?retrieval>
    state       error
==>
    +imaginal>
    isa         runway
    current     t
    runway      nil
    runway-hdg  nil
    =goal>
    stage       7
)

(p t-e-subvocalize-current-runway
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       7
    =imaginal>
    isa         runway
    runway      =value
==>
    +vocal>
    cmd         subvocalize
    string      =value
    =goal>
    stage       8
)

(p t-e-throttles-to-look-at-ap-altitude
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       8
    ?imaginal>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1350 ;location of ap_altitude
    screen-y    680
    +imaginal>
    isa         cleared-altitude
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-ap-altitude-representation
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       form-representation-aircraft-component
    =imaginal>
    isa         cleared-altitude
!bind! =value (read_input alt_sel)
==>
    =imaginal>
    isa         cleared-altitude
    altitude      =value
    =goal>
    stage       9
)

(p t-e-subvocalize-cleared-altitude
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       9
    =imaginal>
    isa         cleared-altitude
    altitude      =value
==>
    +vocal>
    cmd         subvocalize
    string      =value
    =goal>
    stage       10
)

(p t-e-throttles-detent-task-check-console
    =goal>
    isa                     task
    phase                   perform-task
    stage                   10
    task-object             throttles
    task-value              to-detent
    ?manual>
    state		            free
    ?imaginal>
    state                   free
==>
     =goal>
     phase                  request-central-console-situation
     situation-return-phase perform-task
     situation-return-stage 11
)

;Then look the outside window
(p t-e-throttles-to-detent-start-look-otw
    =goal>
     isa                    task
     phase                  perform-task
     stage                  11
    task-object             throttles
    task-value              to-detent
    =imaginal>
    isa                     throttle-situation
    left-throttle-position  =left_throttle
    right-throttle-position =right_throttle
    ?manual>
    state		            free
    ?imaginal>
    state                   free
==>
    !output! (left-throttle =left_throttle)
    !output! (right-throttle =right_throttle)
     =goal>
     phase                  request-outside-window-situation
     situation-return-phase perform-task
     situation-return-stage 12
)

; Increase thrust in stages and hand the cockpit task to the FADEC check.
(p t-e-throttles-to-detent-start-adding-thrust-10-percent
    =goal>
    isa                 task
    phase               perform-task
    task-object         throttles
    task-value          to-detent
    stage               12
    =imaginal>
    isa                 outside-world-situation
    runway-centerline-deviation =value_rcd
    ?manual>
    state               free
==>
    !output! (runway-centerline-deviation =value_rcd)
    =imaginal>
    +manual>
        isa         customized-manual-action
        name        agent-set-double
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   12
        finish-duration      12.050
        para-1               throttle
        para-2               0.1
        para-3
        para-4
   =goal>
   stage                13
)

(p t-e-throttles-to-detent-start-adding-thrust-20-percent
    =goal>
    isa                 task
    task-object         throttles
    task-value          to-detent
    stage               13
    ?manual>
    state               free
==>
    =imaginal>
    +manual>
        isa         customized-manual-action
        name        agent-set-double
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1
        finish-duration      1.050
        para-1               throttle
        para-2               0.2
        para-3
        para-4
   =goal>
   stage                14
)

(p t-e-throttles-to-detent-start-adding-thrust-50-percent
    =goal>
    isa                 task
    task-object         throttles
    task-value          to-detent
    stage               14
    ?manual>
    state               free
==>
    =imaginal>
    +manual>
        isa         customized-manual-action
        name        agent-set-double
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1
        finish-duration      1.050
        para-1               throttle
        para-2               0.5
        para-3
        para-4
   =goal>
   stage                15
)

(p t-e-throttles-to-detent-start-adding-thrust-100-percent
    =goal>
    isa                 task
    task-object         throttles
    task-value          to-detent
    stage               15
    ?manual>
    state               free
==>
    =imaginal>
    +manual>
        isa         customized-manual-action
        name        agent-set-double
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   2
        finish-duration      2.050
        para-1               throttle
        para-2               1
        para-3
        para-4
   =goal>
   flying                   t
   task-object              fadec-bug
   task-value               check-to
   stage                    1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; END of THROTTLES - TO Detent task ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; FADEC BUG - CHECK TO task ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; After throttle advancement, scan the runway and verify the FADEC bug.
; Scan again before each retry.
(p t-e-skip-fadec-bug-check-after-tars-callout
    =goal>
    isa             task
    task-object     fadec-bug
    task-value      check-to
    phase           perform-task
    tars-fadec-normal t
    ?visual>
    state           free
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -visual-location>
    =goal>
    task-object     engine-spool
    task-value      check-even
    stage           1
    tars-fadec-normal nil
)
(spp t-e-skip-fadec-bug-check-after-tars-callout :u 2000)

(p t-e-fadec-bug-attend-runway-before-check
   =goal>
    isa                     task
    phase                   perform-task
    task-object             fadec-bug
    task-value              check-to
    stage                   1
   ?visual>
    state                   free
==>
   =goal>
    phase                   request-outside-window-situation
    situation-return-phase  perform-task
    situation-return-stage  attend-engine-display
)
(spp t-e-fadec-bug-attend-runway-before-check :u 1000)

(p t-e-start-fadec-bug-check-to-task
   =goal>
   isa                      task
   task-object              fadec-bug
   task-value               check-to
   stage                    attend-engine-display
   ?visual>
   state                    free
   ?imaginal>
   state                    free
   ?vocal>
   state                    free
==>
    +visual-location>
    isa                     visual-location
    screen-x                1600 ;representing fadec bug label
    screen-y                700
    =goal>
    stage                   visual-encode-aircraft-component
    +imaginal>
    isa                     fadec-bug
)
(spp t-e-start-fadec-bug-check-to-task :u 1000)

(p t-e-form-fadec-bug-representation
    =goal>
    isa         task
    phase       perform-task
    task-object fadec-bug
    task-value  check-to
    stage       form-representation-aircraft-component
    =imaginal>
    isa         fadec-bug
!bind! =value (read_input n1_match_bug)
==>
    =imaginal>
    status      =value
    =goal>
    stage       2
)

(p t-e-fadec-bug-is-to
    =goal>
    isa         task
    phase       perform-task
    task-object fadec-bug
    task-value  check-to
    stage       2
    =imaginal>
    isa         fadec-bug
    status      true
==>
    =goal>
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       1
)

(p t-e-fadec-bug-is-not-to
    =goal>
    isa         task
    phase       perform-task
    task-object fadec-bug
    task-value  check-to
    stage       2
    =imaginal>
    isa         fadec-bug
    -status      true
==>
    =goal>
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; END of FADEC BUG - CHECK TO task ;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; ENGINE SPOOL - CHECK EVEN task ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Assigned engine-spool check: read both N1 values and compare them with 70%.
; Revisit the runway before each pass, including retries.
(p t-e-skip-engine-spool-check-after-tars-callout
    =goal>
    isa             task
    task-object     engine-spool
    task-value      check-even
    phase           perform-task
    tars-engine-spool-normal t
    ?visual>
    state           free
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -visual-location>
    =goal>
    task-object     brake
    task-value      release
    stage           1
    tars-engine-spool-normal nil
)
(spp t-e-skip-engine-spool-check-after-tars-callout :u 2000)

(p t-e-engine-spool-attend-runway-before-check
   =goal>
    isa                     task
    phase                   perform-task
    task-object             engine-spool
    task-value              check-even
    stage                   1
   ?visual>
    state                   free
==>
   =goal>
    phase                   request-outside-window-situation
    situation-return-phase  perform-task
    situation-return-stage  attend-engine-display
)
(spp t-e-engine-spool-attend-runway-before-check :u 1000)

(p t-e-start-engine-spool-check-even-task
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       attend-engine-display
    ?visual>
    state                    free
    ?imaginal>
    state                    free
    ?vocal>
    state                    free
==>
    +visual-location>
    isa                     visual-location
    screen-x                1600 ;representing e1n1%
    screen-y                760
    =goal>
    stage                   visual-encode-aircraft-component
    +imaginal>
    isa                     engine-spool
)
(spp t-e-start-engine-spool-check-even-task :u 1000)

(p t-e-form-e1-n1
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       form-representation-aircraft-component
    =imaginal>
    isa         engine-spool
!bind! =value (read_input e1_n1)
==>
    =imaginal>
    e1          =value
    =goal>
    stage       2
)

(p t-e-visually-attend-e2-n1
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       2
    =imaginal>
    isa         engine-spool
    e1          =value
    e2          nil
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    +visual-location>
    isa                     visual-location
    screen-x                1630 ;representing e1n1%
    screen-y                760
    =goal>
    stage                   visual-encode-aircraft-component
    +imaginal>
    isa                     engine-spool
    e1                      =value
)

(p t-e-form-e2-n1
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       form-representation-aircraft-component
    =imaginal>
    isa         engine-spool
    e1          =value_e1
    e2          nil
!bind! =value (read_input e2_n1)
==>
    =imaginal>
    e1          =value_e1
    e2          =value
    =goal>
    stage       3
)

(p t-e-e1-higher-than-70-%
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       3
    =imaginal>
    isa         engine-spool
    >=e1         70
==>
    =imaginal>
    =goal>
    stage       4
)

(p t-e-e1-not-higher-than-70-%
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       3
    =imaginal>
    isa         engine-spool
    <e1         70
==>
    =imaginal>
    =goal>
    stage       1
)

(p t-e-e2-higher-than-70-%
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       4
    =imaginal>
    isa         engine-spool
    >=e2         70
==>
    =imaginal>
    =goal>
    isa         task
    phase       perform-task
    task-object brake
    task-value  release
    stage       1
)

(p t-e-e2-not-higher-than-70-%
    =goal>
    isa         task
    phase       perform-task
    task-object engine-spool
    task-value  check-even
    stage       4
    =imaginal>
    isa         engine-spool
    <e2         70
==>
    =imaginal>
    =goal>
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;; end of ENGINE SPOOL - CHECK EVEN task ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;; BRAKE - RELEASE TASK ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Release the parking brake, check the outside view, then hand off to takeoff acceleration.
(p t-e-start-brake-release-task
    =goal>
    isa         task
    phase       perform-task
    task-object brake
    task-value  release
    stage       1
    ?manual>
    state       free
    ?imaginal>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-impulsion
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.8020000000000115
        finish-duration         0.8520000000000115
        para-1                  park_brake
        para-2                  impulsion
        para-3
        para-4
   =goal>
   stage                    attend-otw-after-brake-release
)
(spp t-e-start-brake-release-task :u 1000)

(p t-e-brake-release-attend-outside-window
   =goal>
    isa                     task
    phase                   perform-task
    task-object             brake
    task-value              release
    stage                   attend-otw-after-brake-release
   ?visual>
    state                   free
==>
   =goal>
    phase                   request-outside-window-situation
    situation-return-phase  perform-task
    situation-return-stage  finish-brake-release
)

(p t-e-finish-brake-release-after-outside-window-scan
   =goal>
    isa                     task
    phase                   perform-task
    task-object             brake
    task-value              release
    stage                   finish-brake-release
   =imaginal>
    isa                     outside-world-situation
   ?manual>
    state                   free
==>
   =goal>
    task-object             takeoff
    task-value              acceleration
    status                  airspeed-is-alive
    stage                   1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; end of BRAKE - RELEASE TASK ;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; TAKEOFF ACCELERATION BLOCK ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Use the spoken callout allocation when acceleration starts.
; The human announces the speeds if no delegation to TARS was heard.
(p t-i-takeoff-allocate-callouts-to-tars
    =goal>
    isa                 task
    phase               perform-task
    task-object         takeoff
    task-value          acceleration
    stage               1
    takeoff-callout-owner tars
==>
    =goal>
    autonomy-role       callout
    stage               3
)
(spp t-i-takeoff-allocate-callouts-to-tars :u 1000)

(p t-i-takeoff-allocate-callouts-to-human
    =goal>
    isa                 task
    phase               perform-task
    task-object         takeoff
    task-value          acceleration
    stage               1
    -takeoff-callout-owner tars
==>
    =goal>
    human-role          callout
    stage               3
)
(spp t-i-takeoff-allocate-callouts-to-human :u 1000)

(p t-e-takeoff-engage-human-autopilot
   =goal>
   isa                      task
   task-object              takeoff
   task-value               acceleration
   status                   airspeed-is-alive
   stage                    3
   ?imaginal>
   state                    free
   ?manual>
   state                    free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.000
        finish-duration         0.050
        para-1                  autopilot_on_off
        para-2                  true
        para-3
        para-4
   =goal>
   stage                        attend-otw
)
(spp t-e-takeoff-engage-human-autopilot :u 1000)

(p takeoff-attend-otw-situation
   =goal>
   isa                      task
   phase                    perform-task
   task-object              takeoff
   task-value               acceleration
   stage                    attend-otw
   ?visual>
   state                    free
==>
    =goal>
    phase                   request-outside-window-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-runway-centered
)

(p takeoff-is-offset-right-of-runway
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   stage                        verify-runway-centered
   =imaginal>
   isa                          outside-world-situation
   >runway-centerline-deviation 3 ; 5 meters to the right
   ;>heading-deviation           0 ; not being corrected
   ?manual>
   state                        free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  rudder-left-action
        para-3
        para-4
   =goal>
   stage                        attend-otw
)

(p takeoff-is-offset-left-of-runway
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   stage                        verify-runway-centered
   =imaginal>
   isa                          outside-world-situation
   <runway-centerline-deviation -3 ; 5 meters to the left
   ;<heading-deviation           0 ; not being corrected
   ?manual>
   state                        free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  rudder-right-action
        para-3
        para-4
   =goal>
   stage                        attend-otw
)

(p takeoff-is-centered-on-runway
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   stage                        verify-runway-centered
   =imaginal>
   isa                          outside-world-situation
   >=runway-centerline-deviation -3 ; 5 meters to the left
   <=runway-centerline-deviation 3 ; 5 meters to the right
   ?manual>
   state                        free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  rudder-keep-pressure
        para-3
        para-4
   =goal>
   stage                        attend-pfd
)

(p takeoff-attend-pfd-situation
   =goal>
   isa                      task
   phase                    perform-task
   task-object              takeoff
   stage                    attend-pfd
   ?visual>
   state                    free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-pfd-situation
)

;;;;;;;;;;;;;;;;;;; AIRSPEED IS ALIVE - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;

(p t-e-takeoff-airspeed-is-not-yet-alive
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       airspeed-is-alive
   stage                        verify-pfd-situation
   =imaginal>
   isa                          aviate-situation
   <airspeed                    30
==>
   =goal>
   stage                        attend-otw
)

(p t-e-takeoff-airspeed-is-alive-human-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       airspeed-is-alive
   stage                        verify-pfd-situation
   human-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    30
==>
   =goal>
   stage                        vocalize
   status                       seventy-knots
)

(p t-i-takeoff-airspeed-is-alive-tars-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       airspeed-is-alive
   stage                        verify-pfd-situation
   autonomy-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    30
==>
   =goal>
   stage                        attend-otw
   status                       seventy-knots
)

(p t-e-takeoff-vocalize-airspeed-is-alive-human-is-performer
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       airspeed-is-alive
   stage                        vocalize
   human-role                   callout
   ?vocal>
   state                        free
==>
    +vocal>
    cmd                         speak
    string                      airspeed-is-alive
   =goal>
   stage                        attend-otw
)

;;;;;;;;;;;;;;; end of AIRSPEED IS ALIVE - ANNOUNCE ;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;; AIRSPEED IS SEVENTY - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;;;
(p t-e-takeoff-airspeed-is-not-yet-seventy
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       seventy-knots
   stage                        verify-pfd-situation
   =imaginal>
   isa                          aviate-situation
   <airspeed                    70
==>
   =goal>
   stage                        attend-otw
)

(p t-e-takeoff-airspeed-is-seventy-human-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       seventy-knots
   stage                        verify-pfd-situation
   human-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    70
==>
   =goal>
   stage                        vocalize
   status                       v1
)

(p t-i-takeoff-airspeed-is-seventy-tars-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       seventy-knots
   stage                        verify-pfd-situation
   autonomy-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    70
==>
   =goal>
   stage                        attend-otw
   status                       v1
)

(p t-e-takeoff-vocalize-seventy-knots-human-is-performer
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       seventy-knots
   stage                        vocalize
   human-role                   callout
   ?vocal>
   state                        free
==>
    +vocal>
    cmd                         speak
    string                      seventy-knots
   =goal>
   stage                        attend-otw
   status                       v1
)
;;;;;;;;;;; end of AIRSPEED IS SEVENTY - ANNOUNCE ;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;; AIRSPEED IS V1 - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;;;;

(p t-e-takeoff-airspeed-is-not-yet-v1
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       v1
   stage                        verify-pfd-situation
   =imaginal>
   isa                          aviate-situation
   <airspeed                    90
==>
   =goal>
   stage                        attend-otw
)

(p t-e-takeoff-airspeed-is-v1-human-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       v1
   stage                        verify-pfd-situation
   human-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    90
==>
   =goal>
   stage                        vocalize
   status                       v1
)

(p t-i-takeoff-airspeed-is-v1-tars-callout
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       v1
   stage                        verify-pfd-situation
   autonomy-role                   callout
   =imaginal>
   isa                          aviate-situation
   >=airspeed                    90
==>
   =goal>
   task-object                  takeoff
   task-value                   initial-climb
   status                       rotation
   stage                        1
)

(p t-e-takeoff-vocalize-v1-human-is-performer
   =goal>
   isa                          task
   task-object                  takeoff
   task-value                   acceleration
   status                       v1
   stage                        vocalize
   human-role                   callout
   ?vocal>
   state                        free
==>
    +vocal>
    cmd                         speak
    string                      v1-rotate
   =goal>
   task-object                  takeoff
   task-value                   initial-climb
   status                       rotation
   stage                        1
)
;;;;;;;;;;;;;;; end of AIRSPEED IS V1 - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of TAKEOFF ACCELERATION BLOCK ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; TAKEOFF INITIAL CLIMB BLOCK ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Rotate at V1, verify positive climb, and retract the landing gear.
(p t-e-takeoff-rotate-action
    =goal>
    isa                          task
    task-object                  takeoff
    task-value                   initial-climb
    status                       rotation
    stage                        1
    ?manual>
    state                        free
    ?imaginal>
    state                        free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-int
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.000
        finish-duration         0.050
        para-1                  pitch_target
        para-2                  10
        para-3
        para-4
    =goal>
    stage                       attend-pfd
)
(spp t-e-takeoff-rotate-action :u 1000)

(p t-e-takeoff-pitch-is-around-10-deg
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       verify-pfd-situation
    status                      rotation
    =imaginal>
    isa                         aviate-situation
    >pitch                      6
==>
    =goal>
    status                      climb-rate
    stage                       attend-pfd
)

(p t-e-takeoff-pitch-is-not-around-10-deg
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       verify-pfd-situation
    status                      rotation
    =imaginal>
    isa                         aviate-situation
    <=pitch                      6
==>
    =goal>
    stage                       attend-pfd
)

(p t-e-takeoff-rate-of-climb-is-positive
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       verify-pfd-situation
    status                      climb-rate
    =imaginal>
    isa                         aviate-situation
    >vertical-speed             500
==>
    =goal>
    stage                       attend-gear-handle
)

(p t-e-takeoff-rate-of-climb-is-not-positive
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       verify-pfd-situation
    status                      climb-rate
    =imaginal>
    isa                         aviate-situation
    <=vertical-speed             500
==>
    =goal>
    stage                       attend-pfd
)

(p t-e-takeoff-attend-gear-handle
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       attend-gear-handle
    ?manual>
    state                       free
    ?imaginal>
    state                       free
==>
    +visual-location>
    isa                         visual-location
    screen-x                    1540
    screen-y                    1170
    =goal>
    stage                       visual-encode-aircraft-component
)

(p t-e-takeoff-form-gear-handle-representation
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       form-representation-aircraft-component
    ?imaginal>
    state                       free
!bind!  =value (read_input landing_gear)
==>
    +imaginal>
    isa                         aircraft-component
    component-name              landing-gear
    component-status            =value
    =goal>
    stage                       gear-up-action
)

(p t-e-takeoff-landing-gear-up-action
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       gear-up-action
    -status                     actuated-gear-handle
    =imaginal>
    isa                         aircraft-component
    component-name              landing-gear
    component-status            true
    ?manual>
    state                       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.8856666666666607
        finish-duration         0.9356666666666607
        para-1                  landing_gear
        para-2                  false
        para-3
        para-4
    =goal>
    stage                       attend-pfd
    status                      actuated-gear-handle
)

(p attend-landing-gear-status-after-actuation
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       verify-pfd-situation
    status                      actuated-gear-handle
==>
    =goal>
    stage                       attend-gear-handle
)

(p takeoff-landing-gear-is-up
    =goal>
    isa                         task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       gear-up-action
    status                      actuated-gear-handle
    =imaginal>
    isa                         aircraft-component
    component-name              landing-gear
    component-status            false
==>
    =goal>
    stage                       attend-pfd-pitch-after-gear-up
)

(p takeoff-attend-pfd-pitch-after-gear-up
    =goal>
    isa                         task
    phase                       perform-task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       attend-pfd-pitch-after-gear-up
   ?visual>
    state                       free
==>
   +visual-location>
    isa                         visual-location
    screen-x                    1260
    screen-y                    750
   =goal>
    stage                       encode-pfd-pitch-after-gear-up
)

(p takeoff-encode-pfd-pitch-after-gear-up
    =goal>
    isa                         task
    phase                       perform-task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       encode-pfd-pitch-after-gear-up
   =visual-location>
   ?visual>
    state                       free
==>
   +visual>
    isa                         move-attention
    screen-pos                  =visual-location
   =goal>
    stage                       finish-pfd-pitch-after-gear-up
)

(p takeoff-finish-pfd-pitch-after-gear-up
    =goal>
    isa                         task
    phase                       perform-task
    task-object                 takeoff
    task-value                  initial-climb
    stage                       finish-pfd-pitch-after-gear-up
   ?visual>
    state                       free
==>
    =goal>
    task-object                 climb
    task-value                  to-a-safe-altitude
    stage                       1
    status                      nil
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; end of TAKEOFF INITIAL CLIMB BLOCK ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; ENG FAILURE DURING TAKEOFF ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; CLIMB - TO A SAFE ALTITUDE ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Retrieve the safe-altitude target during the climb, then hand off to
; flight-director mode setup.
(p t-e-climb-to-a-safe-altitude-attend-pfd-airspeed
    =goal>
    isa             task
    phase           perform-task
    task-object     climb
    task-value      to-a-safe-altitude
    stage           1
   ?visual>
    state           free
==>
   +visual-location>
    isa             visual-location
    screen-x        1170
    screen-y        750
   =goal>
    stage           visual-encode-aircraft-component
)
(spp t-e-climb-to-a-safe-altitude-attend-pfd-airspeed :u 1000)

(p t-e-climb-to-a-safe-altitude-retrieve-value
    =goal>
    isa             task
    task-object     climb
    task-value      to-a-safe-altitude
    stage           form-representation-aircraft-component
    ?retrieval>
    state           free
    ?imaginal>
    state           free
==>
    +retrieval>
    isa             safe-altitude
    =goal>
    stage           2
    tars-attention  attend
)
(spp t-e-climb-to-a-safe-altitude-retrieve-value :u 1000)

(p t-e-safe-altitude-retrieved
    =goal>
    isa             task
    task-object     climb
    task-value      to-a-safe-altitude
    stage           2
    =retrieval>
    isa             safe-altitude
    altitude        =value
    ?vocal>
    state           free
    ?manual>
    state           free
==>
    +vocal>
    cmd             subvocalize
    string          =value
    =goal>
    task-object     flight-director
    task-value      set-to-mode
    stage           1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of CLIMB - TO A SAFE ALTITUDE ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; FLIGHT DIRECTOR - SET TO MODE ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the flight-director state, engage it if needed, confirm it on the
; PFD, then continue to pitch maintenance.
; Both entry rules use the model's default utility.
(p t-e-skip-flight-director-human-performer
    =goal>
    isa             task
    task-object     flight-director
    task-value      set-to-mode
    stage           1
    human-role      performer
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    =goal>
    task-object     pitch
    task-value      maintain-10
    phase           perform-task
    stage           1
)

(p t-e-start-flight-director-set-to-mode-visually-attend-fd
    =goal>
    isa         task
    task-object flight-director
    task-value  set-to-mode
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1260
    screen-y    770
    +imaginal>
    isa         aircraft-component
    component-name  flight-director
    =goal>
    phase       perform-task
    stage       visual-encode-aircraft-component
)

(p t-e-form-flight-director-mode-representation
    =goal>
    isa             task
    task-object     flight-director
    task-value      set-to-mode
    stage           form-representation-aircraft-component
    =imaginal>
    isa             aircraft-component
    component-name  flight-director
!bind! =value (read_input flight_director)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      flight-director
    component-status    =value
    =goal>
    stage               2
)

(p t-e-flight-director-mode-off-take-action
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               2
    =imaginal>
    isa                 aircraft-component
    component-name      flight-director
    component-status    0
    ?manual>
    state               free
==>
   +manual>
    isa 			        customized-manual-action		; representing hand reach to ignition switch (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-int
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    1.0
    finish-duration		    1.050
    para-1			        flight_director
    para-2			        1
    para-3
    para-4
    =goal>
    stage                   3
)

(p t-e-flight-director-mode-on-continue
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               2
    =imaginal>
    isa                 aircraft-component
    component-name      flight-director
    -component-status    0
==>
    =goal>
    task-object         pitch
    task-value          maintain-10
    phase               perform-task
    stage               1
)

(p t-e-verify-flight-director-on-form-pfd-situation
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               3
    ?visual>
    state               free
    ?imaginal>
    state               free
==>
    =goal>
    phase               request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  4
)

(p t-e-verify-flight-director-on-has-pfd-situation
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               4
    ?imaginal>
    state               free
    =imaginal>
    isa                 aviate-situation
!bind! =value (read_input flight_director)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      flight-director
    component-status    =value
    =goal>
    stage               5
)

(p t-e-flight-director-is-correctly-set-to-on
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               5
    ?imaginal>
    state               free
    =imaginal>
    isa                 aircraft-component
    component-name      flight-director
    -component-status   0
==>
    =goal>
    task-object         pitch
    task-value          maintain-10
    phase               perform-task
    stage               1
)

(p t-e-flight-director-is-not-set-to-on-after-trial
    =goal>
    isa                 task
    task-object         flight-director
    task-value          set-to-mode
    stage               5
    ?imaginal>
    state               free
    =imaginal>
    isa                 aircraft-component
    component-name      flight-director
    component-status   0
==>
    =goal>
    task-object         pitch
    task-value          maintain-10
    phase               perform-task
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; end of FLIGHT DIRECTOR - SET TO MODE ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;; PITCH - MAINTAIN 10 DEGREES ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check PFD pitch, correct it if below the threshold, and continue to
; landing-gear retraction once the pitch criterion is met.
(p t-e-start-pitch-maintain-10-visually-attend-fd
    =goal>
    isa         task
    task-object pitch
    task-value  maintain-10
    phase       perform-task
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    =goal>
    phase       request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-pfd-situation
)
(spp t-e-start-pitch-maintain-10-visually-attend-fd :u 1000)

(p t-e-eng-failure-during-takeoff-pitch-is-around-10-deg
    =goal>
    isa         task
    task-object pitch
    task-value  maintain-10
    stage       verify-pfd-situation
    =imaginal>
    isa         aviate-situation
    >pitch     6
==>
    =goal>
    task-object landing-gear
    task-value  up
    stage       1
)

(p t-e-eng-failure-during-takeoff-pitch-is-not-around-10-deg
    =goal>
    isa         task
    task-object pitch
    task-value  maintain-10
    stage       verify-pfd-situation
    =imaginal>
    isa         aviate-situation
    <=pitch     6
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  adjust-pitch
        para-3
        para-4
    =goal>
    stage       1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; end of PITCH - MAINTAIN 10 DEGREES ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;; LANDING-GEAR  UP ;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the landing-gear handle state and continue to the V2 airspeed task.
(p t-e-start-landing-gear-up-visually-attend-landing-gear-handle
    =goal>
    isa         task
    task-object landing-gear
    task-value  up
    phase       perform-task
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1540
    screen-y    1170
    =goal>
    stage       visual-encode-aircraft-component
)
(spp t-e-start-landing-gear-up-visually-attend-landing-gear-handle :u 1000)

(p t-e-form-landing-gear-handle-representation
    =goal>
    isa         task
    task-object landing-gear
    task-value  up
    phase       perform-task
    stage       form-representation-aircraft-component
!bind! =value (read_input landing_gear)
==>
    +imaginal>
    isa         aircraft-component
    component-name  landing-gear
    component-status    =value
    =goal>
    stage           2
)

(p t-e-eng-failure-during-takeoff-landing-gear-is-up
    =goal>
    isa         task
    task-object landing-gear
    task-value  up
    phase       perform-task
    stage       2
    =imaginal>
    isa         aircraft-component
    component-name  landing-gear
    component-status    false
==>
    =goal>
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
)

(p t-e-eng-failure-during-takeoff-retract-landing-gear
   =goal>
    isa             task
    task-object     landing-gear
    task-value      up
    phase           perform-task
    stage           2
   =imaginal>
    isa             aircraft-component
    component-name  landing-gear
    component-status true
   ?manual>
    state           free
==>
   +manual>
    isa                     customized-manual-action
    name                    agent-set-bool
    preparation-duration    0.050
    initiation-duration     0.050
    execution-duration      0.8856666666666607
    finish-duration         0.9356666666666607
    para-1                  landing_gear
    para-2                  false
   =goal>
    stage                   gear-retraction-command-pending
)

(p t-e-eng-failure-during-takeoff-continue-after-gear-command
   =goal>
    isa             task
    task-object     landing-gear
    task-value      up
    phase           perform-task
    stage           gear-retraction-command-pending
   ?manual>
    state           free
==>
   =goal>
    task-object     airspeed
    task-value      check-v2
    stage           1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; END OF LANDING-GEAR  UP ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;; AIRSPEED - CHECK V2 ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Compare PFD airspeed with V2, adjust pitch when needed, and use TARS
; input when V2 retrieval fails or TARS requests rudder trim.
(p t-e-start-airspeed-check-v2-visually-attend-pfd
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-pfd-situation
)
(spp t-e-start-airspeed-check-v2-visually-attend-pfd :u 1000)

(p t-i-start-airspeed-check-v2-tars-input-trim-rudder-left
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
    tars-input  ready-to-trim-rudder-for-left-engine-failure-please-approve-or-deny
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-rudder-trim-pfd
)
(spp t-i-start-airspeed-check-v2-tars-input-trim-rudder-left :u 2000)

(p t-i-start-airspeed-check-v2-tars-input-trim-rudder-right
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
    tars-input  ready-to-trim-rudder-for-right-engine-failure-please-approve-or-deny
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-rudder-trim-pfd
)
(spp t-i-start-airspeed-check-v2-tars-input-trim-rudder-right :u 2000)

(p t-i-approve-v2-tars-rudder-trim-after-pfd
    =goal>
    isa                         task
    task-object                 airspeed
    task-value                  check-v2
    phase                       perform-task
    stage                       verify-rudder-trim-pfd
    =imaginal>
    isa                         aviate-situation
    -slip                       nil
    ?manual>
    state                       free
==>
    +manual>
    isa                         customized-manual-action
    name                        agent-set-bool
    preparation-duration        0.050
    initiation-duration         0.050
    execution-duration          8
    finish-duration             8.050
    para-1                      task_approve
    para-2                      true
    para-3                      nil
    para-4                      nil
    =goal>
    phase                       check-task-on-tars
    stage                       1
    trim-attempts               tars
)

(p t-e-has-airspeed-value-attempt-retrieval-v2
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       verify-pfd-situation
    =imaginal>
    isa         aviate-situation
    -airspeed   nil
==>
    =imaginal>
    +retrieval>
    isa         airspeed-v2
    =goal>
    stage       2
)

(p t-e-v2-retrieval-success-and-airspeed-close-to-v2
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       2
    =imaginal>
    isa         aviate-situation
    >airspeed   110
    =retrieval>
    isa         airspeed-v2
==>
    =goal>
    task-object rudder
    task-value  trim
    stage       1
)

(p t-e-v2-retrieval-success-and-airspeed-too-low
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       2
    =imaginal>
    isa         aviate-situation
    <=airspeed   110
    =retrieval>
    isa         airspeed-v2
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  adjust-pitch
        para-3
        para-4
    =goal>
    stage   1
)

; Continue from perform-task/after-v2-tars-input after reading TARS input.
(p t-e-v2-retrieval-failure
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       2
    ?retrieval>
    state       error
==>
    =goal>
    phase       request-tars-input
    situation-return-phase perform-task
    situation-return-stage after-v2-tars-input
)

(p t-i-verify-tars-input-does-not-display-airspeed
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       after-v2-tars-input
    -tars-input  airspeed-below-v2-97-kts
==>
    =goal>
    task-object rudder
    task-value  trim
    stage       1
)

(p t-i-verify-tars-input-displays-airspeed-v2-airspeed-too-low
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       after-v2-tars-input
    tars-input  airspeed-below-v2-97-kts
    =imaginal>
    isa         aviate-situation
    <=airspeed   110
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-string
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.050
        finish-duration         0.100
        para-1                  dummy_manual_action
        para-2                  adjust-pitch
        para-3
        para-4
    =goal>
    stage           1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; end of AIRSPEED CHECK V2;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;; RUDDER - TRIM ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Build the PFD situation before starting either allocated trim path.
(p t-e-start-rudder-trim-request-pfd
    =goal>
    isa                         task
    task-object                 rudder
    task-value                  trim
    phase                       perform-task
    stage                       1
    -status                     checked
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-rudder-trim-pfd
)
(spp t-e-start-rudder-trim-request-pfd :u 1000)

(p t-i-approve-rudder-trim-after-pfd
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    phase       perform-task
    stage       verify-rudder-trim-pfd
    -human-role performer
    autonomy-role performer
    =imaginal>
    isa         aviate-situation
    -slip       nil
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      2.1284999999999883
        finish-duration         2.1784999999999883
        para-1                  task_approve
        para-2                  true
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       3
    trim-attempts               tars
)
(spp t-i-approve-rudder-trim-after-pfd :u 2000)

; The airspeed check can lead directly to rudder trim without a new task
; allocation. If TARS is not the performer, the pilot must perform the trim.
(p t-i-start-rudder-trim-not-assigned-to-tars
    =goal>
    isa           task
    task-object   rudder
    task-value    trim
    phase         perform-task
    stage         1
    -human-role   performer
    -autonomy-role performer
==>
    =goal>
    human-role    performer
    trim-attempts nil
)
(spp t-i-start-rudder-trim-not-assigned-to-tars :u 2000)

(p t-e-use-pfd-slip-to-start-manual-rudder-trim
    =goal>
    isa             task
    task-object     rudder
    task-value      trim
    phase           perform-task
    human-role      performer
    -status         checked
    -trim-attempts  tars
    stage           verify-rudder-trim-pfd
    =imaginal>
    isa             aviate-situation
    slip            =slip
==>
    +imaginal>
    isa                     aircraft-component
    component-name          slip
    component-status        =slip
    =goal>
    stage                   3
)
(spp t-e-use-pfd-slip-to-start-manual-rudder-trim :u 1000)

(p t-e-finish-rudder-trim-eicas-check
    =goal>
    isa                     task
    task-object             rudder
    task-value              trim
    phase                   waiting-for-eicas
    stage                   rudder-trim
    =goal-2>
    isa                     task
    task-object             eicas
    phase                   eicas-complete
    eicas-failure-side      =failure_side
    =imaginal>
    isa                     eicas-situation
    e1-n1                   =e1_n1
    e2-n1                   =e2_n1
    ?imaginal>
    state                   free
==>
    =goal>
    phase                   perform-task
    stage                   verify-eicas-situation
    status                  =failure_side
    =imaginal>
    -goal-2>
)

(p t-e-has-eicas-situation-left-engine-is-failed
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    stage       verify-eicas-situation
    status      left
    =imaginal>
    isa         eicas-situation
    <e1-n1      30
    >e2-n1      80
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-rudder-trim-pfd
)

(p t-e-has-eicas-situation-right-engine-is-failed
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    stage       verify-eicas-situation
    status      right
    =imaginal>
    isa         eicas-situation
    >e1-n1      80
    <e2-n1      30
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  verify-rudder-trim-pfd
)

(p t-e-has-eicas-situation-no-engine-is-failed
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    stage       verify-eicas-situation
    status      nil
    =imaginal>
    isa         eicas-situation
==>
    =goal>
    phase       attend-aoi
    stage       1
)

(p t-e-engine-failed-visually-attend-slip
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    phase       perform-task
    stage       2
    -status     checked
    ?visual>
    state       free
==>
    +visual-location>
    isa             visual-location
    screen-x        1260
    screen-y        690
    =goal>
    stage           visual-encode-aircraft-component
)

(p t-e-engine-failed-form-slip-representation
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    phase       perform-task
    stage       form-representation-aircraft-component
    ?imaginal>
    state       free
!bind! =value (read_input slip)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      slip
    component-status    =value
    =goal>
    stage               3
)


(p t-e-engine-failed-slip-negative-actuate-trim
    =goal>
    isa                 task
    task-object         rudder
    task-value          trim
    phase               perform-task
    stage               3
    -trim-attempts      tars
    =imaginal>
    isa                 aircraft-component
    component-name      slip
    <=component-status  -1
    ?manual>
    state               free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-actuate-trim-rudder
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.33
        finish-duration         0.380
        para-1                  right
        para-2                  nil
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       2
)

(p t-e-engine-failed-slip-positive-actuate-trim
    =goal>
    isa                 task
    task-object         rudder
    task-value          trim
    phase               perform-task
    stage               3
    -trim-attempts      tars
    =imaginal>
    isa                 aircraft-component
    component-name      slip
    >=component-status  1
    ?manual>
    state               free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-actuate-trim-rudder
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.33
        finish-duration         0.380
        para-1                  left
        para-2                  nil
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       2
)

(p t-e-engine-failed-slip-null-continue
    =goal>
    isa                 task
    task-object         rudder
    task-value          trim
    phase               perform-task
    stage               3
    =imaginal>
    isa                 aircraft-component
    component-name      slip
    <component-status   1
    >component-status   -1
==>
    =goal>
    phase               check-task-on-tars
    status              trimmed
    stage               1
)

(p t-i-engine-failed-tars-manages-trim
    =goal>
    isa                 task
    task-object         rudder
    task-value          trim
    phase               perform-task
    autonomy-role       performer
    trim-attempts       tars
    -status             checked
    stage               3
    ?manual>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    status              trimmed
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;; end of RUDDER - TRIM ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;; AUTOPILOT - SET SPD MODE ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Resolve role/crosscheck routing, inspect SPD mode and selected airspeed,
; then adjust pitch toward V2 when the human pilot is the performer.
(p t-e-start-autopilot-set-spd-mode-attend-pfd
    =goal>
    isa         task
    phase       perform-task
    stage       1
    task-object autopilot
    task-value  set-spd-mode
    human-role  performer
    ?imaginal>
    state       free
    ?visual>
    state       free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-autopilot-set-spd-mode-attend-pfd :u 1000)

(p t-i-autopilot-set-spd-human-not-performer-no-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         autopilot
    task-value          set-spd-mode
    -human-role         performer
    -crosscheck         yes
==>
    =goal>
    phase                   attend-aoi
    stage                   1
)

(p t-i-autopilot-set-spd-human-not-performer-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         autopilot
    task-value          set-spd-mode
    -human-role         performer
    crosscheck          yes
    ?imaginal>
    state               free
==>
    =goal>
    phase               request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-visually-attend-autopilot-spd-mode
    =goal>
    isa             task
    phase           perform-task
    stage           2
    task-object     autopilot
    task-value      set-spd-mode
    =imaginal>
    isa         aviate-situation
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1300
    screen-y    680
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-autopilot-spd-mode-representation
    =goal>
    isa         task
    phase       perform-task
    stage       form-representation-aircraft-component
    -status     autopilot-airspeed
    task-object autopilot
    task-value  set-spd-mode
!bind! =value (read_input flc_mode)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      spd-mode
    component-status    =value
    =goal>
    stage               3
)

(p t-i-autopilot-is-spd-mode-tars-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-spd-mode
    autonomy-role       performer
    -human-role         performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      spd-mode
    component-status    2
    ?manual>
    state               free
==>
    =goal>
    stage               4
)
(spp t-i-autopilot-is-spd-mode-tars-performer :reward 0);it was useless to check tars

(p t-e-autopilot-is-spd-mode-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-spd-mode
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      spd-mode
    component-status    2
    ?manual>
    state               free
==>
    =goal>
    stage                   4
)

(p t-i-autopilot-is-not-spd-mode-tars-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-spd-mode
    autonomy-role       performer
    -human-role         performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      spd-mode
    -component-status   2
    ?manual>
    state               free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-i-autopilot-is-not-spd-mode-tars-performer :reward 1);it was useful to check tars

(p t-e-autopilot-is-not-spd-mode-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-spd-mode
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      spd-mode
    -component-status   2
    ?manual>
    state       free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1.426000000000002
        finish-duration      1.476000000000002
        para-1               speed_mode_toggle
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   1
)


(p t-e-visually-attend-autopilot-selected-airspeed
    =goal>
    isa                 task
    phase               perform-task
    stage               4
    task-object         autopilot
    task-value          set-spd-mode
    ?visual>
    state               free
==>
    +visual-location>
    isa                 visual-location
    screen-x            1330
    screen-y            680
    =goal>
    stage               visual-encode-aircraft-component
    status              autopilot-airspeed
)

(p t-e-form-autopilot-selected-airspeed-representation
    =goal>
    isa                 task
    phase               perform-task
    stage               form-representation-aircraft-component
    task-object         autopilot
    task-value          set-spd-mode
    status              autopilot-airspeed
    ?imaginal>
    state               free
!bind! =value (read_input autopilot_airspeed)
==>
    +imaginal>
    isa                 airspeed-v2
    autopilot-airspeed  =value
    =goal>
    stage               5
)

(p t-e-autopilot-spd-mode-retrieve-airspeed-v2
    =goal>
    isa                 task
    phase               perform-task
    stage               5
    task-object         autopilot
    task-value          set-spd-mode
    =imaginal>
    isa                 airspeed-v2
    -autopilot-airspeed nil
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 airspeed-v2
    -airspeed           nil
    =goal>
    stage               6
)

(p t-e-autopilot-spd-mode-too-low-actuate
    =goal>
    isa                     task
    phase                   perform-task
    stage                   6
    task-object             autopilot
    task-value              set-spd-mode
    human-role              performer
    =retrieval>
    isa                     airspeed-v2
    -airspeed                nil
    =imaginal>
    isa                     airspeed-v2
    <autopilot-airspeed     116
    ?manual>
    state                   free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.33
        finish-duration      0.380
        para-1               nose_up
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
)

(p t-e-autopilot-spd-mode-too-high-actuate
    =goal>
    isa                     task
    phase                   perform-task
    stage                   6
    task-object             autopilot
    task-value              set-spd-mode
    human-role              performer
    =retrieval>
    isa                     airspeed-v2
    -airspeed               nil
    =imaginal>
    isa                     airspeed-v2
    >autopilot-airspeed     124
    ?manual>
    state                   free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.33
        finish-duration      0.380
        para-1               nose_down
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
)

(p t-e-autopilot-spd-mode-around-v2
    =goal>
    isa                     task
    phase                   perform-task
    stage                   6
    task-object             autopilot
    task-value              set-spd-mode
    =retrieval>
    isa                     airspeed-v2
    -airspeed               nil
    =imaginal>
    isa                     airspeed-v2
    >=autopilot-airspeed     116
    <=autopilot-airspeed     124
==>
    =goal>
    phase                   check-task-on-tars
    stage                   1
)

; A supporter observes TARS's speed setting but does not actuate the selector.
(p t-e-autopilot-spd-mode-outside-v2-tars-performer
    =goal>
    isa                     task
    phase                   perform-task
    stage                   6
    task-object             autopilot
    task-value              set-spd-mode
    -human-role             performer
    autonomy-role           performer
    =imaginal>
    isa                     airspeed-v2
    <autopilot-airspeed     116
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-autopilot-spd-mode-above-v2-tars-performer
    =goal>
    isa                     task
    phase                   perform-task
    stage                   6
    task-object             autopilot
    task-value              set-spd-mode
    -human-role             performer
    autonomy-role           performer
    =imaginal>
    isa                     airspeed-v2
    >autopilot-airspeed     124
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; end of AUTOPILOT - SET SPD MODE;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; AUTOPILOT - SET HDG MODE ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Route role and crosscheck decisions, inspect HDG mode, and compare the
; selected heading with the current runway heading.
(p t-e-start-autopilot-set-hdg-mode-attend-pfd
    =goal>
    isa         task
    phase       perform-task
    stage       1
    task-object autopilot
    task-value  set-hdg-mode
    human-role  performer
    ?imaginal>
    state       free
    ?visual>
    state       free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  4
)
(spp t-e-start-autopilot-set-hdg-mode-attend-pfd :u 1000)

(p t-i-autopilot-set-hdg-human-not-performer-no-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    -crosscheck         yes
==>
    =goal>
    phase               attend-aoi
    stage               1
)

(p t-i-autopilot-set-hdg-human-not-performer-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               1
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    crosscheck          yes
    ?imaginal>
    state               free
==>
    =goal>
    crosscheck-observation      nil
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  4
)

(p t-e-visually-attend-autopilot-hdg-mode
    =goal>
    isa         task
    phase       perform-task
    stage       2
    task-object autopilot
    task-value  set-hdg-mode
    =imaginal>
    isa         aviate-situation
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1200
    screen-y    680
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-autopilot-hdg-mode-representation
    =goal>
    isa         task
    phase       perform-task
    stage       form-representation-aircraft-component
    task-object autopilot
    task-value  set-hdg-mode
    -status     autopilot-hdg
!bind! =value (read_input heading_mode)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    component-status    =value
    =goal>
    stage               3
)

(p t-i-autopilot-is-hdg-mode-tars-performer
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    component-status    2
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)

(p t-i-autopilot-is-hdg-mode-tars-performer-confirmed
    =goal>
    -crosscheck-observation     discrepancy-scored
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    component-status    2
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)
(spp t-i-autopilot-is-hdg-mode-tars-performer-confirmed :reward 0)

(p t-i-autopilot-is-not-hdg-mode-tars-performer
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    -component-status   2
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-i-autopilot-is-not-hdg-mode-tars-performer-confirmed
    =goal>
    crosscheck-observation      mode-recheck
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    -component-status   2
==>
    =goal>
    crosscheck-observation      discrepancy-scored
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-i-autopilot-is-not-hdg-mode-tars-performer-confirmed :reward 1)

(p t-i-autopilot-is-not-hdg-mode-tars-performer-first-reading
    =goal>
    crosscheck-observation      heading-confirmed
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    crosscheck          yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    -component-status   2
==>
    =goal>
    crosscheck-observation      mode-recheck
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-autopilot-is-hdg-mode-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    component-status    2
    ?manual>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-autopilot-is-not-hdg-mode-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object autopilot
    task-value  set-hdg-mode
    human-role performer
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    -component-status   2
    ?manual>
    state       free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1.6015000000000015
        finish-duration      1.6515000000000015
        para-1               heading_mode_toggle
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-visually-attend-autopilot-selected-heading
    =goal>
    isa                 task
    phase               perform-task
    stage               4
    task-object         autopilot
    task-value          set-hdg-mode
    ?visual>
    state               free
==>
    +visual-location>
    isa                 visual-location
    screen-x            1200
    screen-y            800
    =goal>
    status              autopilot-hdg
    stage               visual-encode-aircraft-component
)

(p t-e-form-autopilot-selected-heading-representation
    =goal>
    isa                 task
    phase               perform-task
    stage               form-representation-aircraft-component
    task-object         autopilot
    task-value          set-hdg-mode
    status              autopilot-hdg
    ?imaginal>
    state               free
!bind! =value (read_input heading_sel)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    component-status    =value
    =goal>
    stage               5
)

(p t-e-autopilot-hdg-mode-retrieve-current-runway
    =goal>
    isa                 task
    phase               perform-task
    stage               5
    task-object         autopilot
    task-value          set-hdg-mode
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 runway
    current             t
    =goal>
    stage               6
)

(p t-e-autopilot-hdg-mode-off-course-of-current-runway-retrieved
    =goal>
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    human-role          performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    -component-status   =value
    ?manual>
    state               free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1.0025000000000048
        finish-duration      1.0525000000000048
        para-1               heading_sel
        para-2               =value
        para-3               nil
        para-4               nil
    =goal>
    stage                    form-representation-aircraft-component
)

(p t-e-autopilot-hdg-mode-on-course-of-current-runway-retrieved
    =goal>
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    human-role          performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    component-status   =value
    ?manual>
    state               free
==>
    +manual>
    isa 			        customized-manual-action		; representing hand reach to altitude selector (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-int
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    5.0
    finish-duration		    5.050
    para-1			        alt_sel
    para-2			        5000 ; assuming cleared altitude is 5000 feet
    para-3                  nil
    para-4                  nil
    =goal>
    status                  nil
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-i-autopilot-hdg-selector-recheck-before-correction
    =goal>
    crosscheck-observation      nil
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    -component-status   =value
==>
    =goal>
    stage                       4
    crosscheck-observation      heading-recheck
)

(p t-e-autopilot-hdg-mode-off-course-tars-performer
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    -component-status   =value
==>
    +manual>
       isa         customized-manual-action
       name        agent-set-int
       preparation-duration 0.050
       initiation-duration  0.050
       execution-duration   0.020
       finish-duration      0.070
       para-1               heading_sel
       para-2               =value
       para-3               nil
       para-4               nil
    =goal>
   stage                form-representation-aircraft-component
)

(p t-i-autopilot-hdg-selector-discrepancy
    =goal>
    crosscheck-observation      heading-recheck
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    -component-status   =value
==>
    +manual>
       isa         customized-manual-action
       name        agent-set-int
       preparation-duration 0.050
       initiation-duration  0.050
       execution-duration   0.020
       finish-duration      0.070
       para-1               heading_sel
       para-2               =value
       para-3               nil
       para-4               nil
    =goal>
    crosscheck-observation      discrepancy-scored
   stage                form-representation-aircraft-component
)
(spp t-i-autopilot-hdg-selector-discrepancy :reward 1)

(p t-e-autopilot-hdg-mode-on-course-tars-performer
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    component-status    =value
==>
    =goal>
    status                  nil
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-autopilot-hdg-mode-on-course-tars-performer-before-mode-check
    =goal>
    -crosscheck-observation     discrepancy-scored
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    autonomy-role       performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    component-status    =value
==>
    =goal>
    crosscheck-observation      heading-confirmed
    status                  nil
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-i-autopilot-hdg-mode-off-course-human-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    crosscheck          yes
    -autonomy-role      performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    -component-status   =value
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  4
)

(p t-i-autopilot-hdg-mode-on-course-human-crosscheck
    =goal>
    isa                 task
    phase               perform-task
    stage               6
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    crosscheck          yes
    -autonomy-role      performer
    =retrieval>
    isa                 runway
    current             t
    runway-hdg          =value
    =imaginal>
    isa                 aircraft-component
    component-name      autopilot-hdg
    component-status    =value
==>
    =goal>
    status                  nil
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p t-e-autopilot-set-hdg-human-not-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          set-hdg-mode
    -human-role         performer
    -crosscheck         yes
    =imaginal>
    isa                 aircraft-component
    component-name      hdg-mode
    ?manual>
    state               free
==>
    =goal>
    phase               attend-aoi
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;; end of AUTOPILOT - SET HDG MODE ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;; AUTOPILOT - ENGAGE ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Check the PFD autopilot state, engage or disconnect as the task requires,
; and confirm the outcome through the task-check flow.
(p t-e-start-autopilot-engage-attend-pfd
    =goal>
    isa         task
    phase       perform-task
    stage       1
    task-object autopilot
    task-value  engage
    ?imaginal>
    state       free
    ?visual>
    state       free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-autopilot-engage-attend-pfd :u 1000)

(p t-e-visually-attend-autopilot-engage-mode
    =goal>
    isa         task
    phase       perform-task
    stage       2
    task-object autopilot
    task-value  engage
    =imaginal>
    isa         aviate-situation
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1250
    screen-y    680
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-autopilot-engage-mode-representation
    =goal>
    isa         task
    phase       perform-task
    stage       form-representation-aircraft-component
    task-object autopilot
    task-value  engage
!bind! =value (read_input flight_director)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      ap-mode
    component-status    =value
    =goal>
    stage               3
)

(p t-e-autopilot-is-not-engaged-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          engage
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      ap-mode
    -component-status   2
    ?manual>
    state       free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   1.720000000000013
        finish-duration      1.770000000000013
        para-1               autopilot
        para-2               impulsion
        para-3               nil
        para-4               nil
    =goal>
    flying                  nil
    stage                   4
)

(p t-e-autopilot-engaged-disconnect-human-autopilot
    =goal>
    isa                 task
    phase               perform-task
    stage               4
    task-object         autopilot
    task-value          engage
    human-role          performer
    ?manual>
    state               free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.020
        finish-duration      0.070
        para-1               autopilot_on_off
        para-2               false
        para-3               nil
        para-4               nil
    =goal>
    phase                   check-task-on-tars
    flying                  nil
    stage                   1
)

(p t-e-autopilot-is-engaged-human-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          engage
    human-role          performer
    =imaginal>
    isa                 aircraft-component
    component-name      ap-mode
    component-status    2
    ?manual>
    state       free
==>
    =goal>
    phase                   check-task-on-tars
    flying                  nil
    stage                   1
)

(p t-i-autopilot-engage-human-not-performer
    =goal>
    isa                 task
    phase               perform-task
    stage               3
    task-object         autopilot
    task-value          engage
    -human-role         performer
    =imaginal>
    isa                 aircraft-component
    component-name      ap-mode
    ?manual>
    state       free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   3
        finish-duration      3.050
        para-1               task_approve
        para-2               true
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
    flying                  nil
)

(p t-e-autopilot-engaged-disconnect-human-autopilot
    =goal>
    isa                 task
    phase               perform-task
    stage               4
    task-object         autopilot
    task-value          engage
    -human-role         performer
    ?manual>
    state               free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.020
        finish-duration      0.070
        para-1               autopilot_on_off
        para-2               false
        para-3               nil
        para-4               nil
    =goal>
    phase                   check-task-on-tars
    stage                   1
    flying                  nil
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;; end of AUTOPILOT - ENGAGE ;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;; ALARM - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Every alarm announcement reads PFD, ND, then EICAS before vocalizing.
(p t-i-alarm-require-crosscheck-after-allocation
    =goal>
    isa             task
    task-object     alarm
    task-value      announce
    phase           check-allocation
    stage           7
    -autonomy-role  n-a
==>
    =goal>
    phase           request-tars-input
    stage           1
    crosscheck      yes
    crosscheck-choice nil
    crosscheck-next-phase nil
)

(p t-e-start-alarm-announce-request-pfd
    =goal>
    isa             task
    task-object     alarm
    task-value      announce
    phase           perform-task
    stage           1
==>
    =goal>
    crosscheck      yes
    phase           request-pfd-situation
    situation-return-phase perform-task
    situation-return-stage alarm-after-pfd
)
(spp t-e-start-alarm-announce-request-pfd :u 1000)

(p t-e-alarm-announce-request-nd
    =goal>
    isa             task
    task-object     alarm
    task-value      announce
    phase           perform-task
    stage           alarm-after-pfd
==>
    =goal>
    phase           request-nd-situation
    situation-return-phase perform-task
    situation-return-stage alarm-after-nd
)

(p t-e-start-alarm-announce-visually-attend-eicas
    =goal>
    isa         task
    task-object alarm
    task-value  announce
    phase       perform-task
    stage       alarm-after-nd
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    =goal>
    phase       waiting-for-eicas
    stage       1
    +imaginal>
    isa         eicas-situation
    cas         clear
    cas-status  no-alert
    +goal-2>
    isa         task
    task-object eicas
    phase       read-eicas
    stage       1
)
(spp t-e-start-alarm-announce-visually-attend-eicas :u 1000)


(p t-i-tars-alarm-crosscheck-confirmed
    =goal>
    isa                         task
    task-object                 alarm
    task-value                  announce
    phase                       waiting-for-eicas
    stage                       1
    crosscheck-observation      awaiting-eicas
    -tars-alarm-engine-side     nil
    tars-alarm-engine-side      =side
    =goal-2>
    task-object                 eicas
    phase                       eicas-complete
    eicas-failure-side          =side
==>
    =goal-2>
    =goal>
    crosscheck-observation      nil
)

(p t-i-tars-alarm-crosscheck-discrepancy
    =goal>
    isa                         task
    task-object                 alarm
    task-value                  announce
    phase                       waiting-for-eicas
    stage                       1
    crosscheck-observation      awaiting-eicas
    tars-alarm-engine-side      =reported-side
    =goal-2>
    task-object                 eicas
    phase                       eicas-complete
    eicas-failure-side          =side
    -eicas-failure-side         =reported-side
==>
    =goal-2>
    =goal>
    crosscheck-observation      nil
)

(p t-i-tars-alarm-crosscheck-inconclusive
    =goal>
    isa                         task
    task-object                 alarm
    task-value                  announce
    phase                       waiting-for-eicas
    stage                       1
    crosscheck-observation      awaiting-eicas
    =goal-2>
    task-object                 eicas
    phase                       eicas-complete
    eicas-failure-side          nil
==>
    -goal-2>
    =goal>
    phase                       attend-aoi
    stage                       1
    crosscheck-observation      nil
)

(p t-e-form-left-engine-alarm-representation-from-cas
    =goal>
    -crosscheck-observation     awaiting-eicas
    isa         task
    task-object alarm
    task-value  announce
    phase       waiting-for-eicas
    stage       1
    =goal-2>
    isa         task
    task-object eicas
    phase       eicas-complete
    =imaginal>
    isa         eicas-situation
    <e1-n1      30
    ?imaginal>
    state       free
==>
    +imaginal>
    isa                 aircraft-component
    component-name      cas-alarm
    component-status    low-oil-pressure-left
    -goal-2>
    =goal>
    stage               2
)

(p t-e-form-right-engine-alarm-representation-from-cas
    =goal>
    -crosscheck-observation     awaiting-eicas
    isa         task
    task-object alarm
    task-value  announce
    phase       waiting-for-eicas
    stage       1
    =goal-2>
    isa         task
    task-object eicas
    phase       eicas-complete
    =imaginal>
    isa         eicas-situation
    <e2-n1      30
    ?imaginal>
    state       free
==>
    +imaginal>
    isa                 aircraft-component
    component-name      cas-alarm
    component-status    low-oil-pressure-right
    -goal-2>
    =goal>
    stage               2
)

(p t-e-vocalize-alarm
    =goal>
    isa                 task
    task-object         alarm
    task-value          announce
    phase               waiting-for-eicas
    stage               2
    =imaginal>
    isa                 aircraft-component
    component-name      cas-alarm
    component-status    =value
    ?vocal>
    state               free
==>
    +vocal>
    cmd                 speak
    string              =value
    =goal>
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of ALARM - ANNOUNCE ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; CHECK - SAFE ALTITUDE REACHED ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check PFD altitude, adjust the target for the human performer when low,
; or wait for autonomy to reach the threshold.
(p t-e-start-check-safe-altitude-reached-visually-attend-pfd
    =goal>
    isa                 task
    task-object         check
    task-value          safe-altitude-reached
    phase               perform-task
    stage               1
    ?imaginal>
    state               free
    ?visual>
    state               free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-check-safe-altitude-reached-visually-attend-pfd :u 1000)

(p t-e-safe-altitude-reached-go-to-check-task-on-tars
    =goal>
    isa                 task
    task-object         check
    task-value          safe-altitude-reached
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    >=altitude          1400
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-safe-altitude-not-reached-set-altitude-target
    =goal>
    isa                 task
    task-object         check
    task-value          safe-altitude-reached
    human-role          performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <altitude          1400
    ?manual>
    state               free
==>
    +manual>
        isa         customized-manual-action
        name        agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.020
        finish-duration      0.070
        para-1               altitude_target
        para-2               5000
        para-3               nil
        para-4               nil
    =goal>
        stage                1
)

(p t-e-safe-altitude-not-reached-wait-for-autonomy
    =goal>
    isa                 task
    task-object         check
    task-value          safe-altitude-reached
    -human-role         performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <altitude           1400
==>
    =goal>
    phase               attend-aoi
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of CHECK - SAFE ALTITUDE REACHED ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;; ALTITUDE - CHECK 1500 FT AGL ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the PFD threshold, adjust the altitude target for a human
; performer when low, or wait for autonomy to reach 1500 ft AGL.
(p t-e-start-altitude-check-1500-ft-agl-attend-pfd
    =goal>
    isa                 task
    task-object         altitude
    task-value          check-1500ft-agl
    phase               perform-task
    stage               1
    ?imaginal>
    state               free
    ?visual>
    state               free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-altitude-check-1500-ft-agl-attend-pfd :u 1000)

(p t-e-altitude-at-1500-ft-agl-check-task-on-tars
    =goal>
    isa                 task
    task-object         altitude
    task-value          check-1500ft-agl
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    >=altitude          1500
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-altitude-below-1500-ft-agl-set-target
    =goal>
    isa                 task
    task-object         altitude
    task-value          check-1500ft-agl
    human-role          performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <altitude           1500
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.020
        finish-duration      0.070
        para-1              altitude_target
        para-2              5000
        para-3              nil
        para-4              nil
    =goal>
    stage               1
)

(p t-e-altitude-below-1500-ft-agl-wait-for-autonomy
    =goal>
    isa                 task
    task-object         altitude
    task-value          check-1500ft-agl
    -human-role         performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <altitude           1500
==>
    =goal>
    phase               attend-aoi
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; end of ALTITUDE - CHECK 1500 FT AGL ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; AIRSPEED - CHECK V2 + 10 ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check airspeed against the task branch thresholds, adjusting pitch for
; the human performer or waiting for autonomy as appropriate.
(p t-e-start-airspeed-check-v2-plus-10-attend-pfd
    =goal>
    isa                 task
    task-object         airspeed
    task-value          check-v2+10
    phase               perform-task
    stage               1
    ?visual>
    state               free
    ?imaginal>
    state               free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-airspeed-check-v2-plus-10-attend-pfd :u 1000)

; Human pitch correction uses 110 knots; the autonomy wait rule checks below 130 knots.
(p t-e-airspeed-at-v2-plus-10-check-task-on-tars
    =goal>
    isa                 task
    task-object         airspeed
    task-value          check-v2+10
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    >airspeed           110
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-airspeed-below-v2-plus-10-adjust-pitch
    =goal>
    isa                 task
    task-object         airspeed
    task-value          check-v2+10
    human-role          performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <=airspeed           110
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-impulsion
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.33
        finish-duration      0.380
        para-1               nose_up
        para-2               impulsion
        para-3               nil
        para-4               nil
    =goal>
    stage               1
)

(p t-e-airspeed-below-v2-plus-10-wait-for-autonomy
    =goal>
    isa                 task
    task-object         airspeed
    task-value          check-v2+10
    -human-role         performer
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aviate-situation
    <airspeed           130
==>
    =goal>
    phase               attend-aoi
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of AIRSPEED - CHECK V2 + 10 ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; OBSTACLES - CHECK CLEAR ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the outside view and navigation display before confirming the
; obstacle-clear task.
(p t-e-start-obstacles-check-clear-attend-outside-window
    =goal>
    isa                 task
    task-object         obstacles
    task-value          check-clear
    phase               perform-task
    stage               1
    ?visual>
    state               free
    ?imaginal>
    state               free
==>
    =goal>
    phase                   request-outside-window-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-obstacles-check-clear-attend-outside-window :u 1000)

(p t-e-obstacles-check-clear-attend-navigation
    =goal>
    isa                 task
    task-object         obstacles
    task-value          check-clear
    phase               perform-task
    stage               2
    =imaginal>
    isa                outside-world-situation
    ?imaginal>
    state               free
==>
    =goal>
    phase                   request-nd-situation
    situation-return-phase  perform-task
    situation-return-stage  3
)

(p t-e-obstacles-check-clear-check-task-on-tars
    =goal>
    isa                 task
    task-object         obstacles
    task-value          check-clear
    phase               perform-task
    stage               3
    =imaginal>
    isa                 navigate-situation
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;; end of OBSTACLES - CHECK CLEAR ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; FLAPS - HANDLE UP ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the flap state, retract it when the human is responsible, or
; crosscheck autonomy's retraction when required.
(p t-e-start-flaps-handle-up-visually-attend-flaps
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               1
    ?imaginal>
    state               free
    ?visual>
    state               free
==>
    +visual-location>
    isa                 visual-location
    screen-x            1690
    screen-y            1010
    =goal>
    crosscheck-observation      nil
    stage               visual-encode-aircraft-component
)
(spp t-e-start-flaps-handle-up-visually-attend-flaps :u 1000)

(p t-e-form-flaps-handle-up-status-representation
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               form-representation-aircraft-component
    ?imaginal>
    state               free
!bind! =value (read_input flaps)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    =value
    =goal>
    stage               action
)

(p t-e-flaps-handle-up-retract
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    human-role          performer
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    -component-status   0
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-double
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.7176666666666544
        finish-duration      0.7676666666666544
        para-1              flaps
        para-2              0
        para-3              nil
        para-4              nil
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-i-flaps-handle-up-no-crosscheck
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    -human-role         performer
    crosscheck          no
    phase               perform-task
    stage               action
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-i-flaps-handle-up-wait-for-autonomy
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                 task
    task-object         flap-handle
    task-value          up
    -human-role         performer
    crosscheck          yes
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    -component-status   0
==>
    +temporal>
    isa                 time
    ticks               0
    =goal>
    stage               waiting-for-flaps-retraction
)

(p t-i-flaps-handle-up-wait-for-autonomy-confirmed
    =goal>
    crosscheck-observation      awaiting-recheck
    isa                 task
    task-object         flap-handle
    task-value          up
    -human-role         performer
    crosscheck          yes
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    -component-status   0
==>
    +temporal>
    isa                 time
    ticks               0
    =goal>
    crosscheck-observation      discrepancy-scored
    stage               waiting-for-flaps-retraction
)
(spp t-i-flaps-handle-up-wait-for-autonomy-confirmed :reward 1)

(p t-i-flaps-handle-up-wait-for-autonomy-first-reading
    =goal>
    crosscheck-observation      nil
    isa                 task
    task-object         flap-handle
    task-value          up
    -human-role         performer
    crosscheck          yes
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    -component-status   0
==>
    +temporal>
    isa                 time
    ticks               0
    =goal>
    crosscheck-observation      awaiting-recheck
    stage               waiting-for-flaps-retraction
)

(p t-i-flaps-handle-up-poll-after-50-ticks
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    crosscheck          yes
    phase               perform-task
    stage               waiting-for-flaps-retraction
    =temporal>
    isa                 time
    >=ticks             50
    ?imaginal>
    state               free
!bind! =value (read_input flaps)
==>
    +temporal>
    isa                 clear
    +imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    =value
    =goal>
    stage               action
)

(p t-e-flaps-handle-up-already-retracted
    =goal>
    -crosscheck                 yes
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)

(p t-e-flaps-handle-up-already-retracted-human-performer
    =goal>
    human-role                  performer
    crosscheck                  yes
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)

(p t-e-flaps-handle-up-already-retracted-discrepancy-already-scored
    =goal>
    -human-role                 performer
    crosscheck                  yes
    crosscheck-observation      discrepancy-scored
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)

(p t-e-flaps-handle-up-already-retracted-tars-crosscheck
    =goal>
    -human-role                 performer
    crosscheck                  yes
    -crosscheck-observation     discrepancy-scored
    isa                 task
    task-object         flap-handle
    task-value          up
    phase               perform-task
    stage               action
    =imaginal>
    isa                 aircraft-component
    component-name      flaps
    component-status    0
==>
    =goal>
    crosscheck-observation      nil
    phase               check-task-on-tars
    stage               1
)
(spp t-e-flaps-handle-up-already-retracted-tars-crosscheck :reward 0)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of FLAPS - HANDLE UP ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; ATC - CONTACT MAYDAY ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-atc-contact-mayday
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               1
    status              nil
    human-role          performer
    ?imaginal>
    state               free
==>
    +imaginal>
    isa                 emergency-communication
    type                mayday
    =goal>
    stage               2
    status              atc-building-emergency-call
)
(spp t-e-start-atc-contact-mayday :u 1000)

; After approving TARS's Mayday call, either monitor ATC or leave it to TARS.
(p t-i-atc-contact-mayday-autonomy-performer-approve
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               1
    status              nil
    -human-role         performer
    autonomy-role       performer
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   2.002
        finish-duration      2.052
        para-1              task_approve
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    atc-attention       decode
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started nil
)
(spp t-i-atc-contact-mayday-autonomy-performer-approve :u 1000)

(p t-i-atc-contact-mayday-autonomy-performer-approve-defer-atc
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               1
    status              nil
    -human-role         performer
    autonomy-role       performer
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   3
        finish-duration      3.050
        para-1              task_approve
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    atc-attention       defer
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started nil
)
(spp t-i-atc-contact-mayday-autonomy-performer-approve-defer-atc :u 1000)

; Shared Mayday/PanPan contact path. The starter selects the communication
; type; these stages retain it while constructing the call. Speech and
; Ingescape requests branch by task-value after the shared stages.
(p t-e-atc-emergency-without-tars-retrieve-callsign
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2
    status              atc-building-emergency-call
    human-role          performer
    tars-input          nil
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 callsign
    =goal>
    stage               2-1
)

(p t-e-atc-emergency-callsign-retrieved
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-1
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            nil
    failure-situation   nil
    heading             nil
    altitude            nil
    =retrieval>
    isa                 callsign
    content             =value
==>
    +imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value
    =goal>
    stage               2-2
)

(p t-e-atc-emergency-retrieve-failure-situation
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-2
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    -callsign            nil
    failure-situation   nil
    heading             nil
    altitude            nil
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 failure-situation
    has-failure         t
    -engine-side        nil
    =goal>
    stage               2-3
)

(p t-e-atc-emergency-failure-situation-retrieved
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-3
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   nil
    heading             nil
    altitude            nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    -engine-side        nil
    engine-side         =value_engine_failure
==>
    +imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   =value_engine_failure
    =goal>
    stage               2-4
)

(p t-e-atc-emergency-failure-situation-not-retrieved
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-3
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   nil
    heading             nil
    altitude            nil
    ?retrieval>
    state               error
==>
    =goal>
    stage              2
)


(p t-e-atc-emergency-attend-heading
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-4
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    -callsign           nil
    -failure-situation  nil
    heading             nil
    altitude            nil
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1260
    screen-y            790
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-atc-emergency-form-heading-representation
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               form-representation-aircraft-component
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   =value_failure_situation
    heading             nil
    altitude            nil
!bind! =value (read_input heading)
==>
    +imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   =value_failure_situation
    heading             =value
    =goal>
    stage               2-5
)

(p t-e-atc-emergency-attend-altitude
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2-5
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    -callsign           nil
    -failure-situation  nil
    -heading            nil
    altitude            nil
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1350
    screen-y            750
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-atc-emergency-form-altitude-representation
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               form-representation-aircraft-component
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   =value_failure_situation
    heading             =value_heading
    altitude            nil
!bind! =value (read_input altitude)
==>
    +imaginal>
    isa                 emergency-communication
    type                =emergency_type
    callsign            =value_callsign
    failure-situation   =value_failure_situation
    heading             =value_heading
    altitude            =value
    =goal>
    stage               atc-emergency-push-ptt
)

(p t-e-atc-emergency-without-tars-push-ptt
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-emergency-push-ptt
    status              atc-building-emergency-call
    tars-input          nil
    =imaginal>
    isa                 emergency-communication
    type                =emergency_type
    ?manual>
    state               free
==>
    =imaginal>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.100
        para-1              push_to_talk
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    stage               4
)

(p t-i-atc-emergency-with-tars-push-ptt
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               2
    status              atc-building-emergency-call
    human-role          performer
    -tars-input         nil
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.100
        para-1              push_to_talk
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    stage               3
)

(p t-i-atc-emergency-with-tars-attend-input
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               3
    status              atc-building-emergency-call
    human-role          performer
    ?visual>
    state               free
==>
    +visual-location>
    isa                 visual-location
    screen-x            440
    screen-y            1250
    =goal>
    stage               4
)

(p t-e-atc-contact-mayday-speak
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               4
    status              atc-building-emergency-call
    human-role          performer
    ?visual>
    state               free
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    +vocal>
    cmd                 speak
    string              mayday-mayday-mayday--cessna-papa-oscar-lima-yankee-engine-fire-value-feet-continuing-value-degrees-heading-two-souls-on-board
    =goal>
    stage               5
)

(p t-e-atc-emergency-release-ptt
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               5
    status              atc-building-emergency-call
    human-role          performer
    ?vocal>
    state               free
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.100
        para-1              push_to_talk
        para-2              false
        para-3              nil
        para-4              nil
    =goal>
    stage                   6
)

; Complete the Mayday contact's TARS check before requesting an ATC reply.
; The request is what starts the reply, so the readback remains downstream.
(p t-i-check-mayday-contact-after-ptt-off
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               6
    status              atc-building-emergency-call
    human-role          performer
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
    shortcut-target     mayday-request-after-check
)
(spp t-i-check-mayday-contact-after-ptt-off :u 2000)

(p t-e-atc-contact-send-request-declare-mayday
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               send-mayday-request-after-check
    status              atc-building-emergency-call
    human-role          performer
    shortcut-target     mayday-request-after-check
    ?vocal>
    state               free
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.000
        finish-duration      0.050
        para-1               declare_mayday
        para-2               5
        para-3               nil
        para-4               nil
    +temporal>
    isa                 time
    ticks               0
    =goal>
    stage               await-atc-callsign
    status              atc-awaiting-callsign
    shortcut-target     nil
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started t
)

(p t-i-atc-emergency-wait-for-autonomy
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               1
    status              nil
    -human-role         performer
    -autonomy-role      performer
==>
    =goal>
    phase               attend-aoi
    stage               1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; end of ATC - CONTACT MAYDAY ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; ATC - READBACK ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Attend ATC words while awaiting the callsign. TARS words are encoded
; independently and leave this wait intact. The TARS-scripted contact has no
; callsign in imaginal, so use the self-callsign declarative chunk.
(p t-i-atc-readback-detect-callsign-audio
    =goal>
    isa                 task
    - atc-attention     defer
    task-object         atc
    phase               perform-task
    stage               await-atc-callsign
    status              atc-awaiting-callsign
    =aural-location>
    isa                 audio-event
    location            atc
    id                  =event
    ?aural>
    state               free
    ?goal-3>
    buffer          empty
==>
    +aural>
    event               =event
    =goal>
    stage               encode-sound
)
(spp t-i-atc-readback-detect-callsign-audio :u 2000)

(p t-i-atc-readback-human-is-not-performer
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    -panpan-vector-proposal t
    -human-role         performer
==>
    =goal>
    phase               attend-aoi
    status              wait-teammate
    stage               1
)
(spp t-i-atc-readback-human-is-not-performer :u 1000)

(p t-i-atc-readback-tars-proposes-input-vectors-will-crosscheck
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    panpan-vector-proposal t
    -human-role         performer
    crosscheck          yes
==>
    =goal>
    phase                       resolve-panpan-vector-proposal
    crosscheck-choice           yes
    panpan-vector-proposal      scoring
)
(spp t-i-atc-readback-tars-proposes-input-vectors-will-crosscheck :u 2000)

(p t-i-atc-readback-tars-proposes-input-vectors-will-not-crosscheck
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    panpan-vector-proposal t
    -human-role         performer
    crosscheck          no
==>
    =goal>
    phase                       resolve-panpan-vector-proposal
    crosscheck-choice           no
    panpan-vector-proposal      scoring
)
(spp t-i-atc-readback-tars-proposes-input-vectors-will-not-crosscheck :u 2000)



; Stop the temporal timer at 65 accumulated ticks, but keep listening for
; delayed ATC audio. The timer measures a listening interval, not the ATC
; reply deadline; abandoning this state discards the scripted ATC clearance.
(p t-i-atc-callsign-wait-timeout
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               await-atc-callsign
    status              atc-awaiting-callsign
    atc-callsign-wait-ticks =prior
    =temporal>
    isa                 time
    ticks               =current
    !eval! (atc-callsign-budget-expired =prior =current)
==>
    +temporal>
    isa                 clear
    =goal>
    stage               await-atc-callsign
    atc-callsign-wait-ticks 65
)
(spp t-i-atc-callsign-wait-timeout :u 1000)

; An audicon can decay between selection and encoding. Keep the bounded
; callsign wait active instead of leaving the goal at encode-sound.
(p t-e-atc-callsign-audio-encoding-failed
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    ?aural>
    state               error
==>
    -aural>
    =goal>
    stage               await-atc-callsign
)

(p t-e-atc-readback-heard-own-callsign
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    =imaginal>
    isa                 emergency-communication
    type                mayday
    callsign            =ours
    =aural>
    isa                 sound
    location            atc
    content             =ours
==>
    +imaginal>
    isa                 clearance
    procedure           emergency-landing
    callsign            =ours
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    status              atc-listening-clearance
)
(spp t-e-atc-readback-heard-own-callsign :u 2000)

(p atc-readback-heard-own-callsign-with-tars
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    =imaginal>
    isa                 emergency-communication
    type                mayday
    callsign            nil
    =aural>
    isa                 sound
    location            atc
    content             c-poly
==>
    +imaginal>
    isa                 clearance
    procedure           emergency-landing
    callsign            c-poly
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    status              atc-listening-clearance
)
(spp atc-readback-heard-own-callsign-with-tars :u 2000)

(p atc-readback-panpan-heard-own-callsign
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    =imaginal>
    isa                 emergency-communication
    type                panpan
    callsign            =ours
    =aural>
    isa                 sound
    location            atc
    content             =ours
==>
    +imaginal>
    isa                 clearance
    procedure           panpan-vectors
    callsign            =ours
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    status              atc-listening-clearance
)
(spp atc-readback-panpan-heard-own-callsign :u 2000)

(p atc-readback-panpan-heard-own-callsign-with-tars
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    =imaginal>
    isa                 emergency-communication
    type                panpan
    callsign            nil
    =aural>
    isa                 sound
    location            atc
    content             c-poly
==>
    +imaginal>
    isa                 clearance
    procedure           panpan-vectors
    callsign            c-poly
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    status              atc-listening-clearance
)
(spp atc-readback-panpan-heard-own-callsign-with-tars :u 2000)

(p t-e-atc-readback-ignore-word-before-callsign
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-awaiting-callsign
    =imaginal>
    isa                 emergency-communication
    =aural>
    isa                 sound
    location            atc
==>
    =imaginal>
    =goal>
    stage               await-atc-callsign
)
(spp t-e-atc-readback-ignore-word-before-callsign :u 1000)

; After the callsign, each word restarts the existing silence timer. Mayday
; uses heading and runway; PanPan uses heading, altitude, and navigation.
; Tower identification and acknowledgements do not change the clearance.
(p t-e-atc-readback-heard-runway-heading
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             continue-runway-heading
==>
    =imaginal>
    heading             continue-runway-heading
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-runway-heading :u 1000)

(p t-e-atc-readback-heard-landing-runway-24r
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             you-are-cleared-to-return-to-runway-24r-to-land
==>
    =imaginal>
    runway              runway-two-four-right
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-landing-runway-24r :u 1000)

(p t-e-atc-readback-heard-landing-runway-24l
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             you-are-cleared-to-return-to-runway-24l-to-land
==>
    =imaginal>
    runway              runway-two-four-left
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-landing-runway-24l :u 1000)

(p t-e-atc-readback-heard-landing-runway-06l
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             you-are-cleared-to-return-to-runway-06l-to-land
==>
    =imaginal>
    runway              runway-zero-six-left
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-landing-runway-06l :u 1000)

; PanPan vectors use one of three runway-specific heading/ILS pairs.
; The altitude instruction is the same in all three replies.
(p t-e-atc-readback-panpan-heard-heading-330
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    =aural>
    isa                 sound
    location            atc
    content             turn-right-heading-330
==>
    =imaginal>
    heading             turn-right-heading-330
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    received-vector-heading turn-right-heading-330
)
(spp t-e-atc-readback-panpan-heard-heading-330 :u 1000)

(p t-e-atc-readback-panpan-heard-left-heading-150
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    =aural>
    isa                 sound
    location            atc
    content             turn-left-heading-150
==>
    =imaginal>
    heading             turn-left-heading-150
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    received-vector-heading turn-left-heading-150
)
(spp t-e-atc-readback-panpan-heard-left-heading-150 :u 1000)

(p t-e-atc-readback-panpan-heard-right-heading-150
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    =aural>
    isa                 sound
    location            atc
    content             turn-right-heading-150
==>
    =imaginal>
    heading             turn-right-heading-150
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    received-vector-heading turn-right-heading-150
)
(spp t-e-atc-readback-panpan-heard-right-heading-150 :u 1000)

(p t-e-atc-readback-panpan-heard-altitude-3000
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    =aural>
    isa                 sound
    location            atc
    content             descend-to-3000-feet
==>
    =imaginal>
    altitude            descend-to-3000-feet
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
    received-vector-altitude descend-to-3000-feet
)
(spp t-e-atc-readback-panpan-heard-altitude-3000 :u 1000)

(p t-e-atc-readback-panpan-heard-ils-runway-24r
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-330
    =aural>
    isa                 sound
    location            atc
    content             expect-ils-runway-24r
==>
    =imaginal>
    navigation          expect-ils-runway-24r
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-panpan-heard-ils-runway-24r :u 1000)

(p t-e-atc-readback-panpan-heard-ils-runway-24l
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-left-heading-150
    =aural>
    isa                 sound
    location            atc
    content             expect-ils-runway-24l
==>
    =imaginal>
    navigation          expect-ils-runway-24l
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-panpan-heard-ils-runway-24l :u 1000)

(p t-e-atc-readback-panpan-heard-ils-runway-06r
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-150
    =aural>
    isa                 sound
    location            atc
    content             expect-ils-runway-06r
==>
    =imaginal>
    navigation          expect-ils-runway-06r
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-panpan-heard-ils-runway-06r :u 1000)

; The tower may deliver its clearance as one answer after a separate callsign.
; Capture both required fields before the existing silence/readback path.
(p t-e-atc-readback-heard-complete-mayday-answer-24r
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             montreal-tower-roger-mayday-continue-runway-heading-you-are-cleared-to-return-to-runway-24r-to-land-emergency-vehicles-are-standing-by
==>
    =imaginal>
    heading             continue-runway-heading
    runway              runway-two-four-right
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-complete-mayday-answer-24r :u 2000)

(p t-e-atc-readback-heard-complete-mayday-answer-24l
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             montreal-tower-roger-mayday-continue-runway-heading-you-are-cleared-to-return-to-runway-24l-to-land-emergency-vehicles-are-standing-by
==>
    =imaginal>
    heading             continue-runway-heading
    runway              runway-two-four-left
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-complete-mayday-answer-24l :u 2000)

(p t-e-atc-readback-heard-complete-mayday-answer-06l
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    =aural>
    isa                 sound
    location            atc
    content             montreal-tower-roger-mayday-continue-runway-heading-you-are-cleared-to-return-to-runway-06l-to-land-emergency-vehicles-are-standing-by
==>
    =imaginal>
    heading             continue-runway-heading
    runway              runway-zero-six-left
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-complete-mayday-answer-06l :u 2000)

(p t-e-atc-readback-heard-other-word
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               encode-sound
    status              atc-listening-clearance
    =imaginal>
    isa                 clearance
    procedure           =procedure
    =aural>
    isa                 sound
    location            atc
==>
    =imaginal>
    +temporal>
    isa                 clear
    =goal>
    stage               start-timing
)
(spp t-e-atc-readback-heard-other-word :u 100)

(p t-e-atc-readback-start-after-silence
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    human-role          performer
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    callsign            =callsign
    heading             =heading
    runway              =runway
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    +manual>
    isa                 customized-manual-action
    name                agent-set-bool
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1              push_to_talk
    para-2              true
    para-3              nil
    para-4              nil
    =goal>
    stage               atc-readback-callsign
)

; When ATC has finished its PanPan answer, check whether TARS has already
; advanced to the after-takeoff checklist. Retain the complete clearance
; because the shared TARS check replaces imaginal.
(p t-i-panpan-answer-check-for-after-takeoff-checklist
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    human-role          performer
    panpan-answer-checklist-attempted nil
    panpan-checklist-completed nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    callsign            =callsign
    heading             =heading
    altitude            =altitude
    navigation          =navigation
    -callsign           nil
    -heading            nil
    -altitude                    nil
    -navigation         nil
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    -imaginal>
    =goal>
    phase                       check-task-on-tars
    stage                       1
    status                      panpan-answer-awaiting-checklist
    received-vector-callsign    =callsign
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    received-vector-navigation  =navigation
    panpan-vectors-after-checklist t
    panpan-readback-after-checklist t
    panpan-answer-checklist-attempted t
)
(spp t-i-panpan-answer-check-for-after-takeoff-checklist :u 3000)

(p t-e-atc-readback-panpan-start-after-silence
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    human-role          performer
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    -callsign           nil
    -heading            nil
    -altitude                    nil
    -navigation         nil
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    +manual>
    isa                 customized-manual-action
    name                agent-set-bool
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1              push_to_talk
    para-2              true
    para-3              nil
    para-4              nil
    =goal>
    stage               atc-readback-callsign
)

; The pilot still encodes the ATC clearance when TARS performs the readback.
; Skip only the pilot's PTT and vocal stages once the clearance is complete.
(p t-i-atc-readback-mayday-tars-performer-after-silence
    =goal>
    isa                 task
    task-object         atc
    task-value          contact
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    -human-role         performer
    autonomy-role       performer
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    -callsign           nil
    -heading            nil
    -runway             nil
==>
    =imaginal>
    =goal>
    phase               check-task-on-tars
    stage               1
    status              nil
)

(p t-i-atc-readback-panpan-tars-performer-after-silence
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    -human-role         performer
    autonomy-role       performer
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    -callsign           nil
    -heading            nil
    -altitude                    nil
    -navigation         nil
==>
    =imaginal>
    =goal>
    stage               follow-vectors
    status              nil
)

(p t-e-atc-readback-say-callsign
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-callsign
    =imaginal>
    isa                 clearance
    procedure           =procedure
    callsign            =callsign
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =callsign
    =goal>
    stage               atc-readback-heading
)

(p t-e-atc-readback-say-heading
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-heading
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    heading             =heading
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =heading
    =goal>
    stage               atc-readback-cleared-to-land
)

(p t-e-atc-readback-say-cleared-to-land
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-cleared-to-land
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              cleared-to-land
    =goal>
    stage               atc-readback-runway
)

(p t-e-atc-readback-say-runway
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-runway
    =imaginal>
    isa                 clearance
    procedure           emergency-landing
    runway              =runway
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =runway
    =goal>
    stage               ptt-off
)

(p t-e-atc-readback-panpan-say-heading
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-heading
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             =heading
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =heading
    =goal>
    stage               atc-readback-panpan-altitude
)

(p t-e-atc-readback-panpan-say-altitude
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-panpan-altitude
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            =altitude
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =altitude
    =goal>
    stage               atc-readback-panpan-navigation
)

(p t-e-atc-readback-panpan-say-navigation
    =goal>
    isa                 task
    task-object         atc
    phase               perform-task
    stage               atc-readback-panpan-navigation
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    navigation          =navigation
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              =navigation
    =goal>
    stage               ptt-off
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; end of ATC - READBACK ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of ENG FAILURE DURING TAKEOFF ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;; ENGINE FIRE ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;; THROTTLE AFFECTED ENGINE - IDLE ;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Select the assigned engine, inspect the fire/EICAS state, adjust its
; throttle, and verify the resulting engine N1 values.
(p t-i-throttle-affected-engine-idle-trust-tars-left
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           1
    crosscheck      no
    tars-input      throttle-left-engine-to-idle
    ?manual>
    state           free
==>
    +manual>
    isa             customized-manual-action
    name            agent-set-double
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.9043333333333312
    finish-duration      1.9543333333333312
    para-1          l_throttle
    para-2          0
    para-3
    para-4
    =goal>
    status          l_throttle
    phase           check-task-on-tars
    stage           1
)
(spp t-i-throttle-affected-engine-idle-trust-tars-left :u 1000)

(p t-i-throttle-affected-engine-idle-trust-tars-right
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           1
    crosscheck      no
    tars-input      throttle-right-engine-to-idle
    ?manual>
    state           free
==>
    +manual>
    isa             customized-manual-action
    name            agent-set-double
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.9043333333333312
    finish-duration      1.9543333333333312
    para-1          r_throttle
    para-2          0
    para-3
    para-4
    =goal>
    status          r_throttle
    phase           check-task-on-tars
    stage           1
)
(spp t-i-throttle-affected-engine-idle-trust-tars-right :u 1000)

(p t-e-start-throttle-affected-engine-idle-retrieve-engine-failure-situation
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           1
    - crosscheck    no
    ?retrieval>
    state           free
==>
    +retrieval>
    isa             failure-situation
    has-failure     t
    -engine-side    nil
    =goal>
    stage           2
)
(spp t-e-start-throttle-affected-engine-idle-retrieve-engine-failure-situation :u 1000)

; Fall back to verification for missing or unrecognized TARS input. This rule
; also matches a valid input, but its lower utility lets the direct path win.
(p t-e-throttle-affected-engine-idle-no-crosscheck-fallback
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           1
    crosscheck      no
    ?retrieval>
    state           free
==>
    +retrieval>
    isa             failure-situation
    has-failure     t
    -engine-side    nil
    =goal>
    stage           2
)
(spp t-e-throttle-affected-engine-idle-no-crosscheck-fallback :u 10)

(p t-e-engine-fire-failure-situation-retrieved
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           2
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     =value
==>
    =goal>
    stage           3
)

(p t-e-engine-fire-failure-situation-not-retrieved
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           2
    ?retrieval>
    state           error
==>
    =goal>
    stage           3
)

(p t-e-engine-fire-visually-attend-l-eng-fire-button
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           3
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1570
    screen-y        540
    =goal>
    stage           visual-encode-aircraft-component
)

(p t-e-engine-fire-form-l-eng-fire-button-representation
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           form-representation-aircraft-component
    ?imaginal>
    state           free
!bind! =value (read_input   l_engine_fire)
==>
    +imaginal>
    isa             eicas-situation
    cas             clear
    cas-status      no-alert
    l-eng-fire      =value
    =goal>
    stage           4
)

(p t-e-engine-fire-visually-attend-r-eng-fire-button
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           4
    =imaginal>
    isa             eicas-situation
    -l-eng-fire     nil
    ?visual>
    state           free
==>
    =imaginal>
    +visual-location>
    isa             visual-location
    screen-x        2050
    screen-y        540
    =goal>
    stage           visual-encode-aircraft-component
)

(p t-e-engine-fire-form-r-eng-fire-button-representation
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           form-representation-aircraft-component
    =imaginal>
    isa             eicas-situation
    -l-eng-fire     nil
    l-eng-fire      =value_l
    ?imaginal>
    state           free
!bind! =value (read_input r_engine_fire)
==>
    +imaginal>
    isa             eicas-situation
    cas             clear
    cas-status      no-alert
    l-eng-fire      =value_l
    r-eng-fire      =value
   =goal>
   stage            5
)

(p t-e-engine-fire-visually-attend-eicas
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           5
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    =goal>
    phase           waiting-for-eicas
    stage           1
    +goal-2>
    isa             task
    task-object     eicas
    phase           read-eicas
    stage           1
)

(p t-e-engine-fire-point-to-engine-gauges
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           waiting-for-eicas
    stage           1
    =goal-2>
    isa             task
    task-object     eicas
    phase           eicas-complete
    =imaginal>
    isa             eicas-situation
    ?manual>
    state           free
==>
    =imaginal>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-string
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     0.500
     finish-duration        0.550
     para-1                 dummy_manual_action
     para-2                 point-to-engine-gauges
     para-3
     para-4
     =goal>
     phase                  perform-task
     stage                  6
    -goal-2>
)

(p t-e-engine-fire-vocalize-left-engine-failure
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           6
    =imaginal>
    isa             eicas-situation
    <e1-n1          30
    >e2-n1          80
    ?vocal>
    state           free
==>
    +vocal>
    cmd             speak
    string          left
    =goal>
    stage           7
    status          l_throttle
)

(p t-e-engine-fire-vocalize-right-engine-failure
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           6
    =imaginal>
    isa             eicas-situation
    >e1-n1          80
    <e2-n1          30
    ?vocal>
    state           free
==>
    +vocal>
    cmd             speak
    string          right
    =goal>
    stage           7
    status          r_throttle
)

(p t-e-engine-fire-take-action-throttle-mid-thrust
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           perform-task
    stage           7
    status          =value
    ?manual>
    state           free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-double
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     0.500
     finish-duration        0.550
     para-1                 =value
     para-2                 0.5
     para-3
     para-4
    =goal>
    phase                  mid-thrust
    stage                   8
)

(p t-e-engine-fire-verify-good-throttle-adjusted-attend-e1
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    stage           8
    ?manual>
    state           free
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1600
    screen-y        760
    =goal>
    stage           visual-encode-aircraft-component
    +imaginal>
    isa             eicas-situation
    e1-n1           nil
    e2-n1           nil
)

(p t-e-engine-fire-form-e1-representation
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    stage           form-representation-aircraft-component
    ?imaginal>
    state           free
    =imaginal>
    isa             eicas-situation
    e1-n1           nil
    e2-n1           nil
!bind! =value (read_input e1_n1)
==>
    +imaginal>
    isa             eicas-situation
    e1-n1           =value
    =goal>
    stage           9
)

(p t-e-engine-fire-verify-good-throttle-adjusted-attend-e2
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    stage           9
    ?manual>
    state           free
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1630
    screen-y        760
    =goal>
    stage           visual-encode-aircraft-component
)

(p t-e-engine-fire-form-e2-representation
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    stage           form-representation-aircraft-component
    =imaginal>
    isa             eicas-situation
    -e1-n1          nil
    e1-n1           =value_e1
    ?imaginal>
    state           free
!bind! =value (read_input e2_n1)
==>
    +imaginal>
    isa             eicas-situation
    e1-n1           =value_e1
    e2-n1           =value
    =goal>
    stage           10
)

(p t-e-l-engine-fire-good-throttle-was-adjusted-continue
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    status          l_throttle
    stage           10
    =imaginal>
    isa             eicas-situation
    <=e1-n1         30
    >=e2-n1         80
    ?manual>
    state           free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-double
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     2
     finish-duration        2.050
     para-1                 l_throttle
     para-2                 0
     para-3
     para-4
     =goal>
     phase                  check-task-on-tars
     stage                  1
)

(p t-e-r-engine-fire-good-throttle-was-adjusted-continue
    =goal>
    isa             task
    task-object     throttle-affected-engine
    task-value      idle
    phase           mid-thrust
    status          r_throttle
    stage           10
    =imaginal>
    isa             eicas-situation
    >=e1-n1         80
    <=e2-n1         30
    ?manual>
    state           free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-double
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     2
     finish-duration        2.050
     para-1                 r_throttle
     para-2                 0
     para-3
     para-4
     =goal>
     phase                  check-task-on-tars
     stage                  1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; end of THROTTLE AFFECTED ENGINE - IDLE ;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; CHRONO - START ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-chrono-attend-chrono-human-performer
    =goal>
    isa         task
    task-object chrono
    task-value  start
    human-role  performer
    phase       perform-task
    stage       1
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    440
    screen-y    1200
    =goal>
    stage       2
)
(spp t-e-start-chrono-attend-chrono-human-performer :u 1000)

(p t-i-start-chrono-autonomy-performer
    =goal>
    isa             task
    task-object     chrono
    task-value      start
    autonomy-role  performer
    phase           perform-task
    stage           1
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    =goal>
    phase           attend-aoi
    stage           1
    status          checked
    +imaginal>
    isa             task
    task-object     chrono
    task-value      start
    autonomy-role   performer
    status          checked
)
(spp t-i-start-chrono-autonomy-performer :u 1000)

(p t-e-launch-chrono-human-performer
    =goal>
    isa         task
    task-object chrono
    task-value  start
    human-role  performer
    phase       perform-task
    stage       2
    ?visual>
    state       free
==>
     =goal>
     phase                  check-task-on-tars
     stage                  1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; end of CHRONO - START ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; ILLUMINATED ENGINE FIRE SWITCH - LIFT COVER AND PUSH ;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check the EICAS fire-switch indication, lift the selected cover, and push
; the illuminated switch.
(p t-e-start-task-form-engine-fire-switch-representation
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
!bind! =value_l (read_input l_engine_fire)
!bind! =value_r (read_input r_engine_fire)
==>
    +imaginal>
    isa         eicas-situation
    l-eng-fire  =value_l
    r-eng-fire  =value_r
    =goal>
    stage       2
)
(spp t-e-start-task-form-engine-fire-switch-representation :u 1000)

(p t-i-left-engine-fire-switch-matches-tars-alarm-visually-attend
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       2
    tars-alarm-engine-side left
    =imaginal>
    isa         eicas-situation
    l-eng-fire  true
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1570
    screen-y    540
    =goal>
    stage       3
    status      l_eng_fire_switch
)
(spp t-i-left-engine-fire-switch-matches-tars-alarm-visually-attend :u 1000)

(p t-e-left-engine-fire-switch-is-on-visually-attend
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       2
    =imaginal>
    isa         eicas-situation
    l-eng-fire  true
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1570
    screen-y    540
    =goal>
    stage       3
    status      l_eng_fire_switch
)

(p t-i-right-engine-fire-switch-matches-tars-alarm-visually-attend
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       2
    tars-alarm-engine-side right
    =imaginal>
    isa         eicas-situation
    r-eng-fire  true
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    2050
    screen-y    540
    =goal>
    stage       3
    status      r_eng_fire_switch
)
(spp t-i-right-engine-fire-switch-matches-tars-alarm-visually-attend :u 1000)

(p t-e-right-engine-fire-switch-is-on-visually-attend
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       2
    =imaginal>
    isa         eicas-situation
    r-eng-fire  true
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    2050
    screen-y    540
    =goal>
    stage       3
    status      r_eng_fire_switch
)

(p t-e-engine-fire-switch-lift-cover-take-action
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       3
    status      =value
    ?manual>
    state       free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-impulsion
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     1
     finish-duration        1.050
     para-1                 =value
     para-2                 impulsion
     para-3                 nil
     para-4                 nil
     =goal>
     stage                  4
)

(p t-e-engine-fire-switch-push-take-action
    =goal>
    isa         task
    task-object illuminated-engine-fire-switch
    task-value  lift-cover-and-push
    phase       perform-task
    stage       4
    status      =value
    ?manual>
    state       free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-impulsion
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     1
     finish-duration        1.050
     para-1                 =value
     para-2                 impulsion
     para-3                 nil
     para-4                 nil
     =goal>
     phase                  check-task-on-tars
     stage                  1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; end of ILLUMINATED ENGINE FIRE SWITCH - LIFT COVER AND PUSH ;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; CHECKLIST - ORDER START ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-task-checklist-order-start
    =goal>
    isa         task
    task-object checklist
    task-value  order-start
    phase       perform-task
    stage       1
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-start-task-checklist-order-start :u 1000)

(p t-e-checklist-order-start-check-navigate
    =goal>
    isa         task
    task-object checklist
    task-value  order-start
    phase       perform-task
    stage       2
    ?visual>
    state       free
    ?imaginal>
    state       free
==>
    =goal>
    phase                   request-nd-situation
    situation-return-phase  perform-task
    situation-return-stage  3
)

(p t-e-checklist-order-start-action
    =goal>
    isa         task
    task-object checklist
    task-value  order-start
    phase       perform-task
    stage       3
==>
    =goal>
    phase       check-task-on-tars
    stage       1
)

; The checklist check can find that TARS has already moved to another task.
; In either case, resume the interrupted PanPan task.
(p t-i-panpan-checklist-autochecked-new-task-resume-vectors
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           check-task-on-tars
    stage           4
    human-role      performer
    panpan-vectors-after-checklist t
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    -task-object    checklist
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
)
(spp t-i-panpan-checklist-autochecked-new-task-resume-vectors :u 2000)

(p t-i-panpan-checklist-autochecked-new-value-resume-vectors
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           check-task-on-tars
    stage           4
    human-role      performer
    panpan-vectors-after-checklist t
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     checklist
    -task-value     order-start
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
)
(spp t-i-panpan-checklist-autochecked-new-value-resume-vectors :u 2000)

(p t-e-panpan-checklist-checked-resume-vectors
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           check-task-on-tars
    stage           7
    status          checked
    human-role      performer
    panpan-vectors-after-checklist t
    ?imaginal>
    state           free
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
)
(spp t-e-panpan-checklist-checked-resume-vectors :u 2000)

(p t-e-panpan-checklist-before-request-complete
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
    human-role      performer
    shortcut-target panpan-request-after-checklist
    ?imaginal>
    state           free
==>
    -imaginal>
    =goal>
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           perform-task
    stage           send-panpan-request-after-checklist
    status          atc-building-emergency-call
    panpan-vectors-after-checklist nil
    panpan-checklist-completed t
)
(spp t-e-panpan-checklist-before-request-complete :u 3000)

; If TARS has not reached checklist/order-start, send the vector request and
; keep the existing later checklist opportunity after the ATC answer.
(p t-e-panpan-request-other-task-continue
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           4
    status          panpan-request-awaiting-checklist
    shortcut-target panpan-request-after-checklist
    =imaginal>
    isa             task
    -task-object    checklist
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-checklist
    status          atc-building-emergency-call
    panpan-vectors-after-checklist nil
)
(spp t-e-panpan-request-other-task-continue :u 3000)

(p t-e-panpan-request-other-checklist-value-continue
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           4
    status          panpan-request-awaiting-checklist
    shortcut-target panpan-request-after-checklist
    =imaginal>
    isa             task
    task-object     checklist
    -task-value     order-start
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-checklist
    status          atc-building-emergency-call
    panpan-vectors-after-checklist nil
)
(spp t-e-panpan-request-other-checklist-value-continue :u 3000)

(p t-e-panpan-request-atc-checked-continue
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           7
    status          checked
    shortcut-target panpan-request-after-checklist
    ?imaginal>
    state           free
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-checklist
    status          atc-building-emergency-call
    panpan-vectors-after-checklist nil
)
(spp t-e-panpan-request-atc-checked-continue :u 3000)

; If the checklist was started before the pilot's readback, return to the
; PTT/readback sequence with the clearance saved when ATC finished speaking.
(p t-e-panpan-resume-readback-after-checklist
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
    human-role      performer
    panpan-vectors-after-checklist t
    panpan-readback-after-checklist t
    received-vector-callsign    =callsign
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    received-vector-navigation  =navigation
    ?imaginal>
    state           free
==>
    +imaginal>
    isa             clearance
    procedure       panpan-vectors
    callsign        =callsign
    heading         =heading
    altitude        =altitude
    navigation      =navigation
    =goal>
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           perform-task
    stage           end-detected
    status          atc-listening-clearance
    panpan-vectors-after-checklist nil
    panpan-readback-after-checklist nil
    panpan-checklist-completed t
)
(spp t-e-panpan-resume-readback-after-checklist :u 3000)

; The checklist may not yet be the current TARS row when the ATC answer ends.
; Resume the readback and let the existing post-readback check try again.
(p t-e-panpan-answer-other-task-resume-readback
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           4
    status          panpan-answer-awaiting-checklist
    human-role      performer
    =imaginal>
    isa             task
    -task-object    checklist
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           restore-panpan-readback-after-answer
)
(spp t-e-panpan-answer-other-task-resume-readback :u 3000)

(p t-e-panpan-answer-other-checklist-value-resume-readback
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           4
    status          panpan-answer-awaiting-checklist
    human-role      performer
    =imaginal>
    isa             task
    task-object     checklist
    -task-value     order-start
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           restore-panpan-readback-after-answer
)
(spp t-e-panpan-answer-other-checklist-value-resume-readback :u 3000)

(p t-e-panpan-answer-atc-checked-resume-readback
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           check-task-on-tars
    stage           7
    status          checked
    human-role      performer
    panpan-readback-after-checklist t
    ?imaginal>
    state           free
==>
    -imaginal>
    =goal>
    phase           perform-task
    stage           restore-panpan-readback-after-answer
)
(spp t-e-panpan-answer-atc-checked-resume-readback :u 3000)

(p t-e-panpan-restore-readback-after-answer
    =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           perform-task
    stage           restore-panpan-readback-after-answer
    human-role      performer
    panpan-readback-after-checklist t
    received-vector-callsign    =callsign
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    received-vector-navigation  =navigation
    ?imaginal>
    state           free
==>
    +imaginal>
    isa             clearance
    procedure       panpan-vectors
    callsign        =callsign
    heading         =heading
    altitude        =altitude
    navigation      =navigation
    =goal>
    stage           end-detected
    status          atc-listening-clearance
    panpan-vectors-after-checklist nil
    panpan-readback-after-checklist nil
)
(spp t-e-panpan-restore-readback-after-answer :u 3000)

(p t-e-panpan-restore-vectors-after-checklist
    =goal>
    isa             task
    task-object     checklist
    task-value      order-start
    phase           perform-task
    stage           resume-panpan-vectors-after-checklist
    human-role      performer
    panpan-vectors-after-checklist t
    panpan-readback-after-checklist nil
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    -received-vector-heading    nil
    -received-vector-altitude   nil
    ?imaginal>
    state           free
==>
    +imaginal>
    isa             clearance
    procedure       panpan-vectors
    heading         =heading
    altitude        =altitude
    =goal>
    phase                       simulation-finished
    stage                       simulation-finished
    status                      simulation-finished
    task-object                 simulation-finished
    task-value                  simulation-finished
    panpan-vectors-after-checklist nil
)
(spp t-e-panpan-restore-vectors-after-checklist :u 2000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of CHECKLIST - ORDER START ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; IMMEDIATE ACTION ITEMS - CHECK DONE ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ATC can overwrite a TARS aural-location while the checklist is active.
; Attend the still-audible TARS event and return to the exact checklist stage.
(p t-i-imm-act-items-recover-tars-sound
    =goal>
    isa             task
    task-object     immediate-action-item
    task-value      check-done
    -tars-attention defer
    -phase          listening-to-tars
    -stage          6
    ?aural>
    state           free
    buffer          empty
    !bind! =event (find-unattended-tars-audio-event)
    !eval! (find-unattended-tars-audio-event)
    ?goal-3>
    buffer          empty
==>
    +aural>
    event           =event
    +goal-3>
    isa             pending-tars-audio
    event-id        =event
)
(spp t-i-imm-act-items-recover-tars-sound :u 2500)

; ATC audio is monitored without changing the checklist stage or replacing
; the partial immediate-action-item in imaginal memory.
(p t-e-imm-act-items-attend-atc-sound
    =goal>
    isa             task
    task-object     immediate-action-item
    task-value      check-done
    phase           perform-task
    ?aural>
    state           free
    buffer          empty
    !bind! =event (find-unattended-atc-audio-event)
    !eval! (find-unattended-atc-audio-event)
    ?goal-3>
    buffer          empty
==>
    +aural>
    event           =event
)
(spp t-e-imm-act-items-attend-atc-sound :u 2000)

(p t-e-imm-act-items-note-atc-sound
    =goal>
    isa             task
    task-object     immediate-action-item
    task-value      check-done
    phase           perform-task
    =aural>
    isa             sound
    location        atc
    content         =content
==>
    !output!        (=content)
    -aural>
)
(spp t-e-imm-act-items-note-atc-sound :u 2000)

(p t-e-start-immediate-action-items-check-done-attend-item
    =goal>
    isa             task
    phase           perform-task
    task-object     immediate-action-item
    task-value      check-done
    stage           1
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        440
    screen-y        1250
    =goal>
    stage           2
)
(spp t-e-start-immediate-action-items-check-done-attend-item :u 1000)

(p t-e-imm-act-items-attend-altitude
    =goal>
    isa             task
    phase           perform-task
    task-object     immediate-action-item
    task-value      check-done
    stage           2
    =imaginal>
    isa             task
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    +imaginal>
    isa             immediate-action-item
    +visual-location>
    isa             visual-location
    screen-x        1350
    screen-y        750
    =goal>
    stage           visual-encode-aircraft-component
)

(p t-e-imm-act-items-retrieve-failure-situation
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    throttle            nil
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 failure-situation
    has-failure         t
    -engine-side        nil
    =goal>
    stage               2-1
)

; If the failed-side memory is unavailable, inspect both EICAS fire lights.
; The immediate-action item remains in imaginal throughout this inspection.
(p t-e-imm-act-items-failure-retrieval-attend-left-eicas
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    ?retrieval>
    state               error
    ?visual>
    state               free
==>
    +visual-location>
    isa                 visual-location
    screen-x            1570
    screen-y            540
    =goal>
    stage               eicas-left-encode
)

(p t-e-imm-act-items-failure-retrieval-encode-left-eicas
    =goal>
    isa                 task
    stage               eicas-left-encode
    task-object         immediate-action-item
    =visual-location>
    ?visual>
    state               free
==>
    +visual>
    isa                 move-attention
    screen-pos          =visual-location
    =goal>
    stage               eicas-left-read
)

(p t-e-imm-act-items-failure-retrieval-read-left-eicas
    =goal>
    isa                 task
    stage               eicas-left-read
    task-object         immediate-action-item
    =visual>
    ?visual>
    state               free
!bind! =left (read_input l_engine_fire)
==>
    =goal>
    eicas-e1-n1         =left
    stage               eicas-right-attend
    +visual-location>
    isa                 visual-location
    screen-x            2050
    screen-y            540
)

(p t-e-imm-act-items-failure-retrieval-encode-right-eicas
    =goal>
    isa                 task
    stage               eicas-right-attend
    task-object         immediate-action-item
    =visual-location>
    ?visual>
    state               free
==>
    +visual>
    isa                 move-attention
    screen-pos          =visual-location
    =goal>
    stage               eicas-right-read
)

(p t-e-imm-act-items-failure-retrieval-read-right-eicas
    =goal>
    isa                 task
    stage               eicas-right-read
    task-object         immediate-action-item
    =visual>
    ?visual>
    state               free
!bind! =right (read_input r_engine_fire)
==>
    =goal>
    eicas-e2-n1         =right
    stage               eicas-classify-fire
)

(p t-e-imm-act-items-eicas-identifies-left-fire
    =goal>
    isa                 task
    stage               eicas-classify-fire
    task-object         immediate-action-item
    eicas-e1-n1         true
    - eicas-e2-n1       true
    ?imaginal>
    state               free
==>
    +imaginal>
    isa                 failure-situation
    has-failure         t
    engine-side         left
    =goal>
    eicas-failure-side  left
    stage               eicas-store-fire
)

(p t-e-imm-act-items-eicas-identifies-right-fire
    =goal>
    isa                 task
    stage               eicas-classify-fire
    task-object         immediate-action-item
    - eicas-e1-n1       true
    eicas-e2-n1         true
    ?imaginal>
    state               free
==>
    +imaginal>
    isa                 failure-situation
    has-failure         t
    engine-side         right
    =goal>
    eicas-failure-side  right
    stage               eicas-store-fire
)

; The new failure chunk enters declarative memory when imaginal is replaced.
(p t-e-imm-act-items-store-eicas-fire-and-retry
    =goal>
    isa                 task
    stage               eicas-store-fire
    task-object         immediate-action-item
    eicas-failure-side  =side
    =imaginal>
    isa                 failure-situation
    engine-side         =side
    ?imaginal>
    state               free
==>
    +imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    =goal>
    stage               eicas-retry-retrieval
)

(p t-e-imm-act-items-retry-eicas-fire-retrieval
    =goal>
    isa                 task
    stage               eicas-retry-retrieval
    task-object         immediate-action-item
    eicas-failure-side  =side
    =imaginal>
    isa                 immediate-action-item
    altitude            t
==>
    =imaginal>
    +retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         =side
    =goal>
    stage               2-1
)

; Neither or both lights indicate an uncertain side. Recheck the task later.
(p t-e-imm-act-items-eicas-fire-side-uncertain
    =goal>
    isa                 task
    stage               eicas-classify-fire
    task-object         immediate-action-item
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
(spp t-e-imm-act-items-eicas-fire-side-uncertain :u -1000)

(p t-e-imm-act-items-retrieve-task-lift-cover-and-push
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            t
    engine-fire-button  nil
    ?retrieval>
    state               free
==>
    =imaginal>
    +retrieval>
    isa                 task
    task-object         illuminated-engine-fire-switch
    task-value          lift-cover-and-push
    =goal>
    stage               2-1
)

(p t-e-imm-act-item-has-retrieved-failure-situation-left-attend-light
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         left
    ?visual>
    state               free
==>
    =imaginal>
    =retrieval>
    +visual-location>
    isa                 visual-location
    screen-x            1570
    screen-y            540
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-imm-act-item-has-retrieved-failure-situation-right-attend-light
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         right
    ?visual>
    state               free
==>
    =imaginal>
    =retrieval>
    +visual-location>
    isa                 visual-location
    screen-x            2050
    screen-y            540
    =goal>
    stage               visual-encode-aircraft-component
)


(p t-e-imm-act-item-has-retrieved-failure-situation-right-attend-throttle
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         right
    ?visual>
    state               free
==>
    =imaginal>
    =retrieval>
    +visual-location>
    isa                 visual-location
    screen-x            2170
    screen-y            1340
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-imm-act-item-has-retrieved-failure-situation-left-attend-throttle
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         left
    ?visual>
    state               free
==>
    =imaginal>
    =retrieval>
    +visual-location>
    isa                 visual-location
    screen-x            2020
    screen-y            1330
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-imm-act-items-form-altitude-representation
    =goal>
    isa             task
    phase           perform-task
    task-object     immediate-action-item
    task-value      check-done
    stage           form-representation-aircraft-component
    =imaginal>
    isa             immediate-action-item
    altitude        nil
    ?imaginal>
    state           free
!bind! =value (read_input altitude)
==>
    +imaginal>
    isa             immediate-action-item
    altitude        =value
    =goal>
    stage           4
)

(p t-e-imm-act-items-form-l-engine-fire-light-representation
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               form-representation-aircraft-component
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         left
    ?imaginal>
    state               free
!bind! =value (read_input l_engine_fire)
==>
    +imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   =value
    =goal>
    stage               4
)

(p t-e-imm-act-items-form-r-engine-fire-light-representation
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               form-representation-aircraft-component
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         right
    ?imaginal>
    state               free
!bind! =value (read_input r_engine_fire)
==>
    +imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   =value
    =goal>
    stage               4
)

(p t-e-imm-act-items-form-r-throttle-representation
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               form-representation-aircraft-component
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         right
    ?imaginal>
    state               free
!bind! =value (read_input r_throttle)
==>
    +imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            =value
    =goal>
    stage               4
)

(p t-e-imm-act-items-form-l-throttle-representation
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               form-representation-aircraft-component
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            nil
    =retrieval>
    isa                 failure-situation
    has-failure         t
    engine-side         left
    ?imaginal>
    state               free
!bind! =value (read_input l_throttle)
==>
    +imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            =value
    =goal>
    stage               4
)

(p t-e-imm-act-items-altitude-reached-continue
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               4
    =imaginal>
    isa                 immediate-action-item
    >altitude           100 ; should be 1500, FOR TESTING TBD!!!
    engine-fire-light   nil
==>
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    =goal>
    stage               1
)

(p t-e-imm-act-items-engine-fire-light-on-continue
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               4
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    -engine-fire-light  0
    throttle            nil
==>
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    =goal>
    stage               1
)

(p t-e-imm-act-items-throttle-idle-continue
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               4
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    <=throttle            0
==>
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            t
    =goal>
    stage               1
)

(p t-e-imm-act-item-has-retrieved-lift-cover-and-push-task-is-checked
    =goal>
    isa                 task
    phase               perform-task
    task-object         immediate-action-item
    task-value          check-done
    stage               2-1
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            t
    engine-fire-button  nil
    =retrieval>
    isa                 task
    task-object         illuminated-engine-fire-switch
    task-value          lift-cover-and-push
    status              checked
==>
    =imaginal>
    isa                 immediate-action-item
    altitude            t
    engine-fire-light   t
    throttle            t
    engine-fire-button  t
    =goal>
    stage               fuel-boost-shortcut-decision
)

; Queue fuel boost while the shared TARS flow checks the immediate action item.
(p t-e-imm-act-items-shortcut-fuel-boost
    =goal>
    isa             task
    phase           perform-task
    task-object     immediate-action-item
    task-value      check-done
    stage           fuel-boost-shortcut-decision
==>
    =goal>
    phase           check-task-on-tars
    stage           1
    shortcut-target fuel-boost-switch-affected-side
)
(spp t-e-imm-act-items-shortcut-fuel-boost :u 1000)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; end of IMMEDIATE ACTION ITEMS - CHECK DONE ;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; FUEL BOOST SWITCH - OFF ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-i-start-fuel-boost-switch-off-task-tars-input-left
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    tars-input      fuel-boost-switch-left-is-on
    crosscheck      no
    phase           perform-task
    stage           1
    ?manual>
    state           free
==>
    +manual>
    isa             customized-manual-action
    name            agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.4780000000000086
    finish-duration      1.5280000000000086
    para-1          l_fuel_boost
    para-2          1
    para-3          nil
    para-4          nil
    =goal>
    phase           check-task-on-tars
    stage           1
)
(spp t-i-start-fuel-boost-switch-off-task-tars-input-left :u 1000)

(p t-i-start-fuel-boost-switch-off-task-tars-input-right
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    tars-input      fuel-boost-switch-right-is-on
    crosscheck      no
    phase           perform-task
    stage           1
    ?manual>
    state           free
==>
    +manual>
    isa             customized-manual-action
    name            agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.4780000000000086
    finish-duration      1.5280000000000086
    para-1          r_fuel_boost
    para-2          1
    para-3          nil
    para-4          nil
    =goal>
    phase           check-task-on-tars
    stage           1
)
(spp t-i-start-fuel-boost-switch-off-task-tars-input-right :u 1000)

(p t-i-start-fuel-boost-switch-off-task-tars-input-unavailable
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    tars-input      n-a
    crosscheck      yes
    phase           perform-task
    stage           1
    ?visual>
    state           free
==>
    =goal>
    crosscheck      no
)
(spp t-i-start-fuel-boost-switch-off-task-tars-input-unavailable :u 1000)

; A distrust decision always verifies the failed side. The lower-utility rule
; also verifies missing or unrecognized input when the decision was to trust.
(p t-i-start-fuel-boost-switch-off-task-crosscheck
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    crosscheck      yes
    phase           perform-task
    stage           1
    ?retrieval>
    state           free
==>
    +retrieval>
    isa             failure-situation
    has-failure     t
    -engine-side    nil
    =goal>
    stage           1-1
)
(spp t-i-start-fuel-boost-switch-off-task-crosscheck :u 1000)

(p t-e-start-fuel-boost-switch-off-task-trust-fallback
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    crosscheck      no
    phase           perform-task
    stage           1
    ?retrieval>
    state           free
==>
    +retrieval>
    isa             failure-situation
    has-failure     t
    -engine-side    nil
    =goal>
    stage           1-1
)
(spp t-e-start-fuel-boost-switch-off-task-trust-fallback :u 10)

; Compare the TARS side with the retrieved failed side before selecting a switch.
(p t-i-fuel-boost-switch-tars-left-confirmed
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    tars-input      fuel-boost-switch-left-is-on
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     left
==>
    =goal>
    status          left
    stage           1-2
)
(spp t-i-fuel-boost-switch-tars-left-confirmed :reward 0)
(spp t-i-fuel-boost-switch-tars-left-confirmed :u 1000)

(p t-i-fuel-boost-switch-tars-right-incorrect-for-left-failure
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    tars-input      fuel-boost-switch-right-is-on
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     left
==>
    =goal>
    status          left
    stage           1-2
)
(spp t-i-fuel-boost-switch-tars-right-incorrect-for-left-failure :reward 1)
(spp t-i-fuel-boost-switch-tars-right-incorrect-for-left-failure :u 1000)

(p t-i-fuel-boost-switch-tars-right-confirmed
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    tars-input      fuel-boost-switch-right-is-on
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     right
==>
    =goal>
    status          right
    stage           1-2
)
(spp t-i-fuel-boost-switch-tars-right-confirmed :reward 0)
(spp t-i-fuel-boost-switch-tars-right-confirmed :u 1000)

(p t-i-fuel-boost-switch-tars-left-incorrect-for-right-failure
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    tars-input      fuel-boost-switch-left-is-on
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     right
==>
    =goal>
    status          right
    stage           1-2
)
(spp t-i-fuel-boost-switch-tars-left-incorrect-for-right-failure :reward 1)
(spp t-i-fuel-boost-switch-tars-left-incorrect-for-right-failure :u 1000)

(p t-e-fuel-boost-switch-continue-with-retrieved-side
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    =retrieval>
    isa             failure-situation
    has-failure     t
    engine-side     =side
==>
    =goal>
    status          =side
    stage           1-2
)
(spp t-e-fuel-boost-switch-continue-with-retrieved-side :u 10)

(p t-e-fuel-boost-switch-failure-situation-retrieved-left
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-2
    status          left
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1223
    screen-y        1170
    =goal>
    status          left
    stage           visual-encode-aircraft-component
)

(p t-e-fuel-boost-switch-failure-situation-retrieved-right
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-2
    status          right
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1270
    screen-y        1170
    =goal>
    status          right
    stage           visual-encode-aircraft-component
)

(p t-e-fuel-boost-switch-failure-situation-not-retrieved
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1-1
    ?retrieval>
    state           error
    ?visual>
    state           free
==>
    +imaginal>
    isa             eicas-situation
    =goal>
    phase           waiting-for-eicas
    stage           1-2
    +goal-2>
    isa             task
    task-object     eicas
    phase           read-eicas
    stage           1
)

(p t-e-fuel-boost-switch-has-eicas-situation-l-eng-failure
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           waiting-for-eicas
    stage           1-2
    =goal-2>
    isa             task
    task-object     eicas
    phase           eicas-complete
    =imaginal>
    isa             eicas-situation
    <e1-n1          30
    >e2-n1          80
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1223
    screen-y        1170
    =goal>
    phase           perform-task
    status          left
    stage           visual-encode-aircraft-component
    -goal-2>
)

(p t-e-fuel-boost-switch-has-eicas-situation-r-eng-failure
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           waiting-for-eicas
    stage           1-2
    =goal-2>
    isa             task
    task-object     eicas
    phase           eicas-complete
    =imaginal>
    isa             eicas-situation
    >e1-n1          80
    <e2-n1          30
    ?visual>
    state           free
==>
    +visual-location>
    isa             visual-location
    screen-x        1270
    screen-y        1170
    =goal>
    phase           perform-task
    status          right
    stage           visual-encode-aircraft-component
    -goal-2>
)

(p t-e-form-l-fuel-boost-component-representation
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           form-representation-aircraft-component
    status          left
    ?imaginal>
    state           free
!bind! =value (read_input l_fuel_boost)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      l_fuel_boost
    component-status    =value
    =goal>
    stage               2
)

(p t-e-form-r-fuel-boost-component-representation
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           form-representation-aircraft-component
    status          right
    ?imaginal>
    state           free
!bind! =value (read_input r_fuel_boost)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      r_fuel_boost
    component-status    =value
    =goal>
    stage               2
)

(p t-e-fuel-boost-is-on-take-action
    =goal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           2
    =imaginal>
    isa                 aircraft-component
    component-name      =value
    -component-status   1
    ?manual>
    state               free
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1.478
    finish-duration      1.528
    para-1               =value
    para-2               1
    para-3               nil
    para-4               nil
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-fuel-boost-is-off-no-action
    =goal>
    isa                 task
    task-object         fuel-boost-switch-affected-side
    task-value          off
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aircraft-component
    component-name      =value
    component-status    1
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; end of FUEL BOOST SWITCH - OFF ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; ILLUMINATED BOTTLE ARMED SWITCH - PUSH ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-illuminated-bottle-armed-switch-task-attend-l-bottle
    =goal>
    isa         task
    task-object illuminated-bottle-armed-switch
    task-value  push
    phase       perform-task
    stage       1
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1570
    screen-y    590
    =goal>
    stage       visual-encode-aircraft-component
)
(spp t-e-start-illuminated-bottle-armed-switch-task-attend-l-bottle :u 1000)

(p t-e-form-l-bottle-representation
    =goal>
    isa         task
    task-object illuminated-bottle-armed-switch
    task-value  push
    phase       perform-task
    stage       form-representation-aircraft-component
    -status     right
    ?imaginal>
    state       free
!bind! =value (read_input l_engine_fire)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      l_bottle
    component-status    =value
    =goal>
    stage           2
)

(p t-e-task-attend-r-bottle
    =goal>
    isa         task
    task-object illuminated-bottle-armed-switch
    task-value  push
    phase       perform-task
    stage       3
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    2050
    screen-y    590
    =goal>
    stage       visual-encode-aircraft-component
)

(p t-e-form-r-bottle-representation
    =goal>
    isa         task
    task-object illuminated-bottle-armed-switch
    task-value  push
    phase       perform-task
    stage       form-representation-aircraft-component
    status      right
    ?imaginal>
    state       free
!bind! =value (read_input r_engine_fire)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      r_bottle
    component-status    =value
    =goal>
    stage               2
)

(p t-e-bottle-on-take-action
    =goal>
    isa                 task
    task-object         illuminated-bottle-armed-switch
    task-value          push
    phase               perform-task
    stage               2
    =imaginal>
    isa                 aircraft-component
    component-name      =value
    component-status    true
    ?imaginal>
    state               free
    ?manual>
    state               free
==>
    +manual>
     isa                    customized-manual-action
     name                   agent-set-impulsion
     preparation-duration   0.050
     initiation-duration    0.050
     execution-duration     1.376499999999993
     finish-duration        1.426499999999993
     para-1                 =value
     para-2                 impulsion
     para-3                 nil
     para-4                 nil
     =goal>
     phase                  check-task-on-tars
     stage                  1
)

(p t-e-bottle-off-continue
    =goal>
    isa                 task
    task-object         illuminated-bottle-armed-switch
    task-value          push
    phase               perform-task
    stage               2
    -status             right
    -tars-input         left
    =imaginal>
    isa                 aircraft-component
    -component-status   true
    ?imaginal>
    state               free
==>
    =goal>
    stage               3
    status              right
)

(p t-e-tars-called-left-bottle-light-off-check-task
    =goal>
    isa                 task
    task-object         illuminated-bottle-armed-switch
    task-value          push
    phase               perform-task
    stage               2
    tars-input          left
    =imaginal>
    isa                 aircraft-component
    component-name      l_bottle
    -component-status   true
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p t-e-both-bottle-off-check-task
    =goal>
    isa                 task
    task-object         illuminated-bottle-armed-switch
    task-value          push
    phase               perform-task
    stage               2
    status              right
    =imaginal>
    isa                 aircraft-component
    -component-status   true
    ?imaginal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;; end of ILLUMINATED BOTTLE ARMED SWITCH - PUSH ;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;; TEST - FIRE WARN ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Test the fire warning circuit by checking both lights, then return the
; test knob to its normal position.
(p t-e-start-test-fire-warn-task-attend-test
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       1
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    2200
    screen-y    570
    =goal>
    stage       visual-encode-aircraft-component
    status      test-knob
)
(spp t-e-start-test-fire-warn-task-attend-test :u 1000)

(p t-e-form-test-knob-representation
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       form-representation-aircraft-component
    status      test-knob
    ?imaginal>
    state       free
!bind! =value (read_input test_knob)
==>
    +imaginal>
    isa                 aircraft-component
    component-name      test-knob
    component-status    =value
    =goal>
    stage               2
)

(p t-e-test-knob-off-take-action
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       2
    =imaginal>
    isa                 aircraft-component
    component-name      test-knob
    -component-status   1
    ?manual>
    state               free
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1
    finish-duration      1.050
    para-1               test_knob
    para-2               1
    para-3               nil
    para-4               nil
    =goal>
    stage               3
)

(p t-e-test-knob-on-attend-l-bottle
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       3
    ?visual>
    state       free
==>
    +visual-location>
    isa         visual-location
    screen-x    1570
    screen-y    590
    =goal>
    stage       visual-encode-aircraft-component
    status      l-bottle
)

(p t-e-test-knob-form-l-bottle-representation
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       form-representation-aircraft-component
    status      l-bottle
    ?imaginal>
    state       free
==>
    +imaginal>
    isa                 aircraft-component
    component-name      l-engine-fire
    component-status    true
    =goal>
    stage           4
)

(p t-e-test-knob-on-l-bottle-on-attend-r-bottle
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       4
    status      l-bottle
    ?visual>
    state       free
    =imaginal>
    isa                 aircraft-component
    component-name      l-engine-fire
    component-status    true
==>
    +visual-location>
    isa         visual-location
    screen-x    2050
    screen-y    590
    =goal>
    stage       visual-encode-aircraft-component
    status      r-bottle
)

(p t-e-test-knob-form-r-bottle-representation
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       form-representation-aircraft-component
    status      r-bottle
    ?imaginal>
    state       free
==>
    +imaginal>
    isa                 aircraft-component
    component-name      r-engine-fire
    component-status    true
    =goal>
    stage           5
)

(p t-e-both-lights-illuminated-take-action
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       5
    status      r-bottle
    =imaginal>
    isa                 aircraft-component
    component-name      r-engine-fire
    component-status    true
==>
    =goal>
    stage               1
    status              test-knob
)

(p t-e-test-knob-on-take-action
    =goal>
    isa         task
    task-object test
    task-value  fire-warn
    phase       perform-task
    stage       2
    =imaginal>
    isa                 aircraft-component
    component-name      test-knob
    component-status    1
    ?manual>
    state               free
==>
   +manual>
    isa                  customized-manual-action
    name                 agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   1
    finish-duration      1.050
    para-1               test_knob
    para-2               0
    para-3               nil
    para-4               nil
    =goal>
    stage               fire-warn-shortcut-decision
)

(p t-e-fire-warn-record-test-for-requested-lights-check
    =goal>
    isa             task
    phase           perform-task
    task-object     test
    task-value      fire-warn
    stage           fire-warn-shortcut-decision
    fire-lights-check-requested t
   ?manual>
    state           free
   ?imaginal>
    state           free
==>
   +imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
   =goal>
    stage           fire-warn-shortcut-recorded
)
(spp t-e-fire-warn-record-test-for-requested-lights-check :u 2000)

(p t-e-fire-warn-shortcut-engine-fire-lights-performer
    =goal>
    isa             task
    phase           perform-task
    task-object     test
    task-value      fire-warn
    stage           fire-warn-shortcut-decision
    autonomy-role   performer
   ?manual>
    state           free
   ?imaginal>
    state           free
==>
   +imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
   =goal>
    stage           fire-warn-shortcut-recorded
)
(spp t-e-fire-warn-shortcut-engine-fire-lights-performer :u 1000)

(p t-e-fire-warn-shortcut-start-engine-fire-lights
   =goal>
    isa             task
    phase           perform-task
    task-object     test
    task-value      fire-warn
    stage           fire-warn-shortcut-recorded
   =imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
==>
   -imaginal>
   =goal>
    task-object     engine-fire-lights
    task-value      check-both-illuminate
    status          nil
    stage           1
)
(spp t-e-fire-warn-shortcut-start-engine-fire-lights :u 1000)

(p t-e-fire-warn-decline-shortcut-engine-fire-lights
   =goal>
    isa             task
    phase           perform-task
    task-object     test
    task-value      fire-warn
    stage           fire-warn-shortcut-recorded
   =imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
==>
   -imaginal>
   =goal>
    phase           check-task-on-tars
    stage           1
    fire-lights-check-requested nil
)
(spp t-e-fire-warn-decline-shortcut-engine-fire-lights :u 1000)

(p t-e-fire-warn-shortcut-engine-fire-lights-other-allocation
    =goal>
    isa             task
    phase           perform-task
    task-object     test
    task-value      fire-warn
    stage           fire-warn-shortcut-decision
    - autonomy-role performer
   ?manual>
    state           free
==>
   =goal>
    phase           check-task-on-tars
    stage           1
)
(spp t-e-fire-warn-shortcut-engine-fire-lights-other-allocation :u 1000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of TEST - FIRE WARN ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; ENGINE FIRE LIGHTS - CHECK BOTH ILLUMINATE ;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; The timed fire-light check needs a pilot observation when the panel
; leaves the human role unassigned.
(p t-e-engine-fire-light-after-30s-unassigned-human-check
   =goal>
    isa             task
    task-object     engine-fire-light
    task-value      check-on-after-30s
    phase           perform-task
    stage           1
    human-role      n-a
   !bind! =left (read_input l_engine_fire)
   !bind! =right (read_input r_engine_fire)
==>
   !output! (engine-fire-light-after-30s left =left right =right)
   =goal>
    human-role      performer
    phase           check-task-on-tars
    stage           1
)
(spp t-e-engine-fire-light-after-30s-unassigned-human-check :u 1000)

(p t-e-start-engine-fire-lights-check-both-illuminate-task
    =goal>
    isa             task
    task-object     engine-fire-lights
    task-value      check-both-illuminate
    phase           perform-task
    stage           1
    ?retrieval>
    state           free
==>
    +retrieval>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
    =goal>
    stage           2
)
(spp t-e-start-engine-fire-lights-check-both-illuminate-task :u 1000)

(p t-e-retrieved-test-fire-warn-task-status-checked
    =goal>
    isa             task
    task-object     engine-fire-lights
    task-value      check-both-illuminate
    phase           perform-task
    stage           2
    =retrieval>
    isa             task
    task-object     test
    task-value      fire-warn
    status          checked
    ?manual>
    state           free
==>
    =goal>
    fire-lights-check-requested nil
    phase           check-task-on-tars
    stage           1
)

(p t-e-test-fire-warn-task-retrieval-failure-perform-test-again
    =goal>
    isa             task
    task-object     engine-fire-lights
    task-value      check-both-illuminate
    phase           perform-task
    stage           2
    ?retrieval>
    state           error
==>
    =goal>
    isa             task
    task-object     test
    task-value      fire-warn
    phase           perform-task
    stage           1
    status          nil
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; end of  ENGINE FIRE LIGHTS - CHECK BOTH ILLUMINATE ;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; NEXT CHECKLIST - ENGINE FAILURE/PRECAUTIONARY SHUTDOWN ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-next-checklist-engine-failure-start-task-attend-pfd
    =goal>
    isa             task
    task-object     next-checklist
    task-value      engine-failure-precautionary-shutdown
    phase           perform-task
    stage           1
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    =goal>
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)
(spp t-e-next-checklist-engine-failure-start-task-attend-pfd :u 1000)

(p t-e-next-checklist-start-check-navigate
    =goal>
    isa             task
    task-object     next-checklist
    task-value      engine-failure-precautionary-shutdown
    phase           perform-task
    stage           2
    ?visual>
    state           free
    ?imaginal>
    state           free
==>
    =goal>
    phase                   request-nd-situation
    situation-return-phase  perform-task
    situation-return-stage  3
)

(p t-e-next-checklist-start-action
    =goal>
    isa             task
    task-object     next-checklist
    task-value      engine-failure-precautionary-shutdown
    phase           perform-task
    stage           3
==>
    =goal>
    phase           check-task-on-tars
    stage           1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; end of NEXT CHECKLIST - ENGINE FAILURE/PRECAUTIONARY SHUTDOWN ;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; end of ENGINE FIRE ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; DECLARE PANPAN ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;; ATC ANNOUNCE PANPAN AND REQUEST VECTOR DECLARE PANPAN ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-atc-declare-panpan-request-vectors
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               1
    status              nil
    human-role          performer
    ?imaginal>
    state               free
==>
    +imaginal>
    isa                 emergency-communication
    type                panpan
    =goal>
    panpan-readback-check-pending nil
    received-vector-heading     nil
    received-vector-altitude    nil
    panpan-readback-result      nil
    panpan-vector-proposal      nil
    stage               2
    status              atc-building-emergency-call
)
(spp t-e-start-atc-declare-panpan-request-vectors :u 1000)

(p t-i-atc-contact-panpan-autonomy-performer-approve
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               1
    status              nil
    -human-role         performer
    autonomy-role       performer
    ?imaginal>
    state               free
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   5
        finish-duration      5.050
        para-1              task_approve
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    panpan-call-state awaiting-transmission
    panpan-readback-check-pending nil
    received-vector-heading     nil
    received-vector-altitude    nil
    panpan-readback-result      nil
    panpan-vector-proposal      nil
    phase               attend-aoi
    stage               1
    status              wait-teammate
    tars-attention      attend
    tars-proposal-pending t
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started nil
)
(spp t-i-atc-contact-panpan-autonomy-performer-approve :u 1000)

(p t-e-atc-declare-panpan-speak
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               4
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                panpan
    ?visual>
    state               free
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    +vocal>
    cmd                 speak
    string              panpan-panpan-panpan--cessna-papa-oscar-lima-yankee-engine-fire-value-feet-continuing-value-degrees-heading-request-vectors-two-souls-on-board
    =goal>
    stage               5
)

(p t-e-atc-declare-panpan-request-vectors
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               send-panpan-request-after-check
    status              atc-building-emergency-call
    human-role          performer
    ?vocal>
    state               free
    ?manual>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
    status              panpan-request-awaiting-checklist
    shortcut-target     panpan-request-after-checklist
    panpan-vectors-after-checklist t
)

; The request signal starts the ATC reply. Send it only after the checklist
; opportunity has been resolved, then enter the ordinary callsign wait.
(p t-e-send-panpan-vector-request-after-checklist
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               send-panpan-request-after-checklist
    human-role          performer
    shortcut-target     panpan-request-after-checklist
    ?vocal>
    state               free
    ?manual>
    state               free
==>
    +imaginal>
    isa                 emergency-communication
    type                panpan
    callsign            c-poly
    +manual>
        isa                 customized-manual-action
        name                agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.000
        finish-duration      0.050
        para-1               request_vectors
        para-2               5
        para-3               nil
        para-4               nil
    +temporal>
    isa                 time
    ticks               0
    =goal>
    stage               await-atc-callsign
    status              atc-awaiting-callsign
    shortcut-target     nil
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started t
)

; Finish the initial PanPan transmission before checking its TARS task row.
; The vector request starts after this check so ATC does not reply while the
; shared check is using the imaginal buffer.
(p t-e-check-panpan-contact-after-ptt-off
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               6
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                panpan
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    =goal>
    phase               check-task-on-tars
    stage               1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; end of ATC ANNOUNCE PANPAN AND REQUEST VECTOR DECLARE PANPAN ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;; READBACK PANPAN VECTORS ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-finish-panpan-vectors-readback
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               ptt-off
    human-role          performer
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.05
        finish-duration      0.100
        para-1              push_to_talk
        para-2              false
        para-3              nil
        para-4              nil
    =goal>
    stage               ptt-off-complete
    status              nil
)

(p t-e-continue-panpan-after-readback-ptt-off
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               ptt-off-complete
    human-role          performer
    panpan-checklist-completed nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    =goal>
    phase               check-task-on-tars
    stage               1
    status              panpan-readback-awaiting-checklist
    panpan-vectors-after-checklist t
)

(p t-e-continue-panpan-after-readback-with-checklist-complete
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               ptt-off-complete
    human-role          performer
    panpan-checklist-completed t
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    ?manual>
    state               free
    ?vocal>
    state               free
==>
    =imaginal>
    =goal>
    stage               follow-vectors
    status              nil
    panpan-checklist-completed nil
)
(spp t-e-continue-panpan-after-readback-with-checklist-complete :u 2000)

; TARS may already show the checklist immediately after the PanPan declaration.
; Start it before sending the vector request and entering the ATC wait.
(p t-e-panpan-request-start-after-takeoff-checklist
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               check-task-on-tars
    stage               4
    status              panpan-request-awaiting-checklist
    human-role          performer
    shortcut-target     panpan-request-after-checklist
    panpan-vectors-after-checklist t
    ?imaginal>
    state               free
    =imaginal>
    isa                 task
    task-object         checklist
    task-value          order-start
==>
    -imaginal>
    =goal>
    task-object         checklist
    task-value          order-start
    phase               perform-task
    stage               1
    status              nil
)
(spp t-e-panpan-request-start-after-takeoff-checklist :u 3000)

; The readback is finished, but the after-takeoff checklist must be started
; and checked before the human pilot adjusts the vector selectors.
(p t-e-panpan-readback-start-after-takeoff-checklist
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               check-task-on-tars
    stage               4
    human-role          performer
    panpan-vectors-after-checklist t
    received-vector-heading     =heading
    received-vector-altitude    =altitude
    -received-vector-heading    nil
    -received-vector-altitude   nil
    ?imaginal>
    state               free
    =imaginal>
    isa                 task
    task-object         checklist
    task-value          order-start
==>
    -imaginal>
    =goal>
    task-object         checklist
    task-value          order-start
    phase               perform-task
    stage               1
    status              nil
    panpan-vectors-after-checklist t
)
(spp t-e-panpan-readback-start-after-takeoff-checklist :u 2000)

(p t-e-start-follow-vectors-visually-attend-pfd-heading
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               follow-vectors
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1200
    screen-y            800
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-start-follow-vectors-turn-heading-330
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-330
==>
    =imaginal>
    =goal>
    status              follow-heading-right-330
)

(p t-e-start-follow-vectors-turn-left-heading-150
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-left-heading-150
==>
    =imaginal>
    =goal>
    status              follow-heading-left-150
)

(p t-e-start-follow-vectors-turn-right-heading-150
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-150
==>
    =imaginal>
    =goal>
    status              follow-heading-right-150
)

; Each step reads the reported selected heading, turns the knob by one degree,
; waits for the motor action to finish, and looks at the PFD heading again.
(p t-e-follow-vectors-heading-right-330-step
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-right-330
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-330
    ?manual>
    state               free
!bind! =current (read_input heading_sel)
!bind! =continue (heading-not-at-target =current 330)
!bind! =next (heading-step-right =current)
==>
    =imaginal>
    +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p t-e-follow-vectors-heading-left-150-step
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-left-150
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-left-heading-150
    ?manual>
    state               free
!bind! =current (read_input heading_sel)
!bind! =continue (heading-not-at-target =current 150)
!bind! =next (heading-step-left =current)
==>
    =imaginal>
    +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p t-e-follow-vectors-heading-right-150-step
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-right-150
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-150
    ?manual>
    state               free
!bind! =current (read_input heading_sel)
!bind! =continue (heading-not-at-target =current 150)
!bind! =next (heading-step-right =current)
==>
    =imaginal>
    +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.100
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p t-e-follow-vectors-heading-recheck-display
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               follow-vectors-heading-recheck
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    ?manual>
    state               free
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1200
    screen-y            800
    =goal>
    stage               finished
)

(p t-e-follow-vectors-heading-right-330-complete
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-right-330
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-330
!bind! =current (read_input heading_sel)
!bind! =complete (heading-at-target =current 330)
==>
    =imaginal>
    =goal>
    stage               follow-vectors-altitude
    status              altitude
)

(p t-e-follow-vectors-heading-left-150-complete
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-left-150
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-left-heading-150
!bind! =current (read_input heading_sel)
!bind! =complete (heading-at-target =current 150)
==>
    =imaginal>
    =goal>
    stage               follow-vectors-altitude
    status              altitude
)

(p t-e-follow-vectors-heading-right-150-complete
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              follow-heading-right-150
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             turn-right-heading-150
!bind! =current (read_input heading_sel)
!bind! =complete (heading-at-target =current 150)
==>
    =imaginal>
    =goal>
    stage               follow-vectors-altitude
    status              altitude
)

(p t-e-follow-vectors-alt-attend-pfd-ap-altitude
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               follow-vectors-altitude
    status              altitude
    -panpan-manual-selector heading
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            descend-to-3000-feet
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1350
    screen-y            680
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-follow-vector-altitude-step-toward-3000-ft
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              altitude
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            descend-to-3000-feet
    ?manual>
    state               free
!bind! =current (read_input alt_sel)
!bind! =continue (altitude-not-at-target =current 3000)
!bind! =next (altitude-step-toward =current 3000)
==>
    =imaginal>
    +manual>
        isa                 customized-manual-action
        name                agent-set-int
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.100
        para-1               alt_sel
        para-2               =next
        para-3               nil
        para-4               nil
    =goal>
    stage                   follow-vectors-altitude-recheck
)

(p t-e-follow-vector-altitude-recheck-display
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               follow-vectors-altitude-recheck
    status              altitude
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            descend-to-3000-feet
    ?manual>
    state               free
    ?visual>
    state               free
==>
    =imaginal>
    +visual-location>
    isa                 visual-location
    screen-x            1350
    screen-y            680
    =goal>
    stage               visual-encode-aircraft-component
)

(p t-e-follow-vector-altitude-3000-ft-complete
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               form-representation-aircraft-component
    status              altitude
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            descend-to-3000-feet
!bind! =current (read_input alt_sel)
!bind! =complete (altitude-at-target =current 3000)
==>
    =goal>
    stage               panpan-selector-selected
)

(p t-e-finish-combined-panpan-vector-selection
   =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               panpan-selector-selected
    panpan-manual-selector nil
==>
   =goal>
    phase               check-task-on-tars
    stage               1
)

; The selector row supplies the allocation. Use the clearance that was
; already decoded, whether the pilot or TARS made the radio call.
(p t-e-panpan-heading-set-accordingly-human-performer
   =goal>
    isa                 task
    task-object         heading
    task-value          set-accordingly
    phase               perform-task
    stage               1
    human-role          performer
    received-vector-heading =heading
    -received-vector-heading nil
   ?imaginal>
    state               free
==>
   +imaginal>
    isa                 clearance
    procedure           panpan-vectors
    heading             =heading
   =goal>
    task-object         atc
    task-value          announce-panpan-and-request-vector
    stage               follow-vectors
    status              nil
    panpan-manual-selector heading
)
(spp t-e-panpan-heading-set-accordingly-human-performer :u 2000)

(p t-e-panpan-altitude-set-accordingly-human-performer
   =goal>
    isa                 task
    task-object         altitude
    task-value          set-accordingly
    phase               perform-task
    stage               1
    human-role          performer
    received-vector-altitude descend-to-3000-feet
   ?imaginal>
    state               free
==>
   +imaginal>
    isa                 clearance
    procedure           panpan-vectors
    altitude            descend-to-3000-feet
   =goal>
    task-object         atc
    task-value          announce-panpan-and-request-vector
    stage               follow-vectors-altitude
    status              altitude
    panpan-manual-selector altitude
)
(spp t-e-panpan-altitude-set-accordingly-human-performer :u 2000)

(p t-e-panpan-human-heading-selected
   =goal>
    isa                 task
    phase               perform-task
    stage               follow-vectors-altitude
    panpan-manual-selector heading
   ?manual>
    state               free
==>
   =goal>
    stage               panpan-selector-selected
)

; Restore the actual checklist row before issuing its check.
(p t-e-panpan-human-selector-task-complete
   =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               panpan-selector-selected
    panpan-manual-selector =selector
    -panpan-manual-selector nil
   ?manual>
    state               free
==>
   =goal>
    task-object         =selector
    task-value          set-accordingly
    phase               check-task-on-tars
    stage               1
    status              nil
    panpan-manual-selector nil
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; end of READBACK PANPAN VECTORS ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; PANPAN - heading set accordingly ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(p t-e-start-panpan-heading-set-accordingly-task-no-crosscheck
    =goal>
    isa                 task
    task-object         heading
    task-value          set-accordingly
    phase               perform-task
    autonomy-role       performer
    stage               1
    crosscheck          no
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
(spp t-e-start-panpan-heading-set-accordingly-task-no-crosscheck :u 1000)

(p t-e-panpan-heading-crosscheck-retrieve-vector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-heading     =instruction
    -received-vector-heading    nil
==>
    +retrieval>
    isa                         word
    value                       =instruction
    category                    heading
    =goal>
    crosscheck-observation      nil
    stage                       retrieve-vector-heading
)
(spp t-e-panpan-heading-crosscheck-retrieve-vector :u 1000)

(p t-e-panpan-heading-crosscheck-vector-retrieved
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-heading
    =retrieval>
    isa                         word
    category                    heading
    equivalent                  =target
==>
    =goal>
    vector-target               =target
    vector-reference            nil
    stage                       attend-heading-selector
)

(p t-e-panpan-heading-crosscheck-attend-selector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       attend-heading-selector
    ?visual>
    state                       free
==>
    +visual-location>
    isa                         visual-location
    screen-x                    1200
    screen-y                    800
    =goal>
    stage                       visual-encode-aircraft-component
)

(p t-e-panpan-heading-crosscheck-read-selector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       form-representation-aircraft-component
    vector-target               =target
    ?imaginal>
    state                       free
    !bind! =current (read_input heading_sel)
==>
    +imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    component-status            =current
    desired-status              =target
    =goal>
    stage                       compare-panpan-selector
)

(p t-e-panpan-heading-crosscheck-selector-matches
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    component-status            =target
    desired-status              =target
==>
    !output! (heading-selector-crosscheck match =target)
    =goal>
    crosscheck-observation      nil
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)

(p t-e-panpan-heading-crosscheck-selector-matches-tars-crosscheck
    =goal>
    -crosscheck-observation     discrepancy-scored
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    component-status            =target
    desired-status              =target
==>
    !output! (heading-selector-crosscheck match =target)
    =goal>
    crosscheck-observation      nil
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)
(spp t-e-panpan-heading-crosscheck-selector-matches-tars-crosscheck :reward 0)

(p t-e-panpan-heading-crosscheck-selector-differs
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    stage                       waiting-for-heading-selection
)

(p t-e-panpan-heading-crosscheck-selector-differs-confirmed
    =goal>
    crosscheck-observation      awaiting-recheck
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    crosscheck-observation      discrepancy-scored
    stage                       waiting-for-heading-selection
)
(spp t-e-panpan-heading-crosscheck-selector-differs-confirmed :reward 1)

(p t-e-panpan-heading-crosscheck-selector-differs-first-reading
    =goal>
    crosscheck-observation      nil
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    crosscheck-observation      awaiting-recheck
    stage                       waiting-for-heading-selection
)

(p t-e-panpan-heading-crosscheck-poll-selector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       waiting-for-heading-selection
    vector-target               =target
    =temporal>
    isa                         time
    >=ticks                     50
    ?imaginal>
    state                       free
    !bind! =current (read_input heading_sel)
==>
    +temporal>
    isa                         clear
    +imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    component-status            =current
    desired-status              =target
    =goal>
    stage                       compare-panpan-selector
)

(p t-e-panpan-heading-crosscheck-no-vector-remembered
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-heading      nil
==>
    +retrieval>
    isa                         runway
    current                     t
    -runway-hdg                  nil
    =goal>
    stage                       retrieve-previous-selector
)
(spp t-e-panpan-heading-crosscheck-no-vector-remembered :u 2000)

(p t-e-panpan-heading-crosscheck-vector-unavailable
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-heading
    ?retrieval>
    state                       error
==>
    +retrieval>
    isa                         runway
    current                     t
    -runway-hdg                  nil
    =goal>
    stage                       retrieve-previous-selector
)
(spp t-e-panpan-heading-crosscheck-vector-unavailable :u 2000)

(p t-e-panpan-heading-crosscheck-previous-selector-retrieved
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-previous-selector
    =retrieval>
    isa                         runway
    current                     t
    runway-hdg                  =previous
==>
    =goal>
    vector-target               =previous
    vector-reference            runway-heading
    stage                       attend-heading-selector
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; end of PANPAN - heading set accordingly ;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; PANPAN - Altitude set accordingly ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p t-e-start-panpan-altitude-set-accordingly-task-no-crosscheck
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    autonomy-role               performer
    stage                       1
    crosscheck                  no
==>
    =goal>
    phase                       check-task-on-tars
    stage                       1
)
(spp t-e-start-panpan-altitude-set-accordingly-task-no-crosscheck :u 1000)

(p t-e-panpan-altitude-crosscheck-retrieve-vector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-altitude    =instruction
    -received-vector-altitude   nil
==>
    +retrieval>
    isa                         word
    value                       =instruction
    category                    altitude
    =goal>
    crosscheck-observation      nil
    stage                       retrieve-vector-altitude
)
(spp t-e-panpan-altitude-crosscheck-retrieve-vector :u 1000)

(p t-e-panpan-altitude-crosscheck-vector-retrieved
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-altitude
    =retrieval>
    isa                         word
    category                    altitude
    equivalent                  =target
==>
    =goal>
    vector-target               =target
    vector-reference            nil
    stage                       attend-altitude-selector
)

(p t-e-panpan-altitude-crosscheck-attend-selector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       attend-altitude-selector
    ?visual>
    state                       free
==>
    +visual-location>
    isa                         visual-location
    screen-x                    1350
    screen-y                    680
    =goal>
    stage                       visual-encode-aircraft-component
)

(p t-e-panpan-altitude-crosscheck-read-selector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       form-representation-aircraft-component
    vector-target               =target
    ?imaginal>
    state                       free
    !bind! =current (read_input alt_sel)
==>
    +imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    component-status            =current
    desired-status              =target
    =goal>
    stage                       compare-panpan-selector
)

(p t-e-panpan-altitude-crosscheck-selector-matches
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    component-status            =target
    desired-status              =target
==>
    !output! (altitude-selector-crosscheck match =target)
    =goal>
    crosscheck-observation      nil
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)

(p t-e-panpan-altitude-crosscheck-selector-matches-tars-crosscheck
    =goal>
    -crosscheck-observation     discrepancy-scored
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    component-status            =target
    desired-status              =target
==>
    !output! (altitude-selector-crosscheck match =target)
    =goal>
    crosscheck-observation      nil
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)
(spp t-e-panpan-altitude-crosscheck-selector-matches-tars-crosscheck :reward 0)

(p t-e-panpan-altitude-crosscheck-selector-differs
    =goal>
    crosscheck-observation      discrepancy-scored
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    stage                       waiting-for-altitude-selection
)

(p t-e-panpan-altitude-crosscheck-selector-differs-confirmed
    =goal>
    crosscheck-observation      awaiting-recheck
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    crosscheck-observation      discrepancy-scored
    stage                       waiting-for-altitude-selection
)
(spp t-e-panpan-altitude-crosscheck-selector-differs-confirmed :reward 1)

(p t-e-panpan-altitude-crosscheck-selector-differs-first-reading
    =goal>
    crosscheck-observation      nil
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =target
    vector-reference            nil
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    -component-status           =target
    desired-status              =target
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    crosscheck-observation      awaiting-recheck
    stage                       waiting-for-altitude-selection
)

(p t-e-panpan-altitude-crosscheck-poll-selector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       waiting-for-altitude-selection
    vector-target               =target
    =temporal>
    isa                         time
    >=ticks                     50
    ?imaginal>
    state                       free
    !bind! =current (read_input alt_sel)
==>
    +temporal>
    isa                         clear
    +imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    component-status            =current
    desired-status              =target
    =goal>
    stage                       compare-panpan-selector
)

(p t-e-panpan-altitude-crosscheck-no-vector-remembered
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-altitude     nil
==>
    +retrieval>
    isa                         cleared-altitude
    -altitude                    nil
    =goal>
    stage                       retrieve-previous-selector
)
(spp t-e-panpan-altitude-crosscheck-no-vector-remembered :u 2000)

(p t-e-panpan-altitude-crosscheck-vector-unavailable
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-altitude
    ?retrieval>
    state                       error
==>
    +retrieval>
    isa                         cleared-altitude
    -altitude                    nil
    =goal>
    stage                       retrieve-previous-selector
)
(spp t-e-panpan-altitude-crosscheck-vector-unavailable :u 2000)

(p t-e-panpan-altitude-crosscheck-previous-selector-retrieved
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-previous-selector
    =retrieval>
    isa                         cleared-altitude
    altitude                    =previous
==>
    =goal>
    vector-target               =previous
    vector-reference            cleared-altitude
    stage                       attend-altitude-selector
)

; A comparison with a previous selection measures whether the setting changed.
; Only a matching ATC reference can verify the new selection.
(p t-e-panpan-crosscheck-selector-changed-from-previous
    =goal>
    isa                         task
    task-object                 =selector
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =previous
    vector-reference            =reference
    =imaginal>
    isa                         aircraft-component
    desired-status              =previous
    component-status            =current
    -component-status           =previous
==>
    !output! (panpan-selector-crosscheck =selector changed =reference previous =previous selected =current atc-target-unverified)
    =goal>
    vector-target               nil
    vector-reference            nil
    phase                       check-task-on-tars
    stage                       1
)

(p t-e-panpan-crosscheck-selector-unchanged-from-previous
    =goal>
    isa                         task
    task-object                 =selector
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-panpan-selector
    vector-target               =previous
    vector-reference            =reference
    =imaginal>
    isa                         aircraft-component
    desired-status              =previous
    component-status            =previous
==>
    !output! (panpan-selector-crosscheck =selector unchanged =reference selected =previous atc-target-unverified)
    =goal>
    vector-target               nil
    vector-reference            nil
    phase                       check-task-on-tars
    stage                       1
)

(p t-e-panpan-crosscheck-previous-selector-unavailable
    =goal>
    isa                         task
    task-object                 =selector
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-previous-selector
    ?retrieval>
    state                       error
==>
    !output! (panpan-selector-crosscheck =selector skipped previous-selection-unavailable)
    =goal>
    vector-target               nil
    vector-reference            nil
    phase                       check-task-on-tars
    stage                       1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; end of PANPAN - altitude set accordingly ;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;; end of DECLARE PANPAN ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;; AFTER TAKEOFF PROCEDURE ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;; Landing-gear-handle - up ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(p t-e-start-landing-gear-handle-up-task
    =goal>
    isa                         task
    task-object                 landing-gear-handle
    task-value                  up
    phase                       perform-task
    stage                       1
    ?manual>
    state                       free
==>
    +manual>
    isa                         customized-manual-action
    name                        agent-set-bool
    preparation-duration        0.050
    initiation-duration         0.050
    execution-duration          0.000
    finish-duration             0.050
    para-1                      start
    para-2                      false
    para-3                      nil
    para-4                      nil
    =goal>
    phase                       simulation-finished
    stage                       simulation-finished
    status                      simulation-finished
    task-object                 simulation-finished
    task-value                  simulation-finished
)
(spp t-e-start-landing-gear-handle-up-task :u 1000)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of Landing-gear-handle - up ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; end of AFTER TAKEOFF PROCEDURE ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;








;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; GENERAL CHECK TASK ON TARS ACTION ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; TARS owns this spoken winds check and advances its own checklist row.
(p t-i-finish-spoken-metar-winds-without-check-press
    =goal>
    isa                 task
    task-object         winds
    task-value          check
    phase               check-task-on-tars
    stage               1
    winds-started-by-metar-speech t
==>
    =goal>
    winds-started-by-metar-speech nil
    phase               attend-aoi
    stage               1
    status              wait-teammate
)

(p t-i-check-1-visually-attend-current-task-object
   =goal>
    -winds-started-by-metar-speech t
	isa		    task
	phase		check-task-on-tars
    stage       1
   ?visual>
	state		free
   ?imaginal>
	state		free
   ?manual>
	state		free
   ?vocal>
    state		free
==>
   +visual-location>
	isa		visual-location
	screen-x	350			; representing current task label x-coordinate on TARS interface in the scene
	screen-y	990         ; representing current task label y-coordinate on TARS interface in the scene
   =goal>
	stage		2
)
;; visually encode current task on TARS interface
(p t-i-check-2-visually-encode-task-object-item
   =goal>
	isa		    task
	phase		check-task-on-tars
    stage       2
   =visual-location>
   ?visual>
	state		free
==>
   +visual>
	isa		move-attention
	screen-pos	=visual-location
   =goal>
	stage		3
)
;; form task item representation in imaginal buffer

(p t-i-check-3-form-task-object-item-representation
   =goal>
	isa		    task
	phase		check-task-on-tars
    stage       3
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
	state		free
!bind! =value (read_input current_task_object)		; hard coded way to get the checklist item from TARS interface
==>
   +imaginal>
	isa		    task
	task-object	=value ; is getting the value from agent.current_task_object
   =goal>
	stage		check-2-1
)

(p t-i-check-2-1-visually-attend-current-task-value
   =goal>
    isa		    task
    phase		check-task-on-tars
    stage       check-2-1
   ?visual>
    state		free
   ?imaginal>
    state		free
   ?manual>
    state		free
==>
    +visual-location>
    isa		visual-location
    screen-x	350			; representing current task value label x-coordinate on TARS interface in the scene
    screen-y	1010        ; representing current task value label y-coordinate on TARS interface in the scene
   =goal>
    stage		check-2-2
)
;; visually encode current task value on TARS interface
(p t-i-check-2-2-visually-encode-task-value-item
   =goal>
    isa		    task
    phase		check-task-on-tars
    stage       check-2-2
   =visual-location>
   ?visual>
    state		free
==>
   +visual>
    isa		move-attention
    screen-pos	=visual-location
   =goal>
    stage		check-2-3
)
;; form task value item representation in imaginal buffer
(p t-i-check-2-3-form-task-value-item-representation
   =goal>
    isa		    task
    phase		check-task-on-tars
    stage       check-2-3
   =visual>					; assume the model has read the checklist item properly
   ?imaginal>
    state		free
   =imaginal>
    task-object	=value_obj
!bind! =value (read_input current_task_value)		; hard coded way to get the checklist item from TARS interface
==>
   +imaginal>
    isa		    task
    task-object	=value_obj ; is getting the value from imaginal buffer
    task-value	=value ; is getting the value from agent.current_task_value
   =goal>
    stage		4
)

(p t-e-task-was-autochecked-new-task-object
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
   ?imaginal>
    state           free
    =imaginal>
   - task-object    =task-object
==>
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
    status          checked
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status checked)
    !output! (human-role =human-role)
    !output! (autonomy-role =autonomy-role)
    !output! (tars-input =tars-input)
    !output! (crosscheck =crosscheck)
)

(p t-e-task-was-autochecked-new-task-object-freezing-risk
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
   ?imaginal>
    state           free
    =imaginal>
   - task-object    =task-object
==>
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
    status          checked
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status checked)
    !output! (human-role =human-role)
    !output! (autonomy-role =autonomy-role)
    !output! (tars-input =tars-input)
    !output! (crosscheck =crosscheck)
)

(p t-e-task-was-autochecked-new-task-value
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-value     =task-value
    task-object    =task-object
    freezing-risk  nil
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
   ?imaginal>
    state           free
    =imaginal>
   - task-value     =task-value
==>
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
    status          checked
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status checked)
    !output! (human-role =human-role)
    !output! (autonomy-role =autonomy-role)
    !output! (tars-input =tars-input)
    !output! (crosscheck =crosscheck)
)

(p t-e-task-was-autochecked-new-task-value-freezing-risk
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-value     =task-value
    task-object    =task-object
    freezing-risk  t
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
   ?imaginal>
    state           free
    =imaginal>
   - task-value     =task-value
==>
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    human-role      =human-role
    autonomy-role   =autonomy-role
    tars-input      =tars-input
    crosscheck      =crosscheck
    status          checked
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status checked)
    !output! (human-role =human-role)
    !output! (autonomy-role =autonomy-role)
    !output! (tars-input =tars-input)
    !output! (crosscheck =crosscheck)
)

; A missing optional TARS value cannot bind to a variable in this matcher.
; Preserve the completed task when the checklist has already moved on.
(p t-e-task-was-autochecked-new-object-without-tars-input
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    tars-input      nil
   ?imaginal>
    state           free
   =imaginal>
    - task-object   =task-object
==>
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    status          checked
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-e-task-was-autochecked-new-object-without-tars-input :u 500)

(p t-e-task-was-autochecked-new-value-without-tars-input
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    tars-input      nil
   ?imaginal>
    state           free
   =imaginal>
    - task-value    =task-value
==>
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    status          checked
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-e-task-was-autochecked-new-value-without-tars-input :u 500)

; Preserve freezing risk too when its optional TARS value is missing.
(p t-e-task-was-autochecked-new-object-with-freezing-risk
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
   ?imaginal>
    state           free
   =imaginal>
    - task-object   =task-object
==>
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    status          checked
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-e-task-was-autochecked-new-object-with-freezing-risk :u 500)

(p t-e-task-was-autochecked-new-value-with-freezing-risk
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
   ?imaginal>
    state           free
   =imaginal>
    - task-value    =task-value
==>
    +imaginal>
    isa             task
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    status          checked
    =goal>
    task-shortcut-declined nil
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-e-task-was-autochecked-new-value-with-freezing-risk :u 500)

; A panel row we already checked can still be visible after a shortcut.
; Remember the completed work and let the scan continue until TARS advances.
(p t-i-shortcut-wait-for-previous-checked-row
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =performed_object
    task-value      =performed_value
    last-task-check-object =checked_object
    last-task-check-value  =checked_value
    freezing-risk   =risk
    human-role      =role
   ?imaginal>
    state           free
   =imaginal>
    isa             task
    task-object     =checked_object
    task-value      =checked_value
==>
   +imaginal>
    isa             task
    task-object     =performed_object
    task-value      =performed_value
    freezing-risk   =risk
    human-role      =role
    status          performed
   =goal>
    phase           attend-aoi
    stage           1
    status          performed
)
(spp t-i-shortcut-wait-for-previous-checked-row :u 3000)

; Reconcile the displayed row with the pending completion before dispatching
; a new task. Keep watching the old row and use the normal check for our row.
(p t-i-shortcut-reconcile-performed-task
    =goal>
    isa             task
    phase           reading-tars-interface
    stage           4
    status          performed
   ?imaginal>
    state           free
   =imaginal>
    isa             task
==>
   =imaginal>
   =goal>
    phase           check-task-on-tars
    stage           4
)
(spp t-i-shortcut-reconcile-performed-task :u 3000)

(p t-i-task-was-not-autochecked-no-change
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     =task-object
    task-value      =task-value
   ?imaginal>
    state           free
    =imaginal>
     task-object    =task-object
     task-value     =task-value
==>
    =goal>
    stage           5
)

(p t-i-check-task-on-tars
    =goal>
    isa         task
    phase       check-task-on-tars
    stage       5
    task-object =checked_object
    task-value  =checked_value
    ?imaginal>
    state       free
    ?visual>
    state       free
    ?manual>
    state       free
    ?vocal>
    state       free
    ?aural>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-impulsion
        preparation-duration    0.050
        initiation-duration     0.050
        execution-duration      0.5
        finish-duration         0.550
        para-1                  task_check
        para-2                  impulsion
        para-3
        para-4
    =goal>
        stage                   6
        last-task-check-object  =checked_object
        last-task-check-value   =checked_value
)

(p t-i-subvocalize-check-task-on-tars
    =goal>
    isa         task
    phase       check-task-on-tars
    stage       6
   ?vocal>
    state       free
   ?manual>
    state       free
==>
    +vocal>
    cmd         subvocalize
    string      check
    =goal>
    stage       7
    status      checked
)

; Offer engine anti-ice after pitot-static is checked, including when TARS
; has already moved to the engine anti-ice row.
(p t-i-pitot-static-autochecked-continue-engine-anti-ice
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     pitot-static-switch
    task-value      pitot-static
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     engine-anti-ice-switches
    task-value      as-required
==>
    -imaginal>
    =goal>
    task-object     engine-anti-ice-switches
    task-value      as-required
    phase           perform-task
    stage           1
    status          nil
    freezing-risk   nil
    crosscheck      yes
    tars-input      nil
)
(spp t-i-pitot-static-autochecked-continue-engine-anti-ice :u 2000)

(p t-i-pitot-static-autochecked-decline-engine-anti-ice
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     pitot-static-switch
    task-value      pitot-static
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     engine-anti-ice-switches
    task-value      as-required
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-pitot-static-autochecked-decline-engine-anti-ice :u 2000)

(p t-e-pitot-static-checked-continue-engine-anti-ice
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     pitot-static-switch
    task-value      pitot-static
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-object     engine-anti-ice-switches
    task-value      as-required
    phase           perform-task
    stage           1
    status          nil
    freezing-risk   nil
    crosscheck      yes
    tars-input      nil
)
(spp t-e-pitot-static-checked-continue-engine-anti-ice :u 2000)

(p t-e-pitot-static-checked-decline-engine-anti-ice
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     pitot-static-switch
    task-value      pitot-static
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-pitot-static-checked-decline-engine-anti-ice :u 2000)

; Eligible handoffs below compete with an equally weighted decline rule.
; Declining lets the shared TARS completion rules finish the current task.
; The shared TARS check has finished; offer its queued fuel boost shortcut.
(p t-e-imm-act-items-checked-continue-fuel-boost
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     immediate-action-item
    task-value      check-done
    shortcut-target fuel-boost-switch-affected-side
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-object     fuel-boost-switch-affected-side
    task-value      off
    phase           perform-task
    stage           1
    crosscheck      yes
    tars-input      nil
    status          nil
    shortcut-target nil
)
(spp t-e-imm-act-items-checked-continue-fuel-boost :u 2000)

(p t-e-imm-act-items-checked-decline-fuel-boost
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     immediate-action-item
    task-value      check-done
    shortcut-target fuel-boost-switch-affected-side
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
    shortcut-target nil
)
(spp t-e-imm-act-items-checked-decline-fuel-boost :u 2000)

; TARS may have already advanced from fuel boost to its timed follow-up.
; The changed value confirms that fuel boost was checked before this handoff.
(p t-i-fuel-boost-autochecked-continue-illuminated-bottle
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     fuel-boost-switch-affected-side
    task-value      off
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      check-on-after-30s
==>
    -imaginal>
    =goal>
    task-object     illuminated-bottle-armed-switch
    task-value      push
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-i-fuel-boost-autochecked-continue-illuminated-bottle :u 2000)

(p t-i-fuel-boost-autochecked-decline-illuminated-bottle
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     fuel-boost-switch-affected-side
    task-value      off
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     fuel-boost-switch-affected-side
    task-value      check-on-after-30s
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-fuel-boost-autochecked-decline-illuminated-bottle :u 2000)

; Some TARS sequences advance directly to the bottle task after fuel boost.
(p t-i-fuel-boost-autochecked-bottle-current
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     fuel-boost-switch-affected-side
    task-value      off
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     illuminated-bottle-armed-switch
    task-value      push
==>
    -imaginal>
    =goal>
    task-object     illuminated-bottle-armed-switch
    task-value      push
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-i-fuel-boost-autochecked-bottle-current :u 2000)

(p t-i-fuel-boost-autochecked-decline-bottle-current
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     fuel-boost-switch-affected-side
    task-value      off
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     illuminated-bottle-armed-switch
    task-value      push
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-fuel-boost-autochecked-decline-bottle-current :u 2000)

; If fuel boost still occupies the TARS task row, complete its shared check first.
(p t-e-fuel-boost-checked-continue-illuminated-bottle
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     fuel-boost-switch-affected-side
    task-value      off
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-object     illuminated-bottle-armed-switch
    task-value      push
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-e-fuel-boost-checked-continue-illuminated-bottle :u 2000)

(p t-e-fuel-boost-checked-decline-illuminated-bottle
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     fuel-boost-switch-affected-side
    task-value      off
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-fuel-boost-checked-decline-illuminated-bottle :u 2000)

; Follow a human-performed bottle push with the fire warning test after the
; shared TARS check, including when TARS has already advanced the task row.
(p t-i-bottle-autochecked-continue-fire-warn-test
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     illuminated-bottle-armed-switch
    task-value      push
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
==>
    -imaginal>
    =goal>
    task-object     test
    task-value      fire-warn
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-i-bottle-autochecked-continue-fire-warn-test :u 2000)

(p t-i-bottle-autochecked-decline-fire-warn-test
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     illuminated-bottle-armed-switch
    task-value      push
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     test
    task-value      fire-warn
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-bottle-autochecked-decline-fire-warn-test :u 2000)

(p t-e-bottle-checked-continue-fire-warn-test
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     illuminated-bottle-armed-switch
    task-value      push
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-object     test
    task-value      fire-warn
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-e-bottle-checked-continue-fire-warn-test :u 2000)

(p t-e-bottle-checked-decline-fire-warn-test
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     illuminated-bottle-armed-switch
    task-value      push
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-bottle-checked-decline-fire-warn-test :u 2000)

; Continue the human performer's sequence from windshield anti-ice to pax
; safety after the shared TARS check, including an already advanced task row.
(p t-i-windshield-autochecked-new-task-continue-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    -task-object    windshield-anti-ice-switches
==>
    -imaginal>
    =goal>
    task-object     pax-safety-switch
    task-value      pax-safety
    phase           perform-task
    stage           1
    status          nil
    freezing-risk   nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-i-windshield-autochecked-new-task-continue-pax-safety :u 2000)

(p t-i-windshield-autochecked-new-task-decline-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    -task-object    windshield-anti-ice-switches
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-windshield-autochecked-new-task-decline-pax-safety :u 2000)

(p t-i-windshield-autochecked-new-value-continue-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     windshield-anti-ice-switches
    -task-value     as-required
==>
    -imaginal>
    =goal>
    task-object     pax-safety-switch
    task-value      pax-safety
    phase           perform-task
    stage           1
    status          nil
    freezing-risk   nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-i-windshield-autochecked-new-value-continue-pax-safety :u 2000)

(p t-i-windshield-autochecked-new-value-decline-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     windshield-anti-ice-switches
    -task-value     as-required
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-windshield-autochecked-new-value-decline-pax-safety :u 2000)

(p t-e-windshield-checked-continue-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-object     pax-safety-switch
    task-value      pax-safety
    phase           perform-task
    stage           1
    status          nil
    freezing-risk   nil
    crosscheck      yes
    tars-input      nil
    shortcut-target nil
)
(spp t-e-windshield-checked-continue-pax-safety :u 2000)

(p t-e-windshield-checked-decline-pax-safety
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     windshield-anti-ice-switches
    task-value      as-required
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-windshield-checked-decline-pax-safety :u 2000)

; Keep the human performer's autopilot sequence together after each TARS check.
; A changed TARS task value means the completed step was checked automatically.
(p t-i-autopilot-spd-autochecked-continue-hdg
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     autopilot
    task-value      set-spd-mode
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     autopilot
    task-value      set-hdg-mode
==>
    -imaginal>
    =goal>
    task-value      set-hdg-mode
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
)
(spp t-i-autopilot-spd-autochecked-continue-hdg :u 2000)

(p t-i-autopilot-spd-autochecked-decline-hdg
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     autopilot
    task-value      set-spd-mode
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     autopilot
    task-value      set-hdg-mode
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-autopilot-spd-autochecked-decline-hdg :u 2000)

(p t-e-autopilot-spd-checked-continue-hdg
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     autopilot
    task-value      set-spd-mode
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-value      set-hdg-mode
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
)
(spp t-e-autopilot-spd-checked-continue-hdg :u 2000)

(p t-e-autopilot-spd-checked-decline-hdg
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     autopilot
    task-value      set-spd-mode
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-autopilot-spd-checked-decline-hdg :u 2000)

(p t-i-autopilot-hdg-autochecked-continue-engage
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     autopilot
    task-value      set-hdg-mode
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     autopilot
    task-value      engage
==>
    -imaginal>
    =goal>
    task-value      engage
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
)
(spp t-i-autopilot-hdg-autochecked-continue-engage :u 2000)

(p t-i-autopilot-hdg-autochecked-decline-engage
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           4
    task-object     autopilot
    task-value      set-hdg-mode
    human-role      performer
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     autopilot
    task-value      engage
==>
    =imaginal>
    =goal>
    task-shortcut-declined t
)
(spp t-i-autopilot-hdg-autochecked-decline-engage :u 2000)

(p t-e-autopilot-hdg-checked-continue-engage
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     autopilot
    task-value      set-hdg-mode
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    -imaginal>
    =goal>
    task-value      engage
    phase           perform-task
    stage           1
    status          nil
    crosscheck      yes
    tars-input      nil
)
(spp t-e-autopilot-hdg-checked-continue-engage :u 2000)

(p t-e-autopilot-hdg-checked-decline-engage
    =goal>
    isa             task
    - task-shortcut-declined t
    phase           check-task-on-tars
    stage           7
    task-object     autopilot
    task-value      set-hdg-mode
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    =goal>
    task-shortcut-declined t
)
(spp t-e-autopilot-hdg-checked-decline-engage :u 2000)

; The Mayday contact check must finish before declare_mayday can produce an
; ATC answer. Resume the same request whether TARS still shows the contact
; row or has already advanced beyond it.
(p t-i-mayday-contact-autochecked-new-task-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     atc
    task-value      contact
    human-role      performer
    status          atc-building-emergency-call
    shortcut-target mayday-request-after-check
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    -task-object    atc
==>
    +imaginal>
    isa             emergency-communication
    type            mayday
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-mayday-request-after-check
    status          atc-building-emergency-call
)
(spp t-i-mayday-contact-autochecked-new-task-continue :u 2000)

(p t-i-mayday-contact-autochecked-new-value-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     atc
    task-value      contact
    human-role      performer
    status          atc-building-emergency-call
    shortcut-target mayday-request-after-check
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     atc
    -task-value     contact
==>
    +imaginal>
    isa             emergency-communication
    type            mayday
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-mayday-request-after-check
    status          atc-building-emergency-call
)
(spp t-i-mayday-contact-autochecked-new-value-continue :u 2000)

(p t-e-mayday-contact-checked-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           7
    task-object     atc
    task-value      contact
    human-role      performer
    status          checked
    shortcut-target mayday-request-after-check
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    +imaginal>
    isa             emergency-communication
    type            mayday
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-mayday-request-after-check
    status          atc-building-emergency-call
)
(spp t-e-mayday-contact-checked-continue :u 2000)

; The initial PanPan contact is checked before requesting vectors or hearing
; the ATC reply. Rebuild the call context that the shared TARS check replaced.
(p t-i-panpan-contact-autochecked-new-task-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     atc
    task-value      announce-panpan-and-request-vector
    human-role      performer
    status          atc-building-emergency-call
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    -task-object    atc
==>
    +imaginal>
    isa             emergency-communication
    type            panpan
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-check
    status          atc-building-emergency-call
)
(spp t-i-panpan-contact-autochecked-new-task-continue :u 2000)

(p t-i-panpan-contact-autochecked-new-value-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           4
    task-object     atc
    task-value      announce-panpan-and-request-vector
    human-role      performer
    status          atc-building-emergency-call
    ?imaginal>
    state           free
    =imaginal>
    isa             task
    task-object     atc
    -task-value     announce-panpan-and-request-vector
==>
    +imaginal>
    isa             emergency-communication
    type            panpan
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-check
    status          atc-building-emergency-call
)
(spp t-i-panpan-contact-autochecked-new-value-continue :u 2000)

(p t-e-panpan-contact-checked-continue
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           7
    task-object     atc
    task-value      announce-panpan-and-request-vector
    human-role      performer
    status          checked
    ?imaginal>
    state           free
    ?manual>
    state           free
==>
    +imaginal>
    isa             emergency-communication
    type            panpan
    callsign        c-poly
    =goal>
    phase           perform-task
    stage           send-panpan-request-after-check
    status          atc-building-emergency-call
)
(spp t-e-panpan-contact-checked-continue :u 2000)

(p t-e-form-task-done
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           7
    task-object     =task-object
    task-value      =task-value
    freezing-risk   nil
    status          =status
    human-role      =human-role
   ?imaginal>
    state           free
   ?manual>
    state           free
==>
   +imaginal>
    isa            task
    task-object    =task-object
    task-value     =task-value
    freezing-risk  nil
    status         =status
    human-role     =human-role
    =goal>
    task-shortcut-declined nil
    phase          attend-aoi
    stage          1
    tars-attention nil
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status =status)
    !output! (human-role =human-role)
)

(p t-e-form-task-done-freezing-risk
    =goal>
    isa             task
    phase           check-task-on-tars
    stage           7
    task-object     =task-object
    task-value      =task-value
    freezing-risk   t
    status          =status
    human-role      =human-role
   ?imaginal>
    state           free
   ?manual>
    state           free
==>
   +imaginal>
    isa            task
    task-object    =task-object
    task-value     =task-value
    freezing-risk  t
    status         =status
    human-role     =human-role
    =goal>
    task-shortcut-declined nil
    phase          attend-aoi
    stage          1
    tars-attention nil
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status =status)
    !output! (human-role =human-role)
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;; END OF GENERAL CHECK TASK ON TARS ACTION ;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Apply this after all productions are defined. Every rule retains its base
; utility except the shared crosscheck and no-crosscheck productions.
; Fixed rules still provide their configured rewards to that choice.
(spp :fixed-utility t)
(spp t-i-x-7-decide-crosscheck :fixed-utility nil)
(spp t-i-x-7-no-crosscheck :fixed-utility nil)
