#set page(paper: "a4", margin: 20mm)
#set text(font: "Arial", size: 1.09em, fill: black)
#set par(leading: 1.28em, spacing: 0.55em)
#set block(spacing: 0.55em)
#show heading: set block(above: 0.9em, below: 0.45em)
#set heading(numbering: none)
#set table(inset: 0.18em, stroke: 0.06em + black)
#let ans(x) = text(fill: black, weight: "regular")[#x]
#let header(act) = [
  #table(
    columns: (1fr, 2.1fr, 1fr),
    [Name: #line(length: 90%)], [Eulogio "Amang" Rodriguez Institute of Science and Technology], [ACTIVITY #act \ Date: #line(length: 90%)],
    [Yr/Sec: #line(length: 90%)], [Subject: #line(length: 90%)], [],
  )
]
#let ruled(n) = {
  for i in range(n) {
    line(length: 100%, stroke: 0.05em + black)
    block(below: 0.4em)[ ]
  }
}

#align(left)[*Activity number*]
#block(above: 0.55em)[ ]
#header("1")
#block(above: 1.09em)[ ]
*I. Identification: Identity the following PID in the picture below.*
#block(above: 0.45em)[ ]
#align(center)[#image("../assets/pid.svg.txt", format: "svg", width: 88%)]
#block(above: 0.27em)[ ]
#align(center)[*P&ID — numbered process and instrument layout (black and white)*]
#block(above: 0.73em)[ ]
*II. Description. Explain how the control system works. The weight control system shown in the Figure below seems to be an automatic bartender.*

#pagebreak()
#align(center)[
  #image("../assets/img9.jpg", width: 40%)
]
#align(center)[*Figure 3. A weight control system from the Antics. An automatic bartender?*]
#block(above: 0.73em)[ ]
*III. Statement. Below are mentioned several processes which are supposed to be controlled. The process output variable is indicated in parentheses. For each of the processes, identify the:*
\
a. Control (manipulating) variable
\
b. Disturbances or loads or environmental variables (these are alternative names)
\
Make your own assumptions.
\
*The processes are as follows:*
\
a. Robot arm or manipulator is driven by an electric motor (arm position)
\
#ans[Manipulated: motor voltage/current or torque. Disturbance: payload, friction and external force.]
\
b. Steam-heated heat exchanger with some process fluid to be heated (temperature of the fluid outlet)
\
#ans[Manipulated: steam flow / valve position. Disturbance: inlet-fluid temperature and flow.]
\
c. Ship positioned with thrusters (denoted a dynamic positioning system) (ship position)
\
#ans[Manipulated: thruster thrust/direction. Disturbance: wind, waves, current and vessel load.]
