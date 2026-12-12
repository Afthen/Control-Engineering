// Centralized layout controls — edit these values to adjust the document consistently.
// Oklch palette: constant lightness (0.75) and restrained chroma (0.10) for comfortable sRGB colors.
#let color-flash-bg = color.oklch(75%, 0.10, 245deg)
#let color-flash-text = color.oklch(75%, 0.10, 65deg)
#let color-fire-bg = color.oklch(75%, 0.10, 65deg)
#let color-fire-text = color.oklch(75%, 0.10, 245deg)
#let color-blue-bg = color.oklch(75%, 0.10, 220deg)
#let color-blue-text = color.oklch(75%, 0.10, 40deg)
#let color-red-bg = color.oklch(75%, 0.10, 25deg)
#let color-red-text = color.oklch(75%, 0.10, 205deg)
#let color-oxidation-bg = color.oklch(75%, 0.10, 145deg)
#let color-neutral-bg = color.oklch(75%, 0.10, 285deg)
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

Lubricants reduce friction and wear between moving surfaces, carry heat away from contact zones, help seal clearances, protect metals from corrosion, and transport contaminants toward filters or sumps. Their condition therefore affects machine efficiency, reliability, operating cost, and safety. A lubricant is not selected by viscosity alone: volatility, thermal stability, oxidation resistance, additive chemistry, compatibility, and the operating environment must also be considered (#link(<ref-pirro>)[Pirro et al., 2016]; #link(<ref-mortier>)[Mortier et al., 2010]).

This paper discusses three related condition and safety properties: flash point, fire point, and acidity. Flash and fire point testing evaluates how a heated oil sample behaves when exposed to a small ignition source. Acidity testing estimates the amount of acidic material in the oil. These tests provide useful evidence, but none should be interpreted in isolation. In particular, a flash point is not a complete measure of fire risk, and an acid number is not a direct prediction of corrosion in a particular machine (#link(<ref-astm-d92>)[ASTM International, 2024a], #link(<ref-astm-d664>)[2024b]).

#set enum(full: true, numbering: (..nums) => {
  let n = nums.pos()
  numbering(if n.len() == 1 { "I." } else if n.len() == 2 { "1." } else { "a." }, n.last())
})

+ *Definition of Terms*

  + *Lubricant.* A substance introduced between surfaces in relative motion to reduce friction, wear, and heat generation. It may be a liquid oil, grease, solid lubricant, or gas. In machinery, lubricants can also provide sealing, corrosion protection, cooling, and contaminant removal.

  + *Lubricating oil.* A liquid lubricant formulated from a base oil and, when required, chemical additives. Base oils provide the principal lubricating film, while additives can improve oxidation resistance, wear protection, detergency, dispersancy, corrosion inhibition, and other performance properties.

  + *Viscosity.* A fluid's resistance to flow or deformation under shear. Dynamic viscosity relates shear stress to velocity gradient; kinematic viscosity is dynamic viscosity divided by fluid density. Viscosity is important because it affects the thickness of the lubricating film, leakage, frictional losses, and the ability of oil to circulate during starting and normal operation #link(<ref-stachowiak>)[(Stachowiak & Batchelor, 2013)].

  + *Flash point.* The lowest temperature, under a specified test method, at which a liquid gives off enough vapor near its surface to form an ignitable mixture with air that flashes when an ignition source is applied. It is a standardized indicator of a liquid's tendency to form ignitable vapor, not its actual operating temperature or a complete fire-risk rating (#link(<ref-astm-d92>)[ASTM International, 2024a]; #link(<ref-osha>)[OSHA, n.d.]).

  + *Fire point.* The lowest temperature in a specified test at which the vapor above a heated liquid ignites and continues to burn for at least 5 seconds under the specified test conditions. It indicates the sample's ability to sustain combustion after ignition. In the Cleveland open-cup method, the fire point is observed after the flash point as the sample continues to heat #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Ignition temperature.* A general term for the temperature at which a material or its vapor begins to ignite under stated test conditions. The term must be qualified because ignition may be initiated by an external flame or hot surface, while autoignition occurs without an external ignition source.

  + *Autoignition temperature.* The lowest temperature at which a substance ignites spontaneously in air under a specified test method, without a spark or flame being applied. It depends on test conditions, vessel geometry, concentration, pressure, and exposure time; it should not be treated as one universal value for every service condition.

  + *Volatility.* The tendency of a liquid to vaporize. A more volatile oil generally loses lighter components more readily at a given temperature. Excessive volatility can increase oil consumption and vapor formation, and the presence of volatile contaminants can lower a used oil's measured flash point.

  + *Flammability.* The ability of a material or its vapor to ignite and burn under suitable conditions. Flammability depends on fuel concentration, oxygen availability, temperature, ignition energy, and the surrounding environment. Flash point is one indicator used in hazard classification, not a complete description of fire behavior #link(<ref-osha>)[(OSHA, n.d.)].

  + *Open-cup tester.* An apparatus in which a liquid sample is heated in a cup open to the surrounding atmosphere and exposed periodically to a test flame. The Cleveland open-cup tester is a standardized form used to determine flash and fire points of applicable petroleum products.

  + *Cleveland Open Cup Tester.* A standardized apparatus and procedure described by ASTM D92 for determining the flash point and fire point of petroleum products using a manual or automated open-cup arrangement. ASTM D92-24 applies to products with flash points above 79 °C and below 400 °C, except fuel oils; another method may be required for products outside that scope #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *Acidity.* The presence or concentration of acidic constituents in a substance. In lubricating oil, acidic constituents may be present as formulation additives or may form during service through oxidation and other degradation processes. Oil acidity is commonly assessed by an acid-number titration rather than by assuming that ordinary aqueous pH applies directly to oil.

  + *Alkalinity.* The capacity of a substance to neutralize acids. In engine oils, alkaline reserve is commonly associated with detergent additives and is monitored using a base-number test. Alkalinity is not simply the opposite of an oil's acid number; both values describe different chemical characteristics.

  + *Acid Number (AN).* The quantity of potassium hydroxide, expressed in milligrams, required to neutralize the acidic constituents in one gram of sample under a specified test method. The unit is mg KOH/g. It is an operational test value, not a direct measurement of the concentration of one specific acid #link(<ref-astm-d664>)[(ASTM International, 2024b)].

  + *Total Acid Number (TAN).* A commonly used lubricant-analysis term for the measured acid number of an oil sample, generally reported in mg KOH/g. TAN is useful for comparing a sample with its new-oil baseline and monitoring changes over time. Interpretation limits must be established for the particular oil and machine.

  + *Base Number (BN).* The amount of acid, expressed as an equivalent quantity of potassium hydroxide in mg KOH/g, that a lubricant can neutralize under a specified test method. It is especially important in engine oils, where alkaline additives help neutralize acidic combustion products. BN is not a universal measure of oil quality by itself.

  + *Oxidation of lubricating oil.* A chemical reaction between oil constituents and oxygen, accelerated by heat, metal catalysts, and time. Oxidation can form acids, varnish, sludge, and other degradation products; it may also increase viscosity and reduce the oil's ability to protect machine surfaces (#link(<ref-mortier>)[Mortier et al., 2010]; #link(<ref-pirro>)[Pirro et al., 2016]).

  + *Oil degradation.* The deterioration of a lubricant's physical or chemical properties during storage or service. Causes include oxidation, thermal stress, contamination, additive depletion, water ingress, and mechanical shear. Degradation may appear as viscosity change, increased acid number, deposits, foaming, or reduced protective performance.

  + *Contamination.* The introduction of unwanted substances into a lubricant. Common contaminants include dust, water, coolant, fuel, process fluids, wear particles, and cleaning solvents. Contamination can alter viscosity, promote corrosion and oxidation, obstruct filters, and change flash-point or acid-number results.

  + *Lubrication failure.* A condition in which the lubricant or lubrication system can no longer maintain adequate separation and protection between moving surfaces. It may result from wrong lubricant selection, insufficient supply, loss of viscosity, contamination, overheating, additive depletion, or severe degradation, and can lead to excessive friction, wear, seizure, or machine breakdown.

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

  + *Open-cup tester.* Holds the oil sample in an open metal cup while it is heated. In a Cleveland open-cup test, the cup geometry, heating arrangement, thermometer position, and test-flame application are controlled by the standard procedure.

  + *Tripod.* Supports a small heating vessel or wire gauze in a basic classroom demonstration. It is not, by itself, a defining component of the standardized Cleveland tester.

  + *Beaker.* May be used to transfer, hold, or prepare a sample before testing. It is not the test cup specified for ASTM D92.

  + *Thermometer.* Measures the sample temperature so the operator can identify and record the temperature at the observed flash and fire points. The thermometer must have a suitable range and be positioned as required by the applicable procedure.

  + *Matchstick.* May be mentioned in a simplified classroom demonstration as an ignition source. A matchstick is not a substitute for the controlled test-flame applicator specified by a standardized Cleveland open-cup apparatus.

  + *Wire gauze.* Spreads heat and supports glassware in a basic laboratory heating arrangement. It is not a substitute for the specified heating equipment and cup arrangement in ASTM D92.

  + *Bunsen burner.* Provides a flame for heating in some elementary laboratory demonstrations. Open flames create an ignition hazard around oil vapors; use only if the instructor's approved procedure and laboratory risk controls specifically permit it. A standardized tester uses its prescribed heating arrangement.

  + *Test tube.* May be used to collect or transfer a small sample, or to demonstrate a separate qualitative observation. It is not the sample vessel used for the Cleveland open-cup test.

  *Important distinction:* The list above combines common classroom laboratory items with the standardized tester. ASTM D92 describes a controlled manual or automated Cleveland open-cup apparatus. A beaker, matchstick, tripod, wire gauze, Bunsen burner, or test tube should not be represented as required ASTM D92 components unless the specific apparatus and procedure actually use them. Follow the laboratory's approved procedure and the current standard.

  *Testing-method questions*

  + *What is the operating principle of an open-cup tester?*

    A measured quantity of sample is placed in an open cup and heated at a controlled rate. As temperature rises, vapor forms above the liquid. At prescribed temperature intervals, a small test flame is passed over the surface. The first momentary ignition is recorded as the flash point. Heating continues, and the temperature at which the vapor sustains combustion for the required observation period is recorded as the fire point. ASTM D92 specifies the conditions for the Cleveland open-cup procedure #link(<ref-astm-d92>)[(ASTM International, 2024a)].

  + *How does the apparatus determine the flash point?*

    The operator heats the sample while monitoring its temperature with the specified thermometer. The test flame is applied across the cup at the intervals required by the method. When a distinct flash appears over the sample, the corresponding temperature is recorded as the flash point. The operator must distinguish a true flash from a persistent flame or unrelated ignition.

  + *How is the fire point determined?*

    After the flash point has been observed, the sample is heated further and the test flame is applied as prescribed. The fire point is the temperature at which the sample's vapor ignites and continues to burn for the required period. The exact observation and reporting procedure must follow the current edition of the test method.

  + *Why is a thermometer necessary during the experiment?*

    It provides the temperature measurement needed to report the flash and fire points. Without an accurate thermometer and correct positioning, the recorded values may not represent the sample temperature. A suitable range, calibration status, and reading technique are therefore important.

  + *Why must the lubricant be heated gradually?*

    Controlled heating allows vapor formation and temperature change to follow the test method. Heating too rapidly can cause temperature overshoot, uneven heating, or an incorrect observation interval, producing an unreliable result. Gradual heating also reduces the chance of splashing or sudden vapor release.

  + *What is the purpose of the ignition source?*

    The test flame checks whether vapor above the sample has reached an ignitable concentration. Its application must be controlled and consistent because flame size, position, and timing can affect the observation. The ignition source is used only as specified by the test procedure.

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

    In a conventional aqueous acid-base demonstration, blue litmus paper is used as a qualitative indicator for acidity: an acidic aqueous sample changes blue litmus toward red. It is a simple classroom indicator, not a quantitative lubricant-condition test. Because oil does not behave like an aqueous solution, direct contact with lubricating oil may not give a reliable or interpretable result.

  + *What is the purpose of using red litmus paper?*

    Red litmus paper is used in a conventional aqueous demonstration to identify alkaline substances: an alkaline aqueous sample changes red litmus toward blue. As with blue litmus, it does not measure the acid number or base number of a nonaqueous lubricating oil.

  + *What happens when blue litmus paper is exposed to an acidic substance?*

    When exposed to an acidic aqueous solution, blue litmus changes to red. The observation indicates acidic behavior qualitatively; it does not quantify acidity.

  + *What happens when red litmus paper is exposed to an alkaline substance?*

    When exposed to an alkaline aqueous solution, red litmus changes to blue. The observation indicates alkaline behavior qualitatively; it does not determine the alkaline reserve of an engine oil.

  + *What is the difference between acidic, neutral, and alkaline lubricants?*

    In a simplified aqueous indicator demonstration, acidic samples turn blue litmus red, neutral samples do not change either litmus color, and alkaline samples turn red litmus blue. For actual lubricants, this terminology must be used cautiously: oil is nonaqueous, and lubricant condition is better assessed with standardized acid-number and, where relevant, base-number methods. A neutral litmus response does not prove that an oil is chemically healthy.

  + *How does oil oxidation contribute to acidity?*

    Oxidation reactions convert susceptible oil molecules into oxygen-containing products, including organic acids. As oxidation progresses, acid number may increase. Oxidation can also form varnish and sludge, increase viscosity, and impair heat transfer or flow. Temperature, oxygen exposure, time, and catalytic metals influence the rate of oxidation (#link(<ref-mortier>)[Mortier et al., 2010]; #link(<ref-pirro>)[Pirro et al., 2016]).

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

    A low flash point means that the oil can form an ignitable vapor-air mixture at a comparatively lower temperature under the same test method. In a hot engine, this may increase the potential for vapor ignition if the vapor reaches an ignition source. It may also indicate fuel dilution or contamination. If fuel dilution is present, viscosity can fall and the lubricating film may become inadequate, increasing wear and the risk of component damage. The sample should be checked for fuel dilution, viscosity, and other relevant indicators before a corrective action is selected.

  + *A maintenance engineer discovers that the flash point of used engine oil has decreased compared with its original condition. What possible contamination or deterioration could explain this result?*

    The most likely explanation is contamination by a more volatile liquid, especially unburned fuel such as gasoline or diesel. Solvent contamination can also lower flash point. The engineer should verify the result using a representative sample and investigate injector leakage, incomplete combustion, repeated cold operation, fuel-system faults, or maintenance practices that could introduce solvent. A falling flash point is a diagnostic clue, not proof of one particular failure #link(<ref-astm-d92>)[(ASTM International, 2024a)].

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

Flash point and fire point are important properties because they describe how a lubricant behaves when heated and exposed to an ignition source. Flash point identifies the temperature at which ignitable vapor first produces a momentary flash under a specified method, while fire point identifies the condition in which combustion can be sustained. These values help engineers assess volatility, investigate possible fuel or solvent contamination, and consider safety margins when selecting lubricants for hot machinery. They must not be used alone to predict actual fire risk or overall lubricant suitability.

Acidity testing is also important because acidic constituents can be present in new oil or develop through oxidation and contamination during service. Trending acid number can help detect changes in lubricant condition and guide preventive maintenance. However, a litmus-paper color change is only a qualitative aqueous demonstration; standardized titration, such as ASTM D664, is the appropriate approach for determining the acid number of lubricating oil. Acid number must also be interpreted carefully because it does not directly predict corrosion.

Regular lubricant testing combines these measurements with viscosity, water, contamination, oxidation, and wear-debris analysis. When results are compared with a reliable baseline and interpreted in the context of machine operating conditions, maintenance personnel can identify developing problems, select appropriate corrective actions, improve machine reliability, reduce unplanned downtime, and support safer operation.

*References*

ASTM International. (2024a). #link("https://doi.org/10.1520/D0092-24")[*Standard test method for flash and fire points by Cleveland open cup tester*] (ASTM Standard No. D92-24). <ref-astm-d92>

ASTM International. (2024b). #link("https://doi.org/10.1520/D0664-24")[*Standard test method for acid number of petroleum products by potentiometric titration*] (ASTM Standard No. D664-24). <ref-astm-d664>

Mortier, R. M., Fox, M. F., & Orszulik, S. T. (Eds.). (2010). #link("https://doi.org/10.1007/978-1-4020-8662-5")[*Chemistry and technology of lubricants*] (3rd ed.). Springer. <ref-mortier>

Occupational Safety and Health Administration. (n.d.). #link("https://www.osha.gov/hazcom/appendix-b")[*Hazard communication: Appendix B—Physical hazard criteria, B.6 Flammable liquids*]. U.S. Department of Labor. <ref-osha>

Pirro, D. M., Webster, M., & Daschner, E. (2016). #link("https://www.routledge.com/Lubrication-Fundamentals-Revised-and-Expanded/Pirro-Webster-Daschner/p/book/9781498752909")[*Lubrication fundamentals*] (3rd ed., revised and expanded). CRC Press. <ref-pirro>

Stachowiak, G. W., & Batchelor, A. W. (2013). #link("https://shop.elsevier.com/books/engineering-tribology/stachowiak/978-0-12-397047-3")[*Engineering tribology*] (4th ed.). Butterworth-Heinemann. <ref-stachowiak>