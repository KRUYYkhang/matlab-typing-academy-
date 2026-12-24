% Unit 10: Functions
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Functions in one line
%% line 1100 | anonymous function
double_it = @(x) 2*x; % Creates a function that doubles its input.
%% line 0100 | call a function
double_it(7) % Calls the function and shows 14.
%% line 1100 | call a function
double_it([1 2 3]) % Works on a whole list too: 2, 4 and 6.
%% line 1110 | anonymous function
power_W = @(U, I) U.*I; % Creates a function with two inputs, voltage and current.
%% code 0110 | call a function
power_W(230, 2)
power_W([12 24], 5)
%% code 1210 | anonymous function, stored value
tax = 0.2;
with_tax = @(price) price*(1 + tax);
with_tax(50)
%% code 1210 | anonymous function
% Compare two roads for a car
time_h = @(km, kmh) km./kmh;
short_road = time_h(40, 50);
long_road = time_h(65, 100);
fprintf('Short road: %.0f min\n', 60*short_road)
fprintf('Long road: %.0f min\n', 60*long_road)
%% lesson | Functions with a name
%% line 0000 | row vector
values = [3 8 5 10]; % Stores four test values.
%% line 1211 | anonymous function
rms_of = @(v) sqrt(mean(v.^2)); % A function in one line can use other functions.
%% line 0100 | call a function
rms_of(values) % Shows the root of the mean square.
%% line 0101 | max, min
spread = max(values) - min(values); % Calculates the distance from smallest to largest.
%% code 1211 | anonymous function
scaled = @(v, top) top*v/max(v);
scaled(values, 100)
%% code 1211 | function
% A named function stands at the end of the script
[low, high] = limits_of(values);
fprintf('From %d to %d\n', low, high)

function [low, high] = limits_of(v)
    low = min(v);
    high = max(v);
end
%% lesson | Use it: stress in shafts
%% code 2210 | function, for, if
% Stress in shafts with your own function
% Stage 1: shafts to compare
torque_Nm = [150 150 300];
d_mm = [25 30 30];
allowed_MPa = 40;

% Stage 2: call the function for all shafts at once
tau_MPa = shaft_stress(torque_Nm, d_mm);

% Stage 3: report each shaft
for k = 1:numel(d_mm)
    fprintf('%d Nm, %d mm: %.1f MPa', torque_Nm(k), d_mm(k), tau_MPa(k))
    if tau_MPa(k) > allowed_MPa
        fprintf(', too high')
    end
    fprintf('\n')
end

% Stage 4: the function, at the end of the script
function tau = shaft_stress(torque_Nm, d_mm)
    d = d_mm/1000;
    tau = 16*torque_Nm./(pi*d.^3)/1e6;
end

%% practice
%% line 1110 | anonymous function
f = @(x) x.^2 + 1; % Creates a function of x in one line.
%% line 1110 | anonymous function
tri = @(b, h) b*h/2; % Creates a function with two inputs, the area of a triangle.
%% code 1110 | anonymous function
f = @(x) x.^2 - 4;
f(3)
f([0 1 2])
%% code 2210 | anonymous function, stored value
g = 9.81;
fall_m = @(t) 0.5*g*t.^2;
depth = fall_m(1.5)
%% code 1211 | anonymous function, fprintf
% Stress in round bars with one formula
stress_MPa = @(force_N, d_mm) 4*force_N./(pi*d_mm.^2);
bar_mm = [10 16 20];
result = stress_MPa(12000, bar_mm);
fprintf('%.1f MPa\n', result)
%% line 1110 | anonymous function
area_m2 = @(r) pi*r.^2; % Creates a function for the area of a circle.
%% line 1100 | anonymous function
to_F = @(C) C*9/5 + 32; % Converts Celsius to Fahrenheit.
%% line 0100 | call a function
to_F = @(C) C*9/5 + 32;
%>
T = to_F(37); % Calls the function with 37 and gives 98.6.
%% line 1210 | function in a function
f = @(x) x.^2;
%>
g = @(x) f(x) + 1; % Uses the function f inside a new function.
%% line 1100 | function handle
h = @sin; % Stores the function sin under the name h.
%% line 2222 | arrayfun
y = arrayfun(@(k) sum(1:k), 1:4); % Calls the function for each k: 1, 3, 6 and 10.
%% code 1110 | anonymous function
volume_L = @(r_cm, h_cm) pi*r_cm.^2.*h_cm/1000;
bottle = volume_L(4, 20)
%% code 2220 | anonymous function, slope
f = @(x) x.^3 - 2*x;
slope = @(x, h) (f(x + h) - f(x - h))/(2*h);
slope(1, 1e-4)
%% code 1221 | anonymous function, min, max
keep_in = @(x, low, high) min(max(x, low), high);
keep_in([-5 3 12], 0, 10)
%% code 2220 | function as input
use_twice = @(f, x) f(f(x));
use_twice(@sqrt, 16)
%% code 1210 | function
% Force between the Earth and the Moon
F = gravity_force(5.97e24, 7.35e22, 3.84e8);
fprintf('%.2e N\n', F)

function F = gravity_force(m1, m2, r)
    G = 6.674e-11;
    F = G*m1*m2/r^2;
end
%% code 1111 | function, two outputs
% One function with two outputs
[area_cm2, around_cm] = rectangle_of(12, 5);
fprintf('Area %d, around %d\n', area_cm2, around_cm)

function [A, U] = rectangle_of(a, b)
    A = a*b;
    U = 2*(a + b);
end
%% code 2221 | function, optional input
% A function with an optional input
fprintf('On Earth: %.2f s\n', fall_time(20))
fprintf('On the Moon: %.2f s\n', fall_time(20, 1.62))

function t = fall_time(drop_m, g)
    if nargin < 2
        g = 9.81;
    end
    t = sqrt(2*drop_m/g);
end
%% code 2220 | function, recursion
% A function that calls itself
fprintf('5! = %d\n', product_to(5))

function p = product_to(n)
    if n <= 1
        p = 1;
    else
        p = n*product_to(n - 1);
    end
end
%% code 2222 | function, while, function as input
% Newton's method as a function
[x, steps] = newton(@(x) x^2 - 5, @(x) 2*x, 2);
fprintf('%.6f after %d steps\n', x, steps)

function [x, steps] = newton(f, slope, x)
    steps = 0;
    while abs(f(x)) > 1e-9 && steps < 50
        x = x - f(x)/slope(x);
        steps = steps + 1;
    end
end
%% code 1220 | anonymous function, element by element
% Compare two beams with small functions
% Stage 1: the same board, standing and lying
L = 3;
P = 5e3;
E = 210e9;
b = [0.05 0.1];
h = [0.1 0.05];

% Stage 2: one small function for each formula
inertia = @(b, h) b.*h.^3/12;
sag_mm = @(I) 1000*P*L^3./(48*E*I);

% Stage 3: results for both beams
sag = sag_mm(inertia(b, h));
fprintf('Standing: %.2f mm\n', sag(1))
fprintf('Lying: %.2f mm\n', sag(2))

% Stage 4: how much stiffer is the standing beam?
fprintf('Factor: %.1f\n', sag(2)/sag(1))
%% block 1211 | function, for, if
% A small toolbox for beams with a rectangular section
% The main program comes first. The functions stand at the end.

% Part 1: the beams, one value per beam
names = {'shelf', 'bridge', 'door frame'};
L_m = [0.9 4.0 1.2];
F_N = [400 3000 1500];
b_mm = [200 120 60];
h_mm = [18 200 80];
E_GPa = [11 11 11];
limit_MPa = 14;

% Part 2: calculate everything with functions
I_m4 = second_moment(b_mm/1000, h_mm/1000);
stress_MPa = bending_stress(F_N, L_m, h_mm/1000, I_m4)/1e6;
sag_mm = 1000*deflection(F_N, L_m, E_GPa*1e9, I_m4);

% Part 3: print one row for each beam
fprintf('%-12s %8s %8s  %s\n', 'Beam', 'MPa', 'mm', 'Result')
for k = 1:numel(names)
    result = judge(stress_MPa(k), limit_MPa, sag_mm(k), L_m(k));
    fprintf('%-12s %8.1f %8.2f  %s\n', names{k}, stress_MPa(k), sag_mm(k), result)
end

% Part 4: the smallest depth that keeps the stress below the limit
for k = 1:numel(names)
    depth_mm = smallest_depth(F_N(k), L_m(k), b_mm(k), limit_MPa);
    fprintf('%s: at least %d mm deep\n', names{k}, depth_mm)
end

% Part 5: the functions

function I = second_moment(b, h)
    % Second moment of area of a rectangle
    I = b.*h.^3/12;
end

function sigma = bending_stress(F, L, h, I)
    % Largest stress with the load in the middle
    M = F.*L/4;
    sigma = M.*(h/2)./I;
end

function d = deflection(F, L, E, I)
    % Deflection in the middle
    d = F.*L.^3./(48*E.*I);
end

function text_out = judge(stress, limit, sag, L)
    % Compares stress and deflection with their limits
    if stress > limit
        text_out = 'too weak';
    elseif sag > 1000*L/300
        text_out = 'too flexible';
    else
        text_out = 'ok';
    end
end

function depth = smallest_depth(F, L, b, limit)
    % Tries deeper and deeper beams until the stress is allowed
    depth = 0;
    stress = Inf;
    while stress > limit
        depth = depth + 1;
        I = second_moment(b/1000, depth/1000);
        stress = bending_stress(F, L, depth/1000, I)/1e6;
    end
end
%% project 2222 | function, nested for, error
% Solve linear equations with your own functions
% MATLAB has the backslash. Here we build the same tool to see how it works:
% split A into two triangles, then solve two easy problems.

% Part 1: a network of five water tanks, connected by pipes
% Each row says: what flows in must flow out.
A = [
    5 -2 -1 0 0
    -2 6 -2 -1 0
    -1 -2 7 -2 -1
    0 -1 -2 6 -2
    0 0 -1 -2 4
    ];
b = [12; 0; 3; 0; 5];

% Part 2: solve with our own functions
[L, U, p] = split_matrix(A);
y = solve_lower(L, b(p));
x = solve_upper(U, y);
fprintf('Tank level: %.4f\n', x)

% Part 3: check the parts and compare with MATLAB
fprintf('L*U gives A back: %d\n', norm(L*U - A(p, :)) < 1e-12)
fprintf('Difference from the backslash: %.1e\n', norm(x - A\b))
disp(U)

% Part 4: the determinant is the product of the diagonal of U
% Every exchange of two rows changes its sign.
d = determinant_of(A);
fprintf('Determinant: %.1f, MATLAB: %.1f\n', d, det(A))

% Part 5: the inverse, one column after the other
A_inv = inverse_of(A);
fprintf('A times its inverse: error %.1e\n', norm(A*A_inv - eye(5)))

% Part 6: why the rows must be exchanged
% The first number is zero, so a simple method would divide by zero.
C = [0 2 1; 1 1 1; 2 1 0];
c = [5; 6; 4];
[L, U, p] = split_matrix(C);
z = solve_upper(U, solve_lower(L, c(p)));
fprintf('Row order: %d %d %d\n', p)
fprintf('Solution: %.2f %.2f %.2f\n', z)

% Part 7: a matrix without a single solution
D = [1 2; 2 4];
try
    split_matrix(D);
catch problem
    disp(problem.message)
end

% Part 8: the same matrix with many right sides
% The split is done once, which saves time.
[L, U, p] = split_matrix(A);
for inflow = [5 10 15]
    b(1) = inflow;
    x = solve_upper(U, solve_lower(L, b(p)));
    fprintf('Inflow %2d: highest level %.3f\n', inflow, max(x))
end

% Part 9: the functions

function [L, U, p] = split_matrix(A)
    % Splits A so that L*U = A(p, :)
    [n, cols] = size(A);
    if n ~= cols
        error('The matrix must be square.')
    end
    L = eye(n);
    U = A;
    p = 1:n;
    for k = 1:n
        % choose the largest number below as the next pivot
        [largest, r] = max(abs(U(k:n, k)));
        if largest < 1e-12
            error('The equations have no single solution.')
        end
        r = r + k - 1;
        if r ~= k
            U([k r], :) = U([r k], :);
            p([k r]) = p([r k]);
            L([k r], 1:k-1) = L([r k], 1:k-1);
        end

        % make the numbers below the pivot zero
        for j = k+1:n
            L(j, k) = U(j, k)/U(k, k);
            U(j, :) = U(j, :) - L(j, k)*U(k, :);
            U(j, k) = 0;
        end
    end
end

function y = solve_lower(L, b)
    % From the first row to the last
    n = numel(b);
    y = zeros(n, 1);
    for k = 1:n
        y(k) = (b(k) - L(k, 1:k-1)*y(1:k-1))/L(k, k);
    end
end

function x = solve_upper(U, y)
    % From the last row to the first
    n = numel(y);
    x = zeros(n, 1);
    for k = n:-1:1
        x(k) = (y(k) - U(k, k+1:n)*x(k+1:n))/U(k, k);
    end
end

function d = determinant_of(A)
    % Counts how many exchanges bring p back into order
    [~, U, p] = split_matrix(A);
    d = prod(diag(U));
    for k = 1:numel(p)
        while p(k) ~= k
            j = p(k);
            p([k j]) = p([j k]);
            d = -d;
        end
    end
end

function B = inverse_of(A)
    n = size(A, 1);
    [L, U, p] = split_matrix(A);
    I = eye(n);
    B = zeros(n);
    for k = 1:n
        column = I(:, k);
        B(:, k) = solve_upper(U, solve_lower(L, column(p)));
    end
end
%% project 2211 | function, for, if, switch
% Choose a gearbox for a conveyor belt
% The program calculates the load, tests all gearboxes of a small catalogue
% and prints a report with the best choice.

% Part 1: the conveyor belt
belt_speed = 0.85;
load_kg = 350;
belt_kg = 60;
friction = 0.12;
climb_deg = 8;
drum_mm = 250;
hours_day = 16;

% Part 2: what does the drum need?
F_N = belt_force(load_kg, belt_kg, friction, climb_deg);
drum_rpm = 60*belt_speed/(pi*drum_mm/1000);
drum_Nm = F_N*drum_mm/2000;
drum_W = F_N*belt_speed;
fprintf('Force: %.0f N\n', F_N)
fprintf('Drum: %.1f rpm, %.1f Nm, %.0f W\n', drum_rpm, drum_Nm, drum_W)

% Part 3: a safety factor for the daily running time
factor_run = service_factor(hours_day, 'light shocks');
needed_Nm = factor_run*drum_Nm;
fprintf('Factor %.2f, so the gearbox needs %.0f Nm\n', factor_run, needed_Nm)

% Part 4: the catalogue
% The columns are ratio, allowed torque in Nm, efficiency in percent and price.
catalogue = [
    15 90 94 210
    20 120 94 240
    20 180 95 310
    25 110 92 230
    25 160 94 295
    25 240 95 390
    30 150 90 285
    30 230 94 375
    40 260 88 410
    ];
boxes = size(catalogue, 1);
motor_rpm = 1440;
wanted_ratio = motor_rpm/drum_rpm;
fprintf('Wanted ratio: %.1f\n', wanted_ratio)

% Part 5: test every gearbox
fprintf('\n No  Ratio  Speed  Safety  Motor W  Price  Result\n')
points = zeros(1, boxes);
for k = 1:boxes
    ratio = catalogue(k, 1);
    allowed_Nm = catalogue(k, 2);
    efficiency = catalogue(k, 3)/100;
    price = catalogue(k, 4);

    real_speed = motor_rpm/ratio*pi*drum_mm/1000/60;
    speed_error = 100*abs(real_speed - belt_speed)/belt_speed;
    safety = allowed_Nm/needed_Nm;
    motor_W = F_N*real_speed/efficiency;
    result = judge_box(speed_error, safety);
    if strcmp(result, 'ok')
        points(k) = rate_box(speed_error, safety, efficiency, price);
    end
    fprintf('%3d  %5d  %5.2f  %6.2f  %7.0f  %5d  %s\n', ...
        k, ratio, real_speed, safety, motor_W, price, result)
end

% Part 6: choose the box with the most points
if all(points == 0)
    error('No gearbox fits. Change the drum or the catalogue.')
end
[best_points, best] = max(points);
fprintf('\nChoice: number %d with %.1f points\n', best, best_points)

% Part 7: the motor, the next larger standard size
ratio = catalogue(best, 1);
efficiency = catalogue(best, 3)/100;
real_speed = motor_rpm/ratio*pi*drum_mm/1000/60;
motor_W = 1.2*F_N*real_speed/efficiency;
sizes_W = [250 370 550 750 1100 1500];
motor_size = sizes_W(find(sizes_W >= motor_W, 1));
fprintf('Motor: needs %.0f W, choose %d W\n', motor_W, motor_size)

% Part 8: energy cost of the next five years
price_kWh = 0.17;
run_h = hours_day*300;
cost_year = F_N*real_speed/efficiency/0.8/1000*run_h*price_kWh;
fprintf('Electricity: %.0f a year\n', cost_year)
fprintf('Gearbox and five years of electricity: %.0f\n', catalogue(best, 4) + 5*cost_year)

% Part 9: the functions

function F = belt_force(load_kg, belt_kg, friction, climb_deg)
    % Friction of the belt and lifting of the load
    g = 9.81;
    total_kg = load_kg + 2*belt_kg;
    F_friction = friction*total_kg*g*cosd(climb_deg);
    F_lift = load_kg*g*sind(climb_deg);
    F = F_friction + F_lift;
end

function f = service_factor(hours_day, kind)
    % Longer running time and shocks need a stronger gearbox
    switch kind
        case 'smooth'
            f = 1.0;
        case 'light shocks'
            f = 1.2;
        case 'heavy shocks'
            f = 1.5;
        otherwise
            error('Unknown kind of load: %s', kind)
    end
    if hours_day > 16
        f = f + 0.25;
    elseif hours_day > 8
        f = f + 0.10;
    end
end

function result = judge_box(speed_error, safety)
    % Says why a gearbox does not fit
    if safety < 1
        result = 'too weak';
    elseif speed_error > 12
        result = 'wrong speed';
    else
        result = 'ok';
    end
end

function p = rate_box(speed_error, safety, efficiency, price)
    % 100 points for a perfect and free gearbox
    p = 100 - 2*speed_error - price/10;
    p = p - 200*(1 - efficiency);
    if safety > 2
        p = p - 10;
    end
end
