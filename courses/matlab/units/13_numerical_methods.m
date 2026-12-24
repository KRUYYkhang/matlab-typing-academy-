% Unit 13: Numerical methods
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Roots and areas
%% line 1110 | anonymous function
f = @(x) x.^2 - 3; % Creates the function to study.
%% line 1101 | fzero
fzero(f, 1) % Finds a root near 1, which is 1.7321.
%% line 1101 | integral
integral(f, 0, 6) % Calculates the area under f from 0 to 6, which is 54.
%% line 1101 | roots
roots([1 0 -3]) % Finds both roots of the polynomial x^2 - 3.
%% code 1211 | fzero
g = @(x) exp(-x) - 0.2;
crossing = fzero(g, [0 5])
%% code 1101 | trapz
t = 0:5;
speed = [0 3 5 6 6 4];
distance_m = trapz(t, speed)
%% code 1211 | fzero
% Where does a thrown ball land?
y = @(x) 1.8 + x - 0.05*x.^2;
landing = fzero(y, [1 40]);
fprintf('It lands after %.2f m\n', landing)
%% lesson | Fitting measured data
%% line 0000 | row vector
x = [1 2 3 4]; y = [2.1 3.9 6.2 7.8]; % Stores four measured points.
%% line 1101 | polyfit
p = polyfit(x, y, 1); % Fits a straight line. p holds slope and offset.
%% line 0100 | one element
p(1) % Shows the slope of the line, 1.94.
%% line 1101 | polyval
polyval(p, 5) % Calculates the value of the line at x = 5.
%% code 1101 | interp1
interp1(x, y, 2.5)
interp1(x, y, 2.5, 'spline')
%% code 2222 | polyval, quality of a fit
% How well does the line fit the points?
model = polyval(p, x);
misfit = sum((y - model).^2);
r2 = 1 - misfit/sum((y - mean(y)).^2);
fprintf('R2 = %.4f\n', r2)
plot(x, y, 'o', x, model, '-')
%% lesson | Use it: a pump and a pipe
%% code 2222 | polyfit, fzero, plot
% Working point of a pump in a pipe
% Stage 1: pump test, flow in L/s and lift in m
flow = [0 2 4 6 8];
lift = [30 29 26 21 14];

% Stage 2: a parabola through the test points
p = polyfit(flow, lift, 2);
pump = @(q) polyval(p, q);

% Stage 3: the pipe needs 10 m plus friction
pipe = @(q) 10 + 0.25*q.^2;

% Stage 4: both curves meet at the working point
q0 = fzero(@(q) pump(q) - pipe(q), [0 8]);
fprintf('Flow: %.2f L/s\n', q0)
fprintf('Lift: %.1f m\n', pump(q0))

% Stage 5: graph
q = linspace(0, 8, 100);
plot(q, pump(q), q, pipe(q), flow, lift, 'o')
grid on
xlabel('Flow (L/s)')
ylabel('Lift (m)')
legend('Pump', 'Pipe', 'Test')

%% practice
%% line 1212 | fzero
x0 = fzero(@(x) cos(x) - x, 1); % Finds where cos(x) equals x, starting near 1.
%% line 1212 | integral
I = integral(@(x) x.^2, 0, 1); % Calculates the area under x squared from 0 to 1.
%% line 1201 | trapz
x = 0:0.1:2; y = sin(x);
%>
S = trapz(x, y); % Calculates the area under measured points.
%% line 1211 | polyfit
w = [1 2 3 4 5 6];
%>
c = polyfit(w, 2*w + 1, 1); % Fits a straight line and gives slope 2 and offset 1.
%% line 1201 | roots
r = roots([1 -5 6]); % Finds where x^2 - 5x + 6 is zero.
%% line 1201 | polyval
y4 = polyval([2 1], 4); % Calculates 2x + 1 at x = 4 and gives 9.
%% line 1201 | interp1
x = 0:0.1:2; y = sin(x);
%>
yi = interp1(x, y, 0.25); % Reads a value between two measured points.
%% code 1211 | polyfit
force_N = [0 5 10 15];
stretch_mm = [0 2.4 5.1 7.5];
coeffs = polyfit(stretch_mm, force_N, 1)
%% code 1211 | fzero, integral
% Root and area of one function
f = @(x) x.^2 - 4;
root = fzero(f, 1);
S = integral(f, 2, 3);
fprintf('Root %.2f, area %.3f\n', root, S)
%% code 2221 | while, method
% Bisection: halve the interval until the root is found
f = @(y) y.^3 - y - 2;
low = 1;
high = 2;
while high - low > 1e-6
    middle = (low + high)/2;
    if f(low)*f(middle) <= 0
        high = middle;
    else
        low = middle;
    end
end
fprintf('Root: %.4f\n', middle)
%% code 1101 | polyfit, polyval, plot
% Spring stiffness from a test
% Stage 1: measured data
force_N = [0 5 10 15 20 25];
stretch_mm = [0.1 2.6 5.0 7.4 10.1 12.4];

% Stage 2: straight-line fit
coeffs = polyfit(stretch_mm, force_N, 1);
stiffness = coeffs(1);

% Stage 3: quality of the fit
model = polyval(coeffs, stretch_mm);
largest_error = max(abs(force_N - model));

% Stage 4: result and graph
fprintf('Stiffness: %.2f N/mm\n', stiffness)
fprintf('Largest error: %.2f N\n', largest_error)
plot(stretch_mm, force_N, 'o', stretch_mm, model, '-')
xlabel('Stretch (mm)'), ylabel('Force (N)')
legend('Test', 'Fit', 'Location', 'northwest')
%% line 1212 | fminsearch
x_low = fminsearch(@(x) (x - 3)^2, 0); % Finds where the function is smallest, close to 3.
%% line 1212 | fminbnd
x_low = fminbnd(@(x) (x - 2).^2 + 1, 0, 5); % Finds the lowest point between 0 and 5.
%% line 1201 | polyder
d = polyder([1 0 -4 0]); % Derives x^3 - 4x and gives 3x^2 - 4.
%% line 1101 | cumtrapz
x = 0:0.1:2; y = sin(x);
%>
S = cumtrapz(x, y); % Gives the growing area up to each point.
%% line 1101 | poly
p = poly([2 3]); % Builds the polynomial with the roots 2 and 3: x^2 - 5x + 6.
%% line 0101 | polyval
p = polyval([1 0 1], 3); % Calculates x^2 + 1 at x = 3 and gives 10.
%% code 1101 | gradient
t = 0:0.5:3;
x = t.^2;
speed = gradient(x, t)
%% code 2222 | integral, function with two inputs
decay = @(t, k) exp(-k*t);
total = integral(@(t) decay(t, 2), 0, Inf)
%% code 1212 | fzero, for
for c = [1 2 3]
    x = fzero(@(x) x^3 + x - c, 1);
    fprintf('%.4f\n', x)
end
%% code 1101 | roots, polyval
p = [1 -6 11 -6];
r = roots(p);
check = polyval(p, r)
%% code 1221 | integral, sum
% The same area by hand and with integral
f = @(x) sqrt(1 + x.^3);
x = linspace(0, 2, 101);
by_hand = sum((f(x(1:end-1)) + f(x(2:end)))/2.*diff(x));
exact = integral(f, 0, 2);
fprintf('%.5f and %.5f\n', by_hand, exact)
%% code 2211 | polyfit, log
% Find the half-life with a straight line
t = 0:5;
amount = [100 74 55 41 30 22];
p = polyfit(t, log(amount), 1);
half_time = -log(2)/p(1);
fprintf('Half is left after %.2f\n', half_time)
%% code 1211 | for, derivative
% A smaller step gives a better derivative
f = @(x) sin(x);
for h = [0.1 0.01 0.001]
    slope = (f(1 + h) - f(1))/h;
    fprintf('h = %.3f, error %.5f\n', h, abs(slope - cos(1)))
end
%% code 0101 | trapz
% Distance from a speed record
t_s = [0 10 20 30 40];
speed_ms = [0 8 12 12 5];
distance_m = trapz(t_s, speed_ms);
fprintf('Distance: %.0f m\n', distance_m)
%% block 2222 | polyfit, interp1, fzero, integral
% Cooling test of an engine block
% From measured points to a model, and from the model to answers.

% Part 1: the measurements
t_min = [0 5 10 15 20 30 40 60];
T_C = [95 80.5 68.9 59.8 52.5 42.3 35.9 29.3];
T_room = 25;

% Part 2: read a value between two measurements
T_12 = interp1(t_min, T_C, 12, 'spline');
fprintf('After 12 min: about %.1f C\n', T_12)

% Part 3: find the model T = T_room + A*exp(-k*t)
% The logarithm turns the curve into a straight line.
line_fit = polyfit(t_min, log(T_C - T_room), 1);
k = -line_fit(1);
A = exp(line_fit(2));
model = @(t) T_room + A*exp(-k*t);
fprintf('k = %.4f per minute, A = %.1f C\n', k, A)

% Part 4: how good is the model?
misfit = T_C - model(t_min);
fprintf('Largest misfit: %.2f C\n', max(abs(misfit)))
r2 = 1 - sum(misfit.^2)/sum((T_C - mean(T_C)).^2);
fprintf('R2 = %.5f\n', r2)

% Part 5: when is it safe to touch, at 45 C?
t_safe = fzero(@(t) model(t) - 45, [0 60]);
fprintf('Safe after %.1f min\n', t_safe)

% Part 6: the same time from the formula
t_formula = log(A/(45 - T_room))/k;
fprintf('Formula: %.1f min\n', t_formula)

% Part 7: heat that leaves the block in the first hour
% The heat flow is c*(T - T_room), with c in W per C.
c = 12;
flow_W = @(t) c*(model(t) - T_room);
heat_J = integral(@(t) flow_W(t)*60, 0, 60);
from_points = 60*trapz(t_min, c*(T_C - T_room));
fprintf('Heat from the model: %.0f kJ\n', heat_J/1000)
fprintf('Heat from the points: %.0f kJ\n', from_points/1000)

% Part 8: the graph
t = linspace(0, 60, 200);
plot(t_min, T_C, 'ko', t, model(t), 'b-')
hold on
plot([t_safe t_safe], [T_room 45], 'r--')
hold off
grid on
xlabel('Time (min)')
ylabel('Temperature (C)')
legend('Measured', 'Model', 'Safe to touch')
%% block 1212 | prediction, trend and season, polyfit
% Predict the sales of a workshop for the next year
% The sales grow slowly and repeat a pattern every year.

% Part 1: sales of three years, one value per month
sales = [ ...
    82 78 91 99 108 121 130 127 112 101 92 105 ...
    90 88 102 108 121 133 141 139 125 111 103 117 ...
    101 97 113 121 131 146 156 151 136 124 112 128];
n = numel(sales);
month_no = 1:n;

% Part 2: the trend is a straight line through all months
line_fit = polyfit(month_no, sales, 1);
trend = polyval(line_fit, month_no);
fprintf('Growth: %.2f per month\n', line_fit(1))

% Part 3: the pattern is the mean factor of each calendar month
factor_all = reshape(sales./trend, 12, 3);
pattern = mean(factor_all, 2);
pattern = pattern/mean(pattern);
[~, strongest] = max(pattern);
[~, weakest] = min(pattern);
fprintf('Strongest month: %d, weakest month: %d\n', strongest, weakest)

% Part 4: test the method honestly
% Learn from two years only, predict year 3 and compare with the real values.
known = 1:24;
test = 25:36;
c = polyfit(known, sales(known), 1);
f = reshape(sales(known)./polyval(c, known), 12, 2);
guess = polyval(c, test).*mean(f, 2)';
error_pct = 100*mean(abs(guess - sales(test))./sales(test));
fprintf('Mean error in year 3: %.1f percent\n', error_pct)

% Part 5: compare with a simple rule, same month of last year
simple_pct = 100*mean(abs(sales(13:24) - sales(test))./sales(test));
fprintf('Simple rule: %.1f percent\n', simple_pct)

% Part 6: predict the next year with all data
next = 37:48;
prediction = polyval(line_fit, next).*pattern';
for k = 1:12
    fprintf('Month %2d: %.0f\n', k, prediction(k))
end
fprintf('Next year: %.0f, last year: %d\n', sum(prediction), sum(sales(test)))

% Part 7: graph
plot(month_no, sales, 'k-o', next, prediction, 'r--o')
grid on
xlabel('Month')
ylabel('Sales')
legend('Known', 'Prediction', 'Location', 'northwest')
%% project 2222 | nonlinear fit, function, fzero, integral
% From a noisy test to a design: the damper of a small vehicle
% A mass on a spring was pushed and released. From the record of its position
% we find the stiffness and the damping, then choose a better damper.

% Part 1: the test (simulated), position in mm every 0.02 s
mass_kg = 12;
t = (0:0.02:2.5)';
true_k = 4200;
true_c = 38;
w0 = sqrt(true_k/mass_kg);
z0 = true_c/(2*sqrt(true_k*mass_kg));
wd = w0*sqrt(1 - z0^2);
clean = 25*exp(-z0*w0*t).*cos(wd*t);
noise = 0.6*sin(733*t.^2 + 5*t);
x = clean + noise;
fprintf('%d values, first %.1f mm\n', numel(x), x(1))

% Part 2: the model has three numbers: size, natural speed and damping ratio
model = @(p, t) p(1)*exp(-p(3)*p(2)*t).*cos(p(2)*sqrt(1 - p(3)^2)*t);

% Part 3: a first guess from the record itself
% The position crosses zero twice in each period.
k = find(x(1:end-1).*x(2:end) < 0);
crossing = t(k);
early = crossing(crossing < 0.6);
gaps = diff(early);
gaps = gaps(gaps > 0.08);
w_guess = pi/mean(gaps);
p = [max(x); w_guess; 0.05];
fprintf('First guess: %.1f mm, %.1f rad/s, %.3f\n', p)

% Part 4: improve the guess, the method is Gauss-Newton with damping
[p, rounds, sizes] = fit_model(model, t, x, p);
fprintf('Fit after %d rounds: %.2f mm, %.2f rad/s, %.4f\n', rounds, p)
fprintf('Misfit went from %.1f to %.2f\n', sizes(1), sizes(end))

% Part 5: from the model back to the spring and the damper
k_found = mass_kg*p(2)^2;
c_found = 2*p(3)*sqrt(k_found*mass_kg);
fprintf('Stiffness: %.0f N/m, real %.0f N/m\n', k_found, true_k)
fprintf('Damping: %.1f Ns/m, real %.1f Ns/m\n', c_found, true_c)

% Part 6: is this really the best fit?
% Every small change of a number must make the misfit larger.
total_misfit = @(p) sum((x - model(p, t)).^2);
best = total_misfit(p);
for k = 1:3
    for factor_k = [0.99 1.01]
        p_test = p;
        p_test(k) = factor_k*p(k);
        if total_misfit(p_test) < best
            error('Number %d is not the best one.', k)
        end
    end
end
disp('No small change makes the fit better.')

% Part 7: how long does the vehicle shake now?
% The curve that surrounds the movement falls to 2 percent of its size.
around = @(t, z) exp(-z*p(2)*t);
t_now = fzero(@(t) around(t, p(3)) - 0.02, [0 20]);
fprintf('Quiet after %.2f s\n', t_now)

% Part 8: which damping ratio makes it quiet after 0.6 s?
z_new = fzero(@(z) around(0.6, z) - 0.02, [0.01 0.9]);
c_new = 2*z_new*sqrt(k_found*mass_kg);
fprintf('New damping ratio %.3f, damper %.0f Ns/m\n', z_new, c_new)

% Part 9: the first swing to the other side with both dampers
other_side = @(z) 100*exp(-pi*z/sqrt(1 - z^2));
fprintf('Swing to the other side: %.0f and %.0f percent\n', other_side(p(3)), other_side(z_new))

% Part 10: energy that the damper takes away, two ways
% The damper takes c*v^2. At the end it has taken all energy of the spring.
new_model = @(t) 0.025*exp(-z_new*p(2)*t).*cos(p(2)*sqrt(1 - z_new^2)*t);
small = 1e-6;
speed = @(t) (new_model(t + small) - new_model(t - small))/(2*small);
taken_J = integral(@(t) c_new*speed(t).^2, 0, 3);
start_J = 0.5*k_found*new_model(0)^2 + 0.5*mass_kg*speed(0)^2;
fprintf('Energy: %.4f J taken, %.4f J at the start\n', taken_J, start_J)

% Part 11: the best damper for the smallest mean movement
mean_move = @(z) trapz(t, abs(exp(-z*p(2)*t).*cos(p(2)*sqrt(1 - z^2)*t)));
z_best = fminbnd(mean_move, 0.05, 0.95);
fprintf('Smallest mean movement at a ratio of %.2f\n', z_best)

% Part 12: graphs
subplot(2, 1, 1)
plot(t, x, 'k.', t, model(p, t), 'b-')
grid on
ylabel('Position (mm)')
legend('Test', 'Model')
subplot(2, 1, 2)
plot(t, model(p, t), 'b-', t, 1000*new_model(t), 'r-')
grid on
xlabel('Time (s)')
ylabel('Position (mm)')
legend('Old damper', 'New damper')

% Part 13: the functions

function [p, rounds, sizes] = fit_model(model, t, x, p)
    % Changes p until the squared differences are as small as possible
    lambda = 1e-3;
    misfit = x - model(p, t);
    sizes = sum(misfit.^2);
    for rounds = 1:50
        S = slopes_of(model, t, p);
        H = S'*S;
        change = (H + lambda*diag(diag(H)))\(S'*misfit);
        misfit_new = x - model(p + change, t);
        if sum(misfit_new.^2) < sizes(end)
            p = p + change;
            misfit = misfit_new;
            sizes(end + 1) = sum(misfit.^2);
            lambda = lambda/5;
            if norm(change) < 1e-9*norm(p)
                return
            end
        else
            lambda = lambda*5;
            if lambda > 1e10
                return
            end
        end
    end
end

function S = slopes_of(model, t, p)
    % How the model changes with each number, by small differences
    S = zeros(numel(t), numel(p));
    for k = 1:numel(p)
        h = 1e-6*max(1, abs(p(k)));
        up = p;
        down = p;
        up(k) = up(k) + h;
        down(k) = down(k) - h;
        S(:, k) = (model(up, t) - model(down, t))/(2*h);
    end
end
