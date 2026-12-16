#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 7",
  title: "How to Run a Boiler: Operation, Safety, and Maintenance",
)

*I. OBJECTIVES*

1. Identify the principal parts and auxiliary equipment of a fire-tube boiler.
2. Explain the basic operating cycle and the purpose of boiler controls and safety devices.
3. Enumerate safe operating practices and actions that must be avoided.
4. Classify common boiler types and distinguish their construction and applications.
5. Prepare a practical daily, weekly, monthly, and annual inspection and maintenance checklist.

*II. THEORY*

A boiler is a closed pressure-containing vessel in which water is heated to produce hot water or steam for an external application. In a fire-tube boiler, hot combustion gases pass through tubes surrounded by water. In a water-tube boiler, water flows inside tubes and hot gases pass around them.

Boiler operation requires control of water level, pressure, combustion, feedwater, fuel supply, draft, and heat transfer. Pressure controls regulate firing to meet steam demand. Independent protective devices, including low-water protection and pressure-relief devices, protect the boiler when normal control is insufficient.

*III. APPARATUS / EQUIPMENT*

EARIST fire-tube boiler and its associated feedwater, fuel, combustion, steam, control, and safety systems.

*IV. PRINCIPAL BOILER PARTS AND THEIR IMPORTANCE*

1. *Boiler shell.* The pressure-containing outer vessel. It encloses the water and steam spaces and must withstand the design pressure and temperature.
2. *Furnace / firebox.* The combustion chamber in which fuel is burned and heat is released.
3. *Fire tubes.* Tubes carrying hot combustion gases through the surrounding water. Their surfaces transfer heat to the water.
4. *Water space.* The volume containing boiler water. Adequate water coverage is necessary to cool the heating surfaces.
5. *Steam space.* The space above the water level in which steam separates from the water.
6. *Steam outlet / stop valve.* Controls the delivery of steam from the boiler to the connected system.
7. *Feedwater pump.* Supplies water to the boiler against the operating pressure.
8. *Feed check valve.* Controls feedwater entry and prevents reverse flow toward the feedwater line.
9. *Water-level gauge glass.* Provides a visible indication of boiler water level.
10. *Low-water cut-off.* Initiates protective action when water level falls below the permitted operating range.
11. *Pressure gauge.* Indicates the boiler pressure for the operator.
12. *Pressure controller.* Starts and stops or modulates firing in response to the pressure demand.
13. *Safety valve.* Automatically releases steam if pressure reaches its set limit. It must never be isolated, obstructed, or adjusted by an unauthorized person.
14. *Blowdown connection and valve.* Permit removal of boiler water and settled solids under the approved blowdown procedure.
15. *Burner.* Mixes and delivers fuel and combustion air to produce a controlled flame.
16. *Fuel supply system.* Stores, filters, regulates, and delivers fuel to the burner.
17. *Air fan / draft system.* Supplies combustion air and supports the movement of combustion products through the boiler.
18. *Chimney / stack.* Discharges combustion products to the atmosphere at a suitable location.
19. *Manhole and handholes.* Provide access for inspection and cleaning when the boiler is safely shut down and prepared.
20. *Insulation and refractory.* Reduce heat loss and protect the boiler structure from high temperatures.

*V. BASIC OPERATING SEQUENCE*

Start-up, firing, shutdown, blowdown, and isolation must follow the boiler manufacturer's instructions and the site's approved operating procedure. These tasks are carried out by an authorized operator.

1. Before operation, the authorized operator checks the boiler log, water level, feedwater supply, fuel system, burner condition, ventilation, gauges, alarms, and protective devices.
2. The operator confirms that the boiler is in the approved operating condition and that no lockout, maintenance tag, alarm, or unsafe condition prevents start-up.
3. The burner control system carries out its required pre-start checks and ignition sequence.
4. The boiler heats the water and produces steam. The pressure controller regulates firing to maintain the required operating pressure.
5. As steam demand changes, the controller adjusts firing or cycles the burner within the manufacturer's operating limits.
6. The operator monitors pressure, water level, flame condition, feedwater, fuel supply, and alarms throughout operation.
7. Shutdown is performed using the approved sequence. The steam, fuel, and feedwater systems are placed in the required condition without defeating protective controls.
8. Before inspection or maintenance, the boiler is isolated from all energy and fluid sources, depressurized, cooled, drained where required, and verified safe under the site's isolation procedure.

*VI. SET-UP OF APPARATUS*

*Front view*

#box(width: 100%, stroke: 0.7pt, inset: 8pt)[
  #align(center)[*EARIST FIRE-TUBE BOILER*]
  #grid(columns: (1fr, 1fr, 1fr), gutter: 6pt,
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Steam pressure gauge]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Steam space / shell]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Safety valve]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Water-level gauge]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Furnace / firebox]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Main steam stop valve]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Burner assembly]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Feedwater connection]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Blowdown valve]],
  )
]

*Rear view*

#box(width: 100%, stroke: 0.7pt, inset: 8pt)[
  #align(center)[*REAR OF BOILER*]
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Rear tube sheet / tube ends]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Rear access cover]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Flue-gas passage]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Chimney / stack connection]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Inspection access]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Drain / blowdown connection]],
  )
]

*Side view*

#box(width: 100%, stroke: 0.7pt, inset: 8pt)[
  #align(center)[*SIDE ELEVATION*]
  #grid(columns: (1fr, 1fr, 1fr), gutter: 6pt,
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Steam space]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Boiler shell]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Safety valve]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Water space]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Fire tubes]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Steam outlet]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Furnace / firebox]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Burner]],
    [#box(width: 100%, stroke: 0.6pt, inset: 5pt)[Feedwater inlet]],
  )
]

*VII. DO'S AND DON'TS IN BOILER OPERATION*

*Do*

1. Allow only trained and authorized personnel to operate the boiler.
2. Follow the boiler manual, operating log, and written operating procedure.
3. Maintain water level, pressure, temperature, and combustion within the manufacturer's limits.
4. Check gauges, alarms, interlocks, flame condition, and protective devices as required.
5. Keep the boiler room clean, dry, ventilated, and free from unnecessary combustible materials.
6. Record operating readings, alarms, inspections, maintenance, and abnormal events.
7. Report leaks, unusual noise, vibration, smoke, odor, unstable flame, or abnormal pressure immediately.
8. Use the approved lockout, isolation, depressurization, and verification procedure before maintenance.
9. Keep access to emergency exits, shutoff controls, and safety-valve discharge paths clear.
10. Use suitable personal protective equipment and follow the site's emergency plan.

*Don't*

1. Do not operate a boiler with an unsafe or uncertain water level.
2. Do not bypass, disable, plug, or adjust a safety device without authorized engineering control.
3. Do not exceed the boiler's maximum allowable working pressure or operating limits.
4. Do not open a manhole, handhole, valve, fitting, or inspection port while the boiler is pressurized or hot.
5. Do not repair or tighten a leaking pressurized connection.
6. Do not add cold water rapidly to an overheated or low-water boiler.
7. Do not leave an abnormal alarm or protective trip unresolved.
8. Do not store fuel, chemicals, or unrelated combustible materials in unsafe locations in the boiler room.
9. Do not perform internal work until positive isolation and a safe zero-energy condition have been verified.
10. Do not allow untrained persons to enter restricted boiler areas or operate the equipment.

*VIII. CLASSIFICATION OF BOILERS*

*1. According to the contents of the tubes*

- *Fire-tube boiler:* Hot gases flow inside tubes while water surrounds them. Common examples include horizontal return tubular and packaged fire-tube boilers. They are commonly used for moderate steam capacities and pressures.
- *Water-tube boiler:* Water flows inside tubes while hot gases pass around them. These boilers are suited to higher pressures and larger steam-generation duties.

*2. According to furnace position*

- *Internally fired boiler:* The furnace is located within the boiler shell or pressure-containing structure.
- *Externally fired boiler:* The furnace is separate from the boiler shell or arranged outside the main pressure vessel.

*3. According to water circulation*

- *Natural-circulation boiler:* Water circulation is driven mainly by density differences between hotter and cooler fluid.
- *Forced-circulation boiler:* A pump drives circulation through the heating circuits.

*4. According to steam pressure*

- *Low-pressure boiler:* Designed for lower-pressure service within the applicable code classification.
- *High-pressure boiler:* Designed for higher-pressure service and subject to the corresponding design, inspection, and operating requirements.

Pressure limits used to classify boilers vary by governing code. Any numerical boundary should therefore be identified with its applicable standard.

*5. According to use*

- *Stationary boiler:* Installed at a fixed plant or facility.
- *Portable boiler:* Designed to be moved between locations.
- *Locomotive boiler:* Designed for railway traction service.
- *Marine boiler:* Designed for shipboard service.

*6. According to heat source or fuel*

Boilers may be fired by solid, liquid, or gaseous fuels, heated electrically, or supplied by waste heat from another process. The heat source affects the furnace, burner, controls, emissions, and maintenance requirements.

*Comparison of fire-tube and water-tube boilers*

#table(
  columns: 3,
  table.header([Characteristic], [Fire-tube boiler], [Water-tube boiler]),
  [Fluid inside tubes], [Hot combustion gas], [Water and steam],
  [Water location], [Around the tubes], [Inside the tubes],
  [Typical application], [Moderate capacity and pressure duties], [Higher pressure and larger capacity duties],
  [Water content], [Generally larger water inventory], [Generally smaller water inventory in the heated tubes],
  [Heat-transfer arrangement], [Gas-to-water through tube walls], [Gas-to-water through tube walls],
)

*IX. BOILER ROOM ENTRY AND LOCATION*

*1. What should an engineer do first when entering a boiler room? Why?*

Pause at the entrance and assess the condition of the room before approaching the boiler or touching any control. Check for visible alarms, unusual noise, smoke, abnormal heat, water or steam leakage, fuel odor, poor ventilation, and signs of flooding. Review the operating log and confirm that entry is authorized and the required protective equipment is available. If a suspected gas leak, major steam leak, fire, or other immediate danger is detected, do not enter; withdraw, warn others, and follow the site's emergency procedure. This first assessment helps prevent exposure to pressure, heat, combustion, electrical, and fuel hazards.

*2. Where should a boiler be located? Why?*

A boiler should be installed in a purpose-designed boiler room or plant area that complies with the applicable building, fire, pressure-equipment, and environmental requirements. The location should provide:

1. Adequate ventilation and combustion-air supply.
2. Safe discharge of flue gases through a properly designed stack.
3. Suitable access for operation, inspection, cleaning, and replacement of components.
4. Clear routes to emergency exits and emergency shutoff controls.
5. Appropriate drainage and protection against flooding.
6. Separation from occupied areas and ignition-sensitive storage where required by the risk assessment and applicable code.
7. Adequate floor loading, foundations, lighting, and working clearances.
8. Safe routing and isolation of fuel, feedwater, steam, electrical, and blowdown connections.

The final location must be approved against the boiler manufacturer's installation requirements and the governing local regulations. There is no single separation distance that applies to every boiler installation.

*X. MAINTENANCE SCHEDULE AND CHECKLIST*

The schedule below is a planning checklist. The manufacturer's manual, competent-person examination scheme, water-treatment program, local regulations, and site risk assessment determine the actual inspection and service intervals. Work on pressure parts, burners, safety valves, and electrical controls must be performed by qualified personnel.

#table(
  columns: 3,
  table.header([Frequency], [Inspection / maintenance item], [Record / acceptance evidence]),
  [Daily], [Check water level, pressure, temperature, feedwater supply, fuel condition, flame appearance, and operating indicators.], [Readings within approved limits; no unresolved alarm or abnormal condition.],
  [Daily], [Inspect accessible areas for water, steam, fuel, and flue-gas leaks; check unusual sound, vibration, odor, or overheating.], [No visible leak or abnormal operating condition; defects reported.],
  [Daily], [Check boiler-room ventilation, housekeeping, access, and emergency routes.], [Room clean, ventilated, and access unobstructed.],
  [Daily], [Complete the operating log and record trips, alarms, and corrective actions.], [Dated and signed operating record.],
  [Weekly], [Review trends in pressure, water level, fuel use, feedwater quality, and operating hours.], [Trends reviewed; unusual changes investigated.],
  [Weekly], [Inspect accessible burner, fan, linkage, and external piping for dirt, damage, or looseness.], [Condition recorded; repairs assigned to qualified personnel.],
  [Weekly], [Review water-treatment records and any required sampling results.], [Results within the water-treatment program's limits.],
  [Monthly], [Inspect accessible insulation, refractory, supports, valves, gauges, and pipework for deterioration.], [Defects recorded and assessed.],
  [Monthly], [Check alarms, interlocks, low-water protection, and control functions using the manufacturer's approved test procedure.], [Functional test documented by authorized personnel.],
  [Monthly], [Inspect the fuel train, ventilation openings, and combustion-air path.], [No obstruction, leakage, or damage.],
  [Annually], [Arrange the required internal and external examination by a competent person, as required by the applicable inspection scheme.], [Current examination report and action list.],
  [Annually], [Service burner, combustion controls, and safety devices according to manufacturer instructions.], [Service record, test results, and calibrated instruments where applicable.],
  [Annually], [Inspect pressure parts, tubes, refractory, stack, feedwater equipment, and water-treatment performance.], [Inspection findings and approved repair records.],
  [Annually], [Review operating procedures, emergency plan, operator training, and maintenance history.], [Updated documents and training records.],
)

*XI. CONCLUSION AND RECOMMENDATION*

Safe boiler operation depends on the coordinated function of the pressure vessel, furnace and heat-transfer surfaces, feedwater system, burner, controls, and independent protective devices. The operator must maintain water level and pressure within the manufacturer's limits, monitor combustion and feedwater conditions, and respond to abnormal indications before they develop into unsafe operation. Fire-tube and water-tube boilers differ in which fluid passes through the tubes, affecting their construction and typical pressure and capacity ranges. A maintenance schedule is effective only when inspections and functional tests are recorded, defects are assigned for correction, and pressure-part or safety-device work is handled by qualified personnel.

*XII. REFERENCES*

Health and Safety Executive. (2011, updated 2021). *Safe management of industrial steam and hot water boilers* (INDG436). #link("https://www.hse.gov.uk/pubns/indg436.htm")[HSE].

Combustion Engineering Association. (2024). *Guidance on safe operation of steam boilers* (BG01, Edition 2.5). #link("https://cea.org.uk/wp-content/uploads/2024/09/BG01-Edition-2.5-Apr-2024.pdf")[CEA].

Occupational Safety and Health Administration. (n.d.). *Boiler safety*. #link("https://www.osha.gov/sites/default/files/2018-12/mod_7_boiler_safety2.pptx")[OSHA training material].
