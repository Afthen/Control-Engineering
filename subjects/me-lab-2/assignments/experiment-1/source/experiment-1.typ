#import "../../../templates/lab-report.typ": report
#show: report.with(
  experiment: "Experiment 1",
  title: "Determination of the Coefficient of Velocity from Jet Trajectory",
)

*I. OBJECTIVES*

Determine the coefficient of velocity of two small orifices.



*II. THEORY*

For a large reservoir discharging through a small orifice, the velocity predicted by Bernoulli's equation is

$ v_i = sqrt(2 g h) $

where $g$ is gravitational acceleration and $h$ is the vertical distance from the free surface to the orifice centreline. The actual jet velocity is lower because of viscous and other real-flow effects. The coefficient of velocity is defined by

$ C_v = v / sqrt(2 g h) $

so that

$ v = C_v sqrt(2 g h) $

After leaving the orifice, the jet is treated as a projectile. Let $x$ be the horizontal distance travelled and $y$ the vertical drop from the jet's initial horizontal centreline. Neglecting air resistance, the horizontal velocity is constant and the vertical motion starts with zero vertical velocity:

$ x = v t $

$ y = 1/2 g t^2 $

Rearranging the vertical equation gives

$ t = sqrt(2 y / g) $

Substituting this expression into the horizontal equation and then into the definition of $C_v$ gives

$ C_v = x / (2 sqrt(y h)) $

Therefore,

$ x = 2 C_v sqrt(y h) $

A plot of $x$ against $sqrt(y * h)$ should be approximately linear. If its best-fit gradient is $m$, then

$ C_v = m / 2 $

Use SI units throughout the calculation. The horizontal and vertical coordinates must be measured from the same reference point on the jet.

*III. APPARATUS*

1. Armfield F1-10 hydraulics bench.
2. Armfield F1-17 orifice and free-jet apparatus with two interchangeable orifices.
3. Stopwatch for timed-volume flow measurements, where required.
4. Steel rule or measuring scale, trajectory needles, paper, and pencil.
5. Spirit level for levelling the apparatus.

*IV. PROCEDURE*

1. Position the reservoir on the hydraulics bench and level it using the adjustable feet and a spirit level.
2. Isolate the water supply before removing the orifice plate. Check the selected orifice and its sealing ring, then reinstall the plate securely.
3. Connect the reservoir inlet to the bench supply and position the overflow discharge so that it does not interfere with the jet.
4. Start the bench and adjust the flow until the reservoir level is just above the overflow level. Allow the level and jet to stabilize.
5. Measure the vertical head $h$ from the free surface to the centre of the orifice. Record the value and the orifice diameter.
6. Move each trajectory needle until its point is immediately above the jet. Mark the needle positions on the paper and measure the corresponding horizontal and vertical coordinates.
7. Use the first point near the orifice as the coordinate reference, with $y=0$ at the initial jet centreline. Record all measured $x$ and $y$ values.
8. Repeat the measurements at a second steady reservoir head.
9. Repeat the complete measurement for the second orifice.
10. Calculate $sqrt(y * h)$, plot $x$ against $sqrt(y * h)$, obtain the best-fit gradient, and calculate $C_v=m/2$ for each test condition.

*V. DATA SHEET*

Record the head and diameter for each orifice separately. The horizontal positions from 0.05 m to 0.40 m are the nominal measurement stations specified in the assignment. 

#table(
  columns: 7,
  table.header([Orifice], [Head $h$ (m)], [Diameter $d$ (m)], [Point], [$x$ (m)], [$y$ (m)], [$sqrt(y * h)$ (m)]),
  [1], [], [], [1], [0.05], [], [],
  [1], [], [], [2], [0.10], [], [],
  [1], [], [], [3], [0.15], [], [],
  [1], [], [], [4], [0.20], [], [],
  [1], [], [], [5], [0.25], [], [],
  [1], [], [], [6], [0.30], [], [],
  [1], [], [], [7], [0.35], [], [],
  [1], [], [], [8], [0.40], [], [],
  [1], [], [], [9], [], [], [],
  [1], [], [], [10], [], [], [],
  [1], [], [], [11], [], [], [],
  [2], [], [], [1], [0.05], [], [],
  [2], [], [], [2], [0.10], [], [],
  [2], [], [], [3], [0.15], [], [],
  [2], [], [], [4], [0.20], [], [],
  [2], [], [], [5], [0.25], [], [],
  [2], [], [], [6], [0.30], [], [],
  [2], [], [], [7], [0.35], [], [],
  [2], [], [], [8], [0.40], [], [],
  [2], [], [], [9], [], [], [],
  [2], [], [], [10], [], [], [],
  [2], [], [], [11], [], [], [],
)

*VI. COMPUTATIONS AND RESULTS*

For each measurement:

$ z = sqrt(y h) $

$ C_v = x / (2 z) $

For the graphical method, fit a straight line to $x$ versus $z=sqrt(y * h)$:

$ x = m z $

$ C_v = m/2 $

Report the best-fit gradient and the corresponding coefficient of velocity for each orifice.

#table(
  columns: 3,
  table.header([Orifice], [Average gradient], [$C_v$]),
  [1], [], [],
  [2], [], [],
)

*VII. CONCLUSION*

The jet follows a parabolic path after leaving the orifice. Combining horizontal and vertical motion gives $x=2C_v sqrt(y h)$, so the graph of $x$ against $sqrt(y h)$ has gradient $2C_v$. The coefficient compares actual jet speed with the ideal Bernoulli velocity and is expected to be below unity because of viscous losses and jet contraction. Consistent head and coordinate measurements are essential when comparing the two orifices.

*VIII. REFERENCES*

Armfield. (2019). *Fluid mechanics series: F1-17 orifice and free jet flow; F1-10 hydraulics bench* (technical datasheet). #link("https://armfield.com/wp-content/uploads/2019/11/F1-Series-Fluid-Mechanics-Datasheets-Compiled-V6-Web.pdf")[Armfield Fluid Mechanics Series].

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.
