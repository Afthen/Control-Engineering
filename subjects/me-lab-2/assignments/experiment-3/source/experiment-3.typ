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
  [Orifice], [Reading], [$d$ (m)], [$A_R$ ($"m"^2$)], [$h$ (m)], [$t$ (s)], [$sqrt(h)$ ($"m"^{0.5}$)],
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
  [Orifice], [Gradient $m$ (s/$"m"^{0.5}$)], [Area $A_o$ ($"m"^2$)], [$C_d$],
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

*VII. DISCUSSION*

1. Explain why the reservoir head decreases during the falling-head test.
2. Why is the slope of $t$ against $sqrt(h)$ negative?
3. Discuss the assumption that $C_d$ remains constant over the measured head range.
4. Compare the falling-head coefficient with the constant-head coefficient from Experiment 2. Discuss repeatability, head measurement, reservoir-area measurement, and timing uncertainty.
5. Explain why a constant-head timed-volume test may be easier to control, while a falling-head test measures a changing transient condition.

*VIII. CONCLUSION*

Report the calculated coefficient for each orifice and compare the results with the constant-head test. State whether the observed trend supports the integrated falling-head model over the tested range.

*IX. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). [Armfield Fluid Mechanics Series](https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf).

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
