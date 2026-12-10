#import "../../template.typ": *
#show: worksheet

#align(left)[#block(above: 0.5em, below: 0.75em)[*Activity \#*]]

#align(center)[#image("../assets/img5.jpg", width: 100%)]

#block(above: 1.5em, below: 0.75em)[*I. Identification: Identity the following PID in the picture below.*]

#align(center)[#image("../assets/img6.jpg", width: 78%, height: 111mm, fit: "cover")]

#block(above: 0.5em, below: 0.75em)[#align(center)[*P&ID — numbered process and instrument layout*]]

#block(above: 1.5em, below: 0.75em)[*II. Description. Explain how the control system works. The weight control system shown in the Figure below seems to be an automatic bartender.*]

#pagebreak()
#align(center)[
  #image("../assets/img9.jpg", width: 34%)
]
#block(above: 0.5em, below: 1em)[#align(center)[*Figure 3. A weight control system from the Antics. An automatic bartender?*]]

#block(above: 1.5em, below: 0.75em)[*III. Statement. Below are mentioned several processes which are supposed to be controlled. The process output variable is indicated in parentheses. For each of the processes, identify the:*]

a. Control (manipulating) variable

b. Disturbances or loads or environmental variables (these are alternative names)

Make your own assumptions.

#block(above: 1.5em, below: 0.75em)[*The processes are as follows:*]

a. Robot arm or manipulator is driven by an electric motor (arm position)

#ans[Manipulated: motor voltage/current or torque. Disturbance: payload, friction and external force.]

b. Steam-heated heat exchanger with some process fluid to be heated (temperature of the fluid outlet)

#ans[Manipulated: steam flow / valve position. Disturbance: inlet-fluid temperature and flow.]

c. Ship positioned with thrusters (denoted a dynamic positioning system) (ship position)

#ans[Manipulated: thruster thrust/direction. Disturbance: wind, waves, current and vessel load.]
