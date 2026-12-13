// Centralized layout controls — edit these values to adjust the document consistently.
// Oklch palette tuned for white paper: subtle, distinct fills and dark readable text.
#let color-flash-bg = color.oklch(94%, 0.045, 245deg)
#let color-flash-text = color.oklch(40%, 0.12, 245deg)
#let color-fire-bg = color.oklch(94%, 0.055, 75deg)
#let color-fire-text = color.oklch(40%, 0.13, 55deg)
#let color-blue-bg = color.oklch(94%, 0.05, 235deg)
#let color-blue-text = color.oklch(40%, 0.13, 250deg)
#let color-red-bg = color.oklch(94%, 0.055, 25deg)
#let color-red-text = color.oklch(40%, 0.13, 20deg)
#let color-oxidation-bg = color.oklch(94%, 0.05, 145deg)
#let color-neutral-bg = color.oklch(94%, 0.025, 85deg)
#let inset-standard = 1em
#let radius-standard = 0.5em
#let gutter-standard = 1em
#let stroke-standard = 1pt

#set page(
  paper: "a4",
  margin: 2cm
)

#set text(
  font: "Roboto",
  stretch: 50%,
  size: 12pt,
)

#set align(center)

*FINAL RESEARCH REQUIREMENT*

*M.E. Laboratory 2*

*EXPERIMENT NO. 10: Test for Flash Point, Fire Point, and Acidity of Lubricants*

#table(
  columns: 3,
  align: (left + top),
  stroke: stroke-standard,
  inset: inset-standard,
  [Malgapo, Mark Justin],
  [Eulogio "Amang" Rodriguez Institute of Science and Technology],
  [Experiment No. 10],
  [BSME 4A],
  [Control Engineering],
  [December 11, 2026],
)

#set align(left)

*Introduction*

Lubricants separate moving surfaces and limit friction and wear. In many systems they also carry heat, protect against corrosion, seal clearances, and transport contaminants to filters or sumps. Their performance affects machine reliability and operating cost. Viscosity is important, but lubricant selection also depends on volatility, oxidation stability, additive chemistry, material compatibility, and the machine's operating conditions (#link(<ref-pirro>)[Pirro et al., 2016] and #link(<ref-mortier>)[Mortier et al., 2010]).

This paper examines flash point, fire point, and acidity as separate but complementary properties in lubricant evaluation. The first two are observed during controlled heating and ignition tests; acidity is assessed through a chemical titration. The methods answer different questions and their results must be interpreted within the limits of each test. A flash point does not describe every aspect of fire risk, while acid number alone cannot establish whether an oil will corrode a particular component (#link(<ref-astm-d92>)[ASTM International, 2024a] and #link(<ref-astm-d664>)[ASTM International, 2024b]).

#set enum(full: true, numbering: (..nums) => {
  let n = nums.pos()
  numbering(if n.len() == 1 { "I." } else if n.len() == 2 { "1." } else { "a." }, n.last())
})

+ *Definition of Terms*

  + *Lubricant.* A material placed between surfaces in relative motion to reduce friction and wear. Depending on the application, it may also remove heat, protect against corrosion, seal clearances, or carry contaminants to a filter.

  + *Lubricating oil.* A liquid lubricant made from base oil and, when needed, performance additives. Its suitability depends on properties such as viscosity, oxidation stability, volatility, and compatibility with the machine and its materials #link(<ref-pirro>)[(Pirro et al., 2016)].

  + *Viscosity.* A measure of a fluid's resistance to flow. In a lubricating system, viscosity influences oil circulation, leakage, frictional losses, and the ability to maintain a separating film between loaded surfaces #link(<ref-stachowiak>)[(Stachowiak & Batchelor, 2013)].

  + *Flash point.* The lowest temperature at which a sample produces enough vapor to flash momentarily when an ignition source is applied under a specified test method. The value is method-dependent and is not, by itself, a complete measure of fire hazard #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Fire point.* The temperature at which vapor above a heated sample ignites and continues to burn for the observation period defined by the test method. It is normally observed after flash point during continued heating in an open-cup test #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Volatility.* The tendency of a liquid to vaporize. Volatile contamination, particularly fuel or solvent in used engine oil, can lower the measured flash point; the result should be confirmed with other condition-monitoring tests #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Acidity and acid number.* Acidity refers to acidic constituents in the oil. Acid number is the amount of potassium hydroxide, in milligrams, required to neutralize the acidic constituents in one gram of sample, reported as mg KOH/g. It is an operational test result rather than the concentration of one specific acid #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *Total acid number (TAN).* A commonly used name for the acid-number result reported for a lubricant. Comparing a used-oil result with the new-oil baseline and subsequent samples can reveal a trend, but interpretation limits must be established for the particular oil and equipment #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *Base number (BN).* A test result that expresses a lubricant's ability to neutralize acid under a specified method. It is relevant to oils formulated with alkaline reserve, particularly engine oils, and should not be treated as a direct inverse of acid number.

  + *Oxidation.* A chemical reaction between oil constituents and oxygen. Heat, time, and catalytic metals can accelerate oxidation, producing acids and deposits and changing viscosity or other properties (#link(<ref-mortier>)[Mortier et al., 2010] and #link(<ref-pirro>)[Pirro et al., 2016]).

  + *Contamination.* The entry of unwanted material such as fuel, water, coolant, dust, process fluid, or solvent into a lubricant. Contaminants can alter measured properties and accelerate wear or degradation; their identity should be established by suitable analysis rather than inferred from one test alone.

  + *Lubricant degradation.* A change in a lubricant's physical or chemical properties during storage or service. Oxidation, thermal stress, contamination, additive depletion, and mechanical shear are possible causes. No single measurement describes every aspect of oil condition.
  
+ *Flash Point and Fire Point*

  + *What is flash point?*

    Flash point is the lowest temperature at which a liquid produces enough vapor near its surface to form an ignitable mixture with air. When a small test flame is brought near the vapor, a brief flash occurs. The liquid itself does not necessarily continue burning. Because the result depends on the test procedure, a flash-point value should always be associated with its test method #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *What is fire point?*

    Fire point is the temperature at which the vapor above the heated sample ignites and sustains combustion for the prescribed observation period. It indicates that vapor is being generated rapidly enough to continue feeding the flame after ignition. Fire point is measured in some open-cup procedures, but it is less commonly specified than flash point #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *What is the difference between flash point and fire point?*

    #table(
      columns: 2,
      align: (left + top),
      stroke: stroke-standard,
      inset: inset-standard,
      [*Flash point*], [*Fire point*],
      [Produces a momentary flash when the test flame is applied.], [Produces burning that continues for the required period.],
      [Indicates the temperature at which ignitable vapor first forms under the test conditions.], [Indicates the temperature at which vapor generation can sustain combustion.],
      [Usually occurs first during gradual heating.], [Usually occurs at a higher temperature than flash point.],
    )

  + *Why is the fire point generally higher than the flash point?*

    At the flash point, the vapor-air mixture can ignite briefly, but the rate of vapor production may be too low to keep the flame supplied with fuel. Further heating increases vapor generation. At the fire point, enough combustible vapor is produced to maintain burning for the specified period. The difference is therefore related to the ability to sustain combustion, not merely the presence of an ignition event.

  + *Why are flash point and fire point important properties of lubricating oil?*

    They help assess volatility and the tendency of an oil to form ignitable vapor when heated. Flash point is used in product specifications, storage and transport classifications, and condition monitoring. An unexpectedly low result in used engine oil can indicate contamination by a more volatile liquid such as gasoline. Fire point provides additional information about sustained burning behavior. Neither value replaces a full hazard assessment or the manufacturer's lubricant-selection requirements #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *What factors can affect the flash point of lubricants?*

    Important factors include:
    - *Base-oil composition and volatility:* oils containing more volatile fractions can produce ignitable vapor at lower temperatures.
    - *Fuel or solvent dilution:* gasoline, diesel fuel, or cleaning solvents can lower the measured flash point.
    - *Thermal history and degradation:* severe service can change the oil's composition; the direction and size of the change depend on the degradation and contamination involved.
    - *Sample condition:* contamination, incorrect sampling, evaporation during handling, or a nonrepresentative sample can distort the result.
    - *Test method and procedure:* open-cup and closed-cup methods do not necessarily produce interchangeable values. Heating rate, apparatus condition, ignition-source application, and atmospheric conditions also matter.

  + *How can fuel contamination affect the flash point of engine oil?*

    Fuel that enters the crankcase through incomplete combustion, injector leakage, repeated cold operation, or other faults can dilute the lubricating oil. Fuel is generally more volatile than engine oil, so its presence can lower the sample's flash point. Fuel dilution can also reduce viscosity and weaken the lubricating film. A low flash-point result should prompt investigation and confirmation with appropriate oil-analysis tests rather than an assumption about the exact cause #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Why is a lubricant with a higher flash point generally preferred for high-temperature applications?*

    A higher flash point generally indicates that a higher temperature is needed before the oil forms an ignitable vapor-air mixture under the same test method. This can provide a wider margin against vapor ignition in hot service. However, a high flash point alone does not prove that an oil is suitable for high-temperature operation. Oxidation stability, viscosity at operating temperature, volatility, additive performance, compatibility, and the equipment manufacturer's specification must also be evaluated #link(<ref-pirro>)[(Pirro et al., 2016)].

  + *What are the possible consequences of using lubricants with low flash points?*

    Possible consequences include increased formation of flammable vapor, greater fire exposure if vapor reaches an ignition source, increased evaporation or oil loss, and reduced safety margin in hot equipment. A low result in used oil may also indicate fuel or solvent contamination, which can reduce viscosity and increase wear risk. The actual risk depends on the whole system, including ventilation, containment, temperature, ignition sources, and the lubricant's service conditions.

  + *What is the importance of determining flash point and fire point in industrial machinery?*

    Testing can support lubricant acceptance, storage and handling decisions, investigation of abnormal oil condition, and evaluation of possible volatile contamination. In a high-temperature gearbox, turbine, compressor, hydraulic system, or engine, the results provide useful information for maintenance and safety personnel. They should be considered alongside viscosity, water content, particle contamination, oxidation indicators, and operating history.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Conceptual comparison of flash point and fire point*]
        #grid(
          columns: (1fr, 1fr),
          column-gutter: gutter-standard,
          [#box(width: 100%, fill: color-flash-bg, inset: inset-standard, radius: radius-standard)[
            *FLASH POINT*
            #align(center)[#text(weight: "bold", fill: color-flash-text)[Brief flash]]
            Vapor ignites momentarily; flame does not continue.
          ]],
          [#box(width: 100%, fill: color-fire-bg, inset: inset-standard, radius: radius-standard)[
            *FIRE POINT*
            #align(center)[#text(weight: "bold", fill: color-fire-text)[Sustained flame]]
            Vapor production supports continued burning.
          ]],
        )
        #align(center)[Temperature increases as the sample is heated →]
      ],
      caption: [Conceptual distinction between the brief ignition at flash point and sustained combustion at fire point. This is an explanatory illustration, not a temperature scale or a substitute for the standard test.]
    )

+ *Apparatus and Testing Methods*

  *Apparatus and functions*

  + *Cleveland open-cup tester.* Holds and heats the sample in the cup specified by the method. The apparatus controls the heating arrangement, thermometer position, and application of the test flame.

  + *Thermometer.* Measures the sample temperature at the flash and fire observations. Its range, calibration, and position must be suitable for the method.

  + *Sample container and transfer tools.* A clean, compatible container and suitable transfer tools help prevent contamination before the test. A beaker may be used for transfer if permitted by the laboratory procedure, but it is not the Cleveland test cup.

  + *Heating and ignition equipment.* The standardized tester provides the prescribed heating source and test-flame applicator. A matchstick or improvised flame is not an equivalent substitute.

  *Apparatus distinction:* Tripods, wire gauze, Bunsen burners, and test tubes may appear in basic classroom demonstrations or sample-handling steps, but they are not defining components of the ASTM D92 Cleveland open-cup apparatus. The equipment actually used in the laboratory should be identified from the approved procedure; do not describe a classroom substitute as an ASTM-compliant tester.

  *Testing-method questions*

  + *What is the operating principle of an open-cup tester?*

    A measured quantity of sample is placed in an open cup and heated at a controlled rate. As temperature rises, vapor forms above the liquid. At prescribed temperature intervals, a small test flame is passed over the surface. The first momentary ignition is recorded as the flash point. Heating continues, and the temperature at which the vapor sustains combustion for the required observation period is recorded as the fire point. ASTM D92 specifies the conditions for the Cleveland open-cup procedure #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *How does the apparatus determine the flash point?*

    The operator heats the sample while monitoring its temperature with the specified thermometer. The test flame is applied across the cup at the intervals required by the method. When a distinct flash appears over the sample, the corresponding temperature is recorded as the flash point. The operator must distinguish a true flash from a persistent flame or unrelated ignition.

  + *How is the fire point determined?*

    After the flash point has been observed, the sample is heated further and the test flame is applied as prescribed. The fire point is the temperature at which the sample's vapor ignites and continues to burn for the required period. The exact observation and reporting procedure must follow the current edition of the test method.

  + *Why is a thermometer necessary during the experiment?*

    It provides the temperature measurement needed to report the flash and fire points. Without an accurate thermometer and correct positioning, the recorded values may not represent the sample temperature. A suitable range, calibration status, and reading technique are therefore important.

  + *Why must the lubricant be heated at a controlled rate?*

    The prescribed heating rate helps the sample temperature and vapor formation follow the conditions on which the method is based. Excessive heating can cause temperature overshoot and missed observations, making the result unreliable. The operator should use the rate and flame-application schedule in the applicable procedure rather than choosing an arbitrary rate.

  + *What is the purpose of the test flame?*

    The test flame provides a controlled ignition source to determine whether vapor above the sample will flash. Its size, path, and timing are specified because inconsistent application can change the observation. It must not be replaced with an improvised ignition source.

  + *What precautions must be observed when conducting the experiment?*

    - Perform the test only in an approved laboratory area with suitable ventilation and fire protection.
    - Follow the current test method and the laboratory's written procedure; do not improvise a heating or ignition arrangement.
    - Wear appropriate eye protection, laboratory coat, and heat-resistant gloves when handling hot apparatus.
    - Keep unnecessary combustible materials away and control access to the test area.
    - Inspect the apparatus, thermometer, cup, and heating system before use.
    - Use a small, representative sample and avoid spills or overfilling.
    - Never leave a heated oil sample unattended.
    - Keep an appropriate fire extinguisher and emergency shutdown procedure available; never use water on an oil fire.
    - Allow the apparatus to cool safely before cleaning or handling it.
    - Dispose of used oil and contaminated materials according to laboratory and environmental rules.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center + horizon)[*Simplified open-cup test arrangement*]
        #grid(
          columns: 3,
          column-gutter: gutter-standard,
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
            *Thermometer*
            
            ↓
            
            Measures sample temperature.
          ]]],
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
            *Test flame*
            
            →
            
            Applied above the sample at specified intervals.
          ]]],
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[
            *Open cup*
            
            ◡
            
            Contains the oil sample.
          ]]],
        )
        #text[↑]
        
        *Controlled heating source*
      ],
      caption: [Simplified conceptual arrangement of an open-cup flash and fire point test. Actual ASTM D92 equipment and operating details must follow the standard.]
    )

+ *Acidity of Lubricants*

  + *What is acidity in lubricating oil?*

    Acidity refers to acidic constituents present in the lubricant. These constituents may come from the original formulation or develop during service. Oil laboratories commonly quantify them using acid number, reported in milligrams of potassium hydroxide per gram of sample. Since lubricating oil is a nonaqueous mixture, an ordinary pH reading is generally not an appropriate direct substitute for a standardized acid-number test #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *What causes lubricating oil to become acidic?*

    Common causes include oxidation during prolonged exposure to heat and oxygen, high operating temperatures, catalytic metals, combustion by-products entering engine oil, water and process contamination, and depletion or transformation of additives. The cause should be investigated using oil-analysis trends and machine operating information rather than inferred from one acid-number result.

  + *What is the purpose of using blue litmus paper?*

    Blue litmus is a qualitative indicator that turns red in an acidic aqueous sample. In this experiment it can illustrate the basic acid-indicator principle, but direct contact with oil does not provide a dependable measurement of lubricant acidity. A standardized acid-number method is needed for that purpose.

  + *What is the purpose of using red litmus paper?*

    Red litmus turns blue in an alkaline aqueous sample. It can demonstrate an indicator response, but it does not measure the base reserve of lubricating oil or replace a standardized base-number test.

  + *What happens when blue litmus paper is exposed to an acidic substance?*

    In an aqueous test, blue litmus changes to red. This is a qualitative indication only; it does not state how much acid is present.

  + *What happens when red litmus paper is exposed to an alkaline substance?*

    In an aqueous test, red litmus changes to blue. The response does not quantify alkalinity or determine an engine oil's remaining alkaline reserve.

  + *What is the difference between acidic, neutral, and alkaline samples?*

    In an aqueous indicator test, an acidic sample turns blue litmus red, an alkaline sample turns red litmus blue, and a neutral sample normally causes no change. These color rules should not be used to classify a lubricating oil by direct paper contact: oil is nonaqueous, and its condition is evaluated with suitable acid-number and, where relevant, base-number methods.

  + *How does oil oxidation contribute to acidity?*

    Oxidation reactions convert susceptible oil molecules into oxygen-containing products, including organic acids. As oxidation progresses, acid number may increase. Oxidation can also form varnish and sludge, increase viscosity, and impair heat transfer or flow. Temperature, oxygen exposure, time, and catalytic metals influence the rate of oxidation (#link(<ref-mortier>)[Mortier et al., 2010] and #link(<ref-pirro>)[Pirro et al., 2016]).

  + *How can acidic lubricants affect machine components?*

    Acidic degradation products may contribute to corrosion or chemical attack, depending on their type, concentration, moisture, temperature, metallurgy, and exposure time. Deposits and oxidation products can also restrict oil passages, impair valves, and interfere with lubrication. However, ASTM D664 specifically cautions that acid number alone cannot be used to predict oil corrosiveness under service conditions; different acidic constituents have different corrosive behavior #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *Why is monitoring lubricant acidity important in preventive maintenance?*

    A rising acid number relative to the new-oil baseline can indicate oxidation, contamination, or another change in oil condition. Trending the result helps maintenance personnel identify deterioration early, schedule further analysis, investigate operating causes, and make evidence-based oil-change decisions. Limits should be established for the specific lubricant, equipment, and test method rather than applying one universal condemning value.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Litmus-paper color-change illustration*]
        #grid(
          columns: (1fr, 1fr),
          column-gutter: gutter-standard,
          [*Acidic aqueous sample*
            #box(width: 100%, fill: color-blue-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-blue-text)[BLUE LITMUS]]
            ]
            #align(center)[↓]
            #box(width: 100%, fill: color-red-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-red-text)[RED]]
            ]
          ],
          [*Alkaline aqueous sample*
            #box(width: 100%, fill: color-red-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-red-text)[RED LITMUS]]
            ]
            #align(center)[↓]
            #box(width: 100%, fill: color-blue-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-blue-text)[BLUE]]
            ]
          ],
        )
        #text(style: "italic")[These color changes describe aqueous indicator tests. They should not be presented as a reliable direct test of oil acidity.]
      ],
      caption: [Qualitative litmus responses in aqueous solutions; actual lubricant acidity is measured by a suitable oil-analysis method.]
    )

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Simplified oil-oxidation and degradation pathway*]
        #grid(
          columns: (1fr, 0.25fr, 1fr, 0.25fr, 1fr),
          column-gutter: gutter-standard,
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Oil + oxygen*]]],
          [#align(center + horizon)[→]],
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Heat + time + metal catalysts*]]],
          [#align(center + horizon)[→]],
          [#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Oxidation products*]],
        )
        #align(center)[↓]
        #grid(
          columns: (1fr, 1fr, 1fr),
          column-gutter: gutter-standard,
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Organic acids*]],
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Varnish / sludge*]],
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Viscosity change*]],
        )
        #align(center)[↓]
        #box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Possible outcomes: higher acid number, deposits, impaired flow, and reduced lubricant performance*]
      ],
      caption: [Generalized oxidation pathway. Actual oil chemistry and degradation rate depend on formulation and operating conditions.]
    )

+ *Engineering Applications and Analysis*

  + *An industrial engine uses lubricating oil that has a relatively low flash point. What possible problems could occur during operation?*

    A lower-than-specified flash point reduces the temperature margin before the sample produces ignitable vapor under the test conditions. In an engine, it may also be a warning of fuel dilution. If fuel has entered the crankcase, the oil may lose viscosity as well as flash-point margin, weakening the lubricating film. The engineer should confirm the result and check fuel dilution and viscosity before deciding whether the oil or the engine requires corrective action.

  + *A maintenance engineer discovers that the flash point of used engine oil has decreased compared with its original condition. What possible contamination or deterioration could explain this result?*

    Fuel dilution is an important possibility because gasoline and diesel fuel are more volatile than the lubricating oil; cleaning solvent or another volatile contaminant can have a similar effect. Possible causes include injector leakage, incomplete combustion, repeated cold operation, or solvent introduced during maintenance. The result should be confirmed with a representative sample and a suitable fuel-dilution test. A decrease is evidence to investigate, not a diagnosis by itself #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *A machine operates continuously at high temperatures. Why should the maintenance engineer consider the flash point and fire point when selecting its lubricant?*

    The engineer should consider them because high-temperature operation can increase vapor generation. A suitable margin between normal operating conditions and the oil's measured flash point helps reduce the likelihood of forming ignitable vapor under comparable conditions. Fire point provides information about sustained combustion. Nevertheless, selection must also consider viscosity at operating temperature, oxidation and thermal stability, volatility, additive life, compatibility with seals and metals, and the equipment manufacturer's requirements. A high flash point alone does not guarantee safe or effective lubrication.

  + *A lubricant turns blue litmus paper red. What does this indicate about the sample?*

    In a conventional aqueous litmus test, a blue-to-red change indicates an acidic sample. If the observation was made by direct contact with lubricating oil, it should be treated cautiously because litmus is designed for aqueous acid-base behavior and does not provide a standardized acid number for oil. Confirm lubricant acidity with a suitable method such as ASTM D664 potentiometric titration.

  + *A used lubricating oil shows signs of increasing acidity. What possible effects could this have on bearings, gears, and other machine components?*

    Increasing acidity may signal oxidation or contamination. Depending on the chemistry and operating environment, acidic products can contribute to corrosion, while oxidation deposits can restrict oil flow and interfere with bearing and gear lubrication. Changes in viscosity and additive condition may further weaken the lubricating film. The maintenance engineer should trend acid number and examine viscosity, water, oxidation, particle count, and machine condition. Acid number by itself cannot establish that a component will corrode #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *Why is regular lubricant testing important in industrial maintenance programs?*

    Regular testing establishes a baseline and reveals trends before a failure becomes obvious. It can identify abnormal contamination, viscosity changes, oxidation, additive depletion, and wear debris. The results support condition-based maintenance, root-cause investigation, lubricant-life optimization, and decisions about filtration, corrective maintenance, or oil replacement. Testing is most useful when samples are collected consistently, analyzed with suitable methods, and interpreted alongside operating history and equipment limits.

    *Examples of industrial machinery that use lubricating oil*

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #grid(
          columns: 3,
          column-gutter: gutter-standard,
          [#box(width: 100%, inset: inset-standard, fill: color-neutral-bg, radius: radius-standard)[
            #align(center)[#text[⚙]]
            *Industrial gearbox*
            Gear teeth and bearings rely on an oil film to reduce friction, wear, and heat.
          ]],
          [#box(width: 100%, inset: inset-standard, fill: color-neutral-bg, radius: radius-standard)[
            #align(center)[#text(weight: "bold")[T]]
            *Turbine*
            Journal and thrust bearings use circulating oil for film formation and heat removal.
          ]],
          [#box(width: 100%, inset: inset-standard, fill: color-neutral-bg, radius: radius-standard)[
            #align(center)[#text(weight: "bold")[C]]
            *Compressor*
            Bearings and, in some designs, rotors or gears require oil for lubrication and cooling.
          ]],
        )
      ],
      caption: [Three schematic examples of industrial machinery that use lubricating oil. The lubrication arrangement varies with machine design.]
    )

+ *Standards and Technical References*

  + *ASTM D92 – Standard Test Method for Flash and Fire Points by Cleveland Open Cup Tester*

    ASTM D92-24 describes the determination of flash point and fire point of petroleum products using a manual or automated Cleveland open-cup apparatus. Its stated scope covers petroleum products with flash points above 79 °C (175 °F) and below 400 °C (752 °F), excluding fuel oils. The method standardizes the apparatus and procedure so results can be compared under controlled laboratory conditions #link(<ref-astm-d92>)[(ASTM International, 2024a)].

    The standard explains that flash point indicates a specimen's tendency to form a flammable mixture with air under controlled test conditions. It can also help identify the possible presence of volatile contamination; for example, an abnormally low flash point in engine oil may indicate gasoline contamination. ASTM cautions that the test is not, by itself, a complete appraisal of actual fire hazard. It also notes that fire point is not commonly specified and that precision for fire-point results was not established in the cited interlaboratory program #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *ASTM D664 – Standard Test Method for Acid Number of Petroleum Products by Potentiometric Titration*

    ASTM D664-24 covers potentiometric titration procedures for determining acidic constituents in petroleum products, lubricants, biodiesel, and biodiesel blends. Its procedures include a method for petroleum products and lubricants that are soluble or nearly soluble in the specified solvent mixture, and a separate method developed for biodiesel and blends. The acid number is expressed as the amount of potassium hydroxide, in milligrams, required to neutralize acidic constituents in one gram of sample #link(<ref-astm-d664>)[(ASTM International, 2024b)].

    The result can be used for quality control and to monitor relative changes in oil during service, including changes associated with oxidation. However, ASTM states that acid number is not an absolute property that predicts oil performance and that no general relationship is established between acid number and the corrosive tendency of oils toward metals. Any condemnation limits must be established empirically for the product and application #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *How do these standards contribute to the evaluation of lubricant quality and condition?*

    ASTM D92 supplies a repeatable procedure for measuring flash and fire points, supporting product evaluation, safety-related screening, and detection of some volatile contaminants. ASTM D664 supplies a repeatable chemical-analysis procedure for measuring acidic constituents and trending changes in oil condition. Together, they provide complementary information: D92 addresses vapor ignition behavior under a defined test, while D664 measures acid-neutralization demand. Neither replaces viscosity testing, water analysis, wear-debris analysis, oxidation assessment, or equipment-specific maintenance limits.

*Conclusion*

Flash point and fire point describe different stages of a heated oil sample's response to an ignition source. The flash point is the first momentary ignition observed under the selected test method; the fire point is reached when burning continues for the method's required period. These measurements can help screen lubricant volatility and investigate volatile contamination, but they do not replace a broader assessment of fire hazards or lubricant suitability.

Acid number provides a standardized way to quantify acidic constituents in oil. A rising value may indicate a change in oil condition, but it must be compared with the new-oil baseline and interpreted alongside the lubricant formulation, operating history, and other test results. Litmus paper can demonstrate acid-base behavior in aqueous samples; it is not a quantitative test for a nonaqueous lubricant. ASTM D664 titration is the appropriate method discussed in this paper for measuring acid number, while the result alone cannot predict corrosion.

For maintenance decisions, flash-point and acid-number results are most useful when combined with viscosity, water, contamination, oxidation, and wear-debris analysis. The engineer should use the applicable test method, representative sampling, and equipment-specific limits before recommending an oil change or diagnosing a machine fault.

#pagebreak()
*References*

ASTM International. (2024a). #link("https://doi.org/10.1520/D0092-24")[*Standard test method for flash and fire points by Cleveland open cup tester*] (ASTM Standard No. D92-24). <ref-astm-d92>

ASTM International. (2024b). #link("https://doi.org/10.1520/D0664-24")[*Standard test method for acid number of petroleum products by potentiometric titration*] (ASTM Standard No. D664-24). <ref-astm-d664>

Mortier, R. M., Fox, M. F., & Orszulik, S. T. (Eds.). (2010). #link("https://doi.org/10.1007/978-1-4020-8662-5")[*Chemistry and technology of lubricants*] (3rd ed.). Springer. <ref-mortier>

Occupational Safety and Health Administration. (n.d.). #link("https://www.osha.gov/hazcom/appendix-b")[*Hazard communication: Appendix B—Physical hazard criteria, B.6 Flammable liquids*]. U.S. Department of Labor. <ref-osha>

Pirro, D. M., Webster, M., & Daschner, E. (2016). #link("https://www.routledge.com/Lubrication-Fundamentals-Revised-and-Expanded/Pirro-Webster-Daschner/p/book/9781498752909")[*Lubrication fundamentals*] (3rd ed., revised and expanded). CRC Press. <ref-pirro>

Stachowiak, G. W., & Batchelor, A. W. (2013). #link("https://shop.elsevier.com/books/engineering-tribology/stachowiak/978-0-12-397047-3")[*Engineering tribology*] (4th ed.). Butterworth-Heinemann. <ref-stachowiak>