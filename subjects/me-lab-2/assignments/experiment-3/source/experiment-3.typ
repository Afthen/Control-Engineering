#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 3",
  title: "Determination of the Coefficient of Discharge under Varying Head",
)

*I. OBJECTIVES*

Determine the coefficient of discharge from the varying-head test.



*II. THEORY*

For a circular orifice of area $A_o$, the discharge under an instantaneous head $h$ is

$ Q = C_d A_o sqrt(2 g h) $

As the reservoir drains, its water level falls. The time for the head to fall from the initial head $h_1$ to a later head $h$ is

$ t = (A_R/(C_d A_o)) sqrt(2/g) (sqrt(h_1)-sqrt(h)) $

Plot time $t$ against $sqrt(h)$ and determine the slope. The coefficient of discharge is calculated using the expression in the assignment.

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

Record the initial head $h_1$, reservoir area $A_R$, and orifice diameter for each test. Use metres for all lengths and square metres for areas.

#table(
  columns: 8,
  table.header([Orifice], [Reading], [$d$ (m)], [$A_R$ ($"m"^2$)], [$h_1$ (m)], [$h$ (m)], [$t$ (s)], [$sqrt(h)$ ($"m"^{0.5}$)]),
  [1], [1], [], [], [], [], [], [],
  [1], [2], [], [], [], [], [], [],
  [1], [3], [], [], [], [], [], [],
  [1], [4], [], [], [], [], [], [],
  [1], [5], [], [], [], [], [], [],
  [1], [6], [], [], [], [], [], [],
  [1], [7], [], [], [], [], [], [],
  [1], [8], [], [], [], [], [], [],
  [1], [9], [], [], [], [], [], [],
  [1], [10], [], [], [], [], [], [],
  [1], [11], [], [], [], [], [], [],
  [2], [1], [], [], [], [], [], [],
  [2], [2], [], [], [], [], [], [],
  [2], [3], [], [], [], [], [], [],
  [2], [4], [], [], [], [], [], [],
  [2], [5], [], [], [], [], [], [],
  [2], [6], [], [], [], [], [], [],
  [2], [7], [], [], [], [], [], [],
  [2], [8], [], [], [], [], [], [],
  [2], [9], [], [], [], [], [], [],
  [2], [10], [], [], [], [], [], [],
  [2], [11], [], [], [], [], [], [],
)

#table(
  columns: 4,
  table.header([Orifice], [Gradient $m$ (s/$"m"^{0.5}$)], [Area $A_o$ ($"m"^2$)], [$C_d$]),
  [1], [], [], [],
  [2], [], [], [],
)

*VI. COMPUTATIONS*

Plot time $t$ against $sqrt(h)$ and determine the slope. Calculate $C_d$ using the equation provided in the assignment.

#pagebreak()

*VII. DISCUSSION*

1. The reservoir head decreases because water leaves through the orifice while the supply is isolated. The water level therefore falls, reducing the hydrostatic pressure difference that drives the discharge.

2. The slope of elapsed time $t$ plotted against $sqrt(h)$ is negative because elapsed time increases as the head decreases. As the test proceeds, $sqrt(h)$ becomes smaller while $t$ becomes larger.

3. Treating $C_d$ as constant simplifies integration of the falling-head equation. In practice, the coefficient may vary with Reynolds number, head, orifice geometry, and flow regime. The assumption is most reasonable over a range in which the flow remains similar and the coefficient changes only slightly.

4. The constant-head method determines discharge from collected volume and time while maintaining a controlled head. The falling-head method infers discharge from the rate of reservoir-level change and depends strongly on the effective reservoir area, head readings, timing, and the assumed constancy of $C_d$. The two methods therefore differ in how discharge is determined and in their sensitivity to measurement conditions.

5. The constant-head method is easier to control because the overflow maintains an approximately fixed driving head during collection. The falling-head method is more transient because the head and discharge change continuously as the reservoir drains. The falling-head method can be useful when timed-volume collection is inconvenient, but it requires accurate measurement of reservoir geometry and water-level change.

*VIII. CONCLUSION*

During a falling-head test, the discharge decreases as the reservoir level drops because the pressure head driving the flow becomes smaller. Applying conservation of volume to the reservoir and the orifice equation produces a linear relation between elapsed time and $sqrt(h)$. Its negative gradient reflects the opposite movement of the two quantities: time increases while head decreases. The magnitude of this gradient is used with the reservoir and orifice areas to calculate $C_d$. Unlike the constant-head method, which obtains discharge from collected volume over a measured time, the falling-head method determines it from the rate at which the reservoir level changes. Its result is therefore particularly dependent on the effective reservoir area and accurate head readings.

*IX. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
