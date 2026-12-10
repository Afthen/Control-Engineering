#import "../../template.typ": *
#show: worksheet
#header()

#align(center)[*Activity #3 – ICE Lec*]

*Instructions:*
*Answer the following questions. Write your answer on a clean sheet of paper/computerized containing the format below with a 1cm borderline.*

#align(center)[#image("../assets/img5.jpg", width: 100%)]

#align(center)[*TRANSMISSION TECHNIQUES*]

I.  Identification

1. It is one of the basic communication components which converts the mechanical signal present in a sensor to an electrical signal usable by a signal processor.

2. These are transmitted using mA values outside this normal range (i.e., signals between 0–3 mA and above 20 mA).

3. With the use of pneumatic signals, it eliminates the need for #line(length: 8em) which could be sources of hazardous power and equipment faults.

4. These are standard signals used for transmission in a control system.

5. A minimum of #line(length: 6.5em) Ω must be present in the loop for HART communication to work. The resistance is required so that the digital HART signal will create enough voltage to be recognized by a control system or HART communicator.

Write your answers here.
1. #ans[Transducer]
2. #ans[Fault / diagnostic current]
3. #ans[Electrical wiring and associated electrical power in the hazardous area]
4. #ans[Standard instrument signals]
5. #ans[230 Ω (commonly specified HART loop minimum)]

II.  Enumeration
- Types of Analog Signals (1-3)
- Types of Digital Signals (4-6)
- Advantages of Using Analog Signals (7-8)
- Advantages of Using Digital Signals (9-10)

Write your answers here.
1. #ans[Voltage (e.g., 0–10 V)]
2. #ans[Current (e.g., 4–20 mA)]
3. #ans[Pneumatic pressure (e.g., 3–15 psi)]
4. #ans[Binary / on–off]
5. #ans[Pulse train]
6. #ans[Binary encoded data / digital bus communication]
7. #ans[Continuous representation of the measured variable]
8. #ans[Simple, direct implementation]
9. #ans[Greater noise immunity and signal integrity]
10. #ans[Supports diagnostics and device identification]

III. True or False. Write T if the statement is true and F if it is false.

#ans[F] 1. A volume control knob is a good example of an instrument that produces a digital signal.

#ans[T] 2. Signal processor accepts the raw electrical signal from a transducer, performs calculations on the signal according to preset values (e.g., range, span), and sends out a new electrical signal suitable for transmitter output.

#ans[T] 3. The 4–20 mA signal is by far the most prevalent analog signal in the process control industry.

#ans[F] 4. A minimum of 200 Ω must be present in the loop for HART communication to work.

#ans[F] 5. FOUNDATION Fieldbus (FF) is a one-way, digital-only communication protocol.
