#import "../../template.typ": *
#show: worksheet
#header()

#align(center)[*Activity – Instrumentation and Control*]

#align(center)[#image("../assets/img5.jpg", width: 100%)]

#block(above: 1.5em, below: 0.75em)[*I. Identification: Identify the numbered items in the P&ID below.*]

#align(center)[#image("../assets/img6.jpg", width: 78%, height: 111mm, fit: "contain")]

#block(above: 0.5em, below: 0.75em)[#align(center)[*P&ID — numbered process and instrument layout*]]

*Answers:*
1. #ans[Process pipe / process line]
2. #ans[Instrument sensing or impulse connection]
3. #ans[Temperature transmitter (TT)]
4. #ans[Temperature controller (TC), with set point]
5. #ans[Flow controller (FC)]
6. #ans[Current-to-pressure (I/P) converter]
7. #ans[Control valve / final control element]
8. #ans[Flow transmitter (FT)]
9. #ans[Pneumatic signal line to the valve actuator]
10. #ans[Temperature-control function in the control system (TC)]
11. #ans[Alarm / shutdown device (ASD)]
12. #ans[Solenoid-operated shutoff valve / actuator]

#block(above: 1.5em, below: 0.75em)[*II. Description. Explain how the control system works. The weight control system shown in the figure below seems to be an automatic bartender.*]

#pagebreak()
#align(center)[
  #image("../assets/img9.jpg", width: 34%)
]
#block(above: 0.5em, below: 1em)[#align(center)[*Figure 3. A weight control system from the Antics. An automatic bartender?*]]

#ans[The system dispenses a drink into a container while monitoring its weight. The weighing mechanism (or load cell) measures the increasing mass and sends a feedback signal to the controller. The controller compares the measured weight with the desired set point and operates the pump or control valve. When the target weight is reached, the controller closes the valve and stops the flow. This is closed-loop control because the measured output continuously influences the control action. Disturbances include variations in supply pressure, liquid flow rate, container position and measurement noise.]

#block(above: 1.5em, below: 0.75em)[*III. Statement. Below are mentioned several processes which are supposed to be controlled. The process output variable is indicated in parentheses. For each of the processes, identify the:*]

a. Control (manipulating) variable

b. Disturbances or loads or environmental variables (these are alternative names)

Make your own assumptions.

#block(above: 1.5em, below: 0.75em)[*The processes are as follows:*]

a. Robot arm or manipulator is driven by an electric motor (arm position)

#ans[Manipulated variable: motor voltage/current or commanded torque. Disturbances: payload, friction, and external forces.]

b. Steam-heated heat exchanger with some process fluid to be heated (temperature of the fluid outlet)

#ans[Manipulated variable: steam flow / control-valve position. Disturbances: inlet-fluid temperature and flow rate, steam pressure, and heat loss.]

c. Ship positioned with thrusters (denoted a dynamic positioning system) (ship position)

#ans[Manipulated variable: thruster thrust and direction. Disturbances: wind, waves, current, and changes in vessel loading.]
