function E = energy(z,p)

% parameters
m0 = p.m0;
m1 = p.m1;
m2 = p.m2;

l1 = p.l1;
l2 = p.l2;

g = p.g;

I1 = p.I1;
I2 = p.I2;

% states
theta1 = z(2);
theta2 = z(3);

xdot = z(4);
theta1dot = z(5);
theta2dot = z(6);

% Link 1 COM velocity squared
v1_sq = xdot^2 ...
    + (l1^2/4)*theta1dot^2 ...
    + l1*cos(theta1)*xdot*theta1dot;

% Link 2 COM velocity squared
v2_sq = xdot^2 ...
    + l1^2*theta1dot^2 ...
    + (l2^2/4)*theta2dot^2 ...
    + 2*l1*cos(theta1)*xdot*theta1dot ...
    + l2*cos(theta2)*xdot*theta2dot ...
    + l1*l2*cos(theta1-theta2)*theta1dot*theta2dot;

% Total kinetic energy
T = 0.5*m0*xdot^2 ...
    + 0.5*m1*v1_sq ...
    + 0.5*m2*v2_sq ...
    + 0.5*I1*theta1dot^2 ...
    + 0.5*I2*theta2dot^2;

% Total potential energy
V = (m1*g*l1/2)*cos(theta1) ...
    + m2*g*(l1*cos(theta1) + l2/2*cos(theta2));

E = T + V;

end