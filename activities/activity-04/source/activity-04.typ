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

#align(center)[*Activity #3 – ICE Lec*]
#block(above: 0.36em)[ ]
*Instructions:*
*Answer the following questions. Write your answer on a clean sheet of paper/computerized containing the format below with a 1cm borderline.*
#block(above: 0.73em)[ ]
#header("1")
#block(above: 0.73em)[ ]
#align(center)[*TRANSMISSION TECHNIQUES*]
#block(above: 1.09em)[ ]
I.  Identification
\
1. It is one of the basic communication components which converts the mechanical signal present in a sensor to an electrical signal usable by a signal processor.
\
2. These are transmitted using mA values outside this normal range (i.e., signals between 0–3 mA and above 20 mA).
\
3. With the use of pneumatic signals, it eliminates the need for #line(length: 8em) which could be sources of hazardous power and equipment faults.
\
4. These are standard signals used for transmission in a control system.
\
5. A minimum of #line(length: 6.5em) Ω must be present in the loop for HART communication to work. The resistance is required so that the digital HART signal will create enough voltage to be recognized by a control system or HART communicator.

Write your answers here.
1. #ans[Transducer]
2. #ans[Fault / diagnostic current]
3. #ans[Pneumatic signals remove the need for electrical power in the signal path]
4. #ans[Standard instrument signals]
5. #ans[230 Ω]

#block(above: 0.73em)[ ]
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
