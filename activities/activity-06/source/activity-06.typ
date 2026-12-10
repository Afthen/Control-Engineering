#set page(paper: "a4", margin: 20mm)
#set text(font: "Arial", size: 12pt, fill: black)
#set par(leading: 1em, spacing: 1em)
#set block(spacing: 1em)
#show heading: set block(above: 1em, below: 1em)
#set heading(numbering: none)
#set table(inset: 0.5em, stroke: 0.075em)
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
  }
}

#align(center)[*Activity #4 – ICE Lecture*]
*Instructions:*
*Answer the following questions. Write your answer on a clean sheet of paper/computerized containing the format below with a 1cm borderline.*

#block(above: 0.5em, below: 1em)[#header("1")]

#align(center)[*Programmable Logic Controller (PLC) Fundamentals*]

#block(above: 0.75em, below: 0.5em)[*I. IDENTIFICATION*]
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


#block(above: 0.75em, below: 0.5em)[#pagebreak()
#block(above: 0.5em, below: 0.75em)[*II. Multiple Choice. Encircle the correct answer.*]]
\
#table(
  columns: (1fr, 1fr),
  stroke: none,
  inset: 0.09em,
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


#block(above: 0.75em, below: 0.5em)[*III. True or False:*]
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


#block(above: 0.75em, below: 0.5em)[#block(above: 0.75em, below: 0.5em)[*IV. Complete the flow.*]]
\
Complete the following diagram that shows the elements of a control system.
#align(center)[
  #table(
    columns: (1fr, 0.3fr, 1fr, 0.3fr, 1fr),
    stroke: 0.07em + black,
    inset: 1.09em,
    [#ans[Input / Set point]], [→], [#ans[Controller (PLC)]], [→], [#ans[Output / Actuator]],
  )
]
\
#ans[Control-system sequence: set point/input → controller → output/final-control element → process/plant → sensor/measuring element → feedback to controller.]
\
#block(above: 0.75em, below: 0.5em)[*V. Comprehension.*]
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
