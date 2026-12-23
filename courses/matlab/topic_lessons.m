%% Variables and printing: stress in a bar
% Axial stress in a round bar
% All values are in SI units, so the stress comes out in Pa.
F = 12000; % axial load (N)
% 20e-3 means 20 times 10^-3, which is 20 mm in metres.
d = 20e-3; % diameter (m)
% Area of a circle. MATLAB does ^ first, then * and /.
A = pi*d^2/4; % cross-section area (m^2)
% Stress is force divided by area. The ; hides the result.
sigma = F/A; % normal stress (Pa)
% 1 MPa is one million Pa, and 1e6 means one million.
sigma_MPa = sigma/1e6;
% %.2f prints two decimals and \n starts a new line.
fprintf('Stress = %.2f MPa\n', sigma_MPa)
%% Vectors
% A vector is a list of numbers in one variable.
v = [3 7 2 9 4];
% Round brackets read one element. Counting starts at 1.
first = v(1);
% end is the last position, whatever the length.
last = v(end);
% A range reads several elements at once.
middle = v(2:4);
% One operation acts on every element.
twice = 2*v;
% Between two lists, use a dot to work element by element.
squares = v.*v;
% These functions give one number for the whole list.
total = sum(v);
largest = max(v);
fprintf('Sum %d, largest %d\n', total, largest)
%% Matrices and equations
% A matrix has rows and columns. A semicolon ends a row.
A = [3 1; 1 2];
b = [9; 8];
% Read row 1, column 2.
a12 = A(1, 2);
% A colon means all: this takes the whole second column.
c2 = A(:, 2);
% The backslash solves the equations A*x = b.
x = A\b;
% Check the answer: the difference must be almost zero.
check = A*x - b;
fprintf('x1 = %.1f, x2 = %.1f\n', x(1), x(2))
fprintf('Largest difference: %.1e\n', max(abs(check)))
%% Decisions with if
% A test gives true or false. == compares, = stores.
T = 85;
% MATLAB reads the tests from top to bottom.
if T > 100
    % This part runs only if the first test is true.
    disp('Too hot')
elseif T > 80
    % This runs if the first test fails and this one is true.
    disp('Warning')
else
    % This runs if every test above is false.
    disp('Normal')
end
% && needs both tests to be true.
if T > 0 && T < 100
    disp('The water is liquid')
end
%% Loops
% A for loop repeats a known number of times.
for k = 1:3
    % k is 1, then 2, then 3.
    fprintf('Step %d\n', k)
end
% Make the list first, then fill it. This is faster.
y = zeros(1, 5);
for k = 1:5
    y(k) = k^2;
end
disp(y)
% A while loop repeats until its test is false.
level = 0;
while level < 10
    % Change the variable, or the loop never stops.
    level = level + 4;
end
disp(level)
%% Functions in one line
% @(x) means: this is a function of x.
f = @(x) x.^2 - 4;
% Use it like any other function.
fprintf('f(3) = %d\n', f(3))
% The dot lets it accept a whole list.
disp(f([0 1 2]))
% Other functions can take f as an input.
root = fzero(f, 1);
S = integral(f, 2, 3);
fprintf('Root %.2f, integral %.3f\n', root, S)
%% Plot a graph
% Plot the height of a falling ball
% linspace makes 50 evenly spaced times from 0 to 2 s.
t = linspace(0, 2, 50); % time (s)
% t is a list, so .^ squares each element of it.
y = 20 - 0.5*9.81*t.^2; % height (m)
% plot draws y against t. 'b-' means a blue solid line.
plot(t, y, 'b-')
% The grid makes values easier to read.
grid on
% Always name both axes and give the units.
xlabel('Time (s)')
ylabel('Height (m)')
title('Falling ball')
%% Several curves in one figure
% Compare three damping values on the same axes.
t = linspace(0, 5, 200);
plot(t, exp(-0.3*t).*cos(4*t), 'b-')
% Without hold on, the next plot erases the first one.
hold on
plot(t, exp(-1.0*t).*cos(4*t), 'r--')
% 'k:' is a black dotted line.
plot(t, exp(-2.0*t).*cos(4*t), 'k:')
hold off
grid on
xlabel('Time (s)')
ylabel('Position (cm)')
% The names follow the order of the plot commands.
legend('Low damping', 'Medium', 'High')
%% Two graphs side by side
% subplot(rows, columns, position) splits the window.
x = linspace(0, 2*pi, 100);
subplot(1, 2, 1)
plot(x, sin(x))
% Each graph needs its own title and axis names.
title('Sine')
xlabel('Angle (rad)')
% The commands now act on the second graph.
subplot(1, 2, 2)
plot(x, cos(x))
title('Cosine')
xlabel('Angle (rad)')
%% Solve a differential equation
% Speed of a falling object with air drag.
% The equation is dv/dt = g - (k/m)*v^2.
g = 9.81;
m = 80;
k = 0.25;
% ode45 needs a function of time and the unknown.
dvdt = @(t, v) g - (k/m)*v^2;
% Solve from 0 to 20 s, starting from rest.
[t, v] = ode45(dvdt, [0 20], 0);
plot(t, v)
grid on
xlabel('Time (s)')
ylabel('Speed (m/s)')
% At the final speed, drag balances the weight.
vMax = sqrt(m*g/k);
fprintf('Final speed: %.1f m/s\n', vMax)
