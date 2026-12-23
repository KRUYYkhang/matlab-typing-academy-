%% Average of a list
% Store five measured lengths in mm.
L = [20.1 19.8 20.0 20.3 19.9];
% mean gives the average, std the spread.
avg = mean(L);
s = std(L);
fprintf('Mean %.2f mm, spread %.2f mm\n', avg, s)
%% Sum with a loop
% Start from zero, then add one term at a time.
total = 0;
for k = 1:10
    total = total + k^2;
end
% The sum of the squares from 1 to 10 is 385.
disp(total)
%% Check a safe load
% Compare the stress with the limit of the material.
sigma = 120;
limit = 250;
if sigma < limit
    disp('Safe')
else
    disp('Not safe')
end
%% Even or odd
% mod(k, 2) is 0 when k is even.
for k = 1:4
    if mod(k, 2) == 0
        fprintf('%d is even\n', k)
    else
        fprintf('%d is odd\n', k)
    end
end
%% Halve until small
% Count how many halvings bring 100 below 1.
x = 100;
n = 0;
while x >= 1
    x = x/2;
    n = n + 1;
end
fprintf('%d halvings\n', n)
%% Solve two equations
% 2x + y = 5 and x - 3y = -1, written as A*u = b.
A = [2 1; 1 -3];
b = [5; -1];
% The backslash is more accurate than inv(A)*b.
u = A\b;
fprintf('x = %.1f, y = %.1f\n', u(1), u(2))
%% Force components
% Split a 500 N force at 40 degrees into x and y.
F = 500;
theta = 40;
% cosd and sind take the angle in degrees.
Fx = F*cosd(theta);
Fy = F*sind(theta);
fprintf('Fx = %.1f N, Fy = %.1f N\n', Fx, Fy)
%% Plot a sine wave
% Two periods of a 5 Hz signal.
t = linspace(0, 0.4, 200);
y = 3*sin(2*pi*5*t);
plot(t, y)
grid on
% Always write the unit of each axis.
xlabel('Time (s)')
ylabel('Voltage (V)')
%% Table of values
% Print one line for each temperature.
C = 0:10:30;
F = C*9/5 + 32;
for k = 1:numel(C)
    fprintf('%4.0f C = %4.0f F\n', C(k), F(k))
end
%% Find the maximum
% The height of a ball thrown up at 12 m/s.
t = 0:0.01:2;
y = 12*t - 0.5*9.81*t.^2;
% max also gives the position of the largest value.
[top, k] = max(y);
fprintf('Top %.2f m at %.2f s\n', top, t(k))
%% Clean a signal
% Values above 10 are sensor errors.
x = [2 3 99 4 3 87 5];
bad = x > 10;
% Empty brackets delete the marked elements.
x(bad) = [];
disp(x)
%% Newton's method
% Find the square root of 2 without sqrt.
x = 1;
for k = 1:5
    x = x - (x^2 - 2)/(2*x);
end
fprintf('%.6f\n', x)
%% Loop over text
% A cell array holds words of different lengths.
parts = {'bolt', 'nut', 'washer'};
for k = 1:numel(parts)
    % Curly brackets take the word out of the cell.
    fprintf('%d: %s\n', k, parts{k})
end
%% Switch between cases
% Choose the density from the name of the metal.
metal = 'steel';
switch metal
    case 'steel'
        rho = 7850;
    case 'aluminium'
        rho = 2700;
    otherwise
        rho = NaN;
end
disp(rho)
