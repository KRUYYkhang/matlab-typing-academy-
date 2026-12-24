% Unit 14: Differential equations
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Solving with ode45
%% line 1110 | rate of change
rhs = @(t, y) -2*y; % Writes the equation dy/dt = -2y as a function of t and y.
%% line 1212 | ode45
[t, y] = ode45(rhs, [0 3], 5); % Solves it from t = 0 to 3 with y = 5 at the start.
%% line 0100 | end
y(end) % Shows the value at the end, close to zero.
%% line 0101 | plot
plot(t, y) % Draws the solution against time.
%% code 1211 | compare with the exact solution
exact = 5*exp(-2*t);
largest_error = max(abs(y - exact))
%% code 1212 | ode45
[t, y] = ode45(@(t, y) cos(t), [0 pi/2], 0);
y(end)
%% code 1212 | ode45, plot
% A cup of tea cools down in a room at 25 C
cooling = @(t, T) -0.05*(T - 25);
[t, T] = ode45(cooling, [0 60], 80);
plot(t, T)
grid on
xlabel('Time (min)')
ylabel('Temperature (C)')
fprintf('After 60 min: %.1f C\n', T(end))
%% lesson | Second-order equations
%% line 2210 | two equations in one
rhs = @(t, s) [s(2); -9*s(1)]; % Writes x'' = -9x with s(1) as position and s(2) as speed.
%% line 1100 | start values
s0 = [0.2; 0]; % Starts at 0.2 with speed zero.
%% line 1212 | ode45
[t, s] = ode45(rhs, [0 4], s0); % Solves both equations together.
%% line 1110 | whole column
x = s(:, 1); % Takes the position from the first column.
%% code 1111 | plot, legend
plot(t, x, t, s(:, 2))
legend('Position', 'Speed')
%% code 2222 | find, period
% Period of the motion from its zero crossings
down = find(x(1:end-1) > 0 & x(2:end) <= 0);
period = mean(diff(t(down)));
fprintf('Measured %.1f s, exact %.1f s\n', period, 2*pi/3)
%% lesson | Use it: a ball in the air
%% code 2222 | ode45, norm, logical indexing
% Flight of a ball with air drag
% Stage 1: known values in kg, m and s
m = 0.145;
g = 9.81;
k = 0.0013;
v0 = 40;
start_deg = 35;

% Stage 2: state s = [x; y; vx; vy]
drag = @(s) k/m*norm(s(3:4));
rhs = @(t, s) [s(3); s(4); -drag(s)*s(3); -g - drag(s)*s(4)];

% Stage 3: solve for 6 seconds
s0 = [0; 0; v0*cosd(start_deg); v0*sind(start_deg)];
[t, s] = ode45(rhs, [0 6], s0);

% Stage 4: keep the part above the ground
in_air = s(:, 2) >= 0;
x = s(in_air, 1);
y = s(in_air, 2);
fprintf('Range: about %.0f m\n', x(end))
fprintf('Without air: %.0f m\n', v0^2*sind(2*start_deg)/g)

% Stage 5: graph
plot(x, y)
axis equal
grid on
xlabel('Distance (m)')
ylabel('Height (m)')

%% practice
%% code 2222 | ode45, pendulum
pendulum = @(t, y) [y(2); -(9.81/0.5)*sin(y(1))];
[t, y] = ode45(pendulum, [0 3], [pi/3; 0]);
swing_deg = max(abs(y(:, 1)))*180/pi
%% code 1212 | ode45, plot
% Speed of a falling object with air drag
g = 9.81;
m = 80;
k = 0.25;
dvdt = @(t, v) g - (k/m)*v^2;
[t, v] = ode45(dvdt, [0 20], 0);
plot(t, v)
grid on
xlabel('Time (s)')
ylabel('Speed (m/s)')
v_max = sqrt(m*g/k);
fprintf('Final speed: %.1f m/s\n', v_max)
%% code 2222 | ode45, plot
% Mass, spring and damper: m*a + c*v + k*x = 0
% Stage 1: known values
m = 1;
c = 0.5;
k = 20;

% Stage 2: natural frequency and damping
wn = sqrt(k/m);
zeta = c/(2*sqrt(k*m));
fprintf('wn = %.2f rad/s, zeta = %.3f\n', wn, zeta)

% Stage 3: two first-order equations, s = [x; v]
rhs = @(t, s) [s(2); -(c*s(2) + k*s(1))/m];

% Stage 4: start at 0.1 m, at rest, for 10 seconds
[t, s] = ode45(rhs, [0 10], [0.1; 0]);

% Stage 5: graph of the position
plot(t, s(:, 1))
grid on
xlabel('Time (s)')
ylabel('Position (m)')
title('Free vibration with damping')
%% line 1212 | ode45
[t, y] = ode45(@(t, y) -y, [0 5], 1); % Solves dy/dt = -y, starting at 1.
%% line 1100 | rate of change
growth = @(t, N) 0.3*N; % Describes growth of 0.3*N per unit of time, ready for ode45.
%% line 0100 | end
[t, y] = ode45(@(t, y) -y, [0 5], 1);
%>
last = y(end); % Takes the value at the last time.
%% line 2221 | find
[t, y] = ode45(@(t, y) -y, [0 5], 1);
%>
half = t(find(y < 0.5, 1)); % Finds the first time when y is below 0.5.
%% line 2210 | two equations in one
spring = @(t, s) [s(2); -4*s(1)]; % Writes x'' = -4x as two first-order equations.
%% line 1101 | odeset
tight = odeset('RelTol', 1e-8); % Asks ode45 for smaller errors.
%% line 1201 | interp1
[t, y] = ode45(@(t, y) -y, [0 5], 1);
%>
y2 = interp1(t, y, 2); % Reads the solution at t = 2.
%% line 2212 | ode45, chosen times
[t, y] = ode45(@(t, y) -y, 0:0.5:5, 1); % Returns the solution at the times you choose.
%% line 1100 | whole column
[t, s] = ode45(@(t, s) [s(2); -4*s(1)], [0 2], [1; 0]);
%>
speed = s(:, 2); % Takes the second column, the speed.
%% code 1212 | ode45, charging
tau = 0.5;
charge = @(t, u) (12 - u)/tau;
[t, u] = ode45(charge, [0 3], 0);
u(end)
%% code 1212 | ode45, growth with a limit
grow = @(t, N) 0.8*N*(1 - N/500);
[t, N] = ode45(grow, [0 20], 10);
plot(t, N)
%% code 2222 | ode45, odeset
options = odeset('RelTol', 1e-9, 'AbsTol', 1e-9);
[t, y] = ode45(@(t, y) -3*y, [0 2], 1, options);
error_end = abs(y(end) - exp(-6))
%% code 1200 | for, small time steps
dt = 0.1;
y = 1;
for t = 0:dt:0.9
    y = y + dt*(-2*y);
end
disp(y)
%% code 2222 | ode45, forced vibration
% A machine on springs, pushed at 3 rad/s
m = 2;
c = 1;
k = 50;
rhs = @(t, s) [s(2); (10*sin(3*t) - c*s(2) - k*s(1))/m];
[t, s] = ode45(rhs, [0 30], [0; 0]);
late = t > 20;
fprintf('Amplitude: %.3f m\n', max(s(late, 1)))
%% code 1222 | ode45, sqrt
% A tank empties through a small hole
A = 1;
a = 0.002;
rhs = @(t, h) -a/A*sqrt(2*9.81*max(h, 0));
[t, h] = ode45(rhs, [0 240], 2);
fprintf('Level after 4 min: %.2f m\n', h(end))
plot(t/60, h)
xlabel('Time (min)')
ylabel('Level (m)')
%% code 2222 | ode45, two equations in one
% Rabbits and foxes
rhs = @(t, n) [0.6*n(1) - 0.02*n(1)*n(2); 0.01*n(1)*n(2) - 0.5*n(2)];
[t, n] = ode45(rhs, [0 40], [60; 20]);
plot(t, n(:, 1), t, n(:, 2))
legend('Rabbits', 'Foxes')
xlabel('Time (months)')
%% code 1200 | for, small time steps
% A falling stone in steps of 0.01 s
v = 0;
h = 20;
t = 0;
while h > 0
    v = v + 9.81*0.01;
    h = h - v*0.01;
    t = t + 0.01;
end
fprintf('It lands after about %.1f s\n', t)
%% block 2222 | ode45, two equations in one, plot
% Start of a DC motor with a heavy wheel
% The current and the speed depend on each other, so we solve both together.

% Part 1: motor data in SI units
U = 24;
R = 0.8;
L = 0.002;
K = 0.07;
J = 0.004;
friction = 0.0005;

% Part 2: the state s holds the current s(1) and the speed s(2)
% L*di/dt = U - R*i - K*w
% J*dw/dt = K*i - friction*w
rhs = @(t, s) [(U - R*s(1) - K*s(2))/L; (K*s(1) - friction*s(2))/J];

% Part 3: solve from rest for 4 seconds
options = odeset('RelTol', 1e-6);
[t, s] = ode45(rhs, [0 4], [0; 0], options);
current = s(:, 1);
w = s(:, 2);

% Part 4: the final speed from the solution and from the equations
% At the end nothing changes, so both rates are zero.
A = [R K; K -friction];
final = A\[U; 0];
fprintf('Final speed: %.1f rad/s, exact %.1f rad/s\n', w(end), final(2))
fprintf('Final current: %.2f A, exact %.2f A\n', current(end), final(1))

% Part 5: the largest current appears just after the start
[peak_A, k] = max(current);
fprintf('Peak current: %.1f A after %.0f ms\n', peak_A, 1000*t(k))

% Part 6: time until the motor has 95 percent of its speed
k = find(w >= 0.95*final(2), 1);
fprintf('95 percent of the speed after %.2f s\n', t(k))

% Part 7: where does the energy go?
supplied_J = trapz(t, U*current);
heat_J = trapz(t, R*current.^2);
wheel_J = 0.5*J*w(end)^2;
fprintf('Supplied: %.0f J\n', supplied_J)
fprintf('Heat in the wires: %.0f J\n', heat_J)
fprintf('In the wheel: %.0f J\n', wheel_J)

% Part 8: the same start with half the voltage
half_rhs = @(t, s) [(U/2 - R*s(1) - K*s(2))/L; (K*s(1) - friction*s(2))/J];
[t2, s2] = ode45(half_rhs, [0 4], [0; 0], options);
fprintf('Peak with half the voltage: %.1f A\n', max(s2(:, 1)))

% Part 9: graphs
subplot(2, 1, 1)
plot(t, current, t2, s2(:, 1))
grid on
ylabel('Current (A)')
legend('24 V', '12 V')
subplot(2, 1, 2)
plot(t, w, t2, s2(:, 2))
grid on
xlabel('Time (s)')
ylabel('Speed (rad/s)')
%% block 2222 | feedback control, ode45, eig
% Keep a pendulum upright on a cart
% Without control it falls. The cart measures four values and pushes back.

% Part 1: known values
M = 1.0;
m = 0.2;
len = 0.4;
g = 9.81;

% Part 2: the state is position, speed, lean and rate of the lean
% For a small lean the equations become linear: ds/dt = A*s + B*u.
A = [
    0 1 0 0
    0 0 -m*g/M 0
    0 0 0 1
    0 0 (M + m)*g/(M*len) 0
    ];
B = [0; 1/M; 0; -1/(M*len)];
disp('Without control, one value is positive, so the pendulum falls:')
disp(eig(A)')

% Part 3: choose how fast the errors shall disappear
wanted = [-2 -2.5 -5 -6];

% Part 4: Ackermann's formula gives the four gains
C = [B A*B A^2*B A^3*B];
c = poly(wanted);
target_matrix = zeros(4);
for k = 1:5
    target_matrix = target_matrix + c(k)*A^(5 - k);
end
K = [0 0 0 1]/C*target_matrix;
fprintf('Gains: %.2f %.2f %.2f %.2f\n', K)
disp('With control all values are negative:')
disp(sort(real(eig(A - B*K)))')

% Part 5: test with the full equations, not only for a small lean
force = @(s) min(max(-K*s, -20), 20);
rhs = @(t, s) cart_rate(s, force(s), M, m, len, g);
s0 = [0; 0; 12*pi/180; 0];
[t, s] = ode45(rhs, [0 5], s0);

% Part 6: results
lean_deg = s(:, 3)*180/pi;
fprintf('Largest way of the cart: %.2f m\n', max(abs(s(:, 1))))
fprintf('Lean at the end: %.3f degrees\n', lean_deg(end))
calm = t(find(abs(lean_deg) > 0.5, 1, 'last'));
fprintf('Calm after %.1f s\n', calm)
plot(t, s(:, 1), t, lean_deg/10)
grid on
xlabel('Time (s)')
legend('Position (m)', 'Lean (10 degrees)')

function ds = cart_rate(s, u, M, m, len, g)
    % Exact equations of cart and pendulum with the mass at the end
    q = s(3);
    w = s(4);
    d = M + m*sin(q)^2;
    a = (u + m*sin(q)*(len*w^2 - g*cos(q)))/d;
    b = (-u*cos(q) - m*len*w^2*sin(q)*cos(q) + (M + m)*g*sin(q))/(len*d);
    ds = [s(2); a; w; b];
end
%% project 2222 | PID, function, for, plot
% A robot joint with a PID controller
% The motor must follow a smooth movement although gravity pulls at the arm.

% Part 1: the arm, one link with a load at its end
m_link = 2.0;
m_load = 1.5;
len = 0.5;
g = 9.81;
friction = 0.8;
J = m_link*len^2/3 + m_load*len^2;
gravity_Nm = (m_link/2 + m_load)*g*len;
arm = struct('J', J, 'gravity', gravity_Nm, 'friction', friction);
fprintf('Inertia %.3f kgm2, gravity up to %.1f Nm\n', J, gravity_Nm)

% Part 2: the controller
% The controller works 500 times per second and the motor has a limit.
dt = 0.002;
motor_max = 30;
Kp = 220;
Ki = 300;
Kd = 28;

% Part 3: the wanted movement, from 0 to 90 degrees in 1.5 s, then hold
T_move = 1.5;
T_end = 3;
n = round(T_end/dt);
t = (0:n)*dt;
[want, want_speed, want_accel] = smooth_move(t, 0, pi/2, T_move);

% Part 4: three controllers to compare
names = {'P only', 'PID', 'PID with model'};
gains = [Kp 0 0; Kp Ki Kd; Kp Ki Kd];
uses_model = [false false true];
q_all = zeros(3, n + 1);
u_all = zeros(3, n + 1);

% Part 5: simulate each controller
for test = 1:3
    q = 0;
    w = 0;
    sum_e = 0;
    for k = 1:n
        % the error now and its rate
        e = want(k) - q;
        e_rate = want_speed(k) - w;

        % the controller
        u = gains(test, 1)*e + gains(test, 2)*sum_e + gains(test, 3)*e_rate;
        if uses_model(test)
            u = u + arm.J*want_accel(k) + arm.gravity*cos(want(k)) + arm.friction*want_speed(k);
        end

        % the motor limit, and no growing sum while the motor is at its limit
        u_real = min(max(u, -motor_max), motor_max);
        if u == u_real
            sum_e = sum_e + e*dt;
        end

        % the arm moves during one step
        [q, w] = rk4_step(@(s) arm_rate(s, u_real, arm), [q; w], dt);
        q_all(test, k + 1) = q;
        u_all(test, k + 1) = u_real;
    end
end

% Part 6: compare the results
fprintf('%-15s %10s %10s %10s\n', 'Controller', 'worst deg', 'end deg', 'max Nm')
for test = 1:3
    e_deg = (want - q_all(test, :))*180/pi;
    worst = max(abs(e_deg));
    last = e_deg(end);
    top = max(abs(u_all(test, :)));
    fprintf('%-15s %10.3f %10.3f %10.1f\n', names{test}, worst, last, top)
end

% Part 7: does a heavier load still work?
% The controller keeps its old model, only the real arm changes.
heavy = arm;
heavy.J = arm.J + 1.0*len^2;
heavy.gravity = arm.gravity + 1.0*g*len;
q = 0;
w = 0;
sum_e = 0;
worst = 0;
for k = 1:n
    e = want(k) - q;
    u = Kp*e + Ki*sum_e + Kd*(want_speed(k) - w);
    u = u + arm.J*want_accel(k) + arm.gravity*cos(want(k)) + arm.friction*want_speed(k);
    u = min(max(u, -motor_max), motor_max);
    sum_e = sum_e + e*dt;
    [q, w] = rk4_step(@(s) arm_rate(s, u, heavy), [q; w], dt);
    worst = max(worst, abs(e));
end
fprintf('With 1 kg more: worst error %.2f degrees\n', worst*180/pi)

% Part 8: graphs
subplot(3, 1, 1)
plot(t, want*180/pi, 'k--', t, q_all*180/pi)
grid on
ylabel('Position (deg)')
legend('Wanted', names{1}, names{2}, names{3}, 'Location', 'southeast')
subplot(3, 1, 2)
plot(t, (want - q_all)*180/pi)
grid on
ylabel('Error (deg)')
subplot(3, 1, 3)
plot(t, u_all)
grid on
ylabel('Torque (Nm)')
xlabel('Time (s)')

% Part 9: the functions

function [q, w, a] = smooth_move(t, q0, q1, T)
    % Polynomial of order 5: speed and acceleration are zero at both ends
    s = min(t/T, 1);
    q = q0 + (q1 - q0)*(10*s.^3 - 15*s.^4 + 6*s.^5);
    w = (q1 - q0)/T*(30*s.^2 - 60*s.^3 + 30*s.^4);
    a = (q1 - q0)/T^2*(60*s - 180*s.^2 + 120*s.^3);
end

function rate = arm_rate(s, u, arm)
    % s(1) is the position, s(2) the speed. Zero degrees is horizontal.
    accel = (u - arm.gravity*cos(s(1)) - arm.friction*s(2))/arm.J;
    rate = [s(2); accel];
end

function [q, w] = rk4_step(f, s, dt)
    % One step of the classical Runge-Kutta method
    k1 = f(s);
    k2 = f(s + dt/2*k1);
    k3 = f(s + dt/2*k2);
    k4 = f(s + dt*k3);
    s = s + dt/6*(k1 + 2*k2 + 2*k3 + k4);
    q = s(1);
    w = s(2);
end
