% Constants
a = (p.m1 + 2*p.m2)*p.l1/2;
b = p.m2*p.l2/2;
c = p.m2*p.l1*p.l2/2;

% Mass matrix at upright equilibrium
M0 = [p.m0+p.m1+p.m2, a, b;
    a, p.I1 + p.m1*p.l1^2/4 + p.m2*p.l1^2, c;
    b, c, p.I2 + p.m2*p.l2^2/4];

% Gravity Jacobian
Kg = [0, 0, 0;
    0, -a*p.g, 0;
    0, 0, -b*p.g];

% Input direction
bvec = [1; 0; 0];

% State-space matrices
A = [zeros(3), eye(3);
    -(M0\Kg), zeros(3)];

B = [zeros(3,1);
    M0\bvec];