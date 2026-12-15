function zdot = dynamics(t, z, p)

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
x = z(1);
theta1 = z(2);
theta2 = z(3);

xdot = z(4);
theta1dot = z(5);
theta2dot = z(6);


% Constants used in the matrices
a = (m1 + 2*m2)*l1/2;
b = m2*l2/2;
c = m2*l1*l2/2;

% Mass matrix
M = [m0+m1+m2, ...
    a*cos(theta1), ...
    b*cos(theta2);

    a*cos(theta1), ...
    I1 + m1*l1^2/4 + m2*l1^2, ...
    c*cos(theta1-theta2);

    b*cos(theta2), ...
    c*cos(theta1-theta2), ...
    I2 + m2*l2^2/4];

% Nonlinear velocity terms h = C(q, q').q'
h = [-a*sin(theta1)*theta1dot^2 - b*sin(theta2)*theta2dot^2;
    c*sin(theta1-theta2)*theta2dot^2;
    -c*sin(theta1-theta2)*theta1dot^2];

% Gravitational terms
G = [0;
    -a*g*sin(theta1);
    -b*g*sin(theta2)];

% External force (open-loop simulation)
F = 0;

% Solve for accelerations
qdd = M \ ([F; 0; 0] - h - G);

% State derivatives
zdot = [xdot;
    theta1dot;
    theta2dot;
    qdd(1);
    qdd(2);
    qdd(3)];
end