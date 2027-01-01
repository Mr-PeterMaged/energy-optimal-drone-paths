# The cheapest way to fly from A to B

A planner that finds the path and the speed with which a quadrotor uses the least battery energy. Written in MATLAB, and checked by flying every plan in a full simulation.

![Speed](results/speed.png)

## Results

A 1.5 kg quadrotor, from rest to rest at 10 m height. All numbers are battery energy **as flown in the full simulation**.

| Distance | Usual flight at 10 m/s | Least-energy plan | Saving |
|---|---|---|---|
| 30 m | 1207 J in 8.0 s | 875 J in 4.3 s | 28 % |
| 100 m | 2130 J in 15.3 s | 1585 J in 9.1 s | 26 % |
| 400 m | 5853 J in 45.3 s | 4622 J in 29.0 s | 21 % |
| 800 m | 10827 J in 85.3 s | 8615 J in 55.5 s | 20 % |

- **Hurrying saves energy, up to a point.** Hovering costs 159 W even without moving, so time in the air is what you pay for. The best top speed is about 15 m/s. Faster than that, drag wins.
- **On short trips most of the saving comes from braking and accelerating harder**, not from a better cruise speed. On long trips it is the cruise speed.
- **Arriving 4 seconds earlier than the cheapest time costs 29 % more** (200 m in 11 s instead of 15 s).
- **Against a 10 m/s wind the planner flies low**, where the wind is weaker, at 11 m/s over the ground. With the wind it climbs and flies 22 m/s. The energy is 7.2 kJ against the wind and 3.1 kJ with it (planned, 400 m).
- **An old battery** with 80 % health takes the range from 21.9 to 17.0 km. The best speed stays 15 m/s.
- **Two towers in the way**: the smallest distance in the simulation is 1.5 m, exactly the margin asked for.

![Paths](results/paths.png)

## How it works

1. **Power model** (`power_use.m`): from speed and acceleration follow tilt, turning rates, and the speed of every propeller. Then the power of each propeller (momentum theory in forward flight, blade drag), the motors with their resistance, the controllers and the battery with its voltage drop.
2. **Path** (`path_basis.m`): a smooth B-spline of degree 5. The optimiser moves its control points, the flight time and how early to accelerate and brake.
3. **Limits**: propeller speed, battery voltage, 50 degrees of tilt, 25 m/s, lowest height 3 m, distance to towers.
4. **Flight** (`fly_sim.m`): six degrees of freedom, propellers that need 25 ms to react, an attitude controller and gusts.

The plan is a little too optimistic: in the full simulation the hard flights need 2 to 17 % more than planned, because real propellers cannot jump to a new speed. The table above already includes this.

## Checks

| Check | Result |
|---|---|
| Air speed through the propeller against momentum theory | equal |
| Propellers carry the weight in hover | exact |
| Flying at 8 m/s costs the same as hovering in 8 m/s wind | exact |
| Derivatives of the path against differences | equal |
| Energy in the full simulation against the plan, smooth flight | 0.04 % apart |
| The same for the hard 100 m flight | 9 % apart |
| Off the path | 0.17 m |

## Run it

MATLAB R2019b with the Optimization Toolbox.

```matlab
run_tests          % 45 s
run_study          % all numbers above, about 12 min, or run_study(1) to run_study(4) at the same time
plot_results
s = fly_best(drone_params(),[0 0 10],[250 40 20],struct('wind',[-4 0]));   % your own trip
```

## Limits

- The drone is a typical one put together from data of similar parts. It was not measured on a test stand.
- The optimiser finds a local optimum. It starts from several paths when there are towers, and from one otherwise.
- The usual flight accelerates gently, at most 3 m/s². A sportier autopilot would already save part of the energy.
- The charge of the battery is taken as constant during one trip.
- In gusts of 1.5 m/s the tower flight needs 4.6 kJ and leaves its path by up to 0.7 m.

## Licence

MIT. The idea comes from the MathWorks Challenge Projects list (project 237). This is an independent implementation.
