#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 2",
  title: "Determination of the Coefficient of Discharge under Constant Head",
)

*I. OBJECTIVES*

1. Determine the coefficient of discharge, $C_d$, for two small orifices under steady constant-head conditions.
2. Determine the actual discharge by timed-volume collection.
3. Compare the measured discharge with the ideal theoretical discharge.



*Submission basis.* This report is presented as a theoretical analysis because the laboratory test was not conducted. No orifice dimensions, reservoir-head readings, collected volumes, or collection times were measured. The equations and regression method show how the coefficient of discharge would be determined, but no experimental value of $C_d$ is claimed. The data and results tables are intentionally left blank rather than populated with assumed measurements.

*II. THEORY*

For a reservoir with a steady head $h$ above an orifice, the ideal velocity is

$ v_i = sqrt(2 g h) $

The actual discharge is lower than the ideal value because of contraction and energy losses. The discharge coefficient accounts for these effects:

$ Q = C_d A_o sqrt(2 g h) $

where $A_o$ is the geometric area of the orifice. For a circular orifice of measured diameter $d$,

$ A_o = pi d^2 / 4 $

The measured discharge is obtained from the collected volume $V$ and collection time $t$:

$ Q = V/t $

Combining the equations gives

$ Q = C_d A_o sqrt(2g) sqrt(h) $

For a plot of $Q$ against $sqrt(h)$, the theoretical straight-line gradient is

$ S = C_d A_o sqrt(2g) $

Therefore,

$ C_d = S / (A_o sqrt(2g)) $

Use consistent SI units: $V$ in $"m"^3$, $t$ in seconds, $d$ in metres, and $h$ in metres. The resulting discharge is in $"m"^3/"s"$.

*III. APPARATUS*

1. Armfield F1-10 hydraulics bench with volumetric measuring tank.
2. Armfield F1-17 orifice and free-jet apparatus.
3. Two interchangeable orifice plates.
4. Stopwatch.
5. Measuring scale and suitable measuring instrument for the orifice diameter.

*IV. PROCEDURE*

1. Level the reservoir and install the first orifice plate. Check that the plate is seated correctly and that its seal is in place.
2. Connect the reservoir inlet to the hydraulics bench. Position the overflow tube so that it discharges into the volumetric tank without disturbing the jet.
3. Start the bench and adjust the flow until the reservoir maintains a constant level just above the overflow level.
4. Measure the orifice diameter and the vertical head from the reservoir free surface to the orifice centre.
5. Collect a known volume of water in the measuring tank. Measure the collection time with a stopwatch.
6. Calculate the measured discharge $Q=V/t$. Repeat the measurement at the same head to assess repeatability.
7. Adjust the overflow level to obtain a different steady head. Repeat the timed-volume measurement for each selected head.
8. Repeat the measurements for the second orifice.
9. Calculate $A_o$ and $sqrt(h)$, plot $Q$ against $sqrt(h)$, and determine the gradient for each orifice.

*V. DATA SHEET*

#table(
  columns: 7,
  table.header([Orifice], [Reading], [$d$ (m)], [$h$ (m)], [$V$ ($"m"^3$)], [$t$ (s)], [$Q=V/t$ ($"m"^3/"s"$)]),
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
  table.header([Orifice], [Area $A_o$ ($"m"^2$)], [Gradient $S$], [Coefficient $C_d$]),
  [1], [], [], [],
  [2], [], [], [],
)

*VI. COMPUTATIONS*

For every reading:

$ A_o = pi d^2/4 $

$ Q = V/t $

$ u = sqrt(h) $

Plot $Q$ on the vertical axis against $u=sqrt(h)$ on the horizontal axis. Determine the best-fit gradient $S$. Then calculate

$ C_d = S/(A_o sqrt(2g)) $

Use $g=9.81\ "m"/"s"^2$, unless the laboratory specifies a locally measured value. State the regression method and include the plotted data or graph with the report.

*VII. DISCUSSION*

1. The coefficient of discharge, $C_d$, is the ratio of actual discharge to ideal theoretical discharge for the same orifice area and head. It accounts collectively for contraction and energy losses between the reservoir and the issuing jet.

2. The measured discharge is lower than the ideal discharge because the ideal equation assumes inviscid flow and an ideal velocity distribution. In a real orifice, viscosity, turbulence, contraction, and local energy losses reduce the flow rate.

3. A constant head is required so that the driving pressure head remains approximately unchanged during each timed-volume measurement. If the head falls significantly while the volume is collected, the discharge also changes and the ratio $V/t$ becomes an average over a changing condition rather than a value at one defined head.

4. The coefficients for the two orifices cannot be compared because no measurements were collected. In an actual test, compare the calculated coefficients together with their measurement uncertainty and repeatability. A small difference within the uncertainty range would not establish a meaningful performance difference.

5. The orifice area is $A_o=pi d^2/4$, so its relative uncertainty is approximately twice the relative uncertainty in diameter. For example, a 1 percent diameter uncertainty produces approximately a 2 percent area uncertainty. Since $C_d$ is inversely proportional to area when the measured discharge and head are fixed, an overestimated diameter produces an underestimated coefficient.

The discussion above explains the expected physical relationships. It does not represent measured results from a completed test.

*VIII. CONCLUSION*

The constant-head discharge model and the method for determining the coefficient of discharge have been presented. The coefficient can be obtained from the gradient of discharge plotted against the square root of head, using the measured orifice area. Because the experiment was not conducted, no measured discharge, coefficient, or comparison between orifices can be reported. The theoretical method is established, but the experimental determination remains unavailable.

*IX. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
