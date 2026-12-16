#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 3",
  title: "Determination of the Coefficient of Discharge under Varying Head",
)

*I. OBJECTIVES*

Determine the coefficient of discharge from the varying-head test.



*II. THEORY*

For a circular orifice of area $A_o$, the discharge under an instantaneous head $h$ is

As the reservoir drains, its water level falls. The time for the head to fall from the initial head $h_1$ to a later head $h$ is

$ t = (A_R/(C_d A_o)) sqrt(2/g) (sqrt(h_1)-sqrt(h)) $

Plot time $t$ against $sqrt(h)$ and determine the slope. The coefficient of discharge is

$ C_d = -(A_R/A_o) sqrt(2/g) / m $

where $m$ is the negative slope of the graph of $t$ against $sqrt(h)$.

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

*VIII. CONCLUSION*

During a falling-head test, the discharge decreases as the reservoir level drops because the pressure head driving the flow becomes smaller. Applying conservation of volume to the reservoir and the orifice equation produces a linear relation between elapsed time and $sqrt(h)$. Its negative gradient reflects the opposite movement of the two quantities: time increases while head decreases. The magnitude of this gradient is used with the reservoir and orifice areas to calculate $C_d$. Unlike the constant-head method, which obtains discharge from collected volume over a measured time, the falling-head method determines it from the rate at which the reservoir level changes. Its result is therefore particularly dependent on the effective reservoir area and accurate head readings.

*IX. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
