#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 3",
  title: "Determination of the Coefficient of Discharge under Varying Head",
)

*I. OBJECTIVES*

1. Determine the coefficient of discharge, $C_d$, from the falling-head test of a reservoir.
2. Examine the relationship between elapsed time and the square root of the instantaneous head.
3. Compare the result with the constant-head method and discuss the limitations of the falling-head approximation.



*Submission basis.* This report is presented as a theoretical analysis because the laboratory test was not conducted. No reservoir dimensions, orifice dimensions, falling-head readings, or elapsed times were measured. The integrated falling-head model and calculation method are provided, but no experimental value of $C_d$ is claimed. The data and results tables are intentionally left blank rather than populated with assumed measurements.

*II. THEORY*

For a circular orifice of area $A_o$, the discharge under an instantaneous head $h$ is

$ Q = C_d A_o sqrt(2 g h) $

As the reservoir drains, its water level falls. If the reservoir has a constant effective cross-sectional area $A_R$, conservation of volume gives

$ A_R frac(d h, d t) = -Q $

Substituting the orifice discharge equation:

$ A_R frac(d h, d t) = -C_d A_o sqrt(2 g h) $

Separate variables and integrate from the initial head $h_1$ at $t=0$ to a later head $h$ at elapsed time $t$:

$ integral_0^t d t = - A_R/(C_d A_o sqrt(2g)) integral_(h_1)^h d h/sqrt(h) $

The integrated result is

$ t = (A_R/(C_d A_o)) sqrt(2/g) (sqrt(h_1)-sqrt(h)) $

For a plot of $t$ against $sqrt(h)$, the gradient $m$ is negative:

$ m = -(A_R/(C_d A_o)) sqrt(2/g) $

Thus,

$ C_d = -(A_R/A_o) sqrt(2/g) / m $

Equivalently, use the magnitude of the gradient:

$ C_d = (A_R/A_o) sqrt(2/g) / abs(m) $

The derivation assumes a constant reservoir area, a constant discharge coefficient over the tested head range, and quasi-steady orifice flow. If the apparatus has a secondary chamber or a nonuniform reservoir section, use the effective area specified for the actual water-level range.

*III. APPARATUS*

1. Armfield F1-10 hydraulics bench.
2. Armfield F1-17 orifice and free-jet apparatus with two orifice plates.
3. Stopwatch.
4. Reservoir scale and masking tape or another means of marking the falling water level.
5. Measuring instrument for the orifice diameter.

*IV. PROCEDURE*

1. Level the apparatus and install the first orifice plate. Check the seal and ensure that the discharge path is clear.
2. Raise the overflow tube to obtain the required initial head. Fill the reservoir to just below the top of the scale.
3. Stop the pump and close the bench supply valve so that the reservoir drains through the selected orifice.
4. Start the stopwatch when the water level reaches the selected initial scale mark. Record the initial head $h_1$.
5. Record the falling head at regular 20-second intervals. Read the scale at eye level to reduce parallax error.
6. Continue until the selected final head is reached. Record the elapsed time for every head reading.
7. Repeat the test for the second orifice using the same measurement procedure.
8. Calculate $sqrt(h)$, plot elapsed time $t$ against $sqrt(h)$, and determine the best-fit gradient for each orifice.

*V. DATA SHEET*

Record $A_R$ and $A_o$ for each test. Use metres for all lengths and square metres for areas.

#table(
  columns: 7,
  table.header([Orifice], [Reading], [$d$ (m)], [$A_R$ ($"m"^2$)], [$h$ (m)], [$t$ (s)], [$sqrt(h)$ ($"m"^{0.5}$)]),
  [1], [1], [], [], [], [], [],
  [1], [2], [], [], [], [], [],
  [1], [3], [], [], [], [], [],
  [1], [4], [], [], [], [], [],
  [1], [5], [], [], [], [], [],
  [1], [6], [], [], [], [], [],
  [1], [7], [], [], [], [], [],
  [1], [8], [], [], [], [], [],
  [1], [9], [], [], [], [], [],
  [1], [10], [], [], [], [], [],
  [1], [11], [], [], [], [], [],
  [2], [1], [], [], [], [], [],
  [2], [2], [], [], [], [], [],
  [2], [3], [], [], [], [], [],
  [2], [4], [], [], [], [], [],
  [2], [5], [], [], [], [], [],
  [2], [6], [], [], [], [], [],
  [2], [7], [], [], [], [], [],
  [2], [8], [], [], [], [], [],
  [2], [9], [], [], [], [], [],
  [2], [10], [], [], [], [], [],
  [2], [11], [], [], [], [], [],
)

#table(
  columns: 4,
  table.header([Orifice], [Gradient $m$ (s/$"m"^{0.5}$)], [Area $A_o$ ($"m"^2$)], [$C_d$]),
  [1], [], [], [],
  [2], [], [], [],
)

*VI. COMPUTATIONS*

Calculate the orifice area:

$ A_o = pi d^2/4 $

For each head reading, calculate:

$ u = sqrt(h) $

Fit the linear relation:

$ t = m u + b $

The slope should be negative because elapsed time increases as the head decreases. Calculate:

$ C_d = (A_R/A_o) sqrt(2/g) / abs(m) $

Use $g=9.81\ "m"/"s"^2$, unless otherwise specified. Show the regression equation, gradient, intercept, and coefficient of determination. Do not use a positive slope without explaining the axis order.

#pagebreak()

*VII. DISCUSSION*

1. The reservoir head decreases because water leaves through the orifice while the supply is isolated. The water level therefore falls, reducing the hydrostatic pressure difference that drives the discharge.

2. The slope of elapsed time $t$ plotted against $sqrt(h)$ is negative because elapsed time increases as the head decreases. As the test proceeds, $sqrt(h)$ becomes smaller while $t$ becomes larger.

3. Treating $C_d$ as constant simplifies integration of the falling-head equation. In practice, the coefficient may vary with Reynolds number, head, orifice geometry, and flow regime. The assumption is most reasonable over a range in which the flow remains similar and the coefficient changes only slightly.

4. A numerical comparison with Experiment 2 is not possible because neither test produced measurements. In general, the constant-head method determines discharge from collected volume and time at a controlled head. The falling-head method infers discharge from the rate of reservoir-level change and depends strongly on the effective reservoir area, head readings, timing, and the assumed constancy of $C_d$. Their results could only be compared after both sets of measurements were available.

5. The constant-head method is easier to control because the overflow maintains an approximately fixed driving head during collection. The falling-head method is more transient because the head and discharge change continuously as the reservoir drains. The falling-head method can be useful when timed-volume collection is inconvenient, but it requires accurate measurement of reservoir geometry and water-level change.

The discussion above is based on the governing model. It does not represent observations from a completed falling-head test.

*VIII. CONCLUSION*

The falling-head model has been derived from conservation of volume and the orifice discharge equation. The resulting linear relationship between elapsed time and the square root of head provides a method for determining the coefficient of discharge. Because the experiment was not conducted, no measured coefficient or comparison with Experiment 2 can be reported. The theoretical analysis is complete, but experimental validation remains unavailable.

*IX. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
