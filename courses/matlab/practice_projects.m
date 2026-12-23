%% Projectile motion
% A ball leaves the ground at 20 m/s and 45 degrees.
v0 = 20;
theta = 45;
g = 9.81;
% Split the speed into its two directions.
vx = v0*cosd(theta);
vy = v0*sind(theta);
% It lands when the height is zero again.
tEnd = 2*vy/g;
t = linspace(0, tEnd, 100);
% The horizontal speed is constant. Gravity acts only on y.
x = vx*t;
y = vy*t - 0.5*g*t.^2;
% Report the range and the maximum height.
fprintf('Range: %.2f m\n', x(end))
fprintf('Height: %.2f m\n', max(y))
% Draw the path with the same scale on both axes.
plot(x, y)
axis equal
grid on
xlabel('Distance (m)')
ylabel('Height (m)')
title('Projectile without air resistance')
%% Mass, spring and damper
% The equation is m*a + c*v + k*x = 0.
m = 1;
c = 0.5;
k = 20;
% The natural frequency and the damping ratio.
wn = sqrt(k/m);
zeta = c/(2*sqrt(k*m));
fprintf('wn = %.2f rad/s, zeta = %.3f\n', wn, zeta)
% Write it as two first-order equations: s = [x; v].
rhs = @(t, s) [s(2); -(c*s(2) + k*s(1))/m];
% Start at 0.1 m, at rest, and solve for 10 seconds.
[t, s] = ode45(rhs, [0 10], [0.1; 0]);
% Column 1 is the position.
plot(t, s(:, 1))
grid on
xlabel('Time (s)')
ylabel('Position (m)')
title('Free vibration with damping')
%% Robot arm with two joints
% The lengths of the two links in metres.
L1 = 0.4;
L2 = 0.3;
% The joint angles in degrees. q2 is measured from link 1.
q1 = 30;
q2 = 45;
% The position of the elbow.
x1 = L1*cosd(q1);
y1 = L1*sind(q1);
% The hand: the angles add up along the arm.
x2 = x1 + L2*cosd(q1 + q2);
y2 = y1 + L2*sind(q1 + q2);
fprintf('Hand at x = %.3f m, y = %.3f m\n', x2, y2)
% Draw the arm from the base to the hand.
plot([0 x1 x2], [0 y1 y2], '-o')
axis equal
grid on
xlabel('x (m)')
ylabel('y (m)')
title('Two-link robot arm')
%% Spring test with a line fit
% Measured extension (m) and force (N).
x = [0 0.01 0.02 0.03 0.04 0.05];
F = [0.1 2.1 3.9 6.2 7.9 10.1];
% Fit F = k*x + F0. p(1) is the stiffness k.
p = polyfit(x, F, 1);
Ffit = polyval(p, x);
% The largest distance between data and line.
err = max(abs(F - Ffit));
fprintf('k = %.1f N/m\n', p(1))
fprintf('Largest error: %.2f N\n', err)
% Show the points and the line together.
plot(x, F, 'o', x, Ffit, '-')
grid on
xlabel('Extension (m)')
ylabel('Force (N)')
legend('Measured', 'Line fit', 'Location', 'northwest')
%% Simply supported beam
% A steel beam with a point load P at mid-span.
L = 4;
P = 10e3;
E = 210e9;
% A rectangular section, width b and height h.
b = 0.1;
h = 0.2;
I = b*h^3/12;
% The largest moment and deflection are at the middle.
M = P*L/4;
delta = P*L^3/(48*E*I);
% The bending stress at the top and bottom faces.
sigma = M*(h/2)/I;
fprintf('Stress: %.1f MPa\n', sigma/1e6)
fprintf('Deflection: %.2f mm\n', delta*1000)
% A common limit is the span divided by 360.
if delta < L/360
    disp('The deflection is acceptable.')
else
    disp('The beam is too flexible.')
end
%% Cooling with small time steps
% Newton's law: the cooling rate follows T - Troom.
T0 = 90;
Troom = 25;
k = 0.1;
% Use time steps of 0.5 minutes for 40 minutes.
dt = 0.5;
t = 0:dt:40;
T = zeros(size(t));
T(1) = T0;
% Each new value comes from the one before it (Euler).
for n = 1:numel(t) - 1
    dTdt = -k*(T(n) - Troom);
    T(n+1) = T(n) + dTdt*dt;
end
% Compare with the exact solution.
exact = Troom + (T0 - Troom)*exp(-k*t);
fprintf('Largest error: %.2f degrees\n', max(abs(T - exact)))
plot(t, T, 'o', t, exact, '-')
grid on
xlabel('Time (min)')
ylabel('Temperature (C)')
legend('Euler', 'Exact')
