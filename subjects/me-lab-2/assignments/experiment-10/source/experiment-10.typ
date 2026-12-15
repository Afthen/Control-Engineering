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

#set text(
  font: "Roboto",
  stretch: 50%,
  size: 12pt,
)

#set align(center)

*Activity 15*

*M.E. Laboratory 2*

*EXPERIMENT NO. 10: Test for Flash Point, Fire Point, and Acidity of Lubricants*

#table(
  columns: 3,
  align: (left + top),
  stroke: stroke-standard,
  inset: inset-standard,
  [Malgapo, Mark Justin],
  [Eulogio "Amang" Rodriguez Institute of Science and Technology],
  [Activity 15],
  [BSME 4A],
  [Control Engineering],
  [December 11, 2026],
)

#set align(left)

*Introduction*

Lubricating oil forms a film between moving surfaces. This film reduces direct contact, friction, and wear. Oil can also carry heat away from components, limit corrosion, and transport contaminants to a filter or sump. Its suitability therefore depends on more than viscosity; volatility, oxidation stability, additive chemistry, and compatibility with the machine also matter (#link(<ref-pirro>)[Pirro et al., 2016;] #link(<ref-mortier>)[Mortier et al., 2010]).

This research paper examines three lubricant properties: flash point, fire point, and acid number. Flash and fire points describe how vapor above a heated sample responds to an ignition source. Acid number measures the amount of base needed to neutralize acidic constituents in an oil sample. These properties provide different information and should not be treated as interchangeable measures of oil quality (#link(<ref-astm-d92>)[ASTM International, 2024a], #link(<ref-astm-d664>)[2024b]).

#set enum(full: true, numbering: (..nums) => {
  let n = nums.pos()
  numbering(if n.len() == 1 { "I." } else if n.len() == 2 { "1." } else { "a." }, n.last())
})

+ *Definition of Terms*

  + *Lubricant.* A substance introduced between surfaces in relative motion to reduce friction and wear. Depending on the application, it may also remove heat, protect against corrosion, and carry contaminants away.

  + *Lubricating oil.* A liquid lubricant made from base oil and, when required, performance additives. Its properties must suit the machine, load, temperature, and operating environment (#link(<ref-pirro>)[Pirro et al., 2016]).

  + *Viscosity.* A fluid's resistance to flow. In a lubricated machine, viscosity affects oil circulation and the ability to maintain a separating film between loaded surfaces (#link(<ref-stachowiak>)[Stachowiak & Batchelor, 2013]).

  + *Flash point.* The lowest temperature at which vapor above a sample flashes momentarily when an ignition source is applied under a specified test method. The result depends on the method used and is not a complete measure of fire risk (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *Fire point.* The temperature at which vapor above a heated sample ignites and continues to burn for the observation period specified by the test method. It is generally observed after flash point during continued heating in an open-cup test (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *Ignition temperature.* The temperature at which a substance or its vapor can ignite when an ignition source is present under specified conditions. The term is used broadly and should not be confused with a standardized flash-point result.

  + *Autoignition temperature.* The minimum temperature at which a substance ignites in air without an external flame or spark under a specified test method. It is distinct from flash point, which involves applying an ignition source.

  + *Volatility.* The tendency of a liquid to vaporize. A volatile contaminant, such as fuel or solvent, can lower the measured flash point of used oil (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *Flammability.* The ability of a material or vapor-air mixture to ignite and burn. It depends on composition and conditions such as temperature, concentration, pressure, and oxygen availability.

  + *Open-Cup Tester.* An apparatus in which a liquid sample is heated in a cup open to the surrounding atmosphere while a test flame is applied at prescribed intervals. The method and apparatus configuration determine the reported result.

  + *Cleveland Open Cup Tester.* A standardized open-cup apparatus used in ASTM D92 to determine flash point and fire point of suitable petroleum products. It includes a test cup, controlled heating arrangement, temperature-measuring device, and test-flame applicator (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *Acidity.* The presence or amount of acidic constituents in a material. For lubricating oil, it is commonly evaluated by an acid-number method rather than by directly measuring aqueous pH.

  + *Alkalinity.* The capacity of a material to neutralize acid. In lubricants, reserve alkalinity is relevant to formulations such as many engine oils and is commonly assessed using a base-number test.

  + *Acid number (AN).* The quantity of potassium hydroxide, expressed in milligrams, needed to neutralize acidic constituents in one gram of oil. It is reported in mg KOH/g and is an operational test result, not the concentration of one particular acid (#link(<ref-astm-d664>)[ASTM International, 2024b]).

  + *Total acid number (TAN).* A common term for the acid-number result of a lubricant. Comparing used-oil results with a new-oil baseline can help identify changes during service, but limits must be established for the particular oil and application (#link(<ref-astm-d664>)[ASTM International, 2024b]).

  + *Base number (BN).* A test result indicating a lubricant's ability to neutralize acid under a specified method. It is relevant to oils formulated with an alkaline reserve, such as many engine oils. It is not simply the inverse of acid number.

  + *Oxidation of lubricating oil.* A chemical reaction between oil constituents and oxygen. In service, oxidation can produce acidic compounds and deposits and can change the oil's viscosity and other properties (#link(<ref-mortier>)[Mortier et al., 2010;] #link(<ref-soleimani>)[Soleimani et al., 2014]).

  + *Oil degradation.* A change in a lubricant's properties during storage or service. Oxidation, thermal stress, contamination, additive depletion, and mechanical shear are possible causes.

  + *Contamination.* The entry of unwanted material—such as fuel, water, coolant, dust, process fluid, or solvent—into a lubricant. The contaminant should be identified through suitable analysis rather than inferred from one test result.

  + *Lubrication failure.* A condition in which the lubricant film or lubrication system no longer adequately separates and protects moving surfaces. It can result from unsuitable viscosity, starvation, contamination, overheating, degradation, or component/system faults.

+ *Flash Point and Fire Point*

  + *What is flash point?*

    Flash point is the lowest temperature at which a liquid produces enough vapor near its surface to form an ignitable mixture with air. When a test flame is applied, the vapor may ignite briefly. The liquid does not necessarily continue burning. The reported value must be associated with its test method because open-cup and closed-cup results are not directly interchangeable (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *What is fire point?*

    Fire point is the temperature at which vapor above a heated sample ignites and sustains combustion for the period specified by the method. It indicates that vapor is being generated quickly enough to support continued burning. ASTM D92 includes a fire-point determination, although ASTM notes that fire point is not commonly specified and that precision for this result was not established in its current interlaboratory program (#link(<ref-astm-d92>)[ASTM International, 2024a]).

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

  + #block(breakable: false)[
    *Why is the fire point generally higher than the flash point?*

    At flash point, the vapor-air mixture can ignite, but the rate of vapor production may not be enough to keep the flame supplied with fuel. Further heating increases vapor generation. At fire point, the vapor supply is sufficient to sustain burning for the required period.
  ]

  + *Why are flash point and fire point important properties of lubricating oil?*

    They provide information about a lubricant's tendency to form ignitable vapor when heated. Flash point is used in product specifications and safety-related screening. A lower-than-expected value in used engine oil can indicate contamination by a volatile liquid, such as gasoline. These results must still be considered with the system's operating conditions and other relevant safety information; flash point alone does not describe the actual fire risk (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *What factors can affect the flash point of lubricants?*

    The main factors include the oil's base-stock composition, the presence of volatile fuel or solvent, sample handling, and the test procedure. Fuel dilution can lower the measured flash point because fuel is generally more volatile than lubricating oil. Evaporation during handling or a nonrepresentative sample can also affect the result. Heating rate, apparatus condition, and the test method must be controlled for meaningful comparison.

  + *How can fuel contamination affect the flash point of engine oil?*

    Fuel entering the crankcase can dilute engine oil and lower its flash point. The same contamination can reduce viscosity and weaken the lubricating film. Possible causes include injector leakage, incomplete combustion, or repeated cold operation. A low flash-point result should be confirmed with an appropriate fuel-dilution analysis; it does not identify the cause by itself (#link(<ref-astm-d92>)[ASTM International, 2024a]).

  + *Why is a lubricant with a higher flash point generally preferred for high-temperature applications?*

    Under the same test method, a higher flash point means that the sample must reach a higher temperature before it produces ignitable vapor. This can provide a greater margin against vapor ignition. However, flash point alone cannot establish whether an oil is suitable for high-temperature service. Viscosity at operating temperature, oxidation stability, volatility, additive performance, material compatibility, and the equipment manufacturer's requirements must also be considered (#link(<ref-pirro>)[Pirro et al., 2016]).

  + #block(breakable: false)[
    *What are the possible consequences of using lubricants with low flash points?*

    A low flash point can indicate a reduced margin against vapor ignition and may point to volatile contamination. If the cause is fuel dilution, the oil may also have reduced viscosity and provide a weaker lubricating film. The actual hazard depends on the complete system, including temperature, ventilation, containment, and possible ignition sources.
  ]

  + *What is the importance of determining the flash point and fire point in industrial machinery?*

    The results can support lubricant acceptance, investigation of abnormal oil condition, and screening for volatile contamination. They are useful alongside viscosity, water content, particle contamination, oxidation indicators, and operating history. They should not be used alone to approve a lubricant or declare a machine safe.

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Flash point compared with fire point*]
        #grid(
          columns: (1fr, 1fr),
          column-gutter: gutter-standard,
          [#box(width: 100%, fill: color-flash-bg, inset: inset-standard, radius: radius-standard)[
            *FLASH POINT*
            #align(center)[[*Brief flash*]]
            Vapor ignites momentarily; burning does not continue.
          ]],
          [#box(width: 100%, fill: color-fire-bg, inset: inset-standard, radius: radius-standard)[
            *FIRE POINT*
            #align(center)[[*Sustained flame*]]
            Vapor generation supports continued burning.
          ]],
        )
        #align(center)[Temperature increases as the sample is heated →]
      ],
      caption: [Flash point and fire point comparison.]
    )

+ *Apparatus and Testing Methods*

  #enum(start: 1, numbering: "1.", full: false)[
    #block(breakable: false)[
      *Open-Cup Tester.* Holds the lubricant sample while it is heated and exposed to the test flame. In a standardized test, the cup geometry, heating arrangement, and flame application are controlled so results can be compared.
    ]
  ][
    #block(breakable: false)[
      *Tripod.* A three-legged support used in basic laboratory heating demonstrations to hold a wire gauze or vessel above a burner. It is not a defining component of the Cleveland Open Cup Tester.
    ]
  ][
    #block(breakable: false)[
      *Beaker.* A general-purpose glass vessel used for holding, mixing, or transferring liquids. It is not the test cup specified for ASTM D92 and should not be substituted for the standardized cup.
    ]
  ][
    #block(breakable: false)[
      *Thermometer.* Measures the sample temperature during heating. Its range, calibration, and position must be suitable for the selected method.
    ]
  ][
    #block(breakable: false)[
      *Matchstick.* A simple ignition source that may be mentioned in elementary demonstrations. It is not the prescribed test-flame applicator for ASTM D92; the standardized method uses a controlled test-flame arrangement.
    ]
  ][
    #block(breakable: false)[
      *Wire gauze.* A mesh support that distributes heat beneath a vessel in basic laboratory setups. It is not part of the Cleveland tester's specified cup assembly.
    ]
  ][
    #block(breakable: false)[
      *Bunsen burner.* A gas burner used as a heat source in general laboratory demonstrations. A Cleveland tester uses a controlled heating arrangement; an open flame beneath an improvised cup is not an equivalent ASTM D92 setup.
    ]
  ][
    #block(breakable: false)[
      *Test tube.* A small glass vessel used for holding or heating small quantities of material in laboratory demonstrations. It is not used as the sample cup for the Cleveland open-cup method.
    ]
  ]

  #figure(
    block(width: 100%, stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
      #image("../assets/open-cup-apparatus.svg", width: 100%)
    ],
    caption: [Open-cup flash- and fire-point test apparatus.]
  )

  *Open-Cup Testing Method*

  #enum(start: 1, numbering: "1.", full: false)[
    #block(breakable: false)[
      *What is the operating principle of an open-cup tester?*

      A sample is heated in an open cup under controlled conditions. As its temperature rises, vapor forms above the liquid. A test flame is applied at prescribed intervals. The temperature at the first distinct flash is recorded as flash point. Heating continues until the vapor sustains combustion for the required period, which identifies the fire point (#link(<ref-astm-d92>)[ASTM International, 2024a]).
    ]
  ][
    #block(breakable: false)[
      *How does the apparatus determine the flash point?*

      The sample is heated at the rate prescribed by the method while a test flame is passed over the cup at specified intervals. The temperature at the first distinct flash across the sample surface is recorded as the flash point.
    ]
  ][
    #block(breakable: false)[
      *How is the fire point determined?*

      Heating continues after the flash point has been observed. The fire point is the temperature at which the vapor ignites and sustains burning for the observation period required by the method (#link(<ref-astm-d92>)[ASTM International, 2024a]).
    ]
  ][
    #block(breakable: false)[
      *Why is a thermometer necessary during the experiment?*

      A thermometer or temperature sensor measures the sample temperature used to report both points. An unsuitable range, incorrect position, or poor calibration can make the result unreliable.
    ]
  ][
    #block(breakable: false)[
      *Why must the lubricant be heated gradually?*

      A controlled heating rate keeps test conditions consistent and helps prevent temperature overshoot. Heating too quickly can cause the first flash to be missed. The heating rate and test-flame schedule are specified by the selected method.
    ]
  ][
    #block(breakable: false)[
      *What is the purpose of the ignition source?*

      The test flame checks whether vapor above the heated sample can ignite. Applying it in the manner specified by the method makes it possible to identify the first momentary flash and, with continued heating, sustained combustion. The ignition source is a controlled part of the test, not a means of heating the sample.
    ]
  ][
    #block(breakable: false)[
      *What precautions must be observed when conducting the experiment?*

      The test involves hot oil and an ignition source, so it must only be performed by trained personnel using an approved laboratory procedure. Appropriate ventilation, protective equipment, fire protection, suitable apparatus, and safe handling and disposal practices are essential. Keep combustible materials away, avoid overfilling the cup, and follow the method's instructions for heating and flame application. The procedure must not be improvised.
    ]
  ]

+ *Acidity of Lubricants*

  + *What is acidity in lubricating oil?*

    Lubricating oil may contain acidic compounds from its formulation or from changes that occur during service. Laboratories commonly assess these constituents by measuring acid number. Because oil is a nonaqueous mixture, an ordinary pH reading is not a suitable substitute for a standardized acid-number test (#link(<ref-astm-d664>)[ASTM International, 2024b]).

  + *What can cause lubricating oil to become acidic?*

    Oxidation during exposure to heat and oxygen can produce acidic compounds. Other possible contributors include combustion by-products, contamination, and changes in additives. A rising acid number should be investigated with oil-analysis trends and operating information rather than assigned to one cause without further evidence.

  + #block(breakable: false)[
    *What is the purpose of using blue litmus paper?*

    Blue litmus is used as a qualitative indicator for acidic behavior in an aqueous sample. It turns red when exposed to an acidic aqueous solution. It does not measure acid concentration and is not a substitute for an oil acid-number test.
  ]

  + #block(breakable: false)[
    *What is the purpose of using red litmus paper?*

    Red litmus is used as a qualitative indicator for alkaline behavior in an aqueous sample. It turns blue when exposed to an alkaline aqueous solution. Direct contact with lubricating oil does not provide a dependable measurement of its acidity or alkalinity.
  ]

  + #block(breakable: false)[
    *What happens when blue litmus is exposed to an acidic substance?*

    In an aqueous test, blue litmus changes to red. The change indicates acidic behavior but does not measure the amount of acid present.
  ]

  + *What happens when red litmus is exposed to an alkaline substance?*

    In an aqueous test, red litmus changes to blue. The change indicates alkaline behavior but does not quantify the sample's alkalinity.

  + *What is the difference between acidic, neutral, and alkaline lubricants?*

    These labels describe acid-base character. In an aqueous test, acidic samples have a pH below 7, neutral samples are approximately pH 7, and alkaline samples are above pH 7. Those pH categories cannot be applied directly to nonaqueous oil. For lubricants, acid number measures acidic constituents, while base number indicates alkaline reserve; both results must be interpreted using their specified test methods.

  + *How does oxidation contribute to oil acidity?*

    Oxidation changes oil molecules through reactions with oxygen. Some products are acidic, so acid number may rise as oxidation progresses. Oxidation can also produce varnish and sludge and alter viscosity. The rate depends on factors such as temperature, oxygen exposure, time, and catalytic metals (#link(<ref-mortier>)[Mortier et al., 2010;] #link(<ref-pirro>)[Pirro et al., 2016;] #link(<ref-soleimani>)[Soleimani et al., 2014]).

  + *How can acidic lubricants affect machine components?*

    Some acidic degradation products may contribute to corrosion, depending on their chemistry and the conditions at the metal surface. Oxidation deposits can also restrict oil passages and interfere with lubrication. Acid number alone, however, cannot predict whether an oil will corrode a particular metal (#link(<ref-astm-d664>)[ASTM International, 2024b]).

  + #block(breakable: false)[
    *Why is monitoring lubricant acidity important in preventive maintenance?*

    Comparing used-oil results with the new-oil baseline can reveal changes that may be associated with oxidation or contamination. Trending the result helps maintenance personnel decide whether further analysis is needed. Limits should be established for the particular lubricant and equipment; one universal condemning value should not be assumed.
  ]

    #figure(
      block(width: 100%, stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #image("../assets/litmus-paper.svg", width: 100%)
      ],
      caption: [Color response of blue and red litmus paper in aqueous samples.]
    )

    #figure(
      block(stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
        #align(center)[*Oil oxidation and degradation pathway*]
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
      caption: [Oil oxidation and its effects on lubricant condition.]
    )

+ *Engineering Applications and Analysis*

  + *An industrial engine uses lubricating oil that has a relatively low flash point. What possible problems could occur during operation?*

    A low result can indicate that the oil may form ignitable vapor at a lower temperature than expected. It may also indicate fuel dilution. If fuel has entered the crankcase, viscosity can fall and the lubricating film can become weaker. The result should be confirmed and investigated with suitable fuel-dilution and viscosity tests.

  + #block(breakable: false)[
    *A maintenance engineer discovers that the flash point of used engine oil has decreased compared with its original condition. What possible contamination or deterioration could explain this result?*

    Fuel dilution is one possible explanation because gasoline and diesel fuel are more volatile than engine oil. A cleaning solvent or another volatile contaminant may also lower the result. The test should be repeated on a representative sample and followed by an appropriate contamination analysis; the flash-point change alone does not identify the contaminant (#link(<ref-astm-d92>)[ASTM International, 2024a]).
  ]

  + #block(breakable: false)[
    *A machine operates continuously at high temperatures. Why should the maintenance engineer consider the flash point and fire point when selecting its lubricant?*

    These results inform vapor-ignition screening; lubricant selection must also meet viscosity, oxidation, additive, compatibility, and manufacturer requirements.
  ]

  + *A lubricant turns blue litmus paper red. What does this indicate about the sample?*

    For an aqueous sample, the color change indicates acidic behavior. If the paper was placed directly in oil, the result should not be treated as a reliable acid-number measurement. A suitable oil-analysis method, such as ASTM D664 potentiometric titration, is needed to determine acid number.

  + *A used lubricating oil shows signs of increasing acidity. What possible effects could this have on bearings, gears, and other machine components?*

    Depending on the compounds present and the operating conditions, acidic products may contribute to corrosion. Oxidation deposits can also restrict oil flow and interfere with lubrication. The engineer should compare acid-number trends with viscosity, water, oxidation, contamination, wear-debris results, and machine condition. Acid number alone cannot establish that a component will corrode (#link(<ref-astm-d664>)[ASTM International, 2024b]).

  + *Why is regular lubricant testing important in industrial maintenance programs?*

    Regular sampling establishes a baseline and reveals changes before they become obvious during operation. Results guide investigation of contamination, viscosity change, oxidation, additive condition, and wear debris. Interpret consistent samples with operating history and equipment limits.

    #align(center)[
      #figure(
        block(width: 85%, stroke: stroke-standard, inset: inset-standard, radius: radius-standard)[
          #grid(
            columns: 3,
            column-gutter: gutter-standard,
            [#image("../assets/industrial-gearbox.svg", width: 100%) *Industrial gearbox*],
            [#image("../assets/industrial-turbine.svg", width: 100%) *Industrial turbine*],
            [#image("../assets/industrial-compressor.svg", width: 100%) *Industrial compressor*],
          )
        ],
        caption: [Industrial gearbox, turbine, and compressor.]
      )
    ]

#set enum(numbering: (..nums) => {
  let n = nums.pos()
  numbering(if n.len() == 1 { "I." } else if n.len() == 2 { "1." } else { "a." }, if n.len() == 1 { n.last() + 5 } else { n.last() })
})

+ #block(breakable: false)[
    *Standards and Technical References*

    #enum(start: 1, numbering: "1.", full: false)[
      #block(breakable: false)[
        *ASTM D92-24 — Standard Test Method for Flash and Fire Points by Cleveland Open Cup Tester*

        ASTM D92-24 describes manual and automated Cleveland open-cup procedures for determining the flash point and fire point of petroleum products. Its stated scope covers products with flash points above 79 °C and below 400 °C, except fuel oils. The standard explains that flash point is one measure of a sample's tendency to form a flammable mixture with air under controlled laboratory conditions. It may also help identify volatile contamination, such as gasoline in engine oil (#link(<ref-astm-d92>)[ASTM International, 2024a]).

        ASTM cautions that the test does not, by itself, assess fire risk under actual operating or fire conditions. It also notes that fire point is not commonly specified and that precision for fire-point results was not determined in the current interlaboratory program. These limitations should be considered when interpreting results (#link(<ref-astm-d92>)[ASTM International, 2024a]).
      ]
    ][
      #block(breakable: false)[
        *ASTM D664-24 — Standard Test Method for Acid Number of Petroleum Products by Potentiometric Titration*

        ASTM D664-24 determines acidic constituents in petroleum products and lubricants by potentiometric titration. For lubricants soluble or nearly soluble in the specified solvent mixture, the method reports acid number as milligrams of potassium hydroxide required to neutralize the acidic constituents in one gram of sample (#link(<ref-astm-d664>)[ASTM International, 2024b]).

        The result can be used in quality control and to monitor relative changes in oil during service. ASTM states that acid number is not an absolute property for predicting oil performance. Because acidic compounds differ in their corrosive behavior, the result cannot be used by itself to predict corrosiveness toward metals. Any oil-condemnation limits must be established empirically for the product and application (#link(<ref-astm-d664>)[ASTM International, 2024b]).
      ]
    ][
      #block(breakable: false)[
        *Explain how these standards contribute to the evaluation of lubricant quality and condition.*

        ASTM D92 provides a controlled method for measuring flash and fire points. ASTM D664 provides a method for measuring acid number. The results describe different properties and should be interpreted alongside other tests, such as viscosity, water content, contamination, oxidation, and wear-debris analysis. Neither standard replaces equipment-specific limits or the manufacturer's lubricant requirements.
      ]
    ]
  ]

#pagebreak()
*Conclusion*

Flash point and fire point describe different responses of a heated oil sample to an ignition source. Flash point is associated with a momentary flash, while fire point is associated with sustained burning under the test conditions. These values inform lubricant selection and screening for volatile contamination, but they do not establish the complete fire risk of a machine.

Acid number measures the amount of base needed to neutralize acidic constituents in an oil sample. A change from the new-oil baseline can indicate a change in oil condition, but the result must be interpreted with other analyses and the machine's operating history. Litmus paper demonstrates acid-base behavior in aqueous samples; it is not a quantitative test for oil acidity.

For maintenance decisions, these tests are most useful as part of a wider oil-analysis program. The engineer should use a suitable test method, representative samples, and equipment-specific limits before diagnosing a fault or recommending an oil change.

#pagebreak()
*References*

#set par(hanging-indent: 1em)

ASTM International. (2024a). #link("https://doi.org/10.1520/D0092-24")[*Standard test method for flash and fire points by Cleveland open cup tester*] (ASTM Standard No. D92-24). https://doi.org/10.1520/D0092-24 <ref-astm-d92>

ASTM International. (2024b). #link("https://doi.org/10.1520/D0664-24")[*Standard test method for acid number of petroleum products by potentiometric titration*] (ASTM Standard No. D664-24). https://doi.org/10.1520/D0664-24 <ref-astm-d664>

Mortier, R. M., Fox, M. F., & Orszulik, S. T. (Eds.). (2010). #link("https://doi.org/10.1007/978-1-4020-8662-5")[*Chemistry and technology of lubricants*] (3rd ed.). Springer. https://doi.org/10.1007/978-1-4020-8662-5 <ref-mortier>

Pirro, D. M., Webster, M., & Daschner, E. (2016). #link("https://www.routledge.com/Lubrication-Fundamentals-Third-Edition-Revised-and-Expanded/Pirro-Webster-Daschner/p/book/9781498752909")[*Lubrication fundamentals*] (3rd ed., revised and expanded). CRC Press. https://www.routledge.com/Lubrication-Fundamentals-Third-Edition-Revised-and-Expanded/Pirro-Webster-Daschner/p/book/9781498752909 <ref-pirro>

Soleimani, M., Sophocleous, M., Wang, L., Atkinson, J., Hosier, I. L., Vaughan, A. S., Taylor, R. I., & Wood, R. J. K. (2014). #link("https://doi.org/10.1016/j.snb.2014.03.076")[*Base oil oxidation detection using novel chemical sensors and impedance spectroscopy measurements*]. *Sensors and Actuators B: Chemical, 199*, 247–258. https://doi.org/10.1016/j.snb.2014.03.076 <ref-soleimani>

Stachowiak, G. W., & Batchelor, A. W. (2013). #link("https://doi.org/10.1016/C2011-0-07515-4")[*Engineering tribology*] (4th ed.). Butterworth-Heinemann. https://doi.org/10.1016/C2011-0-07515-4 <ref-stachowiak>
