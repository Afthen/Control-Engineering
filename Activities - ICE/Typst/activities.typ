
#import "embedded-assets.typ": pid_figure as bartender_figure

#set page(paper: "a4", margin: 20mm)
#set text(font: "Libertinus Serif", size: 12pt, fill: black)
#set par(leading: 0.28em, spacing: 0.12em)
#set heading(numbering: none)
#set table(inset: 2pt, stroke: 0.7pt + black)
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
    line(length: 100%, stroke: 0.6pt + black)
    v(5pt)
  }
}

#align(center)[*Activity #3 – ICE Lec*]
#v(4pt)
*Instructions:*
*Answer the following questions. Write your answer on a clean sheet of paper/computerized containing the format below with a 1cm borderline.*
#v(8pt)
#header("1")
#v(8pt)
#align(center)[*TRANSMISSION TECHNIQUES*]
#v(12pt)
I.  Identification
\
1. It is one of the basic communication components which converts the mechanical signal present in a sensor to an electrical signal usable by a signal processor.
\
2. These are transmitted using mA values outside this normal range (i.e., signals between 0–3 mA and above 20 mA).
\
3. With the use of pneumatic signals, it eliminates the need for #line(length: 1.5cm) which could be sources of hazardous power and equipment faults.
\
4. These are standard signals used for transmission in a control system.
\
5. A minimum of #line(length: 1.2cm) Ω must be present in the loop for HART communication to work. The resistance is required so that the digital HART signal will create enough voltage to be recognized by a control system or HART communicator.

Write your answers here.
1. #ans[Transducer]
2. #ans[Fault / diagnostic current]
3. #ans[Pneumatic signals remove the need for electrical power in the signal path]
4. #ans[Standard instrument signals]
5. #ans[230 Ω]

#v(8pt)
II.  Enumeration
- Types of Analog Signals (1-3)
- Types of Digital Signals (4-6)
- Advantages of Using Analog Signals (7-8)
- Advantages of Using Digital Signals (9-10)

Write your answers here.
1. #ans[Voltage (0–10 V)]
2. #ans[Current (4–20 mA)]
3. #ans[Pneumatic pressure (3–15 psi)]
4. #ans[Binary / on–off]

#pagebreak()
5. #ans[Current (4–20 mA)]
6. #ans[Pulse / frequency]
7. #ans[Continuous signal representation]
8. #ans[Simple implementation]
9. #ans[Noise immunity]
10. #ans[Diagnostic capability]
\
III. True or False. Write T if the statement is true and F if it is false.
\
#ans[F] 1. A volume control knob is a good example of an instrument that produces a digital signal.
\
#ans[T] 2. Signal processor accepts the raw electrical signal from a transducer, performs calculations on the signal according to preset values (e.g., range, span), and sends out a new electrical signal suitable for transmitter output.
\
#ans[T] 3. The 4–20 mA signal is by far the most prevalent analog signal in the process control industry.
\
#ans[F] 4. A minimum of 200 Ω must be present in the loop for HART communication to work.
\
#ans[F] 5. FOUNDATION Fieldbus (FF) is a one-way, digital-only communication protocol.



#pagebreak()
#align(left)[*Activity number*]
#v(6pt)
#header("1")
#v(12pt)
*I. Identification: Identity the following PID in the picture below.*
#v(5pt)
#align(center)[#image("pid-black.txt", format: "svg", width: 88%)]
#v(3pt)
#align(center)[*P&ID — numbered process and instrument layout (black and white)*]
#v(8pt)
*II. Description. Explain how the control system works. The weight control system shown in the Figure below seems to be an automatic bartender.*

#pagebreak()
#align(center)[
  #scale(x: 36%, y: 36%)[#bartender_figure]
]
#align(center)[*Figure 3. A weight control system from the Antics. An automatic bartender?*]
#v(8pt)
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

#pagebreak()
#align(center)[*Activity #4 – ICE Lecture*]
*Instructions:*
*Answer the following questions. Write your answer on a clean sheet of paper/computerized containing the format below with a 1cm borderline.*
#v(6pt)
#header("1")
#v(8pt)
#align(center)[*Programmable Logic Controller (PLC) Fundamentals*]
#v(8pt)
*I. IDENTIFICATION*
\
1. #ans[Transmission medium / communication channel] something that can mediate the propagation of signals for the purposes of telecommunication. Signals are typically imposed on a wave of some kind suitable for the chosen medium.
\
2. #ans[Point-to-point connection] it is telecommunication, a point-to-point connection refers to a communications connection between two communication endpoints or nodes. An example is a telephone call, in which one telephone is connected with one another and what is said by one caller can only be heard by the other.
\
3. #ans[Simplex communication] it is a communication channel that sends information in one direction only. The International Telecommunication Union definition is a communications channel that operates in one direction at a time.
\
4. #ans[Transmitter] It performed the function of modulating the audio signal and radiating the same in the form of an electromagnetic wave. It performs signal processing operation and thereby it couples the input message signal to the communication channel.
\
5. #ans[Decoding] It is to interpret the sender's message, both verbal and nonverbal, with as little distortion as possible. The process of interpreting the message is known as decoding.

#v(8pt)
*II. Multiple Choice. Encircle the correct answer.*
\
#table(
  columns: (1fr, 1fr),
  stroke: none,
  inset: 1pt,
  table.cell(colspan: 2)[1. An example of discrete (digital) control is:],
  [a. Varying the volume of a music system], [#ans[b. Turning a lamp ON or OFF]],
  [c. Varying the brightness of a lamp], [d. Controlling the speed of a fan],
  table.cell(colspan: 2)[2. One of the following is an input device:],
  [a. Motor], [b. Light],
  [c. Valve], [#ans[d. Sensor]],
  table.cell(colspan: 2)[3. Which one of the following is not a PLC manufacturer?],
  [a. Siemens], [b. Mitsubishi],
  [#ans[c. Microsoft]], [d. ABB],
  table.cell(colspan: 2)[4. Solenoids, lamps, motors are connected to:],
  [a. Analog output], [#ans[b. Digital output]],
  [c. Analog input], [d. Digital input],
  table.cell(colspan: 2)[5. First commercial & successful Programmable Logic Controllers was designed and developed by:],
  [#ans[a. Modicon]], [b. Apple],
  [c. General Electric], [d. Audi],
)

#v(8pt)
*III. True or False:*
\
Write T if the statement is True or F if False.
\
#ans[T] 1. A solenoid is an example of an output device.
\
#ans[T] 2. To increase the number of inputs and outputs of the PLC, one can use expansion modules.
\
#ans[T] 3. The part that monitors the inputs and makes decisions in a PLC is the CPU.
\
#ans[F] 4. In a PLC “I” is used for output and “Q” is used for input.
\
#ans[F] 5. PLC stands for programmable logo controller.

#v(8pt)
*IV. Complete the flow.*
\
Complete the following diagram that shows the elements of a control system.
#pagebreak()
#align(center)[
  #table(
    columns: (1fr, 0.3fr, 1fr, 0.3fr, 1fr),
    stroke: 0.8pt + black,
    inset: 12pt,
    [#ans[Input / Set point]], [→], [#ans[Controller (PLC)]], [→], [#ans[Output / Actuator]],
  )
]
\
#ans[Control-system sequence: set point/input → controller → output/final-control element → process/plant → sensor/measuring element → feedback to controller.]
\
*V. Comprehension.*
\
1. What is the importance of data transmission?
\
#ans[Data transmission carries measurements, commands and status between sensors, controllers and actuators, enabling monitoring, coordination, feedback control and remote operation.]
\
2. What could be the trends of Programmable Logic Controllers (PLC) in the future?
\
#ans[Future trends include Industrial Ethernet, IIoT/cloud integration, cybersecurity, edge analytics, AI diagnostics and digital twins.]
\
3. What are the four major parts of a ladder diagram?
\
#ans[Two power rails, rungs, input contacts and output coils.]
\
4. Give five popular programming languages for PLC
\
#ans[Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC) and Instruction List (IL, legacy).]

