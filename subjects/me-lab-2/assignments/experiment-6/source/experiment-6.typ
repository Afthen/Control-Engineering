#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 6",
  title: "Measurement of the Heating Surface of a Fire-Tube Boiler",
)

*I. OBJECTIVES*

1. Determine the heating surface area of the EARIST fire-tube boiler from its measured dimensions.
2. Explain the relationship between boiler heating surface and heat-transfer capacity.
3. Compare the experimental heating surface with the reference or rated value.
4. Calculate the equivalent evaporation and theoretical heating surface associated with a 100 boiler-horsepower fire-tube boiler.



*Submission basis.* The boiler inspection and dimensional survey were not conducted for this submission. No tube counts, diameters, exposed lengths, crown-sheet dimensions, or measured reference comparison are claimed. The report provides the calculation method and completes the independent theoretical 100-BHP problem using the stated assignment guideline. The actual boiler heating-surface result and percent difference remain undetermined because the required dimensions and verified reference value are unavailable.

*II. THEORY*

The boiler heating surface is the heat-transfer area through which heat passes from the hot gas or furnace side to the water or steam side. For boiler heating-surface measurement, the surface is measured on the side receiving heat. The measured area therefore depends on the geometry and on which surfaces are exposed to the hot gases.

For a cylindrical furnace or tube, the lateral heating surface is

$ A = pi D L N $

where $D$ is the diameter measured on the heat-receiving side, $L$ is the exposed length, and $N$ is the number of similar tubes or surfaces.

For the furnace pass:

$ A_F = pi D_m L N_1 $

For the second pass:

$ A_2 = pi D_("i2") L N_2 $

For the third pass:

$ A_3 = pi D_("i3") L N_3 $

The third-pass diameter is written as $D_("i3")$ to distinguish it from the second-pass diameter. The actual tube count and diameter must be taken from the measured boiler arrangement.

For a circular crown-sheet projection with tube and furnace openings, the net projected area may be expressed as

$ A_("cs") = pi/4 (d_("Cn")^2 - D_m^2 - N_2 D_("i2")^2 - N_3 D_("i3")^2) $

Use this expression only when the measured crown sheet is circular and the listed openings are the complete set of areas to be excluded. If the actual crown-sheet shape or opening arrangement differs, calculate the exposed area from the actual geometry instead.

The total heating surface is

$ "HS" = A_F + A_2 + A_3 + A_("cs") $

All dimensions in a calculation must use the same unit. If diameters and lengths are measured in inches, the resulting area is in square inches. Convert to square feet by dividing by 144:

$ "HS"_("ft^2") = "HS"_("in^2")/144 $

A conventional boiler horsepower represents the evaporation of 34.5 lb of water per hour from and at 212 deg F. Its equivalent heat rate is approximately 33,475 Btu/h. The equivalent evaporation is

$ E_("eq") = E_("actual") F_E $

where $F_E$ is the factor of evaporation. On a heat-content basis,

$ F_E = (h_s - h_("fw"))/970.3 $

where $h_s$ is the specific enthalpy of steam at the stated condition and $h_("fw")$ is the feedwater enthalpy, both in Btu/lb. The developed boiler horsepower is

$ "BHP"_("developed") = E_("eq")/34.5 $

For the heating-surface guideline stated in the assignment, a fire-tube boiler uses approximately 0.91 square metres per boiler horsepower. This is a theoretical comparison basis, not a substitute for the manufacturer's rated heating surface.

*III. APPARATUS*

1. Inside caliper.
2. Outside caliper.
3. Steel tape.
4. Long wooden measuring rod.
5. Chalk or marker.
6. EARIST fire-tube boiler / steam generator.

*IV. PROCEDURE*

1. Confirm that the boiler is shut down, isolated, depressurized, cooled, and released for inspection by the responsible instructor or competent person.
2. Open the designated rear access cover only after authorization and after confirming that the boiler is in a safe condition.
3. Identify the furnace and each tube pass. Count the tubes in every pass and record the count.
4. Use the wooden rod to transfer the accessible tube length. Mark the measured position and measure the length with the steel tape.
5. Measure the appropriate inside or outside tube diameter with the caliper. Record which diameter was measured and which side is exposed to the hot gas.
6. Measure the crown-sheet dimensions and identify the openings that must be excluded from the projected area.
7. Record all dimensions and units before calculating the individual areas.
8. Calculate each heating-surface contribution, sum the areas, and convert the final value to square feet.
9. Compare the experimental result with the verified reference value and calculate the percent difference.

*V. DATA SHEET*

#table(
  columns: 7,
  table.header([Pass / surface], [Tube count $N$], [Inside diameter (in)], [Outside diameter (in)], [Exposed length (in)], [Area (in²)], [Area (ft²)]),
  [Furnace / first pass], [], [], [], [], [], [],
  [Second pass], [], [], [], [], [], [],
  [Third pass], [], [], [], [], [], [],
  [Crown sheet], [-], [-], [-], [-], [], [],
)

#table(
  columns: 2,
  table.header([Reference heating surface], [Experimental heating surface]),
  [], [],
)

Percent difference: calculate from the measured and reference values.

*VI. COMPUTATIONS*

*1. Furnace / first pass*

$ A_F = pi D_m L N_1 $

*2. Second pass*

$ A_2 = pi D_("i2") L N_2 $

*3. Third pass*

$ A_3 = pi D_("i3") L N_3 $

*4. Crown sheet*

$ A_("cs") = pi/4 (d_("Cn")^2 - D_m^2 - N_2 D_("i2")^2 - N_3 D_("i3")^2) $

*5. Total heating surface*

$ "HS" = A_F + A_2 + A_3 + A_("cs") $

*6. Percent difference*

$ percent " difference" = abs("HS"_("exp")-"HS"_("ref"))/"HS"_("ref") times 100percent $

*7. 100 boiler-horsepower fire-tube boiler*

Steaming capacity at the conventional equivalent-evaporation basis:

$ E_("eq") = 100 times 34.5 = 3450 " lb/h" $

Theoretical heating surface using the assignment's fire-tube guideline:

$ "HS"_("theoretical") = 100 times 0.91 = 91 " m"^2 $

$ 91 " m"^2 times 10.7639 = 979.5 " ft"^2 $

The steaming capacity above is equivalent evaporation from and at 212 deg F. Actual steam production depends on feedwater temperature and steam pressure and must be calculated using the factor of evaporation.

*VII. QUESTIONS AND ANSWERS*

*1. Define the following terms.*

a. *Developed boiler horsepower.* The boiler output expressed as equivalent evaporation divided by 34.5 lb/h per boiler horsepower. It is based on the actual operating evaporation rate converted to the conventional reference condition.

b. *Rated boiler horsepower.* The boiler output rating assigned by the manufacturer or established by the applicable rating basis. It must be distinguished from the boiler horsepower calculated from a particular operating test.

c. *Steam generator.* A pressure-containing heat exchanger or boiler system that transfers heat to water to produce steam for an external process or prime mover.

d. *Factor of evaporation.* The ratio of the heat required to produce one pound of steam at the actual operating condition from the actual feedwater condition to the heat required to evaporate one pound of water from and at 212 deg F.

e. *Equivalent evaporation.* The actual evaporation converted to the equivalent mass of water evaporated from and at 212 deg F. It permits comparison of boilers operating at different feedwater and steam conditions.

*2. For a 100 HP fire-tube boiler, determine the steaming capacity and theoretical heating surface.*

The equivalent steaming capacity is $3,450\ "lb/h"$. Using the assignment's $0.91\ "m"^2/"BHP"$ guideline, the theoretical heating surface is $91\ "m"^2$, or approximately $979.5\ "ft"^2$.

*VIII. DISCUSSION*

1. Heating surface is measured on the side receiving heat because that is the surface through which heat enters the boiler's working fluid from the hot gases. Consistent measurement on the heat-receiving side provides a common basis for comparing boiler designs and estimating heat-transfer capacity.

2. For a cylindrical tube, the lateral surface area is $A=pi D L N$. Increasing the heat-side diameter, exposed length, or number of tubes increases the total heating surface in direct proportion, provided the other dimensions remain unchanged.

3. An incorrect pass count omits or double-counts heating surfaces. Using the wrong diameter also changes the calculated circumference and therefore the area. The diameter must correspond to the surface on the side receiving heat, as required by the assignment's measurement convention.

4. The measured area cannot be compared with a reference value because no dimensional survey was conducted and no verified reference heating-surface value is available in the report. Likely sources of uncertainty in a future survey include inaccessible tube lengths, caliper alignment, uncertainty over which diameter is required, incorrect tube counts, and assumptions about the exposed crown-sheet geometry.

5. The theoretical heating-surface guideline is a general design comparison, not a certified rating. Actual boiler capacity also depends on heat-transfer conditions, combustion, circulation, fouling, materials, operating pressure, and the manufacturer's design. The manufacturer's rated data and applicable inspection documentation take precedence over a simplified area-per-horsepower estimate.

The actual boiler heating surface and percent difference remain undetermined. No measured dimensions or inspection findings are implied by this discussion.

*IX. CONCLUSION AND RECOMMENDATION*

The report establishes the formulas required to calculate the heating surface of the furnace, tube passes, and crown sheet, and completes the theoretical 100-BHP calculation using the assignment's stated guideline. The actual heating surface and percent difference cannot be determined because the boiler was not surveyed and the required dimensions and verified reference value are unavailable. Those values must remain unreported rather than estimated. The theoretical result of 91 m², equivalent to approximately 979.5 ft², is a guideline-based calculation and must not be presented as the measured area or manufacturer's rating.

*X. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

National Board of Boiler and Pressure Vessel Inspectors. (n.d.). *Boiler basics and boiler horsepower*. #link("https://www.nationalboard.org/")[National Board].\n\nAmerican Society of Mechanical Engineers. (2023). *ASME Boiler and Pressure Vessel Code, Section I: Rules for construction of power boilers*. ASME.

Çengel, Y. A., Boles, M. A., & Kanoğlu, M. (2019). *Thermodynamics: An engineering approach* (9th ed.). McGraw-Hill Education.
