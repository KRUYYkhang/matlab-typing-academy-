% Unit 16: Mechanical engineering
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Stress and deformation
%% line 1000 | known values
F = 20e3; d = 0.02; L = 1.5; E = 210e9; % Stores force, diameter, length and stiffness in SI units.
%% line 1100 | area of a circle
A = pi*d^2/4; % Calculates the area of the round section.
%% line 1100 | stress
sigma = F/A; % Calculates the stress, force divided by area, in Pa.
%% line 1210 | elongation
delta = F*L/(A*E); % Calculates how much longer the bar gets, in m.
%% code 1100 | units
stress_MPa = sigma/1e6
stretch_mm = delta*1000
%% code 1100 | safety factor
yield_MPa = 235;
safety = yield_MPa/stress_MPa
%% code 1211 | bending moment, plot
% Bending moment along a beam that is fixed at one end
P = 500;
x = linspace(0, 2, 50);
M = -P*(2 - x);
plot(x, M)
grid on
xlabel('Position (m)')
ylabel('Moment (Nm)')
fprintf('Largest moment: %.0f Nm\n', max(abs(M)))
%% lesson | Power, gears and heat
%% line 0000 | known values
P_W = 5500; n_rpm = 1450; % Stores the power and speed of a motor.
%% line 1110 | units
w = 2*pi*n_rpm/60; % Converts turns per minute to rad/s.
%% line 1100 | torque
T_Nm = P_W/w; % Calculates the torque, power divided by angular speed.
%% line 1100 | gear ratio
n_out = n_rpm*18/54; % A gear with 18 teeth drives one with 54, which turns three times slower.
%% code 1100 | gear ratio, efficiency
ratio = 54/18;
T_out = T_Nm*ratio*0.97
%% code 1210 | heat flow
% Heat through a wall with two layers
k = [0.8 0.04];
thick_m = [0.2 0.1];
T_warm = 25;
T_cold = 5;
R = sum(thick_m./k);
q = (T_warm - T_cold)/R;
fprintf('Heat loss: %.1f W per square metre\n', q)
%% lesson | Use it: the piston of an engine
%% code 2221 | gradient, plot
% Position and speed of a piston
% Stage 1: crank, rod and turning speed
r = 0.04;
L = 0.14;
w = 2*pi*3000/60;

% Stage 2: one turn of the crank
theta = linspace(0, 2*pi, 361);
x = r*cos(theta) + sqrt(L^2 - (r*sin(theta)).^2);

% Stage 3: speed from the change of position
v = gradient(x, theta)*w;

% Stage 4: results
stroke_mm = (max(x) - min(x))*1000;
fprintf('Stroke: %.1f mm\n', stroke_mm)
fprintf('Top speed: %.1f m/s\n', max(abs(v)))

% Stage 5: graph
plot(theta*180/pi, v)
grid on
xlabel('Crank position (degrees)')
ylabel('Piston speed (m/s)')

%% practice
%% code 1212 | cosd, sind, plot
% Robot arm with two joints
% Stage 1: lengths and joint angles
L1 = 0.4;
L2 = 0.3;
q1 = 30;
q2 = 45;

% Stage 2: position of the elbow
x1 = L1*cosd(q1);
y1 = L1*sind(q1);

% Stage 3: position of the hand, the angles add up
x2 = x1 + L2*cosd(q1 + q2);
y2 = y1 + L2*sind(q1 + q2);
fprintf('Hand at x = %.3f m, y = %.3f m\n', x2, y2)

% Stage 4: draw the arm from the base to the hand
plot([0 x1 x2], [0 y1 y2], '-o')
axis equal
grid on
xlabel('x (m)')
ylabel('y (m)')
title('Two-link robot arm')
%% line 1110 | second moment of area
b = 0.05; h = 0.1;
%>
I = b*h^3/12; % Calculates the second moment of area of a rectangle.
%% line 1210 | torsion
T = 200; d = 0.03;
%>
tau = 16*T/(pi*d^3); % Calculates the largest shear stress in a round shaft.
%% line 1211 | natural frequency
k = 2e4; m = 5;
%>
f = sqrt(k/m)/(2*pi); % Calculates the natural frequency of a mass on a spring, in Hz.
%% line 1210 | ideal gas
p = 2e5; V = 0.01; T = 300;
%>
n = p*V/(8.314*T); % Uses the ideal gas law to get the amount of gas in mol.
%% line 1100 | Reynolds number
rho = 1000; v = 2; d = 0.05; mu = 1e-3;
%>
Re = rho*v*d/mu; % Calculates the Reynolds number of the flow in a pipe.
%% line 1200 | efficiency
T_cold = 300; T_hot = 800;
%>
eta = 1 - T_cold/T_hot; % Gives the best possible efficiency of a heat engine, in kelvin.
%% line 0100 | weight
m = 12;
%>
W = m*9.81; % Calculates the weight of a mass, in N.
%% line 2221 | von Mises stress
sigma = 90; tau = 40;
%>
s_vm = sqrt(sigma^2 + 3*tau^2); % Joins normal and shear stress into one value to compare with yield.
%% code 1100 | springs
k1 = 200;
k2 = 300;
side_by_side = k1 + k2
in_a_row = 1/(1/k1 + 1/k2)
%% code 2202 | principal stresses, eig
S = [80 30; 30 20];
principal_MPa = eig(S)
%% code 1221 | gear ratio, whole column
teeth = [20 60; 18 72];
ratio = prod(teeth(:, 2)./teeth(:, 1));
speed_out = 1500/ratio
%% code 1100 | pressure vessel
p = 1.2e6;
r = 0.4;
t = 0.008;
hoop_MPa = p*r/t/1e6
%% code 2210 | buckling
E = 210e9;
I = pi*0.03^4/64;
L = [1 1.5 2];
critical_kN = pi^2*E*I./L.^2/1000
%% code 1110 | centre of mass
mass_kg = [2 5 3];
x_m = [0.1 0.4 0.9];
centre = sum(mass_kg.*x_m)/sum(mass_kg)
%% code 1211 | backslash, balance of forces
% Forces in two cables that hold a 500 N lamp
a = 30;
b = 45;
A = [-cosd(a) cosd(b); sind(a) sind(b)];
force_N = A\[0; 500];
fprintf('Left %.1f N, right %.1f N\n', force_N)
%% code 2222 | robot arm, atan2d
% Joint angles of a robot arm for one hand position
L1 = 0.4;
L2 = 0.3;
x = 0.5;
y = 0.2;
c2 = (x^2 + y^2 - L1^2 - L2^2)/(2*L1*L2);
q2 = acosd(c2);
q1 = atan2d(y, x) - atan2d(L2*sind(q2), L1 + L2*cosd(q2));
fprintf('q1 = %.1f, q2 = %.1f degrees\n', q1, q2)
%% code 2222 | resonance, plot
% How strongly a machine shakes at each speed
zeta = 0.1;
r = linspace(0, 2.5, 200);
factor_x = 1./sqrt((1 - r.^2).^2 + (2*zeta*r).^2);
plot(r, factor_x)
grid on
xlabel('Speed / natural speed')
ylabel('Amplitude factor')
fprintf('Largest factor: %.1f\n', max(factor_x))
%% code 2222 | diag, backslash
% Temperature along a rod with both ends at fixed values
n = 9;
A = -2*eye(n) + diag(ones(1, n - 1), 1) + diag(ones(1, n - 1), -1);
b = zeros(n, 1);
b(1) = -100;
b(n) = -20;
T = A\b;
disp(T')
%% code 1211 | find, sqrt
% Size of a round rod for a force of 18 kN
force_N = 18000;
allowed_MPa = 160;
d_mm = sqrt(4*force_N/(pi*allowed_MPa));
sizes_mm = [6 8 10 12 16 20];
choice = sizes_mm(find(sizes_mm >= d_mm, 1));
fprintf('Needed %.1f mm, choose %d mm\n', d_mm, choice)
%% code 0100 | power
% Power to lift a load
mass_kg = 400;
lift_m = 6;
time_s = 12;
power_W = mass_kg*9.81*lift_m/time_s;
fprintf('%.0f W\n', power_W)
%% code 2221 | cumtrapz, subplot
% Shear force and bending moment of a loaded beam
% Stage 1: a 6 m beam, 4 kN at 2 m and 3 kN/m over the whole length
L = 6;
F = 4e3;
a = 2;
w = 3e3;

% Stage 2: forces at the supports
right = (F*a + w*L^2/2)/L;
left = F + w*L - right;

% Stage 3: shear force and moment along the beam
x = linspace(0, L, 601);
V = left - w*x - F*(x > a);
M = cumtrapz(x, V);

% Stage 4: largest moment
[M_max, k] = max(M);
fprintf('Supports: %.0f N and %.0f N\n', left, right)
fprintf('Largest moment: %.0f Nm at %.2f m\n', M_max, x(k))

% Stage 5: both diagrams
subplot(2, 1, 1)
plot(x, V/1000)
ylabel('Shear (kN)')
subplot(2, 1, 2)
plot(x, M/1000)
ylabel('Moment (kNm)')
xlabel('Position (m)')
%% code 1100 | power, efficiency
% Electricity for a water pump
% Stage 1: the job
flow_Ls = 2;
lift_m = 15;
running_h = 3;

% Stage 2: power for the water and from the socket
water_W = flow_Ls*9.81*lift_m;
socket_W = water_W/0.6;

% Stage 3: energy and cost for one day
energy_kWh = socket_W*running_h/1000;
cost = energy_kWh*0.15;
fprintf('%.0f W from the socket\n', socket_W)
fprintf('%.2f kWh a day, cost %.2f\n', energy_kWh, cost)
%% block 2222 | robot arm, function, atan2d, plot
% A robot arm with two joints follows a straight line
% The program finds the joint angles, checks them and draws the arm.

% Part 1: the arm in metres
L1 = 0.40;
L2 = 0.30;

% Part 2: the path of the hand, from A to B in 50 points
A = [0.55 0.10];
B = [0.10 0.50];
s = linspace(0, 1, 50);
x = A(1) + s*(B(1) - A(1));
y = A(2) + s*(B(2) - A(2));

% Part 3: can the arm reach every point?
reach = sqrt(x.^2 + y.^2);
if any(reach > L1 + L2) || any(reach < abs(L1 - L2))
    error('A part of the path is out of reach.')
end
fprintf('Farthest point: %.3f m of %.3f m\n', max(reach), L1 + L2)

% Part 4: joint angles for every point
[q1, q2] = joints_for(x, y, L1, L2);
fprintf('Joint 1 moves from %.1f to %.1f degrees\n', q1(1), q1(end))
fprintf('Joint 2 moves from %.1f to %.1f degrees\n', q2(1), q2(end))

% Part 5: check, the hand must return to the same points
[~, ~, xh, yh] = arm_points(q1, q2, L1, L2);
misfit_mm = 1000*max(sqrt((xh - x).^2 + (yh - y).^2));
fprintf('Largest misfit: %.1e mm\n', misfit_mm)

% Part 6: speed of the joints if the move takes 2 seconds
dt = 2/(numel(s) - 1);
speed_1 = max(abs(diff(q1)))/dt;
speed_2 = max(abs(diff(q2)))/dt;
fprintf('Top joint speeds: %.0f and %.0f degrees per second\n', speed_1, speed_2)

% Part 7: torque of the motors that hold the arm still at the start
% Each link has its weight in the middle. The hand carries 1 kg.
g = 9.81;
m1 = 1.5;
m2 = 1.0;
load_kg = 1.0;
[xe, ~, xh, ~] = arm_points(q1(1), q2(1), L1, L2);
torque_1 = g*(m1*xe/2 + m2*(xe + xh)/2 + load_kg*xh);
torque_2 = g*(m2*(xh - xe)/2 + load_kg*(xh - xe));
fprintf('Holding torque: %.1f Nm and %.1f Nm\n', torque_1, torque_2)

% Part 8: draw the path and five positions of the arm
plot(x, y, 'r--', 'LineWidth', 2)
hold on
for k = round(linspace(1, 50, 5))
    [xe, ye, xh, yh] = arm_points(q1(k), q2(k), L1, L2);
    plot([0 xe xh], [0 ye yh], 'b-o')
end
hold off
axis equal
grid on
xlabel('x (m)')
ylabel('y (m)')

% Part 9: the functions

function [xe, ye, xh, yh] = arm_points(q1, q2, L1, L2)
    % Positions of the elbow and the hand
    xe = L1*cosd(q1);
    ye = L1*sind(q1);
    xh = xe + L2*cosd(q1 + q2);
    yh = ye + L2*sind(q1 + q2);
end

function [q1, q2] = joints_for(x, y, L1, L2)
    % Joint angles for a hand position, with the elbow below the line
    c2 = (x.^2 + y.^2 - L1^2 - L2^2)/(2*L1*L2);
    q2 = acosd(c2);
    q1 = atan2d(y, x) - atan2d(L2*sind(q2), L1 + L2*cosd(q2));
end
%% project 2222 | robot arm, Jacobian, null space, function
% Inverse kinematics of a robot arm with 7 joints
% Given: where the hand must be and how it must point.
% Wanted: the 7 joint angles.
% There is no simple formula, so the program improves the angles step by step.

% Part 1: the arm, one row per joint
% The columns are a, alpha, d and offset (Denavit-Hartenberg values).
% Lengths are in m, angles in rad. The sizes are invented.
dh = [
    0 -pi/2 0.30 0
    0  pi/2 0.00 0
    0  pi/2 0.35 0
    0 -pi/2 0.00 0
    0 -pi/2 0.35 0
    0  pi/2 0.00 0
    0  0.00 0.15 0
    ];

% Part 2: joint limits, the same in both directions
q_max = [170; 120; 170; 120; 170; 120; 175]*pi/180;

% Part 3: the target, a point near the table with the hand pointing down
% A pose is a 4-by-4 matrix: rotation, position and a last row 0 0 0 1.
p_target = [0.45; 0.20; 0.25];
R_target = rot_z(20*pi/180)*rot_y(pi);
T_target = [R_target p_target; 0 0 0 1];
disp(T_target)

% Part 4: solve from a bent start position
q_start = [0; 30; 0; -70; 0; 60; 0]*pi/180;
[q, steps, record] = solve_ik(dh, q_start, T_target, q_max);
fprintf('Solved in %d steps\n', steps)
for k = 1:7
    fprintf('Joint %d: %8.2f degrees\n', k, q(k)*180/pi)
end

% Part 5: check the answer with forward kinematics
T = forward(dh, q);
e = pose_error(T, T_target);
fprintf('Position error: %.1e m\n', norm(e(1:3)))
fprintf('Direction error: %.1e rad\n', norm(e(4:6)))
fprintf('All joints inside their limits: %d\n', all(abs(q) <= q_max))

% Part 6: check the Jacobian with small differences
% Column k tells how the hand moves when only joint k turns.
[T, frames] = forward(dh, q);
J = jacobian_of(frames);
J_test = zeros(6, 7);
small = 1e-6;
for k = 1:7
    q_moved = q;
    q_moved(k) = q_moved(k) + small;
    J_test(:, k) = pose_error(T, forward(dh, q_moved))/small;
end
fprintf('Largest Jacobian error: %.1e\n', max(abs(J(:) - J_test(:))))

% Part 7: 7 joints for 6 conditions leave one free movement
% The elbow can swing while the hand stays where it is.
swing = 25;
elbow = zeros(3, swing);
hand = zeros(3, swing);
q_now = q;
for n = 1:swing
    [T, frames] = forward(dh, q_now);
    elbow(:, n) = frames(1:3, 4, 4);
    hand(:, n) = T(1:3, 4);
    free_move = null(jacobian_of(frames));
    if free_move(1) < 0
        free_move = -free_move;
    end
    q_now = solve_ik(dh, q_now + 0.04*free_move, T_target, q_max);
end
elbow_mm = 1000*norm(elbow(:, end) - elbow(:, 1));
hand_mm = 1000*norm(hand(:, end) - hand(:, 1));
fprintf('The elbow moved %.1f mm, the hand %.4f mm\n', elbow_mm, hand_mm)

% Part 8: follow a straight line of 30 points
% Each solution is the start for the next point.
points = 30;
p_end = [0.45; -0.25; 0.35];
path_q = zeros(7, points);
worst = 0;
q_now = q;
for n = 1:points
    s = (n - 1)/(points - 1);
    T_now = T_target;
    T_now(1:3, 4) = p_target + s*(p_end - p_target);
    q_now = solve_ik(dh, q_now, T_now, q_max);
    path_q(:, n) = q_now;
    e = pose_error(forward(dh, q_now), T_now);
    worst = max(worst, norm(e(1:3)));
end
fprintf('Worst position error on the line: %.1e m\n', worst)
biggest_turn = max(max(abs(diff(path_q, 1, 2))))*180/pi;
fprintf('Largest turn between two points: %.1f degrees\n', biggest_turn)

% Part 9: how fast did the solver improve?
subplot(1, 2, 1)
semilogy(0:steps, record(1, 1:steps+1), 'b-o', 0:steps, record(2, 1:steps+1), 'r-s')
grid on
xlabel('Step')
ylabel('Error')
legend('Position (m)', 'Direction (rad)')

% Part 10: draw the arm at the start, in the middle and at the end of the line
subplot(1, 2, 2)
hold on
for n = [1 15 30]
    [~, frames] = forward(dh, path_q(:, n));
    bones = squeeze(frames(1:3, 4, :));
    plot3(bones(1, :), bones(2, :), bones(3, :), '-o', 'LineWidth', 2)
end
plot3([p_target(1) p_end(1)], [p_target(2) p_end(2)], [p_target(3) p_end(3)], 'k--')
hold off
axis equal
grid on
view(40, 25)
xlabel('x (m)')
ylabel('y (m)')
zlabel('z (m)')

% Part 11: the functions

function [T, frames] = forward(dh, q)
    % Pose of the hand and of every joint. frames(:, :, 1) is the base.
    n = numel(q);
    frames = zeros(4, 4, n + 1);
    T = eye(4);
    frames(:, :, 1) = T;
    for k = 1:n
        a = dh(k, 1);
        alpha = dh(k, 2);
        d = dh(k, 3);
        theta = q(k) + dh(k, 4);
        ct = cos(theta);
        st = sin(theta);
        ca = cos(alpha);
        sa = sin(alpha);
        A = [
            ct -st*ca  st*sa a*ct
            st  ct*ca -ct*sa a*st
            0   sa     ca    d
            0   0      0     1
            ];
        T = T*A;
        frames(:, :, k + 1) = T;
    end
end

function J = jacobian_of(frames)
    % Upper three rows: speed of the hand. Lower three rows: its turning.
    n = size(frames, 3) - 1;
    J = zeros(6, n);
    p_hand = frames(1:3, 4, end);
    for k = 1:n
        axis_k = frames(1:3, 3, k);
        p_k = frames(1:3, 4, k);
        J(1:3, k) = cross(axis_k, p_hand - p_k);
        J(4:6, k) = axis_k;
    end
end

function e = pose_error(T, T_wanted)
    % Position difference and a small rotation from T to T_wanted
    R = T_wanted(1:3, 1:3)*T(1:3, 1:3)';
    turn = [R(3, 2) - R(2, 3); R(1, 3) - R(3, 1); R(2, 1) - R(1, 2)]/2;
    e = [T_wanted(1:3, 4) - T(1:3, 4); turn];
end

function [q, steps, record] = solve_ik(dh, q, T_wanted, q_max)
    % Damped least squares. Far from the target the damping is large and safe,
    % near the target it is small and fast.
    max_steps = 100;
    record = zeros(2, max_steps + 1);
    for steps = 0:max_steps
        [T, frames] = forward(dh, q);
        e = pose_error(T, T_wanted);
        record(:, steps + 1) = [norm(e(1:3)); norm(e(4:6))];
        if max(record(:, steps + 1)) < 1e-8
            return
        end
        J = jacobian_of(frames);
        damping = 1e-8 + 0.1*(e'*e);
        dq = J'*((J*J' + damping*eye(6))\e);

        % The free movement pulls the joints away from their limits.
        % The pull gets weaker near the target.
        N = eye(7) - pinv(J)*J;
        dq = dq - 0.5*norm(e)*N*(q./q_max.^2);

        % No joint may turn more than 0.3 rad in one step.
        dq = dq*min(1, 0.3/max(abs(dq)));
        q = min(max(q + dq, -q_max), q_max);
    end
    error('No solution after %d steps. Is the target within reach?', max_steps)
end

function R = rot_y(t)
    R = [cos(t) 0 sin(t); 0 1 0; -sin(t) 0 cos(t)];
end

function R = rot_z(t)
    R = [cos(t) -sin(t) 0; sin(t) cos(t) 0; 0 0 1];
end
%% project 2222 | truss, stiffness matrix, backslash, function
% Forces in a truss bridge
% The program builds the stiffness matrix of all bars, solves for the movement
% of the joints and calculates the force and the stress in every bar.

% Part 1: the joints, one row per joint with x and y in m
joint = [
    0 0
    3 0
    6 0
    9 0
    12 0
    3 3
    6 3
    9 3
    ];

% Part 2: the bars, one row per bar with its two joints
bars = [
    1 2
    2 3
    3 4
    4 5
    1 6
    6 7
    7 8
    8 5
    2 6
    3 7
    4 8
    6 3
    3 8
    ];
joints_n = size(joint, 1);
bars_n = size(bars, 1);
fprintf('%d joints, %d bars\n', joints_n, bars_n)

% Part 3: material and section, steel tubes
E = 210e9;
A = 1200e-6*ones(bars_n, 1);
rho = 7850;
yield_MPa = 235;

% Part 4: loads in N, joints 2 to 4 carry the road
% Joint n has the numbers 2n-1 for x and 2n for y.
F = zeros(2*joints_n, 1);
F(2*2) = -40e3;
F(2*3) = -60e3;
F(2*4) = -40e3;

% Part 5: supports, joint 1 is fixed and joint 5 can slide in x
fixed = [1 2 10];
free = setdiff(1:2*joints_n, fixed);

% Part 6: length and direction of every bar
from = joint(bars(:, 1), :);
to = joint(bars(:, 2), :);
run = to - from;
len = sqrt(sum(run.^2, 2));
c = run(:, 1)./len;
s = run(:, 2)./len;

% Part 7: add the stiffness of every bar to the large matrix
K = zeros(2*joints_n);
for k = 1:bars_n
    place = places_of(bars(k, :));
    K(place, place) = K(place, place) + bar_stiffness(E, A(k), len(k), c(k), s(k));
end
symmetric = norm(K - K') < 1e-6*norm(K);
fprintf('The matrix is symmetric: %d\n', symmetric)

% Part 8: solve only for the joints that can move
u = zeros(2*joints_n, 1);
u(free) = K(free, free)\F(free);
[lowest, k] = min(u(2:2:end));
fprintf('Joint %d moves most: %.2f mm down\n', k, -1000*lowest)

% Part 9: forces at the supports, they must balance the loads
support_N = K(fixed, :)*u - F(fixed);
fprintf('Support forces: %.1f %.1f %.1f kN\n', support_N/1000)
balance = sum(F) + sum(support_N);
fprintf('Sum of all forces: %.1e N\n', balance)

% Part 10: force in every bar, positive means tension
N = zeros(bars_n, 1);
for k = 1:bars_n
    place = places_of(bars(k, :));
    longer = [-c(k) -s(k) c(k) s(k)]*u(place);
    N(k) = E*A(k)/len(k)*longer;
end
stress_MPa = N./A/1e6;

% Part 11: a table of all bars
fprintf('Bar  Joints  Force kN  Stress MPa\n')
for k = 1:bars_n
    if N(k) > 1
        kind = 'tension';
    elseif N(k) < -1
        kind = 'compression';
    else
        kind = 'no force';
    end
    fprintf('%3d  %d - %d  ', k, bars(k, 1), bars(k, 2))
    fprintf('%8.1f  %8.1f   %s\n', N(k)/1000, stress_MPa(k), kind)
end

% Part 12: safety and mass
[worst, k] = max(abs(stress_MPa));
mass_kg = rho*sum(A.*len);
fprintf('Highest stress in bar %d: %.1f MPa\n', k, worst)
fprintf('Safety against yielding: %.1f\n', yield_MPa/worst)
fprintf('Mass of the bars: %.0f kg\n', mass_kg)

% Part 13: long thin bars in compression can buckle
% The tubes have a second moment of area of 8e-7 m4.
I = 8e-7;
limit_N = pi^2*E*I./len.^2;
buckles = N < 0 & -N > limit_N;
if any(buckles)
    fprintf('Bar %d can buckle\n', find(buckles))
else
    disp('No bar buckles.')
end

% Part 14: draw the bridge and its movement, 200 times larger
moved = joint + 200*[u(1:2:end) u(2:2:end)];
hold on
for k = 1:bars_n
    pair = bars(k, :);
    plot(joint(pair, 1), joint(pair, 2), 'k--')
    if N(k) > 1
        plot(moved(pair, 1), moved(pair, 2), 'b-', 'LineWidth', 2)
    else
        plot(moved(pair, 1), moved(pair, 2), 'r-', 'LineWidth', 2)
    end
end
hold off
axis equal
xlabel('x (m)')
ylabel('y (m)')
title('Blue: tension, red: compression')

% Part 15: the functions

function place = places_of(pair)
    % Numbers of the x and y movement of both joints
    place = [2*pair(1)-1 2*pair(1) 2*pair(2)-1 2*pair(2)];
end

function k = bar_stiffness(E, A, len, c, s)
    % Stiffness of one bar for the movement of its two ends
    block = [c*c c*s; c*s s*s];
    k = E*A/len*[block -block; -block block];
end
