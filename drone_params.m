function p = drone_params()
%DRONE_PARAMS  A 1.5 kg quadrotor with 10 inch propellers and a 4-cell battery. SI units.
p.m = 1.5; p.J = [0.018 0.019 0.032]; p.g = 9.81; p.rho = 1.225; p.arm = 0.16; p.cda = [0.022 0.026 0.045];      % mass, inertia, arm (m), drag area of the body from front, side and above
p.R = 0.127; p.A = pi*p.R^2; p.kT = 1.11e-5; p.kQ = 0.0165; p.kappa = 1.15; p.P0 = 3.4e-8; p.mu = 4.65;          % propeller: radius, thrust per speed^2, torque / thrust (m), induced power factor, blade drag power per speed^3, its growth with forward speed
p.Kv = 88; p.Rm = 0.09; p.I0 = 0.6; p.esc = 0.95; p.wmax = 980; p.wmin = 120; p.Jr = 6e-5;                       % motor: rad/s per V, resistance, idle current; controller efficiency; speed limits; rotor inertia
p.cap = 5*3600; p.Rb = 0.028; p.aux = 6; p.tilt = deg2rad(50); p.hmin = 3; p.vmax = 25; p.safe = 1.5;                                       % battery: charge (As), resistance, other electronics (W); largest tilt, lowest height, top speed, distance to towers
p.windref = 20; p.windexp = 0.2;                                                                                 % wind is given at 20 m height and grows with height to the power 0.2
end
