// Centralized layout controls — keep these values consistent across the document.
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

*Individual Research Paper*

*Introduction*

Lubricating oil forms a film between moving surfaces. This film reduces direct contact, friction, and wear. Oil can also carry heat away from components, limit corrosion, and transport contaminants to a filter or sump. Its suitability therefore depends on more than viscosity; volatility, oxidation stability, additive chemistry, and compatibility with the machine also matter (Pirro et al., 2016; Mortier et al., 2010).

This research paper examines flash point, fire point, and acidity. It explains the relevant apparatus and testing principles, considers engineering applications, and relates the results to lubricant condition and machine reliability. Flash and fire points describe how vapor above a heated sample responds to an ignition source. Acid number measures the amount of base needed to neutralize acidic constituents in an oil sample. These properties provide different information and should not be treated as interchangeable measures of oil quality (ASTM International, 2024a, 2024b).

#set enum(full: true, numbering: (..nums) => {
  let n = nums.pos()
  numbering(if n.len() == 1 { "I." } else if n.len() == 2 { "1." } else { "a." }, n.last())
})

+ *Definition of Terms*

  + *Lubricant.* A substance placed between surfaces in relative motion to reduce friction and wear. It may also remove heat, protect against corrosion, and carry contaminants away.

  + *Lubricating oil.* A liquid lubricant made from base oil and, when required, performance additives. Its properties must suit the machine, load, temperature, and operating environment (Pirro et al., 2016).

  + *Viscosity.* A fluid's resistance to flow. It affects oil circulation and the ability to maintain a separating film between loaded surfaces (Stachowiak & Batchelor, 2013).

  + *Flash point.* The lowest temperature at which vapor above a sample flashes momentarily when an ignition source is applied under a specified test method. The result depends on the method and is not a complete measure of fire risk (ASTM International, 2024a).

  + *Fire point.* The temperature at which vapor above a heated sample ignites and continues to burn for the observation period specified by the test method (ASTM International, 2024a).

  + *Ignition temperature.* A general term for the temperature at which a material or its vapor ignites under stated conditions. Ignition by an external flame differs from spontaneous ignition.

  + *Autoignition temperature.* The minimum temperature at which a substance ignites in air without an external spark or flame under a specified test procedure. It is distinct from flash point.

  + *Volatility.* The tendency of a liquid to vaporize. A volatile contaminant, such as fuel or solvent, can lower the measured flash point of used oil (ASTM International, 2024a).

  + *Flammability.* The ability of a substance or its vapor to ignite and burn under suitable conditions. It depends on vapor concentration, oxygen availability, temperature, and ignition energy.

  + *Open-Cup Tester.* Test apparatus in which a liquid sample is heated in a cup open to the surrounding atmosphere while an ignition source is applied at prescribed intervals.

  + *Cleveland Open Cup Tester.* A standardized open-cup apparatus used in ASTM D92 to determine flash point and, when required, fire point of petroleum products within the method's scope (ASTM International, 2024a).

  + *Acidity.* The presence or amount of acidic constituents in a material. Lubricant acidity is commonly evaluated by a standardized acid-number method rather than an ordinary aqueous pH reading.

  + *Alkalinity.* The capacity of a material to neutralize acid. In lubricants, alkaline reserve is important in some formulations and is evaluated using an appropriate base-number test.

  + *Acid Number (AN).* The quantity of potassium hydroxide, expressed in milligrams, needed to neutralize acidic constituents in one gram of oil. It is reported in mg KOH/g (ASTM International, 2024b).

  + *Total Acid Number (TAN).* A common term for the acid-number result of a lubricant. Comparing used-oil results with a new-oil baseline can help identify changes during service (ASTM International, 2024b).

  + *Base Number (BN).* A test result indicating a lubricant's ability to neutralize acid under a specified method. It is relevant to oils formulated with an alkaline reserve and is not simply the inverse of acid number.

  + *Oxidation of Lubricating Oil.* A chemical reaction between oil constituents and oxygen. In service, oxidation can produce acidic compounds and deposits and change viscosity (Mortier et al., 2010).

  + *Oil Degradation.* An unwanted change in lubricant properties during storage or service. Oxidation, thermal stress, contamination, additive depletion, and mechanical shear are possible causes.

  + *Contamination.* The entry of unwanted material—such as fuel, water, coolant, dust, process fluid, or solvent—into a lubricant.

  + *Lubrication Failure.* A condition in which the lubricant film or lubrication system can no longer adequately separate, cool, or protect moving surfaces, potentially causing excessive friction, wear, overheating, or seizure.
+ *Flash Point and Fire Point*

  + *What is flash point?*

    Flash point is the lowest temperature at which a liquid produces enough vapor near its surface to form an ignitable mixture with air. When a test flame is applied, the vapor may ignite briefly. The liquid does not necessarily continue burning. The reported value must be associated with its test method because open-cup and closed-cup results are not directly interchangeable (ASTM International, 2024a).

  + *What is fire point?*

    Fire point is the temperature at which vapor above a heated sample ignites and sustains combustion for the period specified by the method. It indicates that vapor is being generated quickly enough to support continued burning. ASTM D92 includes a fire-point determination, although ASTM notes that fire point is not commonly specified and that precision for this result was not established in its current interlaboratory program (ASTM International, 2024a).

  + *What is the difference between flash point and fire point?*

    #table(
      columns: 2,
      align: (left + top),
      stroke: stroke-standard,
      inset: inset-standard,
      [*Flash point*], [*Fire point*],
      [The vapor produces a momentary flash when the test flame is applied.], [The vapor ignites and continues burning for the required observation period.],
      [Shows when an ignitable vapor-air mixture first forms under the test conditions.], [Shows when vapor generation can sustain combustion under the test conditions.],
      [Normally observed first during gradual heating.], [Normally observed at a higher temperature during continued heating.],
    )

  + *Why is the fire point generally higher than the flash point?*

    At flash point, the vapor-air mixture can ignite, but the rate of vapor production may not be enough to keep the flame supplied with fuel. Further heating increases vapor generation. At fire point, the vapor supply is sufficient to sustain burning for the required period.

  + *Why are flash point and fire point important properties of lubricating oil?*

    They provide information about a lubricant's tendency to form ignitable vapor when heated. Flash point is used in product specifications and safety-related screening. A lower-than-expected value in used engine oil can indicate contamination by a volatile liquid, such as gasoline. These results must still be considered with the system's operating conditions and other relevant safety information; flash point alone does not describe the actual fire risk (ASTM International, 2024a).

  + *What factors can affect the flash point of lubricants?*

    The main factors include the oil's base-stock composition, the presence of volatile fuel or solvent, sample handling, and the test procedure. Fuel dilution can lower the measured flash point because fuel is generally more volatile than lubricating oil. Evaporation during handling or a nonrepresentative sample can also affect the result. Heating rate, apparatus condition, and the test method must be controlled for meaningful comparison.

  + *How can fuel contamination affect the flash point of engine oil?*

    Fuel entering the crankcase can dilute engine oil and lower its flash point. The same contamination can reduce viscosity and weaken the lubricating film. Possible causes include injector leakage, incomplete combustion, or repeated cold operation. A low flash-point result should be confirmed with an appropriate fuel-dilution analysis; it does not identify the cause by itself (ASTM International, 2024a).

  + *Why is a higher flash point generally preferred for high-temperature applications?*

    Under the same test method, a higher flash point means that the sample must reach a higher temperature before it produces ignitable vapor. This can provide a greater margin against vapor ignition. However, flash point alone cannot establish whether an oil is suitable for high-temperature service. Viscosity at operating temperature, oxidation stability, volatility, additive performance, material compatibility, and the equipment manufacturer's requirements must also be considered (Pirro et al., 2016).

  + *What are the possible consequences of using a lubricant with a low flash point?*

    A low flash point can indicate a reduced margin against vapor ignition and may point to volatile contamination. If the cause is fuel dilution, the oil may also have reduced viscosity and provide a weaker lubricating film. The actual hazard depends on the complete system, including temperature, ventilation, containment, and possible ignition sources.

  + *Why determine flash point and fire point in industrial machinery?*

    The results can support lubricant acceptance, investigation of abnormal oil condition, and screening for volatile contamination. They are useful alongside viscosity, water content, particle contamination, oxidation indicators, and operating history. They should not be used alone to approve a lubricant or declare a machine safe.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Flash point compared with fire point*]
        #grid(
          columns: (1fr, 1fr),
          column-gutter: gutter-standard,
          [#box(width: 100%, fill: color-flash-bg, inset: inset-standard, radius: radius-standard)[
            *FLASH POINT*
            #align(center)[#text(weight: "bold", fill: color-flash-text)[Brief flash]]
            Vapor ignites momentarily; burning does not continue.
          ]],
          [#box(width: 100%, fill: color-fire-bg, inset: inset-standard, radius: radius-standard)[
            *FIRE POINT*
            #align(center)[#text(weight: "bold", fill: color-fire-text)[Sustained flame]]
            Vapor generation supports continued burning.
          ]],
        )
        #align(center)[Temperature increases as the sample is heated →]
      ],
      caption: [Conceptual comparison of momentary ignition and sustained combustion. This illustration is not a temperature scale.]
    )

+ *Apparatus and Testing Methods*

  The apparatus depends on the procedure. ASTM D92 specifies a Cleveland open-cup tester with a test cup, controlled heating arrangement, temperature-measuring device, and test-flame application device. The tripod, beaker, thermometer, matchstick, wire gauze, Bunsen burner, and test tube listed below are common instructional laboratory items; they are not all components of the standardized Cleveland apparatus. The standardized method and equipment instructions take precedence (ASTM International, 2024a).

  + *Open-Cup Tester.* Holds the lubricant sample in an open vessel while it is heated and exposed to a test flame at prescribed intervals. The Cleveland tester is designed to provide controlled test conditions.

  + *Tripod.* A three-legged support used in a basic demonstration setup to hold a vessel above a heat source. It is not a substitute for the heating assembly of a standardized tester.

  + *Beaker.* A heat-resistant glass vessel used for holding, transferring, or preparing liquids during general laboratory work. It is not the test cup specified for ASTM D92.

  + *Thermometer.* Measures sample temperature during heating. Its range, position, and calibration must be appropriate for the selected method.

  + *Matchstick.* A simple ignition source that may be shown in an elementary demonstration. Standardized equipment uses the ignition application device specified by its method; a matchstick should not be substituted.

  + *Wire Gauze.* A support that distributes heat and supports glassware in some basic burner demonstrations. It is not a required component of the Cleveland open-cup tester.

  + *Bunsen Burner.* A laboratory gas burner used as a heat source in some elementary demonstrations. A standardized test uses the controlled heating arrangement of the specified apparatus, not an improvised burner setup.

  + *Test Tube.* A small glass vessel used to contain or heat small quantities of material in general laboratory work. It is not the sample container used for the Cleveland open-cup test.

  + *What is the operating principle of an open-cup tester?*

    A sample is heated in an open cup under controlled conditions. As its temperature rises, vapor forms above the liquid. A test flame is applied at prescribed intervals. The temperature at the first distinct flash is recorded as flash point. Heating continues until vapor sustains combustion for the required period, identifying fire point when the method calls for it (ASTM International, 2024a).

  + #block(breakable: false)[
    *How does the apparatus determine flash point?*

    The sample is heated at the rate specified by the method while its temperature is monitored. A test flame is passed over the cup at prescribed intervals. The temperature at the first distinct flash is recorded as flash point. The apparatus, sample preparation, heating rate, and flame application must follow the selected method.
  ]

  + *How is the fire point determined?*

    After flash point has been observed, heating continues under the method's specified conditions. Fire point is the temperature at which vapor ignites and sustains burning for the required observation period. ASTM D92 includes this determination, although ASTM notes that fire point is not commonly specified (ASTM International, 2024a).

  + *Why is a thermometer necessary?*

    A thermometer or temperature sensor measures the sample temperature used to report both points. An unsuitable range, incorrect position, or poor calibration can make the result unreliable.

  + *Why must the lubricant be heated gradually?*

    Controlled heating keeps test conditions consistent and helps prevent temperature overshoot. Heating too quickly can cause the first flash to be missed. The required heating rate is specified by the selected method and must not be improvised.

  + *What is the purpose of the ignition source?*

    The ignition source tests whether vapor above the heated sample can ignite. The first momentary flash identifies flash point; sustained burning, when measured by the method, identifies fire point. The source and its application must match the standardized procedure.

  + *What precautions must be observed when conducting the test?*

    The test involves hot oil and an ignition source. It must be performed only by trained personnel using the approved apparatus and written laboratory procedure. Maintain ventilation, wear suitable protective equipment, remove unnecessary combustible materials, provide appropriate fire protection, avoid leaning over the cup, and allow the apparatus to cool before handling. Do not improvise the heating or ignition arrangement. Follow laboratory emergency and disposal procedures.

  #figure(
    block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
      #align(center)[*Cleveland open-cup tester — principal parts*]
      #image("../assets/cleveland-open-cup.svg", width: 100%)
    ],
    caption: [Schematic of the principal parts and test arrangement. This is an explanatory diagram, not a construction drawing or operating instruction.]
  )

+ *Acidity of Lubricants*

  + *What is acidity in lubricating oil?*

    Lubricating oil may contain acidic compounds from its formulation or from changes that occur during service. Laboratories commonly assess these constituents by measuring acid number. Because oil is a nonaqueous mixture, an ordinary pH reading is not a suitable substitute for a standardized acid-number test (ASTM International, 2024b).

  + *What can cause lubricating oil to become acidic?*

    Oxidation during exposure to heat and oxygen can produce acidic compounds. Other possible contributors include combustion by-products, contamination, and changes in additives. A rising acid number should be investigated with oil-analysis trends and operating information rather than assigned to one cause without further evidence.

  + *What are the purposes of blue and red litmus paper?*

    Litmus paper is a qualitative indicator for acid-base behavior in aqueous samples. Blue litmus turns red in an acidic aqueous sample; red litmus turns blue in an alkaline aqueous sample. These indicators can demonstrate the color response, but direct contact with oil does not provide a dependable measurement of lubricant acidity.

  + #block(breakable: false)[
    *What happens when blue litmus is exposed to an acidic substance?*

    In an aqueous test, blue litmus changes to red. The change indicates acidic behavior but does not measure the amount of acid present.
  ]

  + *What happens when red litmus is exposed to an alkaline substance?*

    In an aqueous test, red litmus changes to blue. The change indicates alkaline behavior but does not quantify the sample's alkalinity.

  + *How do acidic, neutral, and alkaline aqueous samples differ?*

    An acidic aqueous sample turns blue litmus red. An alkaline sample turns red litmus blue. A neutral sample normally causes no change to either paper. These color rules should not be used to classify lubricating oil by direct paper contact because oil is nonaqueous.

  + *How does oxidation contribute to oil acidity?*

    Oxidation changes oil molecules through reactions with oxygen. Some products are acidic, so acid number may rise as oxidation progresses. Oxidation can also produce varnish and sludge and alter viscosity. The rate depends on factors such as temperature, oxygen exposure, time, and catalytic metals (Mortier et al., 2010; Pirro et al., 2016).

  + *How can degraded oil affect machine components?*

    Some acidic degradation products may contribute to corrosion, depending on their chemistry and the conditions at the metal surface. Oxidation deposits can also restrict oil passages and interfere with lubrication. Acid number alone, however, cannot predict whether an oil will corrode a particular metal (ASTM International, 2024b).

  + *Why monitor acid number in preventive maintenance?*

    Comparing used-oil results with the new-oil baseline can reveal changes that may be associated with oxidation or contamination. Trending the result helps maintenance personnel decide whether further analysis is needed. Limits should be established for the particular lubricant and equipment; one universal condemning value should not be assumed.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Litmus paper and its color changes*]
        #image("../assets/litmus-color-change.svg", width: 100%)
        #grid(
          columns: (1fr, 1fr),
          column-gutter: gutter-standard,
          [*Acidic sample*
            #box(width: 100%, fill: color-blue-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-blue-text)[BLUE LITMUS]]
            ]
            #align(center)[↓]
            #box(width: 100%, fill: color-red-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-red-text)[RED]]
            ]
          ],
          [*Alkaline sample*
            #box(width: 100%, fill: color-red-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-red-text)[RED LITMUS]]
            ]
            #align(center)[↓]
            #box(width: 100%, fill: color-blue-bg, inset: inset-standard, radius: radius-standard)[
              #align(center)[#text(weight: "bold", fill: color-blue-text)[BLUE]]
            ]
          ],
        )
        #text(style: "italic")[These responses apply to aqueous indicator tests, not direct measurement of oil acidity.]
      ],
      caption: [Qualitative litmus color changes in aqueous samples.]
    )

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Simplified oil-oxidation pathway*]
        #grid(
          columns: (1fr, 0.25fr, 1fr, 0.25fr, 1fr),
          column-gutter: gutter-standard,
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Oil + oxygen*]]],
          [#align(center + horizon)[→]],
          [#align(center + horizon)[#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Heat + time + catalysts*]]],
          [#align(center + horizon)[→]],
          [#box(width: 100%, inset: inset-standard, stroke: stroke-standard, radius: radius-standard)[*Oxidation products*]],
        )
        #align(center)[↓]
        #grid(
          columns: (1fr, 1fr, 1fr),
          column-gutter: gutter-standard,
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Acidic compounds*]],
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Varnish / sludge*]],
          [#box(width: 100%, inset: inset-standard, fill: color-oxidation-bg, radius: radius-standard)[*Viscosity change*]],
        )
      ],
      caption: [Generalized pathway; the actual products and rate of degradation depend on oil formulation and service conditions.]
    )

+ *Engineering Applications and Analysis*

  + *An industrial engine uses oil with a relatively low flash point. What problems could occur?*

    A low result can indicate that the oil may form ignitable vapor at a lower temperature than expected. It may also indicate fuel dilution. If fuel has entered the crankcase, viscosity can fall and the lubricating film can become weaker. The result should be confirmed and investigated with suitable fuel-dilution and viscosity tests.

  + *Used engine oil has a lower flash point than the original oil. What could explain the change?*

    Fuel dilution is one possible explanation because gasoline and diesel fuel are more volatile than engine oil. A cleaning solvent or another volatile contaminant may also lower the result. The test should be repeated on a representative sample and followed by an appropriate contamination analysis; the flash-point change alone does not identify the contaminant (ASTM International, 2024a).

  + *Why consider flash point and fire point when selecting oil for a high-temperature machine?*

    These values provide information about vapor ignition and sustained combustion under defined test conditions. They are relevant to selection and safety screening, but they do not replace checks of viscosity at operating temperature, oxidation stability, volatility, additive performance, material compatibility, and the machine manufacturer's requirements.

  + *A lubricant turns blue litmus paper red. What does this indicate?*

    For an aqueous sample, the color change indicates acidic behavior. If the paper was placed directly in oil, the result should not be treated as a reliable acid-number measurement. A suitable oil-analysis method, such as ASTM D664 potentiometric titration, is needed to determine acid number.

  + *What effects may increasing acidity have on bearings, gears, and other components?*

    Depending on the compounds present and the operating conditions, acidic products may contribute to corrosion. Oxidation deposits can also restrict oil flow and interfere with lubrication. The engineer should compare acid-number trends with viscosity, water, oxidation, contamination, wear-debris results, and machine condition. Acid number alone cannot establish that a component will corrode (ASTM International, 2024b).

  + *Why is regular lubricant testing important in industrial maintenance?*

    Regular sampling establishes a baseline and helps reveal changes before they become obvious during machine operation. Results can guide further investigation of contamination, viscosity change, oxidation, additive condition, or wear debris. They are most useful when samples are collected consistently and interpreted with operating history and equipment limits.

    *Examples of machinery that use lubricating oil*

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #grid(
          columns: 3,
          column-gutter: gutter-standard,
          [#image("../assets/industrial-gearbox.svg", width: 100%)
            *Industrial gearbox*
            Oil separates gear teeth and lubricates bearings.
          ],
          [#image("../assets/industrial-turbine.svg", width: 100%)
            *Industrial turbine*
            Circulating oil lubricates shaft bearings and removes heat.
          ],
          [#image("../assets/industrial-compressor.svg", width: 100%)
            *Industrial compressor*
            Oil lubricates bearings and, in some designs, gears or rotors.
          ],
        )
      ],
      caption: [Examples of industrial machinery that use lubricating oil. The lubrication arrangement depends on the machine design.]
    )

+ *Standards and Technical References*

  + *ASTM D92-24 — Standard Test Method for Flash and Fire Points by Cleveland Open Cup Tester*

    ASTM D92-24 describes manual and automated Cleveland open-cup procedures for determining the flash point and fire point of petroleum products. Its stated scope covers products with flash points above 79 °C and below 400 °C, except fuel oils. The standard explains that flash point is one measure of a sample's tendency to form a flammable mixture with air under controlled laboratory conditions. It may also help identify volatile contamination, such as gasoline in engine oil (ASTM International, 2024a).

    ASTM cautions that the test does not, by itself, assess fire risk under actual operating or fire conditions. It also notes that fire point is not commonly specified and that precision for fire-point results was not determined in the current interlaboratory program. These limitations should be considered when interpreting results (ASTM International, 2024a).

  + *ASTM D664-24 — Standard Test Method for Acid Number of Petroleum Products by Potentiometric Titration*

    ASTM D664-24 determines acidic constituents in petroleum products and lubricants by potentiometric titration. For lubricants soluble or nearly soluble in the specified solvent mixture, the method reports acid number as milligrams of potassium hydroxide required to neutralize the acidic constituents in one gram of sample (ASTM International, 2024b).

    The result can be used in quality control and to monitor relative changes in oil during service. ASTM states that acid number is not an absolute property for predicting oil performance. Because acidic compounds differ in their corrosive behavior, the result cannot be used by itself to predict corrosiveness toward metals. Any oil-condemnation limits must be established empirically for the product and application (ASTM International, 2024b).

  + *How do these standards contribute to lubricant evaluation?*

    ASTM D92 provides a controlled method for measuring flash and fire points. ASTM D664 provides a method for measuring acid number. The results describe different properties and should be interpreted alongside other tests, such as viscosity, water content, contamination, oxidation, and wear-debris analysis. Neither standard replaces equipment-specific limits or the manufacturer's lubricant requirements.

*Conclusion*

Flash point and fire point describe different responses of a heated oil sample to an ignition source. Flash point is associated with a momentary flash, while fire point is associated with sustained burning under the test conditions. These values can help screen lubricant volatility and investigate possible volatile contamination, but they do not establish the complete fire risk of a machine.

Acid number measures the amount of base needed to neutralize acidic constituents in an oil sample. A change from the new-oil baseline can indicate a change in oil condition, but the result must be interpreted with other analyses and the machine's operating history. Litmus paper demonstrates acid-base behavior in aqueous samples; it is not a quantitative test for oil acidity.

For maintenance decisions, these tests are most useful as part of a wider oil-analysis program. The engineer should use a suitable test method, representative samples, and equipment-specific limits before diagnosing a fault or recommending an oil change.

#pagebreak()
*References*

ASTM International. (2024a). #link("https://doi.org/10.1520/D0092-24")[*Standard test method for flash and fire points by Cleveland open cup tester*] (ASTM Standard No. D92-24). #link("https://store.astm.org/standards/d92")[ASTM publisher page]. <ref-astm-d92>

ASTM International. (2024b). #link("https://doi.org/10.1520/D0664-24")[*Standard test method for acid number of petroleum products by potentiometric titration*] (ASTM Standard No. D664-24). #link("https://store.astm.org/standards/d664")[ASTM publisher page]. <ref-astm-d664>

Mortier, R. M., Fox, M. F., & Orszulik, S. T. (Eds.). (2010). #link("https://doi.org/10.1007/978-1-4020-8662-5")[*Chemistry and technology of lubricants*] (3rd ed.). Springer.

Pirro, D. M., Webster, M., & Daschner, E. (2016). #link("https://www.routledge.com/Lubrication-Fundamentals-Third-Edition-Revised-and-Expanded/Pirro-Webster-Daschner/p/book/9781498752909")[*Lubrication fundamentals*] (3rd ed., revised and expanded). CRC Press.

Stachowiak, G. W., & Batchelor, A. W. (2013). #link("https://doi.org/10.1016/C2011-0-07515-4")[*Engineering tribology*] (4th ed.). Butterworth-Heinemann.

