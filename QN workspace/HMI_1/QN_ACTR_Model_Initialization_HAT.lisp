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
    :ul             t    ; disable the utility learning mechanism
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
    imaginal-pointer
    shortcut-target
    eicas-e1-n1
    eicas-e2-n1
    eicas-failure-side
    situation-return-phase
    situation-return-stage
    tars-speech-return-phase
    tars-speech-return-stage
    atc-speech-return-phase
    atc-speech-return-stage
    atc-attention
    tars-attention
    tars-proposal-pending
    atc-callsign-wait-ticks
    atc-callsign-wait-started
    received-vector-heading
    received-vector-altitude
    received-vector-navigation
    received-vector-callsign
    vector-target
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
;starting point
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
     preparation-duration   3.000
     initiation-duration    1.000
     execution-duration     1.000
     finish-duration        1.000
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

; Hear the nonverbal master warning without interrupting the current task.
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
   -aural-location>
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
    execution-duration   0.050
    finish-duration      0.050
    para-1              master_warning
    para-2              impulsion
    para-3
    para-4
   =goal>
    master-warning-pending nil
    phase               attend-aoi
    stage               1
)

; Internal speech must not preempt a TARS word already being encoded.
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

(p detected-tars-sound
   =goal>
    isa             task
    - tars-attention defer
    phase           =return_phase
    - phase         listening-to-tars
    - task-object   immediate-action-item
    - stage         6
    stage           =return_stage
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
==>
   +aural>
    event           =event
   =goal>
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
    phase           listening-to-tars
    stage           encoding
)
(spp detected-tars-sound :u 1000)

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
(p detected-first-tars-sound-during-atc-callsign-wait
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
(spp detected-first-tars-sound-during-atc-callsign-wait :u 2500)

; Preserve the elapsed callsign wait while TARS uses the shared temporal
; buffer. Otherwise every TARS word gives the ATC wait a fresh interval.
(p detected-tars-sound-during-atc-callsign-wait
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
(spp detected-tars-sound-during-atc-callsign-wait :u 2000)

; If TARS arrives after an ATC word has been requested, resume the bounded
; callsign wait rather than returning to the contact task's initial stage.
(p detected-tars-sound-during-atc-callsign-encoding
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
(spp detected-tars-sound-during-atc-callsign-encoding :u 1500)

(p detected-first-tars-sound-during-atc-callsign-encoding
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
(spp detected-first-tars-sound-during-atc-callsign-encoding :u 1500)

; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-24r-decode-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   decode
    stage           waiting
)
(spp tars-takeoff-request-24r-decode-atc :u 2000)
; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-24r-defer-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   defer
    stage           waiting
)
(spp tars-takeoff-request-24r-defer-atc :u 2002)
; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-24l-decode-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   decode
    stage           waiting
)
(spp tars-takeoff-request-24l-decode-atc :u 2002)
; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-24l-defer-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   defer
    stage           waiting
)
(spp tars-takeoff-request-24l-defer-atc :u 2002)
; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-06r-decode-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   decode
    stage           waiting
)
(spp tars-takeoff-request-06r-decode-atc :u 2000)
; TARS's request makes ATC monitoring an optional pilot choice.
(p tars-takeoff-request-06r-defer-atc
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    atc-attention   defer
    stage           waiting
)
(spp tars-takeoff-request-06r-defer-atc :u 2000)

(p tars-sound-encoded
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    stage           waiting
)
(spp tars-sound-encoded :u 1000)

; This callout assigns autopilot engagement to the human pilot. Enter the
; task directly, including when TARS interrupts an ongoing situation scan.
(p tars-autopilot-can-be-engaged-human-performer-entry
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
(spp tars-autopilot-can-be-engaged-human-performer-entry :u 3000)

; While awaiting the vectors proposal, ordinary TARS words still use the
; silence wait, but the proposal stays available for its approval production.
(p tars-sound-encoded-while-vectors-proposal-pending
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-proposal-pending t
   =aural>
    isa             sound
    location        tars
    content         =content
    -content        do-you-want-me-to-set-the-heading-and-altitude-following-atc-vectors?
==>
   !output! (=content)
   -aural>
   -aural-location>
   +temporal>
    isa             time
    ticks           0
   =goal>
    stage           waiting
)
(spp tars-sound-encoded-while-vectors-proposal-pending :u 1000)

; TARS performed the PanPan transmission after approval. Trigger the same
; ATC vectors response that the human speech path requests after speaking.
(p tars-panpan-call-encoded-request-vectors
   =goal>
    isa             task
    task-object     atc
    task-value      announce-panpan-and-request-vector
    phase           listening-to-tars
    stage           encoding
    status          wait-teammate
    tars-speech-return-phase attend-aoi
    tars-speech-return-stage 1
    atc-callsign-wait-started nil
   =aural>
    isa             sound
    location        tars
    content         =content
   ?manual>
    state           free
==>
   !output! (=content)
   -aural>
   -aural-location>
   +manual>
    isa                 customized-manual-action
    name                agent-set-int
    preparation-duration 0.000
    initiation-duration  0.000
    execution-duration   0.000
    finish-duration      0.000
    para-1              request_vectors
    para-2              5
    para-3              nil
    para-4              nil
   +temporal>
    isa             time
    ticks           0
   =goal>
    stage           waiting
    atc-callsign-wait-started t
)
(spp tars-panpan-call-encoded-request-vectors :u 2000)

; Approve the awaited PanPan vectors proposal even if the TARS allocation
; changes before the proposal arrives.
(p tars-vectors-proposal-approve-as-supporter
   =goal>
    isa             task
    tars-proposal-pending t
    phase           listening-to-tars
    stage           encoding
   =aural>
    isa             sound
    location        tars
    content         do-you-want-me-to-set-the-heading-and-altitude-following-atc-vectors?
   ?manual>
    state           free
==>
   -aural>
   -aural-location>
   +manual>
    isa                 customized-manual-action
    name                agent-set-bool
    preparation-duration 0.050
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.050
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
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp tars-vectors-proposal-approve-as-supporter :u 3000)

(p tars-sound-encoded-set-the-heading-and-altitude-following-vectors
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-proposal-pending nil
    =aural>
    isa             sound
    location        tars
    content         do-you-want-me-to-set-the-heading-and-altitude-following-atc-vectors?
    ?imaginal>
    state           free
==>
   =goal>
   isa              task
   phase            attending-aoi
   stage            1
   status           tars-input-vectors
   tars-proposal-pending nil
   +imaginal>
   isa              aoi
   name             "CURRENT_TASK_OBJECT"
)
(spp tars-sound-encoded-set-the-heading-and-altitude-following-vectors :u 2000)

; A CHECK callout can refer to the preceding TARS item while the pilot is
; still working through both engine anti-ice switches.
(p tars-check-encoded-during-engine-anti-ice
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
(spp tars-check-encoded-during-engine-anti-ice :u 3000)

; CHECK may arrive while the next TARS task is still being read. Continue
; from the interrupted reader step instead of restarting AoI selection.
(p tars-check-encoded-during-task-reading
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
(spp tars-check-encoded-during-task-reading :u 3000)

(p tars-check-encoded-during-allocation-reading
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
(spp tars-check-encoded-during-allocation-reading :u 3000)

; A CHECK heard while a situation worker owns goal-2 must return to that
; worker's completion path before the next AoI can be selected.
(p tars-check-encoded-during-situation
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
(spp tars-check-encoded-during-situation :u 3000)

; Keep the TARS input reader's handoff reachable when CHECK interrupts it.
(p tars-check-encoded-during-tars-input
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
(spp tars-check-encoded-during-tars-input :u 3000)

(p tars-check-encoded-sound
   =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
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
(spp tars-check-encoded-sound :u 2000)

(p tars-airspeed-is-alive-encoded-sound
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
(spp tars-airspeed-is-alive-encoded-sound :u 2000)

(p tars-seventy-knots-encoded-sound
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
(spp tars-seventy-knots-encoded-sound :u 2000)

(p tars-v1-encoded-sound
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
(spp tars-v1-encoded-sound :u 2000)

(p tars-pitot-heat-is-off-encoded-sound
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
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp tars-pitot-heat-is-off-encoded-sound :u 2000)

(p tars-pax-safety-switch-if-off-encoded-sound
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
            +temporal>
                isa                      clear
            =goal>
                phase                    =return_phase
                stage                    =return_stage
                tars-speech-return-phase nil
                tars-speech-return-stage nil
)
(spp tars-pax-safety-switch-if-off-encoded-sound :u 2000)

; If this TARS callout interrupted the pilot's ATC silence wait, restart that
; wait after the callout. Returning to waiting with a cleared timer stalls it.
(p tars-takeoff-clearance-callout-restart-atc-timer
    =goal>
     isa                         task
     task-object                 takeoff-clearance
     task-value                  confirm
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    perform-task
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
     phase                       perform-task
     stage                       start-timing
     tars-speech-return-phase    nil
     tars-speech-return-stage    nil
)
(spp tars-takeoff-clearance-callout-restart-atc-timer :u 3000)

(p tars-cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet-encoded-sound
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
(spp tars-cessna-charlie-papa-oscar-lima-yankee-cleared-for-takeoff-will-maintain-runway-heading-climb-to-five-thousand-feet-encoded-sound :u 2000)

(p tars-cessna-papa-oscar-lima-yankee-cleared-runway-24r-to-land-encoded-sound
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
(spp tars-cessna-papa-oscar-lima-yankee-cleared-runway-24r-to-land-encoded-sound :u 2000)

(p tars-cessna-papa-oscar-lima-yankee-cleared-runway-24l-to-land-encoded-sound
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
(spp tars-cessna-papa-oscar-lima-yankee-cleared-runway-24l-to-land-encoded-sound :u 2000)

(p tars-cessna-papa-oscar-lima-yankee-cleared-runway-06l-to-land-encoded-sound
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
(spp tars-cessna-papa-oscar-lima-yankee-cleared-runway-06l-to-land-encoded-sound :u 2000)

(p tars-will-engage-autopilot-on-your-approval-sound-encoded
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
(spp tars-will-engage-autopilot-on-your-approval-sound-encoded :u 2000)

(p tars-engaging-autopilot-sound-encoded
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
(spp tars-engaging-autopilot-sound-encoded :u 2000)

(p tars-autopilot-engaged-sound-encoded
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
(spp tars-will-engage-autopilot-on-your-approval-sound-encoded :u 2000)

(p tars-check-if-both-engine-fire-lights-illuminate-sound-encoded
    =goal>
    isa                     task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     check-if-both-engine-fire-lights-illuminate
    ?imaginal>
         state                    free
==>
            +temporal>
                isa                      clear
            =goal>
                phase                   =return_phase
                stage                   =return_stage
                tars-speech-return-phase    nil
                tars-speech-return-stage    nil
)
(spp tars-check-if-both-engine-fire-lights-illuminate-sound-encoded :u 2000)


(p tars-rotate-encoded-sound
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
(spp tars-rotate-encoded-sound :u 2000)

(p tars-positive-rate-gear-up-encoded-sound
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
(spp tars-positive-rate-gear-up-encoded-sound :u 2000)

(p tars-800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots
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
(spp tars-800-feet-i-am-arming-autopilot-flc-mode-to-v2-120-knots-encoded-sound :u 2000)

; This callout assigns the speed-mode action to the human pilot. Enter the
; task directly instead of returning to probabilistic AoI attendance.
(p tars-800-feet-speed-mode-human-performer-entry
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
(spp tars-800-feet-speed-mode-human-performer-entry :u 3000)

(p tars-speed-mode-armed-encoded-sound
    =goal>
     isa                         task
     phase                       listening-to-tars
     stage                       encoding
     tars-speech-return-phase    =return_phase
     tars-speech-return-stage    =return_stage
    =aural>
     isa                         sound
     location                    tars
     content                     speed-mode-armed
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
(spp tars-speed-mode-armed-encoded-sound :u 2000)


(p tars-climb-to-1500-aim-for-120-knots-encoded-sound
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
(spp tars-climb-to-1500-aim-for-120-knots-encoded-sound :u 2000)

(p tars-flight-director-on-takeoff-mode-encoded-sound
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
(spp tars-flight-director-on-takeoff-mode-encoded-sound :u 2000)

(p tars-flight-director-set-encoded-sound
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
(spp tars-flight-director-set-encoded-sound :u 2000)


(p tars-ready-to-trim-rudder-right-encoded-sound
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
    +temporal>
        isa                      clear
    +goal>
        isa                     task
        task-object             rudder
        task-value              trim
        phase                   perform-task
        stage                   1
        human-role              supporter
        autonomy-role           performer
    -goal-2>
)
(spp tars-ready-to-trim-rudder-right-encoded-sound :u 2000)

(p tars-ready-to-trim-rudder-left-encoded-sound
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
    +temporal>
        isa                      clear
    +goal>
        isa                     task
        task-object             rudder
        task-value              trim
        phase                   perform-task
        stage                   1
        human-role              supporter
        autonomy-role           performer
    -goal-2>
)
(spp tars-ready-to-trim-rudder-left-encoded-sound :u 2000)

; This AOI return state no longer needs the completed task chunk in imaginal.
; Other speech reactions should only replace imaginal when their return state
; can also tolerate that replacement.
(p tars-sound-encoded-will-not-announce-airspeeds-during-takeoff
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-speech-return-phase attend-aoi
    tars-speech-return-stage 1
    =aural>
    isa             sound
    location        tars
    content         takeoff-speeds-recap-v1-90-knots-rotation-90-knots-single-engine-climb-speed-120-knots
    ?imaginal>
    state           free
==>
    +imaginal>
    isa                 tars-status
    tars-component-name takeoff-callouts
    status              will-not-announce-airspeeds-during-takeoff
    -aural>
    -aural-location>
    +temporal>
    isa             time
    ticks           0
    =goal>
    stage           waiting
)
(spp tars-sound-encoded-will-not-announce-airspeeds-during-takeoff :u 2000)

(p tars-sound-encoded-will-announce-airspeeds-during-takeoff
    =goal>
    isa             task
    phase           listening-to-tars
    stage           encoding
    tars-speech-return-phase attend-aoi
    tars-speech-return-stage 1
    =aural>
    isa             sound
    location        tars
    content         ready-for-takeoff-i-will-announce-airspeed's-alive-70-knots-v1-and-rotate
    ?imaginal>
    state           free
==>
    +imaginal>
    isa                 tars-status
    tars-component-name takeoff-callouts
    status              will-announce-airspeeds-during-takeoff
    -aural>
    -aural-location>
    +temporal>
    isa             time
    ticks           0
    =goal>
    stage           waiting
)
(spp tars-sound-encoded-will-announce-airspeeds-during-takeoff :u 2000)



; Clearing the completed imaginal representation harvests it into DM before
; the interrupted AOI scan resumes.
(p harvest-tars-speech-status
    =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    =imaginal>
    isa             tars-status
    ?imaginal>
    state           free
==>
    -imaginal>
)
(spp harvest-tars-speech-status :u 2000)

; If an internal event was attended during a TARS/aural-location race, the
; TARS pause must still enter its silence wait instead of remaining in encoding.
(p tars-listening-discard-internal-speech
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
   +temporal>
    isa             time
    ticks           0
   =goal>
    stage           waiting
)
(spp tars-listening-discard-internal-speech :u 2000)

; An unattended TARS event may have left the audicon before it is attended.
; The aural module then reports an error rather than placing a sound in its buffer.
(p tars-audio-encoding-failed-resume-task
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
(spp tars-audio-encoding-failed-resume-task :u 2000)

; Each new TARS word restarts the silence interval. Keep the interrupted
; procedure paused until no further TARS speech arrives.
(p detected-next-tars-word
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
   =aural-location>
    isa             audio-event
    location        tars
    id              =event
   ?aural>
    state           free
==>
   +aural>
    event           =event
   +temporal>
    isa             clear
   =goal>
    stage           encoding
)
(spp detected-next-tars-word :u 2000)

; The ATC chunk may finish encoding while TARS owns the aural buffer. In
; that case encode-sound has no input left when the TARS silence timer ends.
(p tars-speech-ended-restart-interrupted-atc-sound
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    tars-speech-return-phase =return_phase
    tars-speech-return-stage encode-sound
   =temporal>
    isa             time
    >=ticks           16
   ?aural>
    buffer          empty
==>
   +temporal>
    isa             clear
   =goal>
    phase           =return_phase
    stage           1
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp tars-speech-ended-restart-interrupted-atc-sound :u 2000)

; TARS may displace an ATC word being encoded during the anti-ice task.
; Return to the saved anti-ice step when that ATC word is no longer available.
(p tars-speech-ended-resume-interrupted-anti-ice-atc-sound
   =goal>
    isa                       task
    task-object               engine-anti-ice-switches
    phase                     listening-to-tars
    stage                     waiting
    tars-speech-return-stage  encode-sound
    atc-speech-return-phase   =return_phase
    atc-speech-return-stage   =return_stage
   =temporal>
    isa                       time
    >=ticks                     16
   ?aural>
    buffer                    empty
==>
   +temporal>
    isa                       clear
   =goal>
    phase                     =return_phase
    stage                     =return_stage
    tars-speech-return-phase  nil
    tars-speech-return-stage  nil
    atc-speech-return-phase   nil
    atc-speech-return-stage   nil
)
(spp tars-speech-ended-resume-interrupted-anti-ice-atc-sound :u 3000)

(p tars-speech-ended-resume-task
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
    - tars-speech-return-stage encode-sound
   =temporal>
    isa             time
    >=ticks           16
==>
   +temporal>
    isa             clear
   =goal>
    phase           =return_phase
    stage           =return_stage
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp tars-speech-ended-resume-task :u 1000)

; The TARS timer replaces any ATC silence timer that was running. Resume
; those ATC listening states with a fresh interval after TARS has finished.
(p tars-speech-ended-restart-atc-message-timer
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    tars-speech-return-phase perform-task
    tars-speech-return-stage waiting
   =temporal>
    isa             time
    >=ticks           16
==>
   +temporal>
    isa             clear
   =goal>
    phase           perform-task
    stage           start-timing
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp tars-speech-ended-restart-atc-message-timer :u 2000)

; A TARS word may overwrite an ATC aural-location. Revisit an unattended ATC
; audicon while it is still available before returning to the callsign wait.
(p tars-speech-ended-recover-atc-callsign-audio
   =goal>
    isa             task
    task-object     atc
    phase           listening-to-tars
    stage           waiting
    status          atc-awaiting-callsign
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
   =temporal>
    isa             time
    >=ticks           16
   ?aural>
    state           free
   !bind! =event (find-unattended-atc-audio-event)
   !eval! (find-unattended-atc-audio-event)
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
(spp tars-speech-ended-recover-atc-callsign-audio :u 3000)

; The 65-tick timer has already been exhausted. TARS may still speak while
; ATC is pending; return to the callsign wait without starting another timer.
(p tars-speech-ended-resume-exhausted-atc-callsign-wait
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    status          atc-awaiting-callsign
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    atc-callsign-wait-ticks 65
   =temporal>
    isa             time
    >=ticks           16
==>
   +temporal>
    isa             clear
   =goal>
    phase           perform-task
    stage           await-atc-callsign
    tars-speech-return-phase nil
    tars-speech-return-stage nil
)
(spp tars-speech-ended-resume-exhausted-atc-callsign-wait :u 2500)

(p tars-speech-ended-restart-atc-callsign-timer
   =goal>
    isa             task
    phase           listening-to-tars
    stage           waiting
    tars-speech-return-phase perform-task
    tars-speech-return-stage await-atc-callsign
    atc-callsign-wait-ticks =elapsed
   =temporal>
    isa             time
    >=ticks           16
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
(spp tars-speech-ended-restart-atc-callsign-timer :u 2000)

; TARS speech uses the temporal buffer, so restart the flap polling interval
; when an interrupted autonomy wait resumes.
(p tars-speech-ended-restart-flaps-retraction-timer
   =goal>
    isa             task
    task-object     flap-handle
    task-value      up
    phase           listening-to-tars
    stage           waiting
    tars-speech-return-phase perform-task
    tars-speech-return-stage waiting-for-flaps-retraction
   =temporal>
    isa             time
    >=ticks           16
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
(spp tars-speech-ended-restart-flaps-retraction-timer :u 2000)

; TARS announcements can interrupt either selector check. Restart the polling
; clock on return, as for the flaps retraction check.
(p tars-speech-ended-restart-panpan-heading-poll
   =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       listening-to-tars
    stage                       waiting
    tars-speech-return-phase    perform-task
    tars-speech-return-stage    waiting-for-heading-selection
   =temporal>
    isa                         time
    >=ticks                       16
==>
   +temporal>
    isa                         time
    ticks                       0
   =goal>
    phase                       perform-task
    stage                       waiting-for-heading-selection
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp tars-speech-ended-restart-panpan-heading-poll :u 2000)

(p tars-speech-ended-restart-panpan-heading-vector-wait
   =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       listening-to-tars
    stage                       waiting
    tars-speech-return-phase    perform-task
    tars-speech-return-stage    waiting-for-heading-vector
   =temporal>
    isa                         time
    >=ticks                       16
==>
   +temporal>
    isa                         time
    ticks                       0
   =goal>
    phase                       perform-task
    stage                       waiting-for-heading-vector
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp tars-speech-ended-restart-panpan-heading-vector-wait :u 2000)

(p tars-speech-ended-restart-panpan-altitude-poll
   =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       listening-to-tars
    stage                       waiting
    tars-speech-return-phase    perform-task
    tars-speech-return-stage    waiting-for-altitude-selection
   =temporal>
    isa                         time
    >=ticks                       16
==>
   +temporal>
    isa                         time
    ticks                       0
   =goal>
    phase                       perform-task
    stage                       waiting-for-altitude-selection
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp tars-speech-ended-restart-panpan-altitude-poll :u 2000)

(p tars-speech-ended-restart-panpan-altitude-vector-wait
   =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       listening-to-tars
    stage                       waiting
    tars-speech-return-phase    perform-task
    tars-speech-return-stage    waiting-for-altitude-vector
   =temporal>
    isa                         time
    >=ticks                       16
==>
   +temporal>
    isa                         time
    ticks                       0
   =goal>
    phase                       perform-task
    stage                       waiting-for-altitude-vector
    tars-speech-return-phase    nil
    tars-speech-return-stage    nil
)
(spp tars-speech-ended-restart-panpan-altitude-vector-wait :u 2000)

(p detected-atc-sound-during-engine-anti-ice
   =goal>
    isa                       task
    - atc-attention           defer
    task-object               engine-anti-ice-switches
    phase                     =return_phase
    -phase                    listening-to-tars
    stage                     =return_stage
   =aural-location>
    isa                       audio-event
    location                  atc
    id                        =event
   ?aural>
    state                     free
==>
   +aural>
    event                     =event
   =goal>
    stage                     encode-sound
    atc-speech-return-phase   =return_phase
    atc-speech-return-stage   =return_stage
)
(spp detected-atc-sound-during-engine-anti-ice :u 2000)

(p detected-sound
   =goal>
    isa             task
    - atc-attention defer
    phase           =return_phase
    - phase         listening-to-tars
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
   ?retrieval>
     state          free
   ?imaginal>
     state          free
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
==>
   +aural>
    event           =event
   +temporal>
    isa             clear
   =goal>
    stage           encode-sound
)
(spp detected-atc-sound-during-emergency-readback :u 1000)

; Stop the takeoff-clearance silence timer only when another ATC word arrives.
; Audio encoding may finish after the timer would otherwise reach tick 36.
(p detected-atc-sound-during-takeoff-clearance
   =goal>
    isa             task
    - atc-attention defer
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           waiting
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
==>
   +aural>
    event           =event
   +temporal>
    isa             clear
   =goal>
    stage           encode-sound
)
(spp detected-atc-sound-during-takeoff-clearance :u 1000)

; Clear the queued event without paying the ATC encoding cost when TARS owns
; the exchange. Keep the current task phase and stage unchanged.
(p defer-atc-sound-to-tars
   =goal>
    isa             task
    atc-attention   defer
   =aural-location>
    isa             audio-event
    location        atc
==>
   -aural-location>
)
(spp defer-atc-sound-to-tars :u 2000)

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

(p encode-atc-sound-and-resume-engine-anti-ice
   =goal>
    isa                       task
    task-object               engine-anti-ice-switches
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
    ?imaginal>
    state           free
   =imaginal>
     isa         sound
     location    atc
     content     =content
==>
    !output!    (=content); debug
    =goal>
     stage       1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; END BLOCK PERCEPTION AND ENCODING OF SOUND ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;; SEEV ATTEND TO AoI SWITCH BLOCK ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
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
    finish-duration      0.050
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

; Slip and altitude are both available here. Keep the partial PFD situation
; in imaginal while an opportunistic trim is performed.
(p pfd-skip-opportunistic-rudder-trim-low-altitude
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

(p pfd-skip-opportunistic-rudder-trim-centered-slip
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
(p pfd-skip-opportunistic-rudder-trim-positive-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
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
    stage           4
)
(spp pfd-skip-opportunistic-rudder-trim-positive-slip :u 2)

(p pfd-skip-opportunistic-rudder-trim-negative-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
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
    stage           4
)
(spp pfd-skip-opportunistic-rudder-trim-negative-slip :u 2)

(p pfd-start-opportunistic-rudder-trim-positive-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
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
(spp pfd-start-opportunistic-rudder-trim-positive-slip :u 0)

(p pfd-start-opportunistic-rudder-trim-negative-slip
   =goal-2>
    isa             task
    task-object     pfd
    phase           read-pfd
    stage           check-opportunistic-rudder-trim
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
(spp pfd-start-opportunistic-rudder-trim-negative-slip :u 0)

(p pfd-trim-read-position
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
(p pfd-trim-positive-slip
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
    preparation-duration 0.500
    initiation-duration  0.100
    execution-duration   0.100
    finish-duration      0.100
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
(p pfd-trim-negative-slip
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
    preparation-duration 0.500
    initiation-duration  0.100
    execution-duration   0.100
    finish-duration      0.100
    para-1               right
    para-2               nil
    para-3               nil
    para-4               nil
   =imaginal>
   =goal-2>
    stage         pfd-trim-await-action
    trim-attempts =next-attempt
)

(p pfd-trim-slip-centered-continue-pfd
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

(p pfd-trim-left-limit-continue-pfd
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

(p pfd-trim-right-limit-continue-pfd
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
(p pfd-trim-attempt-limit-continue-pfd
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

(p pfd-trim-await-action-reattend-slip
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

(p pfd-trim-encode-slip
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

(p pfd-trim-update-slip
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
    initiation-duration  0.000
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
; goal-2 holds one situation worker at a time; goal keeps the caller's task context.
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
; Exact current display values exclude older scans with different contents.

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
(p t-i-x-4-same-task-stage-checked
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
(spp t-i-x-4-same-task-stage-checked :u 1000)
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
(p x-6-choose-to-attend-tars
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
(spp x-6-choose-to-attend-tars :u 10)

(p x-6-choose-to-defer-tars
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
(spp x-6-choose-to-defer-tars :u 30)

;; ELSE IF NOT TASK WAITING AND THE TASK REPRESENTATION FORMED IS DIFFERENT FROM GOAL
;; THEN PROCEED TO NEXT STEPS TO READ TASK ALLOCATION INFORMATION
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
)

(p t-i-x-7-decide-crosscheck
    =goal>
     isa		        task
     phase              check-allocation
     stage              7
    - autonomy-role     n-a
==>
    =goal>
     crosscheck        yes
     phase             request-tars-input
     situation-return-phase perform-task
     situation-return-stage 1
)

(p t-i-x-7-no-crosscheck
    =goal>
     isa		        task
     phase              check-allocation
     stage              7
    - autonomy-role      n-a
==>
    =goal>
     crosscheck        no
     phase             request-tars-input
     situation-return-phase perform-task
     situation-return-stage 1
)

(p t-i-tars-n-a-allocation-go-to-perform-task
    =goal>
     isa		        task
     phase              check-allocation
     stage              7
    autonomy-role       n-a
==>
    =goal>
     crosscheck         yes
     phase              perform-task
    tars-input          nil
     stage              1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; END BLOCK CHECK ALLOCATION ON TARS INTERFACE FOR TASK;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;
;;;; GENERAL PRODUCTION FOR ENCODING AIRCRAFT COMPONENT VISUALLY  - SHARED BY ALL TASKS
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
; Allocation skips this worker for n-a; an explicit request always reads input.
; Use tars-reader as the task-object: tars-input is also a task slot name.
(p request-tars-input
    =goal>
     isa                    task
     phase                  request-tars-input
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

(p finish-tars-input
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
(p resume-completed-tars-input-after-encoded-tars-sound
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
(spp resume-completed-tars-input-after-encoded-tars-sound :u 2000)

; If the captured event really was ATC, generic sound processing leaves the
; caller at stage 1. The completed reader still needs stage input to hand off.
(p resume-completed-tars-input-after-atc-sound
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
(spp resume-completed-tars-input-after-atc-sound :u 2000)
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
(p enter-takeoff-clearance
   =goal>
	isa		        task
    task-object	    takeoff-clearance
    task-value      confirm
	phase		    perform-task
    stage           1
    human-role      nil
    =imaginal>
    - procedure     takeoff; hasn't started encoding takeoff clearance yet
    - callsign      c-poly
==>
   =imaginal>
   =goal>
    stage		    wait
)
(spp enter-takeoff-clearance :u 1000) ;higher than default of value-pair not found
;;;;;;;;;;;;;;;COMPARE WORD TO SELF CALLSIGN TO DETERMINE IF THE CLEARANCE IS FOR US;;;;;;;;;;;;;;;;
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
    phase           perform-task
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
(p wait-for-next-word
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    human-role  performer
    stage       1
==>
    =goal>
    stage      start-timing
)
(spp wait-for-next-word :u 1000) ;higher than default of value-pair not found

; Callsign recognition starts listening before TARS allocation is known.
; Restart the silence timer after each represented word in that interval.
(p wait-for-next-word-before-allocation
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    human-role  nil
    stage       1
    =imaginal>
    isa         clearance
    procedure   takeoff
==>
    =imaginal>
    =goal>
    stage       start-timing
)
(spp wait-for-next-word-before-allocation :u 1000)

; Shared by takeoff clearance and emergency ATC replies.
(p start-timing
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

(p atc-not-speaking-end-of-message
    =goal>
    isa         task
    phase       perform-task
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
; This production follow up the encode-sound production to check if the message is from ATC
; retrieve self callsign from declarative memory if the message comes from ATC
(p encode-and-retrieval-attempt-for-word-from-takeoff-clearance-stop-timer
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    stage           encode-sound
    =aural>
     isa            sound
     content        =content
     location       atc
    ;=imaginal>
     ;isa            clearance
     ;procedure      takeoff
==>
    +temporal>
    isa             clear
    ;=imaginal>
    +retrieval>
     isa         word
     value       =content
    =goal>
    phase       perform-task
    stage       add-to-clearance-representation
)
(spp encode-and-retrieval-attempt-for-word-from-takeoff-clearance-stop-timer :u 1000) ; utility higher than regular encode-word for priority to current task

;;;;;;;;;;;;;;;;;;;;;;;;RETRIEVAL SUCCESS, MAP RETRIEVED WORD TO CLEARANCE SLOT;;;;;;;;;;;;;;;;;;;;
; In the human-performer path the task is allocated before ATC speaks, so the
; first callsign reaches this stage instead of the pre-allocation callsign rule.
; The following sender word initializes the clearance representation.
(p takeoff-clearance-callsign-word-encoded
    =goal>
    isa         task
    task-object takeoff-clearance
    task-value  confirm
    phase       perform-task
    stage       add-to-clearance-representation
    =retrieval>
    isa         word
    value       c-poly
    category    callsign
==>
    =goal>
    stage       1
)
(spp takeoff-clearance-callsign-word-encoded :u 1000)

(p form-sender-representation-from-takeoff-clearance
    =goal>
    phase       perform-task
    stage       add-to-clearance-representation
    ?imaginal>
    state       free
    =retrieval>
     isa         word
     value       =content
     category    sender
==>
    +imaginal>
    isa         clearance
    procedure   takeoff
    sender      =content
    callsign     c-poly
    =goal>
     stage       1
)
(spp form-sender-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p form-runway-representation-from-takeoff-clearance
    =goal>
    phase       perform-task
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
     stage          1
)
(spp form-runway-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p form-altimeter-runway-representation-from-takeoff-clearance
    =goal>
    phase       perform-task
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
     stage          1
)

(p form-wind-representation-from-takeoff-clearance
    =goal>
    phase       perform-task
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
     stage          1
)
(spp form-wind-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

(p form-altitude-representation-from-takeoff-clearance
    =goal>
    phase       perform-task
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
     stage          1
)
(spp form-altitude-representation-from-takeoff-clearance :u 3) ; high utility for priority before attending to new sound

; These words do not fill a separate clearance slot in this model. Continue
; listening so a following runway or altitude word can still be represented.
(p takeoff-clearance-procedure-word-encoded
    =goal>
    phase       perform-task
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
    stage       1
)

(p takeoff-clearance-heading-word-encoded
    =goal>
    phase       perform-task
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
    stage       1
)

(p takeoff-clearance-navigation-word-encoded
    =goal>
    phase       perform-task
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
    stage       1
)

(p takeoff-clearance-frequency-word-encoded
    =goal>
    phase       perform-task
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
    stage       1
)

(p takeoff-clearance-ending-word-encoded
    =goal>
    phase       perform-task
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
    stage       1
)

(p t-i-end-of-communication-go-check-allocation ;end of the clearance
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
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

(p t-i-end-of-communication-and-we-have-allocation ;end of the clearance
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           end-detected
    human-role      performer
    =imaginal>
        isa         clearance
        procedure   takeoff
==>
    =imaginal>
    =goal>
     stage          start-readback ; proceed to encode task allocation information
)

;;;;;;;;;;;;;;;;;;;;;;;; SWITCH ALLOCATION FOR READBACK ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; TARS owns the clearance exchange on the defer branch, so the pilot does
; not start the ATC listening timer for this checklist item.
(p takeoff-clearance-deferred-to-tars
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           1
    atc-attention   defer
    -human-role     performer
    autonomy-role   performer
==>
    =goal>
    phase           check-task-on-tars
    stage           1
)
(spp takeoff-clearance-deferred-to-tars :u 2000)

(p t-i-allocation-to-takeoff-clearance-listen-with-tars
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
    stage           1
    - human-role    performer
    autonomy-role   performer
==>
    =goal>
    stage           start-timing
)
(spp t-i-allocation-to-takeoff-clearance-listen-with-tars :u 1000)

; TARS performs the radio readback. The pilot may have missed a clearance word
; while listening to overlapping TARS speech, so do not require every field.
(p t-i-takeoff-clearance-readback-by-tars-after-listening
    =goal>
    isa             task
    task-object     takeoff-clearance
    task-value      confirm
    phase           perform-task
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
(p start-readback-push-ptt-on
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
        finish-duration      0.050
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
(p start-readback-sender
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

(p readback-callsign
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

(p readback-cleared-for-takeoff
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

(p readback-runway-heading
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

(p readback-climb-to-altitude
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
(p finish-readback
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
        execution-duration   0.01
        finish-duration      0.050
        para-1              push_to_talk
        para-2              false
        para-3
        para-4
    =goal>
    stage                   ptt-off-complete
    status                  nil
)

(p check-takeoff-or-mayday-after-ptt-off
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
(spp t-i-flaps-set-for-takeoff-tars-input-is-set-and-trusted :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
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

(p no-tars-input-on-flaps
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
(spp no-tars-input-on-flaps :u 1000); higher than default of value-pair not found

(p n-a-tars-input-on-flaps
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
(spp n-a-tars-input-on-flaps :u 1000); higher than default of value-pair not found


;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE FLAPS SWITCH CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p perform-visually-attend-flaps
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

(p form-flaps-status-representation-has-tars-input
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

(p form-flaps-status-representation-no-tars-input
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
(spp t-i-flaps-status-set-for-takeoff-correspond-to-tars-input :reward -1) ;it took unnecessary time to check TARS input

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
(spp t-i-flaps-status-does-not-correspond-to-tars-input :reward 4) ;it was a good idea to check TARS input will be less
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
(spp t-i-flaps-status-correspond-to-tars-input-not-set-and-crosscheck :reward -1)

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
(spp t-i-flaps-status-correspond-to-tars-input-not-set-and-no-crosscheck :reward 4)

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
(p flaps-take-action		;FLAPS are not set for takeoff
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
    finish-duration		1.0
    para-1			flaps
    para-2			0.5
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
)

(p flaps-is-already-set-for-takeoff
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
(spp t-i-pitot-heat-tars-input-is-on-and-trusted :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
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
(p perform-visually-attend-pitot-static-switch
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

(p form-pitot-heat-status-representation-has-tars-input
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

(p form-pitot-heat-status-representation-no-tars-input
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
(spp t-i-pitot-heat-status-correspond-to-tars-input :reward -1) ;it took unnecessary time to check TARS input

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
(spp t-i-pitot-heat-status-does-not-correspond-to-tars-input :reward 100) ;it was a good idea to check TARS input will be less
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
(spp t-i-pitot-heat-status-does-not-correspond-to-tars-input-off :reward 100) ;it was a good idea to check TARS input will be less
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
(spp t-i-pitot-heat-status-correspond-to-tars-input-off-and-crossheck :reward -1); it took unnecessary time to check TARS input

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
(spp t-i-pitot-heat-status-correspond-to-tars-input-off-and-no-crossheck :reward 4)


;;;;;;;;;;;;;;;;;;;;;;;; SWITCH THE PITOT HEAT TO ON ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p pitot-heat-take-action		;PITOT-HEAT is OFF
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
	execution-duration	1.0
	finish-duration		1.0
    para-1			pitot_heat
	para-2			true
    para-3
    para-4

	; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action

   =goal>
	phase		check-task-on-tars
    stage       1
)

(p pitot-heat-no-action		;PITOT-HEAT already ON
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

(p engine-anti-ice-no-tars-recommendation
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
(spp engine-anti-ice-no-tars-recommendation :u 1000); higher than default of value-pair not found

(p retrieve-last-atis-temperature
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

(p form-last-atis-temperature-representation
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

(p last-atis-retrieval-failure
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

(p engine-anti-ice-could-not-retrieve-atis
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

(p temperature-is-5-degrees-take-action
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

(p temperature-is-above-5-degrees-no-action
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
(p confirm-visible-moisture-present-condition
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
(p perform-visually-attend-engine-left-anti-ice-switches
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

(p form-left-engine-anti-ice-status-representation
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
(p left-engine-anti-ice-take-action		;ENGINE ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
    para-1			        l_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   right-1
)

(p left-engine-anti-ice-take-action-from-atis		;ENGINE ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
    para-1			        l_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   right-1
)

(p left-engine-anti-ice-is-already-on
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

(p no-action-recommendation-left-engine-anti-ice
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
(p perform-visually-attend-engine-right-anti-ice-switches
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

(p form-engine-right-anti-ice-status-representation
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
(p engine-right-anti-ice-take-action		;RIGHT ENGINE ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
    para-1			        r_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   engine-shortcut-decision
)

(p engine-right-anti-ice-take-action-from-atis		;RIGHT ENGINE ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
    para-1			        r_engine_anti_ice
    para-2			        true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    freezing-risk          t
    stage                   engine-shortcut-decision
)

(p right-engine-anti-ice-is-already-on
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

(p no-action-recommendation-right-engine-anti-ice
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
(p engine-anti-ice-shortcut-autonomy-performer
   =goal>
    isa             task
    phase           perform-task
    stage           engine-shortcut-decision
    task-object     engine-anti-ice-switches
    autonomy-role   performer
==>
   =goal>
    stage           windshield-left-1
)

(p engine-anti-ice-shortcut-human-performer
   =goal>
    isa             task
    phase           perform-task
    stage           engine-shortcut-decision
    task-object     engine-anti-ice-switches
    human-role      performer
==>
   =goal>
    stage           windshield-left-1
)

(p engine-anti-ice-shortcut-other-allocation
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

(p engine-anti-ice-attend-left-windshield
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

(p engine-anti-ice-read-left-windshield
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

(p engine-anti-ice-form-left-windshield-status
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

(p engine-anti-ice-switch-on-left-windshield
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
    preparation-duration 1.000
    initiation-duration 0.050
    execution-duration 0.0
    finish-duration 0.0
    para-1          l_windshield_anti_ice
    para-2          true
   =goal>
    stage           windshield-right-1
)

(p engine-anti-ice-left-windshield-already-on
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

(p engine-anti-ice-attend-right-windshield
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

(p engine-anti-ice-read-right-windshield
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

(p engine-anti-ice-form-right-windshield-status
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

(p engine-anti-ice-switch-on-right-windshield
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
    preparation-duration 1.000
    initiation-duration 0.050
    execution-duration 0.0
    finish-duration 0.0
    para-1          r_windshield_anti_ice
    para-2          true
   =goal>
    phase           check-task-on-tars
    stage           1
    task-value      as-required
)

(p engine-anti-ice-right-windshield-already-on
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
(spp t-i-windshield-anti-ice-is-already-on-according-to-tars :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
(spp t-i-windshield-anti-ice-is-already-on-according-to-tars :u 1000); higher than default of value-pair not found

(p t-i-windshield-anti-ice-no-tars-recommendation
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
(spp t-i-windshield-anti-ice-no-tars-recommendation :u 1000); higher than default of value-pair not found

(p windshield-anti-ice-n-a-tars-input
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
(spp windshield-anti-ice-n-a-tars-input :u 1000); higher than default of value-pair not found

(p retrieve-engine-anti-ice-risk-for-windshield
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

(p retrieved-engine-anti-ice-freezing-risk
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

(p retrieved-engine-anti-ice-without-freezing-risk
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

(p engine-anti-ice-risk-retrieval-failed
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

(p windshield-anti-ice-could-not-retrieve-atis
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

(p temperature-is-5-degrees-take-action-windshield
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

(p temperature-is-above-5-degrees-no-action-windshield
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
(p tars-recommend-check-visible-moisture-present-condition-windshield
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
(spp tars-recommend-check-visible-moisture-present-condition-windshield :u 1000); higher than default of value-pair not found

(p tars-do-not-recommend-check-visible-moisture-present-condition-windshield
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
(spp tars-do-not-recommend-check-visible-moisture-present-condition-windshield :u 1000); higher than default of value-pair not found

;;;;;;;;;;;;;;;;;;;;;;;; CHECK ENVIRONMENT TO DECIDE ACTION ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p confirm-visible-moisture-present-condition-windshield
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
(p perform-visually-attend-left-windshield-anti-ice-switches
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

(p form-left-windshield-anti-ice-status-representation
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
(p left-windshield-anti-ice-take-action		;WINDSHIELD ANTI-ICE is OFF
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
    execution-duration	0.0
    finish-duration		0.0
    para-1			l_windshield_anti_ice
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage          right-1
)

(p left-windshield-anti-ice-take-action-for-freezing-risk		;WINDSHIELD ANTI-ICE is OFF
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
    execution-duration	0.0
    finish-duration		0.0
    para-1			l_windshield_anti_ice
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage          right-1
)

(p left-windshield-anti-ice-is-already-on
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

(p no-action-recommendation-left-windshield-anti-ice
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
(p perform-visually-attend-right-windshield-anti-ice-switches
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

(p form-right-windshield-anti-ice-status-representation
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
(p right-windshield-anti-ice-take-action		;RIGHT WINDSHIELD ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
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

(p right-windshield-anti-ice-take-action-for-freezing-risk		;RIGHT WINDSHIELD ANTI-ICE is OFF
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
    execution-duration	    0.0
    finish-duration		    0.0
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

(p right-windshield-anti-ice-is-already-on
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

(p no-action-recommendation-right-windshield-anti-ice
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
(spp t-i-pax-safety-tars-input-is-on-and-trusted :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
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

(p no-tars-input-on-pax-safety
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
(spp no-tars-input-on-pax-safety :u 1000); higher than default of value-pair not found

(p n-a-tars-input-on-pax-safety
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
(spp n-a-tars-input-on-pax-safety :u 1000); higher than default of value-pair not found

; A TARS message about another task gives no pax-safety status. Inspect the
; switch directly and use the same no-input action path as a missing message.
(p unrelated-tars-input-on-pax-safety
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
(spp unrelated-tars-input-on-pax-safety :u 1000)


;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE PAX SAFETY SWITCH CURRENT STATUS ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p perform-visually-attend-pax-safety-switch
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

(p form-pax-safety-status-representation-has-tars-input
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

(p form-pax-safety-status-representation-no-tars-input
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
(spp t-i-pax-safety-status-on-correspond-to-tars-input :reward -1) ;it took unnecessary time to check TARS input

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
(spp t-i-pax-safety-status-does-not-correspond-to-tars-input :reward 4) ;it was a good idea to check TARS input will be less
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
(spp t-i-pax-safety-status-correspond-to-tars-input-off-and-crosscheck :reward -1)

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
(spp t-i-pax-safety-status-correspond-to-tars-input-off-and-no-crosscheck :reward 4)

;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NEEDED ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p pax-safety-take-action		;PAX SAFETY is OFF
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
    execution-duration	0.0
    finish-duration		0.0
    para-1			pax_safety
    para-2			2
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    stage       pax-shortcut-decision
)

(p pax-safety-is-already-on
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
(p pax-safety-shortcut-autonomy-performer
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-decision
    task-object     pax-safety-switch
    autonomy-role   performer
==>
   =goal>
    stage           pax-shortcut-landing-attend
)

(p pax-safety-shortcut-human-performer
   =goal>
    isa             task
    phase           perform-task
    stage           pax-shortcut-decision
    task-object     pax-safety-switch
    human-role      performer
==>
   =goal>
    stage           pax-shortcut-landing-attend
)

(p pax-safety-shortcut-other-allocation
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

(p pax-shortcut-attend-landing-lights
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

(p pax-shortcut-encode-landing-lights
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

(p pax-shortcut-form-landing-lights-status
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

(p pax-shortcut-switch-on-landing-lights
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
    finish-duration 1.0
    para-1          landing_lights
    para-2          2
    para-3          nil
    para-4          nil
   =goal>
    stage           pax-shortcut-anti-coll-attend
)

(p pax-shortcut-landing-lights-already-on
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

(p pax-shortcut-attend-anti-coll-light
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

(p pax-shortcut-encode-anti-coll-light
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

(p pax-shortcut-form-anti-coll-light-status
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

(p pax-shortcut-switch-on-anti-coll-light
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
    finish-duration 1.0
    para-1          anti_coll_lights
    para-2          true
    para-3          nil
    para-4          nil
   =goal>
    phase           check-task-on-tars
    stage           1
)

(p pax-shortcut-anti-coll-light-already-on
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
(spp t-i-landing-lights-is-already-on-according-to-tars :reward 4)
(spp t-i-landing-lights-is-already-on-according-to-tars :u 1000); higher than default of value-pair not found

(p landing-lights-no-tars-recommendation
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
(spp landing-lights-no-tars-recommendation :u 1000); higher than default of value-pair not found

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
(p perform-visually-attend-landing-lights-switch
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

(p form-landing-lights-status-representation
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
(p landing-lights-take-action		;LANDING LIGHTS is OFF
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
    execution-duration	0.0
    finish-duration		0.0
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

(p landing-lights-is-already-on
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
(spp t-i-anti-coll-light-is-on-and-trusted :reward 4) ; TARS has been trusted, no crosscheck ==> is reinforced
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

(p anti-coll-light-is-off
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
(spp anti-coll-light-is-off :u 1000); higher than default of value-pair not found

(p no-tars-input-on-anti-coll-light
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
(spp no-tars-input-on-anti-coll-light :u 1000); higher than default of value-pair not found

;;;;;;;;;;;;;;;;;;;;;;;; LOOK AT THE CURRENT STATE OF THE SWITCH;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p perform-visually-attend-anti-coll-light-switch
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

(p form-anti-coll-light-status-representation-has-tars-input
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

(p form-anti-coll-light-status-representation-no-tars-input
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
(spp t-i-anti-coll-light-status-on-correspond-to-tars-input :reward -1) ;it took unnecessary time to check TARS input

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
(spp t-i-anti-coll-light-status-does-not-correspond-to-tars-input :reward 4) ;it was a good idea to check TARS input will be less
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
(spp t-i-anti-coll-light-status-correspond-to-tars-input-off-and-crosscheck :reward -1)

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
(spp t-i-anti-coll-light-status-correspond-to-tars-input-off-and-no-crosscheck :reward 4)
;;;;;;;;;;;;;;;;;;;;;;;; PERFORM ACTION IF NECESSARY ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p anti-coll-light-take-action		;ANTI-COLL LIGHT is OFF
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
    execution-duration	0.0
    finish-duration		0.0
    para-1			anti_coll_lights
    para-2			true
    para-3
    para-4
    ; hard coded way to send the updated aircraft-component-status to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
)

(p anti-coll-light-is-already-on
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
(p perform-visually-attend-eicas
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
(spp perform-visually-attend-eicas :u 1000); higher than default of value-pair not found

(p form-eicas-status-representation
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

(p finish-procedural-eicas-check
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
(p eicas-is-clear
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
(p t-i-winds-check-start-tars-input-trusted
    =goal>
     isa                task
     phase              perform-task
     stage              1
     task-object        winds
     task-value         check
     crosscheck         no
     - tars-input       nil
    ?imaginal>
     state              free
==>
    =goal>
     phase              check-winds-popup
     stage              1
)
(spp t-i-winds-check-start-tars-input-trusted :reward 4) ; TARS has been trusted, no crosscheck ==> is reinforced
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
     tars-input         =value_tars_input
    =retrieval>
     isa                word
     equivalent         =value_tars_input
==>
   =goal>
    phase               check-winds-popup
    stage               1
)
(spp t-i-wind-comparison-match-tars-input :reward -4) ; TARS has been trusted, no crosscheck ==> is reinforced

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
     -equivalent      =value_tars_input
==>
   =goal>
    phase               perform-task
    stage               check-windsock
)
(spp t-i-wind-comparison-does-not-match-tars-input :reward 4) ; it was a good idea to check TARS input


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

(p check-windsock-for-wind-information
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

(p form-windsock-representation
    =goal>
     isa		        task
     phase		        perform-task
     stage              form-representation-aircraft-component
     task-object	    winds
     task-value         check
     - tars-input       nil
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

(p input-wind-dir-on-tars-interface
    =goal>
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
        execution-duration      0.050
        finish-duration         0.050
        para-1                  wind_dir_input
        para-2                  =value_dir
        para-3
        para-4
    =goal>
        stage                   input-wind-speed-on-tars-interface
)

(p input-wind-speed-on-tars-interface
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
        execution-duration      0.050
        finish-duration         0.050
        para-1                  wind_speed_input
        para-2                  =value_speed
        para-3
        para-4
    =goal>
        phase                   check-winds-popup
        stage                   1
)

;;;;;;;;;;;; CHECK WINDS POPUP ;;;;;;;;;;;;;

(p check-1-press-check-winds-popup
    =goal>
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
        execution-duration      0.050
        finish-duration         0.050
        para-1                  task_check
        para-2                  impulsion
        para-3
        para-4
    =goal>
        stage                   2
)
(p check-2-visually-attend-tars-wind-components-input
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
(p check-2-visually-encode-tars-wind-components-input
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
;; form tars-wind-components representation
(p check-3-form-tars-wind-components-representation
   =goal>
	isa		    task
	phase		check-winds-popup
    stage       4
   =visual>					; assume the model has read the checklist item properly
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
(p t-i-selected-altitude-as-cleared-human-performer-tars-input-trusted
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    select-altitude
     task-value         preset-as-cleared
     human-role         performer
     crosscheck         no
     tars-input         cleared-to-altitude-5000-ft-from-atc
    ?imaginal>
    state               free
==>
    =goal>
    stage               5
    +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      5000 ; assuming cleared altitude is 5000 feet
)
(spp t-i-selected-altitude-as-cleared-human-performer-tars-input-trusted :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
(spp t-i-selected-altitude-as-cleared-human-performer-tars-input-trusted :u 1000); higher than default of value-pair not found

(p t-i-selected-altitude-as-cleared-autonomy-performer-no-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    select-altitude
     task-value         preset-as-cleared
     autonomy-role      performer
     crosscheck         no
    ?imaginal>
    state               free
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
(spp t-i-selected-altitude-as-cleared-autonomy-performer-no-crosscheck :reward 4); TARS has been trusted, no crosscheck ==> is reinforced
(spp t-i-selected-altitude-as-cleared-autonomy-performer-no-crosscheck :u 1000); higher than default of value-pair not found

(p t-i-selected-altitude-as-cleared-autonomy-performer-crosscheck
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    select-altitude
     task-value         preset-as-cleared
     autonomy-role      performer
     crosscheck         yes
    ?imaginal>
    state               free
==>
    =goal>
    stage               2
)
(spp t-i-selected-altitude-as-cleared-autonomy-performer-crosscheck :u 1000); higher than default of value-pair not found


(p t-i-selected-altitude-as-cleared-tars-input-distrust
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    select-altitude
     task-value         preset-as-cleared
     crosscheck         yes
     tars-input         cleared-to-altitude-5000-ft-from-atc
    ?imaginal>
    state               free
==>
    =goal>
    stage              2
)
(spp t-i-selected-altitude-as-cleared-tars-input-distrust :u 1000); higher than default of value-pair not found

(p selected-altitude-as-cleared-no-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              1
     task-object	    select-altitude
     task-value         preset-as-cleared
     tars-input         nil
==>
    =goal>
    stage              2
)
(spp selected-altitude-as-cleared-no-tars-input :u 1000); higher than default of value-pair not found

(p retrieve-takeof-clearance
    =goal>
     isa		        task
     phase		        perform-task
     stage              2
     task-object	    select-altitude
     task-value         preset-as-cleared
==>
    +retrieval>
    isa                clearance
    -altitude           nil
    =goal>
    stage              3
)

(p t-i-takeoff-clearance-not-retrieved-but-tars-input-available
    =goal>
     isa		        task
     phase		        perform-task
     stage              3
     task-object	    select-altitude
     task-value         preset-as-cleared
    -tars-input        nil
    ?retrieval>
     state             error
==>
    =goal>
    stage               5
    +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      5000 ; assuming cleared altitude is 5000 feet
)

(p takeoff-clearance-not-retrieved-no-tars-input
    =goal>
     isa                task
     phase              perform-task
     stage              3
     task-object        select-altitude
     task-value         preset-as-cleared
     tars-input         nil
    ?retrieval>
     state              error
==>
    =goal>
     stage              5
    +imaginal>
     isa                aircraft-component
     component-name     selected-altitude
     desired-status     5000 ; scenario assumes cleared altitude is 5000 feet
)


(p takeoff-clearance-retrieved-no-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              3
     task-object	    select-altitude
     task-value         preset-as-cleared
     tars-input         nil
    =retrieval>
     isa                clearance
     altitude           =cleared-altitude
==>
   +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      5000 ; assuming cleared altitude is 5000 feet
   =goal>
    stage              5
)

(p t-i-takeoff-clearance-retrieved-successfully-and-tars-input-available
    =goal>
     isa		        task
     phase		        perform-task
     stage              3
     task-object	    select-altitude
     task-value         preset-as-cleared
    - tars-input        nil
    =retrieval>
     isa                clearance
     altitude           =cleared-altitude
    ?retrieval>
     state           free
==>
    =imaginal>
    +retrieval>
    =cleared-altitude
   =goal>
    stage              4
)

(p t-i-cleared-altitude-match-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              4
     task-object	    select-altitude
     task-value         preset-as-cleared
     crosscheck         yes
     tars-input         =value
    =retrieval>
     isa                word
     equivalent         =value
==>
   =goal>
    stage               5
   +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      5000 ; assuming cleared altitude is 5000 feet
)
(spp t-i-cleared-altitude-match-tars-input :reward -1) ; it took unnecessary time to check TARS input

(p t-i-cleared-altitude-retrieved-and-do-not-match-tars-input
    =goal>
     isa		        task
     phase		        perform-task
     stage              4
     task-object	    select-altitude
     task-value         preset-as-cleared
     crosscheck         yes
     tars-input         =value
    =retrieval>
     isa                word
    - equivalent        =value
==>
    =goal>
    stage               5
   +imaginal>
    isa                 aircraft-component
    component-name      selected-altitude
    desired-status      5000 ; assuming cleared altitude is 5000 feet
)
(spp t-i-cleared-altitude-retrieved-and-do-not-match-tars-input :reward 4) ; it was a good idea to check TARS input will be less

(p look-at-selected-altitude-on-pfd
    =goal>
     isa		        task
     phase		        perform-task
     stage              5
     task-object	    select-altitude
     task-value         preset-as-cleared
    =imaginal>
     isa                aircraft-component
     component-name     selected-altitude
     desired-status     =value
   ?imaginal>
    state               free
==>
    =imaginal>
    +visual-location>
    isa		        visual-location
    screen-x	    1350			; representing selected altitude on PFD
    screen-y	    680
    =goal>
    stage		    visual-encode-aircraft-component
)

(p form-select-altitude-preset-as-cleared-representation
   =goal>
    isa		        task
    phase           perform-task
    stage		    form-representation-aircraft-component
    task-object	    select-altitude
    task-value      preset-as-cleared
   =imaginal>
    isa                aircraft-component
    component-name     selected-altitude
    desired-status     =value-goal
    ?imaginal>
    state        free
!bind! =value (read_input alt_sel)		; hard coded way to get the selected-altitude from X-Plane
==>
   +imaginal>
    isa                   aircraft-component
    component-name        selected-altitude
    component-status      =value
    desired-status        =value-goal
   =goal>
    stage		          action
)

(p select-altitude-preset-as-cleared-take-action
   =goal>
    isa		            task
    phase		        perform-task
    stage		        action
    task-object	        select-altitude
    task-value          preset-as-cleared
   =imaginal>
    isa		            aircraft-component
    component-name      selected-altitude
    component-status    =value
    - desired-status       =value
   ?manual>
    state		free
==>
    +manual>
    isa 			        customized-manual-action		; representing hand reach to altitude selector (time duration should be estimated based on human pilot video recordings)
    name			        agent-set-int
    preparation-duration	0.050
    initiation-duration	    0.050
    execution-duration	    5.0
    finish-duration		    1.0
    para-1			        alt_sel
    para-2			        5000 ; assuming cleared altitude is 5000 feet
    para-3
    para-4
    ; hard coded way to send the updated selected-altitude to X-Plane using agent-set-output action
    =goal>
    phase		check-task-on-tars
    stage       1
)

(p select-altitude-preset-as-cleared-is-already-set
    =goal>
     isa		        task
     phase		        perform-task
     stage              action
     task-object	    select-altitude
     task-value         preset-as-cleared
    =imaginal>
     isa		        aircraft-component
     component-name        selected-altitude
     component-status      =value
     desired-status        =value
==>
    =goal>
     phase		check-task-on-tars
    stage       1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; CHECK CAS TAKEOFF TASK ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;starting point
(p start-cas-check-clear-takeoff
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
(spp start-cas-check-clear-takeoff :u 1000); higher than default of value-pair not found

(p finish-cas-eicas-check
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
;starting point
;Look at the throttle position

(p start-throttles-to-detent-task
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
(spp start-throttles-to-detent-task :u 1000); higher than default of value-pair not found

(p throttles-to-subvocalize-takeoff-speeds-has-tars-input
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

(p throttles-to-retrieve-clearance
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       3
==>
    +retrieval>
    isa         clearance
    =goal>
    stage       4
)

(p throttles-to-retrieval-succeed-form-takeoff-runway-representation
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

(p throttles-to-retrieval-failure-look-at-runway-sign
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

(p form-runway-sign-representation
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

(p form-runway-sign-not-yet-initialized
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

(p form-runway-sign-initialized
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


(p set-current-runway-and-heading-in-representation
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
    =goal>
    stage       6
)

(p runway-info-retrieval-success
    =goal>
    isa         task
    phase       perform-task
    task-object throttles
    task-value  to-detent
    stage       6
    =retrieval>
    isa         runway
    -runway-hdg nil
    runway-hdg  =value_rw_hdg
    runway      =value_rw
    current     nil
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

(p runway-info-retrieval-failure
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

(p subvocalize-current-runway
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

(p throttles-to-look-at-ap-altitude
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

(p form-ap-altitude-representation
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

(p subvocalize-cleared-altitude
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

(p throttles-detent-task-check-console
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
(p throttles-to-detent-start-look-otw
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

(p throttles-to-detent-start-adding-thrust-10-percent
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
        execution-duration   0.050
        finish-duration      0.050
        para-1               throttle
        para-2               0.1
        para-3
        para-4
   =goal>
   stage                13
)

(p throttles-to-detent-start-adding-thrust-20-percent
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.010
        finish-duration      0.000
        para-1               throttle
        para-2               0.2
        para-3
        para-4
   =goal>
   stage                14
)

(p throttles-to-detent-start-adding-thrust-50-percent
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               throttle
        para-2               0.5
        para-3
        para-4
   =goal>
   stage                15
)

(p throttles-to-detent-start-adding-thrust-100-percent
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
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

; Scan the runway before each FADEC pass, including retries.
(p fadec-bug-attend-runway-before-check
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
(spp fadec-bug-attend-runway-before-check :u 1000)

(p start-fadec-bug-check-to-task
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
(spp start-fadec-bug-check-to-task :u 1000)

(p form-fadec-bug-representation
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

(p fadec-bug-is-to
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

(p fadec-bug-is-not-to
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

; Revisit the runway before each engine-spool pass, including retries.
(p engine-spool-attend-runway-before-check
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
(spp engine-spool-attend-runway-before-check :u 1000)

(p start-engine-spool-check-even-task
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
(spp start-engine-spool-check-even-task :u 1000)

(p form-e1-n1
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

(p visually-attend-e2-n1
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

(p form-e2-n1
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

(p e1-higher-than-70-%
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

(p e1-not-higher-than-70-%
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

(p e2-higher-than-70-%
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

(p e2-not-higher-than-70-%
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
(p start-brake-release-task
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  park_brake
        para-2                  impulsion
        para-3
        para-4
   =goal>
   stage                    attend-otw-after-brake-release
)
(spp start-brake-release-task :u 1000)

(p brake-release-attend-outside-window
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

(p finish-brake-release-after-outside-window-scan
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
(p takeoff-retrieve-callout-allocation
    =goal>
    isa                 task
    phase               perform-task
    task-object         takeoff
    task-value          acceleration
    stage               1
    ?retrieval>
    state               free
==>
    +retrieval>
    isa                 tars-status
    tars-component-name takeoff-callouts
    =goal>
    stage               2
)
(spp takeoff-retrieve-callout-allocation :u 1000)

(p takeoff-retrieval-succeed-callout-allocation-tars
    =goal>
    isa                 task
    task-object         takeoff
    task-value          acceleration
    stage               2
    =retrieval>
    isa                 tars-status
    tars-component-name takeoff-callouts
    -status             will-not-announce-airspeeds-during-takeoff
==>
    =goal>
    autonomy-role       callout
    stage               3
)

(p takeoff-retrieval-succeed-callout-allocation-human
    =goal>
    isa                 task
    task-object         takeoff
    task-value          acceleration
    stage               2
    =retrieval>
    isa                 tars-status
    tars-component-name takeoff-callouts
    status              will-not-announce-airspeeds-during-takeoff
==>
    =goal>
    human-role       callout
    stage               3
)

(p takeoff-retrieval-failure-callout-allocation
    =goal>
    isa                 task
    task-object         takeoff
    task-value          acceleration
    stage               2
    ?retrieval>
    state               error
==>
    =goal>
    human-role              callout
    stage               3
)

(p takeoff-engage-human-autopilot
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  autopilot_on_off
        para-2                  true
        para-3
        para-4
   =goal>
   stage                        attend-otw
)
(spp takeoff-engage-human-autopilot :u 1000)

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
        finish-duration         0.050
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
        finish-duration         0.050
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
        finish-duration         0.050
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

(p takeoff-airspeed-is-not-yet-alive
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

(p takeoff-airspeed-is-alive-human-callout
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

(p takeoff-airspeed-is-alive-tars-callout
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

(p takeoff-vocalize-airspeed-is-alive-human-is-performer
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
(p takeoff-airspeed-is-not-yet-seventy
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

(p takeoff-airspeed-is-seventy-human-callout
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

(p takeoff-airspeed-is-seventy-tars-callout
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

(p takeoff-vocalize-seventy-knots-human-is-performer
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

(p takeoff-airspeed-is-not-yet-v1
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

(p takeoff-airspeed-is-v1-human-callout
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

(p takeoff-airspeed-is-v1-tars-callout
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

(p takeoff-vocalize-v1-human-is-performer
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
(p takeoff-rotate-action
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  pitch_target
        para-2                  10
        para-3
        para-4
    =goal>
    stage                       attend-pfd
)
(spp takeoff-rotate-action :u 1000)

(p takeoff-pitch-is-around-10-deg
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

(p takeoff-pitch-is-not-around-10-deg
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

(p takeoff-rate-of-climb-is-positive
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

(p takeoff-rate-of-climb-is-not-positive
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

(p takeoff-attend-gear-handle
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

(p takeoff-form-gear-handle-representation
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

(p takeoff-landing-gear-up-action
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
        execution-duration      0.050
        finish-duration         0.050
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
(p climb-to-a-safe-altitude-attend-pfd-airspeed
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
(spp climb-to-a-safe-altitude-attend-pfd-airspeed :u 1000)

(p climb-to-a-safe-altitude-retrieve-value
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
(spp climb-to-a-safe-altitude-retrieve-value :u 1000)

(p safe-altitude-retrieved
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
(p start-flight-director-set-to-mode-visually-attend-fd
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

(p form-flight-director-mode-representation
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

(p flight-director-mode-off-take-action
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
    finish-duration		    1.0
    para-1			        flight_director
    para-2			        1
    para-3
    para-4
    =goal>
    stage                   3
)

(p flight-director-mode-on-continue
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

(p verify-flight-director-on-form-pfd-situation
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

(p verify-flight-director-on-has-pfd-situation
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

(p flight-director-is-correctly-set-to-on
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

(p flight-director-is-not-set-to-on-after-trial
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
(p start-pitch-maintain-10-visually-attend-fd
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
(spp start-pitch-maintain-10-visually-attend-fd :u 1000)

(p eng-failure-during-takeoff-pitch-is-around-10-deg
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

(p eng-failure-during-takeoff-pitch-is-not-around-10-deg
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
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
(p start-landing-gear-up-visually-attend-landing-gear-handle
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
(spp start-landing-gear-up-visually-attend-landing-gear-handle :u 1000)

(p form-landing-gear-handle-representation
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

(p eng-failure-during-takeoff-landing-gear-is-up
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
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;; END OF LANDING-GEAR  UP ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;; AIRSPEED - CHECK V2 ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p start-airspeed-check-v2-visually-attend-pfd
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
(spp start-airspeed-check-v2-visually-attend-pfd :u 1000)

(p start-airspeed-check-v2-tars-input-trim-rudder-left
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
    tars-input  ready-to-trim-rudder-for-left-engine-failure-please-approve-or-deny
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  task_approve
        para-2                  true
        para-3
        para-4
    =goal>
        phase                   check-task-on-tars
        stage                   1
        trim-attempts           tars
)
(spp start-airspeed-check-v2-tars-input-trim-rudder-left :u 2000)

(p start-airspeed-check-v2-tars-input-trim-rudder-right
    =goal>
    isa         task
    task-object airspeed
    task-value  check-v2
    phase       perform-task
    stage       1
    tars-input  ready-to-trim-rudder-for-right-engine-failure-please-approve-or-deny
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  task_approve
        para-2                  true
        para-3
        para-4
    =goal>
    phase                       check-task-on-tars
    stage                       1
    trim-attempts               tars
)
(spp start-airspeed-check-v2-tars-input-trim-rudder-right :u 2000)

(p has-airspeed-value-attempt-retrieval-v2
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

(p v2-retrieval-success-and-airspeed-close-to-v2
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

(p v2-retrieval-success-and-airspeed-too-low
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
        para-1                  dummy_manual_action
        para-2                  adjust-pitch
        para-3
        para-4
    =goal>
    stage   1
)

; Continue from perform-task/after-v2-tars-input after reading TARS input.
(p v2-retrieval-failure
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

(p verify-tars-input-does-not-display-airspeed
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

(p verify-tars-input-displays-airspeed-v2-airspeed-too-low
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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.000
        finish-duration         0.000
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
(p start-rudder-trim-human-is-not-performer
    =goal>
    isa         task
    task-object rudder
    task-value  trim
    phase       perform-task
    stage       1
    -human-role performer
    autonomy-role performer
    ?manual>
    state       free
==>
    +manual>
        isa                     customized-manual-action
        name                    agent-set-bool
        preparation-duration    1.000
        initiation-duration     0.500
        execution-duration      0.500
        finish-duration         1.000
        para-1                  task_approve
        para-2                  true
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       3
    trim-attempts               tars
)
(spp start-rudder-trim-human-is-not-performer :u 2000)

; The airspeed check can lead directly to rudder trim without a new task
; allocation. If TARS is not the performer, the pilot must perform the trim.
(p start-rudder-trim-not-assigned-to-tars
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
(spp start-rudder-trim-not-assigned-to-tars :u 2000)

(p start-rudder-trim-read-pfd-slip
    =goal>
    isa             task
    task-object     rudder
    task-value      trim
    phase           perform-task
    human-role      performer
    -status         checked
    -trim-attempts  tars
    stage           1
==>
    =goal>
    stage                   2
)
(spp start-rudder-trim-read-pfd-slip :u 1000)

(p finish-rudder-trim-eicas-check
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

(p has-eicas-situation-left-engine-is-failed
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
    stage       2
)

(p has-eicas-situation-right-engine-is-failed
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
    stage       2
)

(p has-eicas-situation-no-engine-is-failed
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

(p engine-failed-visually-attend-slip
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

(p engine-failed-form-slip-representation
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


(p engine-failed-slip-negative-actuate-trim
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
        preparation-duration    0.500
        initiation-duration     0.100
        execution-duration      0.100
        finish-duration         0.100
        para-1                  right
        para-2                  nil
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       2
)

(p engine-failed-slip-positive-actuate-trim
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
        preparation-duration    0.500
        initiation-duration     0.100
        execution-duration      0.100
        finish-duration         0.100
        para-1                  left
        para-2                  nil
        para-3                  nil
        para-4                  nil
    =goal>
    stage                       2
)

(p engine-failed-slip-null-continue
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

(p engine-failed-tars-manages-trim
    =goal>
    isa                 task
    task-object         rudder
    task-value          trim
    phase               perform-task
    autonomy-role       performer
    trim-attempts       tars
    -status             checked
    stage               3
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

(p start-autopilot-set-spd-mode-attend-pfd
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
(spp start-autopilot-set-spd-mode-attend-pfd :u 1000)

(p autopilot-set-spd-human-not-performer-no-crosscheck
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

(p autopilot-set-spd-human-not-performer-crosscheck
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

(p visually-attend-autopilot-spd-mode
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

(p form-autopilot-spd-mode-representation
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

(p autopilot-is-spd-mode-tars-performer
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
(spp autopilot-is-spd-mode-tars-performer :reward -4);it was useless to check tars

(p autopilot-is-spd-mode-human-performer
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

(p autopilot-is-not-spd-mode-tars-performer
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
(spp autopilot-is-not-spd-mode-tars-performer :reward 1);it was useful to check tars

(p autopilot-is-not-spd-mode-human-performer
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
        preparation-duration 1.000
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.050
        para-1               speed_mode_toggle
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   1
)


(p visually-attend-autopilot-selected-airspeed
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

(p form-autopilot-selected-airspeed-representation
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

(p autopilot-spd-mode-retrieve-airspeed-v2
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

(p autopilot-spd-mode-too-low-actuate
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
        preparation-duration 1.000
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.050
        para-1               nose_up
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
)

(p autopilot-spd-mode-too-high-actuate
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
        preparation-duration 1.000
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.050
        para-1               nose_down
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
)

(p autopilot-spd-mode-around-v2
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
(p autopilot-spd-mode-outside-v2-tars-performer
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

(p autopilot-spd-mode-above-v2-tars-performer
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

(p start-autopilot-set-hdg-mode-attend-pfd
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
    situation-return-stage  2
)
(spp start-autopilot-set-hdg-mode-attend-pfd :u 1000)

(p autopilot-set-hdg-human-not-performer-no-crosscheck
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

(p autopilot-set-hdg-human-not-performer-crosscheck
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
    phase                   request-pfd-situation
    situation-return-phase  perform-task
    situation-return-stage  2
)

(p visually-attend-autopilot-hdg-mode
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

(p form-autopilot-hdg-mode-representation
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

(p autopilot-is-hdg-mode-tars-performer
    =goal>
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
    stage               4
)

(p autopilot-is-not-hdg-mode-tars-performer
    =goal>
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

(p autopilot-is-hdg-mode-human-performer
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
    stage               4
)

(p autopilot-is-not-hdg-mode-human-performer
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               heading_mode_toggle
        para-2               nil
        para-3               nil
        para-4               nil
    =goal>
    stage                    1
)

(p visually-attend-autopilot-selected-heading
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

(p form-autopilot-selected-heading-representation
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

(p autopilot-hdg-mode-retrieve-current-runway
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

(p autopilot-hdg-mode-off-course-of-current-runway-retrieved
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               heading_sel
        para-2               =value
        para-3               nil
        para-4               nil
    =goal>
    stage                    form-representation-aircraft-component
)

(p autopilot-hdg-mode-on-course-of-current-runway-retrieved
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
    finish-duration		    1.0
    para-1			        alt_sel
    para-2			        5000 ; assuming cleared altitude is 5000 feet
    para-3                  nil
    para-4                  nil
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p autopilot-hdg-mode-off-course-tars-performer
    =goal>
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
       preparation-duration 0.000
       initiation-duration  0.000
       execution-duration   0.020
       finish-duration      0.000
       para-1               heading_sel
       para-2               =value
       para-3               nil
       para-4               nil
    =goal>
   stage                form-representation-aircraft-component
)

(p autopilot-hdg-mode-on-course-tars-performer
    =goal>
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
    phase               check-task-on-tars
    stage               1
)

(p autopilot-set-hdg-human-not-performer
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

(p start-autopilot-engage-attend-pfd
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
(spp start-autopilot-engage-attend-pfd :u 1000)

(p visually-attend-autopilot-engage-mode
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

(p form-autopilot-engage-mode-representation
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

(p autopilot-is-not-engaged-human-performer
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               autopilot
        para-2               impulsion
        para-3               nil
        para-4               nil
    =goal>
    flying                  nil
    stage                   4
)

(p autopilot-engaged-disconnect-human-autopilot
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               autopilot_on_off
        para-2               false
        para-3               nil
        para-4               nil
    =goal>
    phase                   check-task-on-tars
    flying                  nil
    stage                   1
)

(p autopilot-is-engaged-human-performer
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

(p autopilot-engage-human-not-performer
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               task_approve
        para-2               true
        para-3               nil
        para-4               nil
    =goal>
    stage                   4
    flying                  nil
)

(p autopilot-engaged-disconnect-human-autopilot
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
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
(p start-alarm-announce-visually-attend-eicas
    =goal>
    isa         task
    task-object alarm
    task-value  announce
    phase       perform-task
    stage       1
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
(spp start-alarm-announce-visually-attend-eicas :u 1000)


(p form-left-engine-alarm-representation-from-cas
    =goal>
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

(p form-right-engine-alarm-representation-from-cas
    =goal>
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

(p vocalize-alarm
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
(p start-check-safe-altitude-reached-visually-attend-pfd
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
(spp start-check-safe-altitude-reached-visually-attend-pfd :u 1000)

(p safe-altitude-reached-go-to-check-task-on-tars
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

(p safe-altitude-not-reached-set-altitude-target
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1               altitude_target
        para-2               5000
        para-3               nil
        para-4               nil
    =goal>
        stage                1
)

(p safe-altitude-not-reached-wait-for-autonomy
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
(p start-altitude-check-1500-ft-agl-attend-pfd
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
(spp start-altitude-check-1500-ft-agl-attend-pfd :u 1000)

(p altitude-at-1500-ft-agl-check-task-on-tars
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

(p altitude-below-1500-ft-agl-set-target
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.020
        finish-duration      0.000
        para-1              altitude_target
        para-2              5000
        para-3              nil
        para-4              nil
    =goal>
    stage               1
)

(p altitude-below-1500-ft-agl-wait-for-autonomy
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
(p start-airspeed-check-v2-plus-10-attend-pfd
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
(spp start-airspeed-check-v2-plus-10-attend-pfd :u 1000)

; The checklist V2 chunk is 120 knots, so V2 + 10 is 130 knots.
(p airspeed-at-v2-plus-10-check-task-on-tars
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

(p airspeed-below-v2-plus-10-adjust-pitch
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.000
        finish-duration      0.000
        para-1               nose_up
        para-2               impulsion
        para-3               nil
        para-4               nil
    =goal>
    stage               1
)

(p airspeed-below-v2-plus-10-wait-for-autonomy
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
(p start-obstacles-check-clear-attend-outside-window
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
(spp start-obstacles-check-clear-attend-outside-window :u 1000)

(p obstacles-check-clear-attend-navigation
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

(p obstacles-check-clear-check-task-on-tars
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
(p start-flaps-handle-up-visually-attend-flaps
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
    stage               visual-encode-aircraft-component
)
(spp start-flaps-handle-up-visually-attend-flaps :u 1000)

(p form-flaps-handle-up-status-representation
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

(p flaps-handle-up-retract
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
        execution-duration   0.0
        finish-duration      0.0
        para-1              flaps
        para-2              0
        para-3              nil
        para-4              nil
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p flaps-handle-up-no-crosscheck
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

(p flaps-handle-up-wait-for-autonomy
    =goal>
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

(p flaps-handle-up-poll-after-50-ticks
    =goal>
    isa                 task
    task-object         flap-handle
    task-value          up
    crosscheck          yes
    phase               perform-task
    stage               waiting-for-flaps-retraction
    =temporal>
    isa                 time
    ticks               50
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

(p flaps-handle-up-already-retracted
    =goal>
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
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of FLAPS - HANDLE UP ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; ATC - CONTACT MAYDAY ;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p start-atc-contact-mayday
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
(spp start-atc-contact-mayday :u 1000)

; After approving TARS's Mayday call, either monitor ATC or leave it to TARS.
(p atc-contact-mayday-autonomy-performer-approve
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
        execution-duration   0.050
        finish-duration      0.050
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
(spp atc-contact-mayday-autonomy-performer-approve :u 1000)

(p atc-contact-mayday-autonomy-performer-approve-defer-atc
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
        execution-duration   0.050
        finish-duration      0.050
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
(spp atc-contact-mayday-autonomy-performer-approve-defer-atc :u 1000)

; Shared Mayday/PanPan contact path. The starter selects the communication
; type; these stages retain it while constructing the call. Speech and
; Ingescape requests branch by task-value after the shared stages.
(p atc-emergency-without-tars-retrieve-callsign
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

(p atc-emergency-callsign-retrieved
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

(p atc-emergency-retrieve-failure-situation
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

(p atc-emergency-failure-situation-retrieved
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

(p atc-emergency-failure-situation-not-retrieved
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


(p atc-emergency-attend-heading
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

(p atc-emergency-form-heading-representation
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

(p atc-emergency-attend-altitude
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

(p atc-emergency-form-altitude-representation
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

(p atc-emergency-without-tars-push-ptt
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
        finish-duration      0.050
        para-1              push_to_talk
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    stage               4
)

(p atc-emergency-with-tars-push-ptt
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
        finish-duration      0.050
        para-1              push_to_talk
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    stage               3
)

(p atc-emergency-with-tars-attend-input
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

(p atc-contact-mayday-speak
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

(p atc-emergency-release-ptt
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
        finish-duration      0.050
        para-1              push_to_talk
        para-2              false
        para-3              nil
        para-4              nil
    =goal>
    stage                   6
)

; Complete the Mayday contact's TARS check before requesting an ATC reply.
; The request is what starts the reply, so the readback remains downstream.
(p check-mayday-contact-after-ptt-off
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
(spp check-mayday-contact-after-ptt-off :u 2000)

(p atc-contact-send-request-declare-mayday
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
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.000
        finish-duration      0.000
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

(p atc-emergency-wait-for-autonomy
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
(p atc-readback-detect-callsign-audio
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
==>
    +aural>
    event               =event
    =goal>
    stage               encode-sound
)
(spp atc-readback-detect-callsign-audio :u 2000)

(p atc-readback-human-is-not-performer
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    -status             tars-input-vectors
    -human-role         performer
==>
    =goal>
    phase               attend-aoi
    status              wait-teammate
    stage               1
)
(spp atc-readback-human-is-not-performer :u 1000)

(p atc-readback-tars-proposes-input-vectors-will-crosscheck
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    status              tars-input-vectors
    -human-role         performer
    crosscheck          yes
==>
    =goal>
    stage               2
)

(p atc-readback-tars-proposes-input-vectors-will-not-crosscheck
    =goal>
    isa                 task
    task-object         atc
    task-value          readback
    phase               perform-task
    stage               1
    status              tars-input-vectors
    -human-role         performer
    crosscheck          no
    ?manual>
    state               free
==>
    +manual>
        isa                 customized-manual-action
        name                agent-set-bool
        preparation-duration 0.050
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.050
        para-1              task_approve
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    phase               attend-aoi
    stage               1
)



; Stop the temporal timer at 65 accumulated ticks, but keep listening for
; delayed ATC audio. The timer measures a listening interval, not the ATC
; reply deadline; abandoning this state discards the scripted ATC clearance.
(p atc-callsign-wait-timeout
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
(spp atc-callsign-wait-timeout :u 1000)

; An audicon can decay between selection and encoding. Keep the bounded
; callsign wait active instead of leaving the goal at encode-sound.
(p atc-callsign-audio-encoding-failed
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

(p atc-readback-heard-own-callsign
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
(spp atc-readback-heard-own-callsign :u 2000)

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

(p atc-readback-ignore-word-before-callsign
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
(spp atc-readback-ignore-word-before-callsign :u 1000)

; After the callsign, each word restarts the existing silence timer. Mayday
; uses heading and runway; PanPan uses heading, altitude, and navigation.
; Tower identification and acknowledgements do not change the clearance.
(p atc-readback-heard-runway-heading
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
(spp atc-readback-heard-runway-heading :u 1000)

(p atc-readback-heard-landing-runway-24r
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
(spp atc-readback-heard-landing-runway-24r :u 1000)

(p atc-readback-heard-landing-runway-24l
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
(spp atc-readback-heard-landing-runway-24l :u 1000)

(p atc-readback-heard-landing-runway-06l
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
(spp atc-readback-heard-landing-runway-06l :u 1000)

; PanPan vectors use one of three runway-specific heading/ILS pairs.
; The altitude instruction is the same in all three replies.
(p atc-readback-panpan-heard-heading-330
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
(spp atc-readback-panpan-heard-heading-330 :u 1000)

(p atc-readback-panpan-heard-left-heading-150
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
(spp atc-readback-panpan-heard-left-heading-150 :u 1000)

(p atc-readback-panpan-heard-right-heading-150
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
(spp atc-readback-panpan-heard-right-heading-150 :u 1000)

(p atc-readback-panpan-heard-altitude-3000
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
(spp atc-readback-panpan-heard-altitude-3000 :u 1000)

(p atc-readback-panpan-heard-ils-runway-24r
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
(spp atc-readback-panpan-heard-ils-runway-24r :u 1000)

(p atc-readback-panpan-heard-ils-runway-24l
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
(spp atc-readback-panpan-heard-ils-runway-24l :u 1000)

(p atc-readback-panpan-heard-ils-runway-06r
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
(spp atc-readback-panpan-heard-ils-runway-06r :u 1000)

; The tower may deliver its clearance as one answer after a separate callsign.
; Capture both required fields before the existing silence/readback path.
(p atc-readback-heard-complete-mayday-answer-24r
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
(spp atc-readback-heard-complete-mayday-answer-24r :u 2000)

(p atc-readback-heard-complete-mayday-answer-24l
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
(spp atc-readback-heard-complete-mayday-answer-24l :u 2000)

(p atc-readback-heard-complete-mayday-answer-06l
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
(spp atc-readback-heard-complete-mayday-answer-06l :u 2000)

(p atc-readback-heard-other-word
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
(spp atc-readback-heard-other-word :u 100)

(p atc-readback-start-after-silence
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
    finish-duration      0.050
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
(p panpan-answer-check-for-after-takeoff-checklist
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               end-detected
    status              atc-listening-clearance
    human-role          performer
    panpan-answer-checklist-attempted nil
    =imaginal>
    isa                 clearance
    procedure           panpan-vectors
    callsign            =callsign
    heading             =heading
    altitude            =altitude
    navigation          =navigation
    -callsign           nil
    -heading            nil
    -altitude           nil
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
(spp panpan-answer-check-for-after-takeoff-checklist :u 3000)

(p atc-readback-panpan-start-after-silence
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
    -altitude           nil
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
    finish-duration      0.050
    para-1              push_to_talk
    para-2              true
    para-3              nil
    para-4              nil
    =goal>
    stage               atc-readback-callsign
)

; The pilot still encodes the ATC clearance when TARS performs the readback.
; Skip only the pilot's PTT and vocal stages once the clearance is complete.
(p atc-readback-mayday-tars-performer-after-silence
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

(p atc-readback-panpan-tars-performer-after-silence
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
    -altitude           nil
    -navigation         nil
==>
    =imaginal>
    =goal>
    stage               follow-vectors
    status              nil
)

(p atc-readback-say-callsign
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

(p atc-readback-say-heading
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

(p atc-readback-say-cleared-to-land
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

(p atc-readback-say-runway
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

(p atc-readback-panpan-say-heading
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

(p atc-readback-panpan-say-altitude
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

(p atc-readback-panpan-say-navigation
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
(p throttle-affected-engine-idle-trust-tars-left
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
    preparation-duration 0.000
    initiation-duration  0.000
    execution-duration   0.500
    finish-duration      0.500
    para-1          l_throttle
    para-2          0
    para-3
    para-4
    =goal>
    status          l_throttle
    phase           check-task-on-tars
    stage           1
)
(spp throttle-affected-engine-idle-trust-tars-left :reward 4)
(spp throttle-affected-engine-idle-trust-tars-left :u 1000)

(p throttle-affected-engine-idle-trust-tars-right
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
    preparation-duration 0.000
    initiation-duration  0.000
    execution-duration   0.500
    finish-duration      0.500
    para-1          r_throttle
    para-2          0
    para-3
    para-4
    =goal>
    status          r_throttle
    phase           check-task-on-tars
    stage           1
)
(spp throttle-affected-engine-idle-trust-tars-right :reward 4)
(spp throttle-affected-engine-idle-trust-tars-right :u 1000)

(p start-throttle-affected-engine-idle-retrieve-engine-failure-situation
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
(spp start-throttle-affected-engine-idle-retrieve-engine-failure-situation :u 1000)

; Fall back to verification for missing or unrecognized TARS input. This rule
; also matches a valid input, but its lower utility lets the direct path win.
(p throttle-affected-engine-idle-no-crosscheck-fallback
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
(spp throttle-affected-engine-idle-no-crosscheck-fallback :u 10)

(p engine-fire-failure-situation-retrieved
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

(p engine-fire-failure-situation-not-retrieved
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

(p engine-fire-visually-attend-l-eng-fire-button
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

(p engine-fire-form-l-eng-fire-button-representation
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

(p engine-fire-visually-attend-r-eng-fire-button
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

(p engine-fire-form-r-eng-fire-button-representation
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

(p engine-fire-visually-attend-eicas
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

(p engine-fire-point-to-engine-gauges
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
     preparation-duration   0.000
     initiation-duration    0.000
     execution-duration     0.500
     finish-duration        0.500
     para-1                 dummy_manual_action
     para-2                 point-to-engine-gauges
     para-3
     para-4
     =goal>
     phase                  perform-task
     stage                  6
    -goal-2>
)

(p engine-fire-vocalize-left-engine-failure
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

(p engine-fire-vocalize-right-engine-failure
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

(p engine-fire-take-action-throttle-mid-thrust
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
     preparation-duration   0.000
     initiation-duration    0.000
     execution-duration     0.500
     finish-duration        0.500
     para-1                 =value
     para-2                 0.5
     para-3
     para-4
    =goal>
    phase                  mid-thrust
    stage                   8
)

(p engine-fire-verify-good-throttle-adjusted-attend-e1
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

(p engine-fire-form-e1-representation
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

(p engine-fire-verify-good-throttle-adjusted-attend-e2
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

(p engine-fire-form-e2-representation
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

(p l-engine-fire-good-throttle-was-adjusted-continue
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
     preparation-duration   0.000
     initiation-duration    0.000
     execution-duration     0.050
     finish-duration        0.000
     para-1                 l_throttle
     para-2                 0
     para-3
     para-4
     =goal>
     phase                  check-task-on-tars
     stage                  1
)

(p r-engine-fire-good-throttle-was-adjusted-continue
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
     preparation-duration   0.000
     initiation-duration    0.000
     execution-duration     0.050
     finish-duration        0.000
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
(p start-chrono-attend-chrono-human-performer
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
(spp start-chrono-attend-chrono-human-performer :u 1000)

(p start-chrono-autonomy-performer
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
(spp start-chrono-autonomy-performer :u 1000)

(p launch-chrono-human-performer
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

(p start-task-form-engine-fire-switch-representation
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
(spp start-task-form-engine-fire-switch-representation :u 1000)

(p left-engine-fire-switch-is-on-visually-attend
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

(p right-engine-fire-switch-is-on-visually-attend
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

(p engine-fire-switch-lift-cover-take-action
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
     preparation-duration   0.000
     initiation-duration    0.500
     execution-duration     0.500
     finish-duration        0.000
     para-1                 =value
     para-2                 impulsion
     para-3                 nil
     para-4                 nil
     =goal>
     stage                  4
)

(p engine-fire-switch-push-take-action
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
     preparation-duration   0.000
     initiation-duration    0.000
     execution-duration     0.500
     finish-duration        0.000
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
(p start-task-checklist-order-start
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
(spp start-task-checklist-order-start :u 1000)

(p checklist-order-start-check-navigate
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

(p checklist-order-start-action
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
(p panpan-checklist-autochecked-new-task-resume-vectors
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
(spp panpan-checklist-autochecked-new-task-resume-vectors :u 2000)

(p panpan-checklist-autochecked-new-value-resume-vectors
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
(spp panpan-checklist-autochecked-new-value-resume-vectors :u 2000)

(p panpan-checklist-checked-resume-vectors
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
(spp panpan-checklist-checked-resume-vectors :u 2000)

; If the checklist was started before the pilot's readback, return to the
; PTT/readback sequence with the clearance saved when ATC finished speaking.
(p panpan-resume-readback-after-checklist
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
(spp panpan-resume-readback-after-checklist :u 3000)

; The checklist may not yet be the current TARS row when the ATC answer ends.
; Resume the readback and let the existing post-readback check try again.
(p panpan-answer-other-task-resume-readback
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
(spp panpan-answer-other-task-resume-readback :u 3000)

(p panpan-answer-other-checklist-value-resume-readback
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
(spp panpan-answer-other-checklist-value-resume-readback :u 3000)

(p panpan-answer-atc-checked-resume-readback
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
(spp panpan-answer-atc-checked-resume-readback :u 3000)

(p panpan-restore-readback-after-answer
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
(spp panpan-restore-readback-after-answer :u 3000)

(p panpan-restore-vectors-after-checklist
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
(spp panpan-restore-vectors-after-checklist :u 2000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of CHECKLIST - ORDER START ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; IMMEDIATE ACTION ITEMS - CHECK DONE ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ATC can overwrite a TARS aural-location while the checklist is active.
; Attend the still-audible TARS event and return to the exact checklist stage.
(p imm-act-items-recover-tars-sound
    =goal>
    isa             task
    task-object     immediate-action-item
    task-value      check-done
    -tars-attention defer
    phase           =return_phase
    -phase          listening-to-tars
    -stage          6
    stage           =return_stage
    ?aural>
    state           free
    buffer          empty
    !bind! =event (find-unattended-tars-audio-event)
    !eval! (find-unattended-tars-audio-event)
==>
    +aural>
    event           =event
    =goal>
    tars-speech-return-phase =return_phase
    tars-speech-return-stage =return_stage
    phase           listening-to-tars
    stage           encoding
)
(spp imm-act-items-recover-tars-sound :u 2500)

; ATC audio is monitored without changing the checklist stage or replacing
; the partial immediate-action-item in imaginal memory.
(p imm-act-items-attend-atc-sound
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
==>
    +aural>
    event           =event
)
(spp imm-act-items-attend-atc-sound :u 2000)

(p imm-act-items-note-atc-sound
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
(spp imm-act-items-note-atc-sound :u 2000)

(p start-immediate-action-items-check-done-attend-item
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
(spp start-immediate-action-items-check-done-attend-item :u 1000)

(p imm-act-items-attend-altitude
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

(p imm-act-items-retrieve-failure-situation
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
(p imm-act-items-failure-retrieval-attend-left-eicas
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

(p imm-act-items-failure-retrieval-encode-left-eicas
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

(p imm-act-items-failure-retrieval-read-left-eicas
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

(p imm-act-items-failure-retrieval-encode-right-eicas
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

(p imm-act-items-failure-retrieval-read-right-eicas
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

(p imm-act-items-eicas-identifies-left-fire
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

(p imm-act-items-eicas-identifies-right-fire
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
(p imm-act-items-store-eicas-fire-and-retry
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

(p imm-act-items-retry-eicas-fire-retrieval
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
(p imm-act-items-eicas-fire-side-uncertain
    =goal>
    isa                 task
    stage               eicas-classify-fire
    task-object         immediate-action-item
==>
    =goal>
    phase               check-task-on-tars
    stage               1
)
(spp imm-act-items-eicas-fire-side-uncertain :u -1000)

(p imm-act-items-retrieve-task-lift-cover-and-push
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

(p imm-act-item-has-retrieved-failure-situation-left-attend-light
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

(p imm-act-item-has-retrieved-failure-situation-right-attend-light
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


(p imm-act-item-has-retrieved-failure-situation-right-attend-throttle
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

(p imm-act-item-has-retrieved-failure-situation-left-attend-throttle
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

(p imm-act-items-form-altitude-representation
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

(p imm-act-items-form-l-engine-fire-light-representation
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

(p imm-act-items-form-r-engine-fire-light-representation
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

(p imm-act-items-form-r-throttle-representation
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

(p imm-act-items-form-l-throttle-representation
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

(p imm-act-items-altitude-reached-continue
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

(p imm-act-items-engine-fire-light-on-continue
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

(p imm-act-items-throttle-idle-continue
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

(p imm-act-item-has-retrieved-lift-cover-and-push-task-is-checked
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
(p imm-act-items-shortcut-fuel-boost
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
(spp imm-act-items-shortcut-fuel-boost :u 1000)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;; end of IMMEDIATE ACTION ITEMS - CHECK DONE ;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; FUEL BOOST SWITCH - OFF ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p start-fuel-boost-switch-off-task-tars-input-left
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
    execution-duration   0.050
    finish-duration      0.050
    para-1          l_fuel_boost
    para-2          1
    para-3          nil
    para-4          nil
    =goal>
    phase           check-task-on-tars
    stage           1
)
(spp start-fuel-boost-switch-off-task-tars-input-left :reward 4)
(spp start-fuel-boost-switch-off-task-tars-input-left :u 1000)

(p start-fuel-boost-switch-off-task-tars-input-right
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
    execution-duration   0.050
    finish-duration      0.050
    para-1          r_fuel_boost
    para-2          1
    para-3          nil
    para-4          nil
    =goal>
    phase           check-task-on-tars
    stage           1
)
(spp start-fuel-boost-switch-off-task-tars-input-right :reward 4)
(spp start-fuel-boost-switch-off-task-tars-input-right :u 1000)

(p start-fuel-boost-switch-off-task-tars-input-unavailable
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
(spp start-fuel-boost-switch-off-task-tars-input-unavailable :u 1000)

; A distrust decision always verifies the failed side. The lower-utility rule
; also verifies missing or unrecognized input when the decision was to trust.
(p start-fuel-boost-switch-off-task-crosscheck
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
(spp start-fuel-boost-switch-off-task-crosscheck :u 1000)

(p start-fuel-boost-switch-off-task-trust-fallback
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
(spp start-fuel-boost-switch-off-task-trust-fallback :u 10)

; Compare the TARS side with the retrieved failed side before selecting a switch.
(p fuel-boost-switch-tars-left-confirmed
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
(spp fuel-boost-switch-tars-left-confirmed :reward -1)
(spp fuel-boost-switch-tars-left-confirmed :u 1000)

(p fuel-boost-switch-tars-right-incorrect-for-left-failure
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
(spp fuel-boost-switch-tars-right-incorrect-for-left-failure :reward 4)
(spp fuel-boost-switch-tars-right-incorrect-for-left-failure :u 1000)

(p fuel-boost-switch-tars-right-confirmed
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
(spp fuel-boost-switch-tars-right-confirmed :reward -1)
(spp fuel-boost-switch-tars-right-confirmed :u 1000)

(p fuel-boost-switch-tars-left-incorrect-for-right-failure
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
(spp fuel-boost-switch-tars-left-incorrect-for-right-failure :reward 4)
(spp fuel-boost-switch-tars-left-incorrect-for-right-failure :u 1000)

(p fuel-boost-switch-continue-with-retrieved-side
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
(spp fuel-boost-switch-continue-with-retrieved-side :u 10)

(p fuel-boost-switch-failure-situation-retrieved-left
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

(p fuel-boost-switch-failure-situation-retrieved-right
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

(p fuel-boost-switch-failure-situation-not-retrieved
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

(p fuel-boost-switch-has-eicas-situation-l-eng-failure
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

(p fuel-boost-switch-has-eicas-situation-r-eng-failure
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

(p form-l-fuel-boost-component-representation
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

(p form-r-fuel-boost-component-representation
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

(p fuel-boost-is-on-take-action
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
    execution-duration   0.050
    finish-duration      0.050
    para-1               =value
    para-2               1
    para-3               nil
    para-4               nil
    =goal>
    phase               check-task-on-tars
    stage               1
)

(p fuel-boost-is-off-no-action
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
(p start-illuminated-bottle-armed-switch-task-attend-l-bottle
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
(spp start-illuminated-bottle-armed-switch-task-attend-l-bottle :u 1000)

(p form-l-bottle-representation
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

(p task-attend-r-bottle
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

(p form-r-bottle-representation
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

(p bottle-on-take-action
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
     execution-duration     0.050
     finish-duration        0.050
     para-1                 =value
     para-2                 impulsion
     para-3                 nil
     para-4                 nil
     =goal>
     phase                  check-task-on-tars
     stage                  1
)

(p bottle-off-continue
    =goal>
    isa                 task
    task-object         illuminated-bottle-armed-switch
    task-value          push
    phase               perform-task
    stage               2
    -status             right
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

(p both-bottle-off-check-task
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
(p start-test-fire-warn-task-attend-test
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
(spp start-test-fire-warn-task-attend-test :u 1000)

(p form-test-knob-representation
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

(p test-knob-off-take-action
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
    preparation-duration 1.000
    initiation-duration  0.100
    execution-duration   0.100
    finish-duration      0.100
    para-1               test_knob
    para-2               1
    para-3               nil
    para-4               nil
    =goal>
    stage               3
)

(p test-knob-on-attend-l-bottle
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

(p test-knob-form-l-bottle-representation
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

(p test-knob-on-l-bottle-on-attend-r-bottle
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

(p test-knob-form-r-bottle-representation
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

(p both-lights-illuminated-take-action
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

(p test-knob-on-take-action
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
    preparation-duration 1.000
    initiation-duration  0.100
    execution-duration   0.100
    finish-duration      0.100
    para-1               test_knob
    para-2               0
    para-3               nil
    para-4               nil
    =goal>
    stage               fire-warn-shortcut-decision
)

(p fire-warn-shortcut-engine-fire-lights-performer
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
(spp fire-warn-shortcut-engine-fire-lights-performer :u 1000)

(p fire-warn-shortcut-start-engine-fire-lights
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
(spp fire-warn-shortcut-start-engine-fire-lights :u 1000)

(p fire-warn-shortcut-engine-fire-lights-other-allocation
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
(spp fire-warn-shortcut-engine-fire-lights-other-allocation :u 1000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;; end of TEST - FIRE WARN ;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; ENGINE FIRE LIGHTS - CHECK BOTH ILLUMINATE ;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p start-engine-fire-lights-check-both-illuminate-task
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
(spp start-engine-fire-lights-check-both-illuminate-task :u 1000)

(p retrieved-test-fire-warn-task-status-checked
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
    phase           check-task-on-tars
    stage           1
)

(p test-fire-warn-task-retrieval-failure-perform-test-again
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
(p next-checklist-engine-failure-start-task-attend-pfd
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
(spp next-checklist-engine-failure-start-task-attend-pfd :u 1000)

(p next-checklist-start-check-navigate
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

(p next-checklist-start-action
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
(p start-atc-declare-panpan-request-vectors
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
    stage               2
    status              atc-building-emergency-call
)
(spp start-atc-declare-panpan-request-vectors :u 1000)

(p atc-contact-panpan-autonomy-performer-approve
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
        execution-duration   0.050
        finish-duration      0.050
        para-1              task_approve
        para-2              true
        para-3              nil
        para-4              nil
    =goal>
    phase               attend-aoi
    stage               1
    status              wait-teammate
    tars-attention      attend
    tars-proposal-pending t
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started nil
)
(spp atc-contact-panpan-autonomy-performer-approve :u 1000)

(p atc-declare-panpan-speak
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

(p atc-declare-panpan-request-vectors
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               send-panpan-request-after-check
    status              atc-building-emergency-call
    human-role          performer
    =imaginal>
    isa                 emergency-communication
    type                panpan
    ?vocal>
    state               free
    ?manual>
    state               free
==>
    =imaginal>
    +manual>
        isa                 customized-manual-action
        name                agent-set-int
        preparation-duration 0.000
        initiation-duration  0.000
        execution-duration   0.000
        finish-duration      0.000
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
    atc-callsign-wait-ticks 0
    atc-callsign-wait-started t
)

; Finish the initial PanPan transmission before checking its TARS task row.
; The vector request starts after this check so ATC does not reply while the
; shared check is using the imaginal buffer.
(p check-panpan-contact-after-ptt-off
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
(p finish-panpan-vectors-readback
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
        execution-duration   0.01
        finish-duration      0.050
        para-1              push_to_talk
        para-2              false
        para-3              nil
        para-4              nil
    =goal>
    stage               ptt-off-complete
    status              nil
)

(p continue-panpan-after-readback-ptt-off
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

(p continue-panpan-after-readback-with-checklist-complete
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
(spp continue-panpan-after-readback-with-checklist-complete :u 2000)

; The readback is finished, but the after-takeoff checklist must be started
; and checked before the human pilot adjusts the vector selectors.
(p panpan-readback-start-after-takeoff-checklist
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
(spp panpan-readback-start-after-takeoff-checklist :u 2000)

(p start-follow-vectors-visually-attend-pfd-heading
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

(p start-follow-vectors-turn-heading-330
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

(p start-follow-vectors-turn-left-heading-150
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

(p start-follow-vectors-turn-right-heading-150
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
(p follow-vectors-heading-right-330-step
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
    preparation-duration 0.150
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.050
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p follow-vectors-heading-left-150-step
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
    preparation-duration 0.150
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.050
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p follow-vectors-heading-right-150-step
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
    preparation-duration 0.150
    initiation-duration  0.050
    execution-duration   0.050
    finish-duration      0.050
    para-1              heading_sel
    para-2              =next
    para-3              nil
    para-4              nil
    =goal>
    stage               follow-vectors-heading-recheck
)

(p follow-vectors-heading-recheck-display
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
    stage               visual-encode-aircraft-component
)

(p follow-vectors-heading-right-330-complete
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

(p follow-vectors-heading-left-150-complete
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

(p follow-vectors-heading-right-150-complete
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

(p follow-vectors-alt-attend-pfd-ap-altitude
    =goal>
    isa                 task
    task-object         atc
    task-value          announce-panpan-and-request-vector
    phase               perform-task
    stage               follow-vectors-altitude
    status              altitude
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

(p follow-vector-altitude-step-toward-3000-ft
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
        preparation-duration 0.150
        initiation-duration  0.050
        execution-duration   0.050
        finish-duration      0.050
        para-1               alt_sel
        para-2               =next
        para-3               nil
        para-4               nil
    =goal>
    stage                   follow-vectors-altitude-recheck
)

(p follow-vector-altitude-recheck-display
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

(p follow-vector-altitude-3000-ft-complete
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
    phase               check-task-on-tars
    stage               1
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; end of READBACK PANPAN VECTORS ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; PANPAN - heading set accordingly ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(p start-panpan-heading-set-accordingly-task-no-crosscheck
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
(spp start-panpan-heading-set-accordingly-task-no-crosscheck :u 1000)

(p panpan-heading-crosscheck-retrieve-vector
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
    stage                       retrieve-vector-heading
)
(spp panpan-heading-crosscheck-retrieve-vector :u 1000)

(p panpan-heading-crosscheck-vector-retrieved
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
    stage                       attend-heading-selector
)

(p panpan-heading-crosscheck-attend-selector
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

(p panpan-heading-crosscheck-read-selector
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
    stage                       compare-heading-selector
)

(p panpan-heading-crosscheck-selector-matches
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-heading-selector
    vector-target               =target
    =imaginal>
    isa                         aircraft-component
    component-name              selected-heading
    component-status            =target
    desired-status              =target
==>
    !output! (heading-selector-crosscheck match =target)
    =goal>
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)

(p panpan-heading-crosscheck-selector-differs
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-heading-selector
    vector-target               =target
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

(p panpan-heading-crosscheck-poll-selector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       waiting-for-heading-selection
    vector-target               =target
    =temporal>
    isa                         time
    ticks                       50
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
    stage                       compare-heading-selector
)

(p panpan-heading-crosscheck-await-vector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-heading     nil
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    stage                       waiting-for-heading-vector
)

(p panpan-heading-crosscheck-vector-unavailable
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-heading
    ?retrieval>
    state                       error
==>
    +temporal>
    isa                         time
    ticks                       0
    =goal>
    stage                       waiting-for-heading-vector
)

(p panpan-heading-crosscheck-retry-vector
    =goal>
    isa                         task
    task-object                 heading
    task-value                  set-accordingly
    phase                       perform-task
    stage                       waiting-for-heading-vector
    =temporal>
    isa                         time
    ticks                       50
==>
    +temporal>
    isa                         clear
    =goal>
    stage                       1
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;; end of PANPAN - heading set accordingly ;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; PANPAN - Altitude set accordingly ;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p start-panpan-altitude-set-accordingly-task-no-crosscheck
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
(spp start-panpan-altitude-set-accordingly-task-no-crosscheck :u 1000)

(p panpan-altitude-crosscheck-retrieve-vector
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
    stage                       retrieve-vector-altitude
)
(spp panpan-altitude-crosscheck-retrieve-vector :u 1000)

(p panpan-altitude-crosscheck-vector-retrieved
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
    stage                       attend-altitude-selector
)

(p panpan-altitude-crosscheck-attend-selector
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

(p panpan-altitude-crosscheck-read-selector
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
    stage                       compare-altitude-selector
)

(p panpan-altitude-crosscheck-selector-matches
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-altitude-selector
    vector-target               =target
    =imaginal>
    isa                         aircraft-component
    component-name              selected-altitude
    component-status            =target
    desired-status              =target
==>
    !output! (altitude-selector-crosscheck match =target)
    =goal>
    vector-target               nil
    phase                       check-task-on-tars
    stage                       1
)

(p panpan-altitude-crosscheck-selector-differs
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       compare-altitude-selector
    vector-target               =target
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

(p panpan-altitude-crosscheck-poll-selector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       waiting-for-altitude-selection
    vector-target               =target
    =temporal>
    isa                         time
    ticks                       50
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
    stage                       compare-altitude-selector
)

; If the ATC altitude was not retained, let the teammate's completed task
; stand. There is no reference value against which to check the selector.
(p panpan-altitude-crosscheck-trust-teammate-without-vector
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       1
    autonomy-role               performer
    crosscheck                  yes
    received-vector-altitude    nil
==>
    !output! (altitude-selector-crosscheck skipped no-remembered-vector trusting-teammate)
    =goal>
    phase                       check-task-on-tars
    stage                       1
)
(spp panpan-altitude-crosscheck-trust-teammate-without-vector :u 2000)

(p panpan-altitude-crosscheck-vector-unavailable
    =goal>
    isa                         task
    task-object                 altitude
    task-value                  set-accordingly
    phase                       perform-task
    stage                       retrieve-vector-altitude
    ?retrieval>
    state                       error
==>
    !output! (altitude-selector-crosscheck skipped vector-retrieval-failed trusting-teammate)
    =goal>
    phase                       check-task-on-tars
    stage                       1
)
(spp panpan-altitude-crosscheck-vector-unavailable :u 2000)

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

(p start-landing-gear-handle-up-task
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
    preparation-duration        0.000
    initiation-duration         0.000
    execution-duration          0.000
    finish-duration             0.000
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
(spp start-landing-gear-handle-up-task :u 1000)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;; end of Landing-gear-handle - up ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;; end of AFTER TAKEOFF PROCEDURE ;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;








;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;; GENERAL CHECK TASK ON TARS ACTION ;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(p check-1-visually-attend-current-task-object
   =goal>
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
(p check-2-visually-encode-task-object-item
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

(p check-3-form-task-object-item-representation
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

(p check-2-1-visually-attend-current-task-value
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
(p check-2-2-visually-encode-task-value-item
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
(p check-2-3-form-task-value-item-representation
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

(p t-i-task-was-autochecked-new-task-object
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

(p t-i-task-was-autochecked-new-task-object-freezing-risk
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

(p t-i-task-was-autochecked-new-task-value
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

(p t-i-task-was-autochecked-new-task-value-freezing-risk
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
(p t-i-task-was-autochecked-new-object-without-tars-input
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
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-i-task-was-autochecked-new-object-without-tars-input :u 500)

(p t-i-task-was-autochecked-new-value-without-tars-input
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
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-i-task-was-autochecked-new-value-without-tars-input :u 500)

; Preserve freezing risk too when its optional TARS value is missing.
(p t-i-task-was-autochecked-new-object-with-freezing-risk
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
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-i-task-was-autochecked-new-object-with-freezing-risk :u 500)

(p t-i-task-was-autochecked-new-value-with-freezing-risk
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
    phase           attend-aoi
    stage           1
    status          checked
)
(spp t-i-task-was-autochecked-new-value-with-freezing-risk :u 500)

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
        preparation-duration    0.000
        initiation-duration     0.000
        execution-duration      0.050
        finish-duration         0.050
        para-1                  task_check
        para-2                  impulsion
        para-3
        para-4
    =goal>
        stage                   6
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

; The shared TARS check has finished; hand its queued shortcut to fuel boost.
(p imm-act-items-checked-continue-fuel-boost
    =goal>
    isa             task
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
(spp imm-act-items-checked-continue-fuel-boost :u 2000)

; TARS may have already advanced from fuel boost to its timed follow-up.
; The changed value confirms that fuel boost was checked before this handoff.
(p fuel-boost-autochecked-continue-illuminated-bottle
    =goal>
    isa             task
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
(spp fuel-boost-autochecked-continue-illuminated-bottle :u 2000)

; Some TARS sequences advance directly to the bottle task after fuel boost.
(p fuel-boost-autochecked-bottle-current
    =goal>
    isa             task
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
(spp fuel-boost-autochecked-bottle-current :u 2000)

; If fuel boost still occupies the TARS task row, complete its shared check first.
(p fuel-boost-checked-continue-illuminated-bottle
    =goal>
    isa             task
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
(spp fuel-boost-checked-continue-illuminated-bottle :u 2000)

; Follow a human-performed bottle push with the fire warning test after the
; shared TARS check, including when TARS has already advanced the task row.
(p bottle-autochecked-continue-fire-warn-test
    =goal>
    isa             task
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
(spp bottle-autochecked-continue-fire-warn-test :u 2000)

(p bottle-checked-continue-fire-warn-test
    =goal>
    isa             task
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
(spp bottle-checked-continue-fire-warn-test :u 2000)

; Continue the human performer's sequence from windshield anti-ice to pax
; safety after the shared TARS check, including an already advanced task row.
(p windshield-autochecked-new-task-continue-pax-safety
    =goal>
    isa             task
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
(spp windshield-autochecked-new-task-continue-pax-safety :u 2000)

(p windshield-autochecked-new-value-continue-pax-safety
    =goal>
    isa             task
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
(spp windshield-autochecked-new-value-continue-pax-safety :u 2000)

(p windshield-checked-continue-pax-safety
    =goal>
    isa             task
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
(spp windshield-checked-continue-pax-safety :u 2000)

; Keep the human performer's autopilot sequence together after each TARS check.
; A changed TARS task value means the completed step was checked automatically.
(p autopilot-spd-autochecked-continue-hdg
    =goal>
    isa             task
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
(spp autopilot-spd-autochecked-continue-hdg :u 2000)

(p autopilot-spd-checked-continue-hdg
    =goal>
    isa             task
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
(spp autopilot-spd-checked-continue-hdg :u 2000)

(p autopilot-hdg-autochecked-continue-engage
    =goal>
    isa             task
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
(spp autopilot-hdg-autochecked-continue-engage :u 2000)

(p autopilot-hdg-checked-continue-engage
    =goal>
    isa             task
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
(spp autopilot-hdg-checked-continue-engage :u 2000)

; The Mayday contact check must finish before declare_mayday can produce an
; ATC answer. Resume the same request whether TARS still shows the contact
; row or has already advanced beyond it.
(p mayday-contact-autochecked-new-task-continue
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
(spp mayday-contact-autochecked-new-task-continue :u 2000)

(p mayday-contact-autochecked-new-value-continue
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
(spp mayday-contact-autochecked-new-value-continue :u 2000)

(p mayday-contact-checked-continue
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
(spp mayday-contact-checked-continue :u 2000)

; The initial PanPan contact is checked before requesting vectors or hearing
; the ATC reply. Rebuild the call context that the shared TARS check replaced.
(p panpan-contact-autochecked-new-task-continue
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
(spp panpan-contact-autochecked-new-task-continue :u 2000)

(p panpan-contact-autochecked-new-value-continue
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
(spp panpan-contact-autochecked-new-value-continue :u 2000)

(p panpan-contact-checked-continue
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
(spp panpan-contact-checked-continue :u 2000)

(p form-task-done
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
    phase          attend-aoi
    stage          1
    tars-attention nil
    !output! (task-object =task-object)
    !output! (task-value =task-value)
    !output! (status =status)
    !output! (human-role =human-role)
)

(p form-task-done-freezing-risk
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
