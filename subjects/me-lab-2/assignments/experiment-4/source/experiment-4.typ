#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 4",
  title: "Technical Report on the Armfield RA4 Air Conditioning Trainer",
)

*I. OBJECTIVES*

1. Identify the principal components of a vapour-compression refrigeration system.
2. Explain the refrigerant cycle and the function of each major component.
3. Record the normal operating pressures and air and coil temperatures of the trainer.
4. Diagnose simulated faults by comparing pressure, temperature, and protection-switch indications with the normal operating baseline.



*Submission basis.* The trainer was not operated for this submission. Accordingly, no normal-condition baseline or simulated-fault readings are available, and no fault is presented as having been observed. The refrigeration-cycle explanation and fault discussion are analytical: they describe the expected effects and the measurements that an operator would use to assess each condition. Any specified switch settings are equipment reference values, not readings taken during a test.

*II. EQUIPMENT AND TECHNICAL OVERVIEW*

The equipment is the Armfield RA4 Air Conditioning Training Unit, Issue 2, February 2021. It is a bench-mounted vapour-compression refrigeration system using R134a refrigerant. The unit has a nominal overall size of 940 mm x 530 mm x 365 mm. The electrical supply and protection arrangement must be checked against the nameplate and the trainer manual before use.

*Major components and their functions*

1. *Hermetic compressor.* The DC-powered compressor raises the pressure and temperature of refrigerant vapor and circulates it through the closed system. It is driven by a three-phase DC speed controller.
2. *Condenser coil and fan.* The condenser rejects heat to the surrounding air. High-pressure refrigerant vapor cools and condenses to liquid as it passes through the coil.
3. *Receiver-drier.* This component stores liquid refrigerant and removes moisture and particulate contamination from the refrigerant circuit. Its sight glass allows the operator to observe refrigerant circulation.
4. *Thermostatic expansion valve (TXV).* The TXV meters liquid refrigerant into the evaporator and regulates flow in response to the sensing bulb at the evaporator outlet.
5. *Evaporator coil.* Low-pressure refrigerant absorbs heat from the air passing over the coil and evaporates.
6. *Evaporator blower.* The centrifugal blower moves air across the evaporator. Its three-speed control changes the air-side operating condition.
7. *Pressure switches and gauges.* The low-, medium-, and high-pressure devices monitor system conditions and operate protection or fan-control functions.
8. *Temperature displays and indicators.* The displays indicate condenser-coil temperature, evaporator air-in temperature, and evaporator air-out temperature. LEDs indicate compressor demand, compressor operation, and pressure-switch or fault status.

*Specified protection-switch values from the trainer brief*

#table(
  columns: 3,
  table.header([Device], [Specified action], [Function]),
  [Low-pressure switch], [Opens at $5 plus.minus 4$ psi; closes at $20 plus.minus 7$ psi], [Low-pressure protection and fault indication],
  [Medium-pressure switch], [Operates at $190 plus.minus 15$ psi; closes at $250 plus.minus 15$ psi], [Condenser-fan control],
  [High-pressure switch], [Opens at 335 psi; closes at 230 psi], [Compressor protection against excessive pressure],
)

These values are specific to the stated trainer configuration. They are not general pressure limits for other refrigeration systems.

*III. OPERATING PRINCIPLE*

The trainer demonstrates the four principal processes of a vapour-compression refrigeration cycle.

#figure(
  block(stroke: 0.8pt, inset: 8pt)[
    #grid(
      columns: (1fr, 0.22fr, 1fr),
      row-gutter: 6pt,
      [#box(width: 100%, stroke: 0.7pt, radius: 3pt, inset: 7pt)[*1. COMPRESSOR* \ Low-pressure vapor enters; high-pressure, high-temperature vapor leaves.]],
      [#align(center)[→]],
      [#box(width: 100%, stroke: 0.7pt, radius: 3pt, inset: 7pt)[*2. CONDENSER* \ Heat is rejected to ambient air; vapor condenses to liquid.]],
      [#align(center)[↑]],
      [],
      [#align(center)[↓]],
      [#box(width: 100%, stroke: 0.7pt, radius: 3pt, inset: 7pt)[*4. EVAPORATOR* \ Refrigerant absorbs heat from the air and evaporates.]],
      [#align(center)[←]],
      [#box(width: 100%, stroke: 0.7pt, radius: 3pt, inset: 7pt)[*3. EXPANSION VALVE* \ Pressure and temperature decrease as refrigerant is metered.]],
    )
  ],
  caption: [Simplified vapour-compression refrigeration cycle. The connecting arrows show the order of the four processes.]
)

1. *Compression:* The compressor receives low-pressure vapor and raises its pressure and temperature.
2. *Heat rejection and condensation:* The condenser transfers heat from the refrigerant to the surrounding air. The refrigerant changes from vapor to liquid.
3. *Expansion:* The TXV meters the liquid refrigerant through a restriction, reducing its pressure and temperature.
4. *Heat absorption and evaporation:* The low-pressure refrigerant absorbs heat from the air in the evaporator and returns to the compressor as vapor.

For an idealized steady cycle, the energy balance is

$ dot(Q)_H = dot(Q)_L + dot(W)_C $

where $dot(Q)_H$ is heat rejected at the condenser, $dot(Q)_L$ is heat absorbed at the evaporator, and $dot(W)_C$ is compressor input. The refrigeration coefficient of performance is

$ "COP"_R = dot(Q)_L / dot(W)_C $

The air-side temperature drop across the evaporator is

$ Delta T_("evap") = T_("air,in") - T_("air,out") $

A larger temperature drop alone does not establish a higher refrigeration capacity. Airflow rate and the air-side heat capacity rate must also be known.

*IV. PROCEDURE*

*A. Normal operation and baseline*

1. Read the trainer manual and confirm that the unit is installed, electrically protected, and in the approved condition for operation.
2. Confirm that Fault Switches 1, 2, and 3 are OFF. Check that the evaporator fan-speed switch is OFF before energizing the unit.
3. Connect the power cable to the specified supply and switch on the main input power.
4. Select the required evaporator fan speed. Observe the Compressor Demand indicator and the compressor start sequence.
5. Allow the trainer to operate in normal mode for five minutes. Record the low-pressure and high-pressure gauge readings, all three temperature displays, fan speed, and pressure-switch status.
6. Record any abnormal sound, vibration, leakage, or unexpected indicator response. Stop the test and inform the instructor if an abnormal condition occurs.

*B. Simulated fault tests*

1. With instructor authorization, activate Fault Switch 1 while the trainer is in normal operation. Record pressure, temperature, and indicator readings at 1, 3, and 5 minutes.
2. Return the trainer to normal mode and allow readings to stabilize. Activate Fault Switch 2 and repeat the observations.
3. Return the trainer to normal mode and allow readings to stabilize. Activate Fault Switch 3 and repeat the observations.
4. After each test, return the fault switch to OFF and restore the normal operating configuration.
5. Do not open the sealed refrigerant circuit, bypass a pressure switch, or alter an electrical protection device.

*V. DATA SHEET*

*1. Normal operation: five-minute baseline*

#table(
  columns: 9,
  table.header([Fan speed], [Time (min)], [LP (psi)], [HP (psi)], [Condenser coil (deg C)], [Air in (deg C)], [Air out (deg C)], [$Delta T_("evap")$ (deg C)], [Switch status L/M/H]),
  [], [0], [], [], [], [], [], [], [],
  [], [5], [], [], [], [], [], [], [],
)

#pagebreak()

*2. Simulated fault conditions*

#table(
  columns: 9,
  table.header([Fault], [Time (min)], [LP (psi)], [HP (psi)], [Condenser coil (deg C)], [Air in (deg C)], [Air out (deg C)], [Switch status L/M/H], [Observed symptom / diagnosis]),
  [1], [1], [], [], [], [], [], [], [],
  [1], [3], [], [], [], [], [], [], [],
  [1], [5], [], [], [], [], [], [], [],
  [2], [1], [], [], [], [], [], [], [],
  [2], [3], [], [], [], [], [], [], [],
  [2], [5], [], [], [], [], [], [], [],
  [3], [1], [], [], [], [], [], [], [],
  [3], [3], [], [], [], [], [], [], [],
  [3], [5], [], [], [], [], [], [], [],
)

*VI. FAULT REFERENCE AND DIAGNOSTIC DISCUSSION*

The fault-injection reference supplied with the assignment identifies the following intended fault categories:

1. *Blocked condenser outlet / high-pressure line restriction.* A restriction in the compressor discharge path impedes refrigerant flow and changes the high-side and low-side operating pressures. Compare gauge response and protection-switch indications with the baseline.
2. *TXV restriction.* Reduced refrigerant metering can starve the evaporator. Examine the low-side pressure, temperature response, and evaporator air-temperature difference. Do not diagnose the fault from one reading alone.
3. *Condenser-fan isolation.* Reduced condenser airflow weakens heat rejection and can cause the high-side pressure and condenser temperature to rise. Observe the high-pressure protection response.

The assignment's fault labels are functional descriptions. Confirm the actual trainer switch-to-fault mapping from the unit's manual before interpreting the results.

*VII. SAFETY AND MAINTENANCE*

1. Operate the trainer only under instructor supervision and within its manual's electrical and thermal limits.
2. Do not expose R134a to temperatures above the manual's stated limit of 50 deg C. Do not open, pierce, vent, or modify the sealed refrigerant circuit.
3. Treat hot surfaces as a burn hazard. The trainer brief gives an approximate maximum component surface temperature of 60 deg C.
4. Disconnect the electrical supply before inspection or maintenance. Electrical and refrigeration repairs must be performed by qualified personnel using proper refrigerant recovery equipment.
5. Test the RCD using the manufacturer's specified procedure and interval. The trainer brief specifies a monthly test using the TEST button.
6. If the unit has been transported on its side or tilted, allow the manual's specified one-hour settling period before starting it.

#pagebreak()

*VIII. CONCLUSION*

The report explains the RA4 trainer's principal components, vapour-compression cycle, operating variables, and diagnostic approach. The expected fault responses can be interpreted by comparing low-side and high-side pressures, temperatures, and protection-switch indications with a verified normal baseline. Since the trainer was not operated, no baseline readings, simulated-fault observations, or confirmed diagnoses are reported. The work is therefore a technical and analytical study rather than a record of completed fault testing.

*IX. REFERENCES*

Armfield. (2021). *RA4 air conditioning training unit: Instruction manual* (Issue 2, February 2021). Armfield Limited.

ASHRAE. (n.d.). *Fundamentals of refrigeration*. #link("https://www.ashrae.org/professional-development/self-directed-learning-group-learning-texts/fundamentals-of-refrigeration")[ASHRAE].
