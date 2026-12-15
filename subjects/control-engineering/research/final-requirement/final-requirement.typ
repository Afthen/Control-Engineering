// Document-wide typography and layout metrics follow Experiment 10.
#let stroke-standard = 1pt
#let inset-standard = 1em
#let radius-standard = 0.5em
#let gutter-standard = 1em

#set page(
  paper: "a4",
  margin: 2cm,
  background: place(
    top + left,
    dx: 1cm,
    dy: 1cm,
    rect(
      width: 100% - 2cm,
      height: 100% - 2cm,
      stroke: 1pt,
    )
  )
)
#set text(font: "Roboto", stretch: 50%, size: 12pt, lang: "en")
#set par(justify: true)
#set heading(numbering: none, outlined: true)
#show heading: set text(size: 12pt, weight: "bold")
#set list(indent: 1.2em, body-indent: 0.45em, spacing: 1em)
#set enum(indent: 1.2em, body-indent: 0.45em, spacing: 1em)
#set figure(gap: 1em)

#let node(title, detail) = block(
  width: 100%,
  above: 0.2em,
  below: 0.2em,
  inset: inset-standard,
  radius: radius-standard,
  stroke: stroke-standard,
  fill: rgb("#f3f6f8"),
)[
  #align(center)[*#title*]
  #align(center)[#detail]
]

#align(center)[
  *Application of Control Engineering Principles in Mechanical Engineering Systems*
  
  *Case Study: Electro-Hydraulic Governing of a Francis Turbine–Generator Unit*
  
  MEENG415/MEENG416 — Control Engineering
  
  Final Research Paper
]

#table(
  columns: 3,
  align: (left + top),
  stroke: 1pt,
  inset: 0.5em,
  [Malgapo, Mark Justin],
  [Eulogio "Amang" Rodriguez Institute of Science and Technology],
  [BSME 4A],
  [Control Engineering],
  [Final Research Paper],
  [December 11, 2026],
)

#set align(left)

= 1. Introduction

Hydroelectric generation converts the gravitational potential energy of stored or flowing water into mechanical shaft power and then electrical power. In a conventional reservoir plant, water is retained at an elevated level and released through an intake and water-conveyance system when generation is required. The reservoir provides an energy buffer: operators can schedule releases and adjust unit output within the limits imposed by available storage, inflow, downstream obligations, hydraulic conditions, and equipment capability. This makes reservoir hydropower dispatchable relative to weather-dependent wind and solar generation, but it does not make it unlimited or continuously available. Drought, seasonal inflow, competing water uses, environmental-flow requirements, maintenance, and reservoir operating rules constrain generation (Koritarov et al., 2013; United Nations Industrial Development Organization [UNIDO] & International Network on Small Hydro Power [INSHP], 2019).

This paper examines the turbine-governing system of a conventional reservoir-based hydroelectric unit equipped with a Francis reaction turbine and a synchronous generator. The focus is the electro-hydraulic feedback system that adjusts the turbine guide-vane opening to regulate the unit's mechanical input. This is a mechanical-engineering application because the control action operates on a coupled hydraulic and rotating mechanical plant: water-column inertia, pressure transients, turbine torque, shaft inertia, and hydraulic actuator dynamics all affect the response. The same physical system also provides a clear application of feedback control, transfer functions, block diagrams, and stability analysis.

The control objective depends on the electrical operating regime. When a unit operates as an isolated generator, its governor regulates rotational speed and therefore electrical frequency. When synchronized to a strong interconnected grid, the grid largely constrains synchronous speed; the governor instead changes mechanical power in response to frequency deviation and power reference commands. The two operating modes are related, but they must not be described as identical control problems (Koritarov et al., 2013).

#pagebreak()

= 2. Objectives

The objectives of this research are to:

- describe the energy-conversion path and principal mechanical components of a reservoir-based Francis hydroelectric unit;
- explain the function of the turbine governor, sensors, controller, hydraulic servomotor, and wicket gates;
- distinguish open-loop operation from closed-loop governing and distinguish islanded speed regulation from grid-connected power/frequency response;
- develop a simplified small-signal model using representative transfer functions for the governor actuator, hydraulic turbine, and generator-load dynamics;
- identify the main factors affecting stability, transient response, efficiency, and operational reliability; and
- recommend control and maintenance practices that respect hydraulic and mechanical operating limits.

= 3. System Description

== 3.1 Energy conversion and main components

The reservoir establishes an upstream water level. Water passes through an intake structure, trash rack, and usually a main inlet valve before entering the penstock. The penstock conveys pressurized water to the turbine spiral casing. In a Francis turbine, the stay vanes and adjustable wicket gates distribute and regulate the flow entering the runner. The runner extracts energy from the water through a combination of pressure and velocity changes. The rotating runner drives a shaft connected to a synchronous generator. Water leaves the runner through the draft tube and returns to the tailrace. The generator converts shaft power into electrical power for the plant bus and, when synchronized, the grid.

A Francis turbine is a reaction turbine and is commonly selected for medium-head applications. The UNIDO/INSHP guideline gives an indicative applicable head range of 20–500 m for Francis turbines in its small-hydropower design context; actual selection must be based on the project's head range, discharge, speed, efficiency, cavitation performance, and operating requirements rather than this range alone (UNIDO & INSHP, 2019). The guide vanes are especially important to governing because changing their opening changes the flow admitted to the runner and therefore the turbine torque and mechanical power.

#figure(
  block(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
    #align(center)[*Simplified energy-conversion path*]
    #node("Reservoir", "Stored water at elevation; finite energy inventory")
    #align(center)[↓]
    #node("Intake and penstock", "Water conveyance; head losses and water-column inertia")
    #align(center)[↓]
    #node("Francis turbine", "Wicket gates regulate flow; runner develops shaft torque")
    #align(center)[↓]
    #node("Shaft and synchronous generator", "Mechanical power converted to electrical power")
    #align(center)[↓]
    #node("Switchyard and grid / local load", "Electrical output delivered subject to synchronization and dispatch")
    #align(center)[#text(style: "italic")[Water exits through the draft tube to the tailrace; this return path is omitted from the energy-conversion chain.]]
  ],
  caption: [Functional path of a conventional reservoir-based Francis hydroelectric unit.]
)

The hydraulic power available at the turbine is approximated by

$P_h = rho g Q H_n,$

where $rho$ is water density, $g$ is gravitational acceleration, $Q$ is volumetric flow rate, and $H_n$ is net head after hydraulic losses. The electrical output can be estimated as

$P_e = rho g Q H_n eta_t eta_g,$

where $eta_t$ and $eta_g$ are turbine and generator efficiencies. These expressions are steady-state energy relationships; they do not by themselves describe transient governor behavior. During a disturbance, flow and head cannot change instantaneously because the water column has inertia and the conduit has hydraulic compliance. Detailed Francis-turbine models may also include penstock elasticity, water compressibility, surge-tank dynamics, and distributor-actuator position control (Pennacchi et al., 2012).

== 3.2 Turbine-governing equipment

A modern electro-hydraulic governor typically contains a speed or frequency measurement channel, a controller, a hydraulic power unit, a pilot or proportional valve, a servomotor, and mechanical linkages to the wicket gates. The controller compares a reference with the measured variable and calculates a gate-position command. The hydraulic servo supplies the force needed to move the guide-vane mechanism against hydraulic loading. Gate-position feedback may be used in an inner actuator loop, while speed/frequency or power feedback closes the outer governing loop. UNIDO/INSHP (2019) describes microcomputer-based governor control with parallel PID structure and auxiliary functions such as frequency tracking for synchronization, fault detection, manual/automatic transfer, and partial fault tolerance.

The guide vanes are not simply an on/off valve. Their opening is constrained by minimum and maximum positions, opening and closing rates, turbine operating maps, cavitation limits, vibration zones, and water-hammer considerations. A fast gate movement may improve the immediate response but can create unacceptable pressure transients in the waterway. The governor therefore operates within rate and position limits rather than commanding arbitrary changes.

= 4. Control Engineering Principles

== 4.1 Open-loop and closed-loop control

In open-loop operation, a gate command is issued without correcting it from the measured speed, frequency, or power response. For example, an operator could command a predetermined wicket-gate opening based on an expected load. This may be adequate for a limited manual procedure or a steady operating point, but it cannot automatically reject an unexpected load change, head variation, or modeling error. The resulting speed and power depend on the actual hydraulic and electrical conditions.

In closed-loop governing, the controller continuously compares the measured output with a reference. The error drives the controller and hydraulic actuator, which changes gate opening and turbine torque. The resulting speed, frequency, or power is measured again. This feedback compensates for disturbances and variations in the plant, provided that sensors, actuator authority, tuning, and operating limits are adequate.

== 4.2 Feedback architecture and operating modes

For an islanded unit, the controlled variable is generator speed (and therefore frequency). A load increase initially raises electrical torque above turbine torque, causing the rotor to decelerate. The governor detects the speed decrease and opens the wicket gates, increasing water flow and turbine torque. The generator accelerates toward the reference speed. A load decrease produces the opposite response. In this mode, the governor's speed-control loop directly regulates the unit frequency.

For a grid-connected synchronous unit, the electrical network fixes the steady synchronous speed according to grid frequency and machine pole count. A local governor does not independently set the grid frequency. Instead, primary frequency response uses droop: a fall in measured grid frequency causes the governor to increase the unit's mechanical-power command, subject to available headroom and water constraints. A rise in frequency causes the unit to reduce mechanical power. Secondary control, such as automatic generation control or a plant-level power controller, can adjust the reference to restore scheduled output or help return system frequency toward nominal. The excitation system, not the turbine governor, primarily regulates generator terminal voltage and reactive power (Koritarov et al., 2013). Recent hydroelectric microgrid research also treats hydro units as controllable sources that compensate for load and photovoltaic-output disturbances, illustrating the role of hydro generation in frequency support (Wang et al., 2024).

== 4.3 Simplified transfer-function model

A transfer function relates the Laplace transform of an output deviation to an input deviation under zero initial conditions. For control design, hydro-turbine models are commonly linearized around a steady operating point. Their parameters therefore describe small deviations near that operating condition; they should not be treated as globally valid nonlinear equations. Koritarov et al. (2013) emphasize that linear hydro models are suitable for small-signal studies and that water-column time constants vary with loading. A new operating point may require updated model parameters.

A simplified actuator model is a first-order lag:

#align(center)[$ G_y(s) = frac(Delta Y(s), U(s)) = frac(1, T_y s + 1), $]

where $U(s)$ is the governor's normalized command, $Delta Y(s)$ is the wicket-gate position deviation, and $T_y$ is an effective servomotor/actuator time constant. This approximation ignores explicit rate and position saturation; a practical implementation must include those limits.

For a rigid-water-column approximation, the classical linearized penstock/turbine relationship used in hydro-governor simulation is

#align(center)[$ G_t(s) = frac(Delta P_m(s), Delta Y(s)) = frac(1 - T_(w, "lin") s, 1 + (T_(w, "lin")/2)s), $]

where $Delta P_m$ is the per-unit mechanical-power deviation and $T_(w, "lin")$ is the water starting-time constant linearized at the selected operating point. The numerator has a right-half-plane zero, so the simplified model is non-minimum-phase: immediately after a gate movement, the water-column response can initially oppose the eventual steady-state power change. This inverse response is a consequence of water inertia and is one reason hydro governors cannot be tuned as though the turbine were a static gain (Koritarov et al., 2013).

For the rigid-water-column approximation, the operating-point water starting time can be estimated as

#align(center)[$ T_(w, "lin") approx frac(L Q_0, g_v A H_0), $]

where $L$ is the centreline length of the waterway from the forebay (or surge tank, if present) through the penstock, scroll casing, and draft tube; $Q_0$ is the initial turbine flow rate; $A$ is the penstock cross-sectional area; $H_0$ is the initial net hydraulic head; and $g_v$ is gravitational acceleration. With SI units, this expression gives the operating-point value $T_(w, "lin")$ in seconds. In the Argonne report's per-unit convention, the base water time constant $T_w$ is calculated using base flow and base net head, then adjusted for the operating point using $T_(w, "lin") = T_w Q_0/H_0$, where the latter $Q_0$ and $H_0$ are per-unit flow and head. The value therefore changes with loading and should be recalculated when the operating point changes (Koritarov et al., 2013).

This lumped model is not sufficient for every waterway. The pressure-wave travel time is approximately $T_e = L/a$, where $a$ is the pressure-wave velocity. When wave travel time approaches roughly one-quarter of the water starting time, reflected pressure waves become significant and the classical lumped $T_w$ model should not be used alone; penstock elasticity, water compressibility, and surge-tank dynamics may need explicit representation (Koritarov et al., 2013; IEEE, 2011).

For the rotating unit, a per-unit swing equation is

#align(center)[$ 2 H frac(d Delta omega, d t) = Delta P_m - Delta P_e - D Delta omega, $]

or, in the Laplace domain,

#align(center)[$ G_g(s) = frac(Delta Omega(s), Delta P_m(s) - Delta P_e(s)) = frac(1, 2 H s + D), $]

where $H$ is the combined turbine-generator inertia constant in seconds on the selected machine base, $D$ is an equivalent damping/load-frequency coefficient, $Delta P_e$ is the electrical power delivered by the generator to the network or islanded load, and $Delta omega$ is per-unit rotor-speed deviation. A positive increase in electrical demand appears as an increase in the electrical-power term opposing mechanical input. The equation uses the common per-unit swing-equation convention; the precise damping representation depends on the generator and load model.

A proportional-integral controller is used here as a teaching representation:

#align(center)[$ G_c(s) = K_p + frac(K_i, s), $]

where $K_p$ and $K_i$ are the proportional and integral gains. This is not a claim that every hydro plant uses a PI controller; published hydro-governor models include different combinations of droop, lead-lag compensation, filtering, PID action, feedback, and nonlinear limits (Koritarov et al., 2013).

For the islanded speed-control case, assume negative unity feedback and define the forward-path loop gain as

#align(center)[$ L(s) = G_c(s) G_y(s) G_t(s) G_g(s). $]

The reference-to-speed closed-loop transfer function is

#align(center)[$ T_(omega r)(s) = frac(Delta Omega(s), Delta Omega_r(s)) = frac(L(s), 1 + L(s)), $]

while the transfer function from an electrical-power disturbance to speed is

#align(center)[$ T_(omega P_e)(s) = frac(Delta Omega(s), Delta P_e(s)) = -frac(G_g(s), 1 + L(s)). $]

The characteristic equation is $1 + L(s) = 0$. For this local linear model, asymptotic closed-loop stability requires every characteristic root (closed-loop pole) to lie in the left half of the complex $s$-plane. Pole locations depend on controller gains and the actuator, water-column, turbine, and generator parameters. This criterion does not prove safe nonlinear operation during large load rejection, gate saturation, or water-hammer events.

The generator swing block $G_g(s)$ belongs to the islanded frequency-response model above. It must not be carried unchanged into a strong-grid model as though the unit independently sets grid frequency. In grid-connected primary control, a simplified droop command is $Delta P_c(s) = Delta P_r(s) - Delta omega_g(s)/R$, where $R$ is permanent speed droop and $Delta omega_g$ is the measured per-unit grid-frequency deviation. The grid/network determines the frequency response; the governor changes the unit's mechanical-power contribution. A detailed grid-connected stability model must include an appropriate network or equivalent-system model.

A practical hydro governor may include droop compensation, derivative filtering, transient compensation, deadband, gate limits, anti-windup, and additional feedback paths. The PIDGOV family of models documented by Koritarov et al. (2013) includes electro-hydraulic controller terms, gate servo dynamics, water time constant, turbine damping, and gate-position or electrical-power feedback. The simplified PI expression here is therefore a teaching model, not a claim that every plant uses this exact controller.

For an islanded unit, the conceptual loop is formed by the controller, actuator, turbine, and generator, with speed feedback and electrical load as a disturbance. For a grid-connected unit, the same turbine and actuator dynamics remain, but the primary-control input includes frequency deviation through permanent droop, while the grid and other generators determine the system frequency response. A plant-level power reference may be added as a separate input.

== 4.4 Block-diagram representation

The two operating modes require different outer-loop interpretations. The diagrams below separate the islanded generator-speed loop from grid-connected droop response rather than treating them as one interchangeable feedback system.

#figure(
  block(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
    #align(center)[*Islanded operation — speed/frequency regulation*]
    #node("Speed reference and summing junction", "Error: Δω_ref − measured Δω")
    #align(center)[↓]
    #node("PI governor controller", "G_c(s); controller output is subject to limits")
    #align(center)[↓]
    #node("Hydraulic servo and wicket gates", "G_y(s); position and rate limits")
    #align(center)[↓]
    #node("Penstock and Francis turbine", "G_t(s); water inertia and inverse response")
    #align(center)[↓]
    #node("Synchronous generator", "G_g(s); ΔP_m − ΔP_e drives rotor acceleration")
    #align(center)[↓]
    #node("Measured rotor speed / frequency", "↶ Negative speed feedback: measured Δω returns to the summing junction")
    #align(center)[#text(style: "italic")[Electrical load change ΔP_e enters at the generator power-balance summing point.]]
  ],
  caption: [Simplified islanded speed-control loop. The generator swing dynamics are part of the controlled plant.]
)

#figure(
  block(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
    #align(center)[*Grid-connected operation — primary frequency response*]
    #node("Power reference and droop summing junction", "Governor command includes −Δω_grid / R")
    #align(center)[↓]
    #node("Governor controller and hydraulic servo", "Control compensation and gate-rate / position limits")
    #align(center)[↓]
    #node("Wicket gates and Francis turbine", "Water flow is adjusted to change turbine torque")
    #align(center)[↓]
    #node("Mechanical-power response", "ΔP_m changes the unit's active-power contribution")
    #align(center)[↓]
    #node("Synchronous generator and interconnected grid", "Grid/network dynamics determine the frequency response")
    #align(center)[↺ #text(style: "italic")[Measured grid-frequency deviation returns through the permanent-droop characteristic.]]
  ],
  caption: [Simplified grid-connected governor droop response. The network, not an individual unit, determines system frequency.]
)

== 4.5 Stability and transient response

A stable governing system produces bounded responses that settle after a bounded disturbance. In practical terms, a load change should not cause sustained speed or frequency oscillations, excessive gate hunting, or repeated pressure surges. The response should be fast enough to support the electrical system but not so aggressive that waterway transients, mechanical stress, or turbine operating limits are violated.

Stability depends on the combined dynamics of the controller, actuator, water column, turbine, generator inertia, and electrical network. Increasing controller gain may reduce the initial error but can also increase overshoot and oscillation. Integral action can eliminate steady-state error in an islanded speed-control loop, but excessive integral gain may cause slow oscillations or windup when the gate reaches a limit. Derivative action can add damping but amplifies measurement noise unless filtered. Droop provides a proportional relationship between frequency deviation and power response and supports stable sharing among multiple grid-connected generating units.

The water-column transfer function contains a non-minimum-phase zero, while the actuator and generator add lag. The lumped water-column approximation also omits reflected pressure waves; for a long waterway, the wave travel time must be compared with the water starting time. These features limit how aggressively the governor can be tuned. More detailed Francis-turbine studies model penstock elasticity, water compressibility, surge tanks, and servo-actuator loops; Pennacchi et al. (2012) validated a detailed numerical model against measurements from a 75 MW Francis unit. Such work demonstrates why a simple transfer-function model is useful for explaining principles but insufficient for final plant-specific tuning. Stability should be assessed using an identified plant model, operating-point data, time-domain disturbance tests, and appropriate small-signal or nonlinear analysis.

= 5. Practical Application

== 5.1 Performance and efficiency

The governor allows the unit to follow dispatch commands and respond to load or grid-frequency changes by adjusting the guide-vane opening. In an islanded system, this supports frequency regulation. In a grid-connected system, droop response contributes to primary frequency control, while slower supervisory control can schedule active power. Proper control keeps the turbine near an efficient operating region while respecting head, flow, and power limits. It does not guarantee operation at peak efficiency under every condition: the best operating point shifts with net head, discharge, tailwater level, and turbine characteristics.

== 5.2 Reliability and protection

The governor improves reliability by coordinating sensor feedback, actuator movement, gate limits, and fault handling. Reliability also depends on the mechanical condition of the hydraulic power unit, servomotor seals, linkages, guide-vane bearings, speed sensors, position transducers, and control electronics. Periodic testing should verify sensor calibration, actuator response, gate travel, rate limits, emergency shutdown logic, and the integrity of feedback signals. The control system should provide a defined safe response to loss of sensor signal, low hydraulic pressure, controller fault, or abnormal vibration.

Gate movement must be coordinated with waterway pressure constraints. Rapid closure can create water hammer and high pressure, while excessively slow closure may allow overspeed after load rejection. The governing design therefore balances generator overspeed protection, pressure-transient limits, and mechanical loading. UNIDO/INSHP (2019) includes requirements for governor operating capacity and auxiliary functions, while modern dynamic models represent gate position and velocity limits explicitly. IEEE Std 1207-2011 likewise addresses the application of hydroelectric turbine governing systems and their influence on unit and power-system dynamic performance (Institute of Electrical and Electronics Engineers [IEEE], 2011).

== 5.3 Operational constraints of reservoir hydropower

Reservoir storage makes generation dispatchable, but water remains a limited resource. Long-term output is constrained by inflow, reservoir elevation, evaporation, sedimentation, downstream environmental flows, irrigation and municipal demand, flood-control rules, and drought risk. A governor can regulate the turbine within the available hydraulic envelope; it cannot create additional stored energy. Reservoir scheduling and unit governing therefore operate at different timescales: reservoir management allocates water over hours to seasons, while the governor responds to disturbances over seconds to minutes.

= 6. Conclusion and Recommendations

The Francis turbine-governor system is a clear mechanical-engineering application of feedback control. The reservoir and waterway supply hydraulic energy; the wicket gates regulate flow to the runner; the runner and shaft transmit torque to the synchronous generator; and the electro-hydraulic governor adjusts gate position using measured speed, frequency, or power-related feedback. The plant's response is shaped by fluid inertia, turbine characteristics, actuator lag, generator inertia, and electrical loading.

Closed-loop governing is essential for automatic disturbance rejection. In islanded operation, the governor regulates unit speed and frequency. In grid-connected operation, the grid constrains synchronous speed, while droop control changes mechanical power in response to frequency deviations and plant-level controls adjust the power reference. These operating modes must be distinguished when describing the control objective.

The simplified transfer functions in this paper explain the principal dynamics but are local linear approximations. The hydraulic turbine's inverse response, actuator limits, changing head, nonlinear turbine characteristics, and waterway pressure transients make tuning a coupled engineering problem. A real plant requires validated operating-point data and a model appropriate to its penstock, surge tank, turbine, generator, and grid connection.

The following recommendations are made:

- use a validated turbine-governor model and update its parameters for materially different operating points;
- tune governor gains with explicit attention to water starting time, actuator lag, droop, gate-rate limits, and pressure-transient constraints;
- maintain independent protection for overspeed, abnormal pressure, vibration, and loss of control signals;
- trend gate position, hydraulic pressure, speed/frequency, power, vibration, and actuator condition to identify degradation; and
- coordinate short-term governor response with longer-term reservoir scheduling and environmental/downstream water requirements.

Reservoir-based hydroelectric generation is therefore a controllable renewable resource, but its sustainable and reliable operation depends on both sound control engineering and responsible water-resource management.

#pagebreak()
= References

#set par(spacing: 1em)

#par(first-line-indent: 0pt, hanging-indent: 1em)[
Koritarov, V., Guzowski, L., Feltes, J., Kazachkov, Y., Lam, B., Grande-Moran, C., Thomann, G., Eng, L., Trouille, B., & Donalek, P. (2013). *Review of existing hydroelectric turbine-governor simulation models* (ANL/DIS-13/05). Argonne National Laboratory. #link("https://www.osti.gov/biblio/1098022")[https://www.osti.gov/biblio/1098022]
]

#par(first-line-indent: 0pt, hanging-indent: 1em)[
Pennacchi, P., Chatterton, S., & Vania, A. (2012). Modeling of the dynamic response of a Francis turbine. *Mechanical Systems and Signal Processing, 29*, 107–119. #link("https://doi.org/10.1016/j.ymssp.2011.05.012")[https://doi.org/10.1016/j.ymssp.2011.05.012]
]

#par(first-line-indent: 0pt, hanging-indent: 1em)[
United Nations Industrial Development Organization, & International Network on Small Hydro Power. (2019). *Technical guidelines for the development of small hydropower plants: Design, Part 6-1—Hydraulic machinery and turbine generator* (SHP/TG 002-6-1: 2019). UNIDO. #link("https://www.unido.org/sites/default/files/files/2019-12/P6-1_DES_002-6-1.pdf")[https://www.unido.org/sites/default/files/files/2019-12/P6-1_DES_002-6-1.pdf]
]

#par(first-line-indent: 0pt, hanging-indent: 1em)[
Institute of Electrical and Electronics Engineers. (2011). *IEEE guide for the application of turbine governing systems for hydroelectric generating units* (IEEE Std 1207-2011). IEEE. (The IEEE Standards Association currently lists this edition as inactive-reserved.) #link("https://standards.ieee.org/ieee/1207/4781/")[https://standards.ieee.org/ieee/1207/4781/]
]

#par(first-line-indent: 0pt, hanging-indent: 1em)[
Wang, E., Yuan, L., Zeng, F., Liu, X., Liu, J., Sun, L., & Zhuang, M. (2024). Load frequency optimal control of the hydropower-photovoltaic hybrid microgrid system based on the off-policy integral reinforcement learning algorithm. *Frontiers in Energy Research, 12*, 1464722. #link("https://doi.org/10.3389/fenrg.2024.1464722")[https://doi.org/10.3389/fenrg.2024.1464722]
]
