clc;
clear;
close all;

%% System Parameters

m0 = 1.0;
m1 = 0.2;
m2 = 0.15;

l1 = 0.5;
l2 = 0.4;

g = 9.81;

I1 = m1*l1^2/12;
I2 = m2*l2^2/12;

%% Simulation Parameters

tspan = [0 10];

% Initial conditions
% state vector - [x; theta1; theta2; x_dot; theta1_dot; theta2_dot]

z0 = [0;
    0.05;
    0.02;
    0;
    0;
    0];

p.m0 = m0;
p.m1 = m1;
p.m2 = m2;

p.l1 = l1;
p.l2 = l2;

p.g = g;

p.I1 = I1;
p.I2 = I2;

%% Open-loop simulation

options = odeset('RelTol',1e-9, ...
    'AbsTol',1e-11, ...
    'MaxStep',0.005);

[t, z] = ode45(@(t,z) dynamics(t,z,p), ...
    tspan, z0, options);

%% Plot results for x, theta1 and theta2 against time

figure;

subplot(3,1,1);
plot(t,z(:,1),'LineWidth',1.5);
ylabel('Cart Position (m)');
grid on;

subplot(3,1,2);
plot(t,z(:,2),'LineWidth',1.5);
ylabel('\theta_1 (rad)');
grid on;

subplot(3,1,3);
plot(t,z(:,3),'LineWidth',1.5);
ylabel('\theta_2 (rad)');
xlabel('Time (s)');
grid on;

%% Energy calculation

E = zeros(length(t),1);

for k = 1:length(t)
    E(k) = energy(z(k,:)',p);
end

%% Plot total mechanical energy

figure;
plot(t,E,'LineWidth',1.5);
xlabel('Time (s)');
ylabel('Total Mechanical Energy (J)');
title('Energy Conservation');
grid on;

%%linearize the matrices
linearize_matrices

eig(A)

Co = ctrb(A, B);
rank(Co)

