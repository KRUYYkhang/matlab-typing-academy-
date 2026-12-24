% Unit 11: Plots
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | A first graph
%% line 0101 | linspace
x = linspace(0, 10, 50); % Makes 50 points from 0 to 10.
%% line 0000 | sin
y = sin(x); % Calculates one value for each point.
%% line 0101 | plot
plot(x, y) % Draws y against x in a figure window.
%% line 0000 | grid
grid on % Adds grid lines.
%% code 0100 | axis labels, title
xlabel('Time (s)')
ylabel('Position (cm)')
title('Swing')
%% code 1111 | plot style, axis
plot(x, y, 'r--', 'LineWidth', 2)
axis([0 10 -1.5 1.5])
%% code 1211 | plot, legend
% Distance of a car and a bicycle
t_min = 0:5:60;
car_km = 50*t_min/60;
bicycle_km = 15*t_min/60;
plot(t_min, car_km, 'b-', t_min, bicycle_km, 'g--')
grid on
xlabel('Time (min)')
ylabel('Distance (km)')
legend('Car', 'Bicycle')
%% lesson | Other kinds of graphs
%% line 0000 | row vector
energy_kWh = [120 95 80 110]; % Stores the energy use of four months.
%% line 0101 | bar
bar(energy_kWh) % Draws one bar for each value.
%% line 1101 | figure
figure % Opens a new window, so the last graph stays.
%% line 0111 | scatter
scatter([1 2 3], [2 4 3], 'filled') % Draws points without a line.
%% code 1211 | semilogy
t = 0:20;
semilogy(t, 1000*2.^t)
grid on
%% code 2222 | meshgrid, surf
% A surface over a square
[X, Y] = meshgrid(-2:0.2:2);
Z = X.*exp(-X.^2 - Y.^2);
surf(X, Y, Z)
colorbar
xlabel('x'), ylabel('y'), zlabel('z')
%% lesson | Use it: a tensile test
%% code 2221 | logical indexing, subplot
% Stress and strain of a steel bar
% Stage 1: test data
strain_pct = [0 0.05 0.10 0.15 0.5 1 2 4];
stress_MPa = [0 105 210 250 255 265 290 330];

% Stage 2: stiffness from the straight part
straight = strain_pct <= 0.10;
top_strain = max(strain_pct(straight))/100;
E_GPa = max(stress_MPa(straight))/top_strain/1000;

% Stage 3: graph of the whole test
subplot(1, 2, 1)
plot(strain_pct, stress_MPa, 'b-o')
grid on
xlabel('Strain (%)')
ylabel('Stress (MPa)')
title('Whole test')

% Stage 4: the straight part alone
subplot(1, 2, 2)
plot(strain_pct(straight), stress_MPa(straight), 'r-o')
grid on
xlabel('Strain (%)')
title(sprintf('E = %.0f GPa', E_GPa))

%% practice
%% line 1101 | plot
x = 0:0.1:2; y = sin(x);
%>
plot(x, y, 'b-o') % Draws y against x with a blue line and circles.
%% line 0100 | axis labels
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
xlabel('Time (s)'), ylabel('Height (m)') % Names both axes with their units.
%% line 0000 | grid
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
grid on % Shows grid lines, so values are easier to read.
%% line 1111 | hold
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
hold on, plot(x, cos(x), 'r--') % Keeps the first curve and adds a red dashed one.
%% code 1101 | plot, linspace
x = linspace(0, 2*pi, 100);
plot(x, sin(x))
grid on
%% code 1111 | plot, axis labels
% Two periods of a 5 Hz signal
t = linspace(0, 0.4, 200);
y = 3*sin(2*pi*5*t);
plot(t, y)
grid on
xlabel('Time (s)')
ylabel('Voltage (V)')
%% code 1111 | plot, title
% Height of a falling ball
t = linspace(0, 2, 50);
y = 20 - 0.5*9.81*t.^2;
plot(t, y, 'b-')
grid on
xlabel('Time (s)')
ylabel('Height (m)')
title('Falling ball')
%% code 1222 | hold, legend
% Three damping values on the same axes
t = linspace(0, 5, 200);
plot(t, exp(-0.3*t).*cos(4*t), 'b-')
hold on
plot(t, exp(-1.0*t).*cos(4*t), 'r--')
plot(t, exp(-2.0*t).*cos(4*t), 'k:')
hold off
grid on
xlabel('Time (s)')
ylabel('Position (cm)')
legend('Low damping', 'Medium', 'High')
%% code 1211 | subplot
% Two graphs side by side
x = linspace(0, 2*pi, 100);
subplot(1, 2, 1)
plot(x, sin(x))
title('Sine')
xlabel('Angle (rad)')
subplot(1, 2, 2)
plot(x, cos(x))
title('Cosine')
xlabel('Angle (rad)')
%% code 1212 | plot, cosd, element by element
% Path of a ball without air
% Stage 1: start at 20 m/s and 45 degrees
v0 = 20;
theta = 45;
g = 9.81;

% Stage 2: speed in the two directions
vx = v0*cosd(theta);
vy = v0*sind(theta);

% Stage 3: the ball lands when the height is zero again
t_end = 2*vy/g;
t = linspace(0, t_end, 100);
x = vx*t;
y = vy*t - 0.5*g*t.^2;

% Stage 4: results
fprintf('Range: %.2f m\n', x(end))
fprintf('Height: %.2f m\n', max(y))

% Stage 5: graph with the same scale on both axes
plot(x, y)
axis equal
grid on
xlabel('Distance (m)')
ylabel('Height (m)')
title('Path of the ball')
%% line 0100 | title
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
title('Sine curve') % Writes a title above the graph.
%% line 1110 | axis
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
axis([0 2 0 1]) % Shows x from 0 to 2 and y from 0 to 1.
%% line 1212 | legend
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
legend('Measured', 'Location', 'best') % Names the curve and finds a free place for the name.
%% line 1100 | axis
x = 0:0.1:2; y = sin(x); plot(x, y)
%>
axis equal % Uses the same scale on both axes.
%% line 1111 | subplot
x = 0:0.1:2; y = sin(x);
%>
subplot(2, 1, 1), plot(x, y) % Splits the window and draws in the upper half.
%% line 1212 | plot style
x = 0:0.1:2; y = sin(x);
%>
plot(x, y, 'ko', 'MarkerSize', 8) % Draws only the points, as black circles.
%% line 2212 | loglog
loglog(10.^(0:3), [1 4 9 16], 'b-o') % Draws with powers of ten on both axes.
%% code 0100 | bar, axis labels
marks = [14 11 17];
bar(marks)
ylabel('Mark out of 20')
%% code 1211 | plot, circle
t = linspace(0, 2*pi, 100);
plot(cos(t), sin(t))
axis equal
%% code 1211 | hold, for
x = linspace(0, 2, 50);
hold on
for n = 1:3
    plot(x, x.^n)
end
hold off
%% code 2222 | contour
[X, Y] = meshgrid(-3:0.1:3);
contour(X, Y, X.^2 + 2*Y.^2, 10)
axis equal
%% code 0100 | plot, axis labels
% Temperature of one day
hour = [6 9 12 15 18 21];
temperature_C = [24 28 33 34 30 27];
plot(hour, temperature_C, 'r-o')
xlabel('Hour')
ylabel('Temperature (C)')
%% code 1212 | errorbar
% Measured points with their uncertainty
force_N = [2 4 6 8];
stretch_mm = [4.1 7.9 12.2 16.0];
errorbar(force_N, stretch_mm, 0.5*ones(1, 4), 'o')
grid on
xlabel('Force (N)')
ylabel('Stretch (mm)')
%% block 1222 | subplot, hold, legend
% Four graphs about one motor in one window

% Part 1: motor data
no_load_rpm = 3000;
stall_Nm = 2.4;
voltage_V = 24;
resistance_ohm = 0.8;

% Part 2: calculate the curves
% The torque falls in a straight line from stall to no load.
speed_rpm = linspace(0, no_load_rpm, 200);
torque_Nm = stall_Nm*(1 - speed_rpm/no_load_rpm);
speed_rads = 2*pi*speed_rpm/60;
out_W = torque_Nm.*speed_rads;
stall_A = voltage_V/resistance_ohm;
current_A = stall_A*torque_Nm/stall_Nm;
in_W = voltage_V*current_A;
efficiency = zeros(size(in_W));
running = in_W > 0;
efficiency(running) = 100*out_W(running)./in_W(running);

% Part 3: torque and a load that grows with the square of the speed
load_Nm = 1.2*(speed_rpm/no_load_rpm).^2;
[~, k] = min(abs(torque_Nm - load_Nm));
subplot(2, 2, 1)
plot(speed_rpm, torque_Nm, 'b-', speed_rpm, load_Nm, 'r--')
hold on
plot(speed_rpm(k), torque_Nm(k), 'ko')
hold off
grid on
xlabel('Speed (rpm)')
ylabel('Torque (Nm)')
legend('Motor', 'Load', 'Working point')

% Part 4: output power with its highest point
[top_W, p] = max(out_W);
subplot(2, 2, 2)
plot(speed_rpm, out_W, 'b-', speed_rpm(p), top_W, 'ro')
grid on
xlabel('Speed (rpm)')
ylabel('Power (W)')
title(sprintf('Up to %.0f W', top_W))

% Part 5: current
subplot(2, 2, 3)
plot(speed_rpm, current_A, 'k-', 'LineWidth', 2)
grid on
axis([0 no_load_rpm 0 1.1*stall_A])
xlabel('Speed (rpm)')
ylabel('Current (A)')

% Part 6: losses at five speeds as bars
at = [1 50 100 150 200];
subplot(2, 2, 4)
bar(speed_rpm(at), in_W(at) - out_W(at))
xlabel('Speed (rpm)')
ylabel('Losses (W)')

% Part 7: the same results as text
fprintf('Working point: %.0f rpm, %.2f Nm\n', speed_rpm(k), torque_Nm(k))
fprintf('Efficiency there: %.0f percent\n', efficiency(k))
fprintf('Largest power: %.0f W at %.0f rpm\n', top_W, speed_rpm(p))
%% project 1211 | plot, subplot, logical indexing, for
% Test report of a solar panel
% The panel was measured at three light levels. The report finds the point of
% highest power, compares the curves and draws four graphs.

% Part 1: the panel model that replaces the measurement
% The current stays nearly constant and falls quickly at high voltage.
light = [1000 600 200];
curves = numel(light);
short_A = 8.2*light/1000;
open_V = 37 + 1.8*log(light/1000);
shape_V = 1.9;
points = 150;
V = zeros(curves, points);
I = zeros(curves, points);
for k = 1:curves
    V(k, :) = linspace(0, open_V(k), points);
    fall = exp((V(k, :) - open_V(k))/shape_V);
    I(k, :) = short_A(k)*(1 - fall);
end

% Part 2: power of every point
P = V.*I;

% Part 3: the point of highest power on every curve
best_V = zeros(1, curves);
best_A = zeros(1, curves);
best_W = zeros(1, curves);
for k = 1:curves
    [best_W(k), place] = max(P(k, :));
    best_V(k) = V(k, place);
    best_A(k) = I(k, place);
end

% Part 4: a table with the results
fprintf('Light W/m2  Best V  Best A  Best W\n')
for k = 1:curves
    fprintf('%10d  %6.1f  %6.2f  %6.1f\n', light(k), best_V(k), best_A(k), best_W(k))
end

% Part 5: how full is the curve?
% A perfect panel would give short_A*open_V.
fill_pct = 100*best_W./(short_A.*open_V);
fprintf('Fill factor: %.0f %.0f %.0f percent\n', fill_pct)

% Part 6: efficiency of the panel
area_m2 = 1.65;
sun_W = light*area_m2;
efficiency_pct = 100*best_W./sun_W;
fprintf('Efficiency: %.1f %.1f %.1f percent\n', efficiency_pct)

% Part 7: a load resistor uses the panel well only at one light level
load_ohm = best_V(1)/best_A(1);
fprintf('Best load at full light: %.2f ohm\n', load_ohm)
used_W = zeros(1, curves);
for k = 1:curves
    % the working point is where the load line meets the curve
    difference = abs(V(k, :)/load_ohm - I(k, :));
    [~, place] = min(difference);
    used_W(k) = P(k, place);
end
used_pct = 100*used_W./best_W;
fprintf('With this load the panel gives %.0f %.0f %.0f percent\n', used_pct)

% Part 8: power during one day
% The light follows a sine curve from 6 h to 18 h.
hour = 5:0.25:19;
light_day = 950*sin(pi*(hour - 6)/12);
light_day(light_day < 0) = 0;
power_day = efficiency_pct(1)/100*area_m2*light_day;
energy_Wh = sum(power_day)*0.25;
fprintf('Energy of one clear day: %.0f Wh\n', energy_Wh)

% Part 9: graph 1, current and voltage
styles = {'b-', 'r--', 'k:'};
subplot(2, 2, 1)
hold on
for k = 1:curves
    plot(V(k, :), I(k, :), styles{k}, 'LineWidth', 2)
end
plot(best_V, best_A, 'ko')
hold off
grid on
xlabel('Voltage (V)')
ylabel('Current (A)')
title('Current')

% Part 10: graph 2, power and voltage
subplot(2, 2, 2)
hold on
for k = 1:curves
    plot(V(k, :), P(k, :), styles{k}, 'LineWidth', 2)
end
plot(best_V, best_W, 'ko')
hold off
grid on
xlabel('Voltage (V)')
ylabel('Power (W)')
title('Power')
legend('1000 W/m2', '600 W/m2', '200 W/m2', 'Location', 'northwest')

% Part 11: graph 3, best load against fixed load
subplot(2, 2, 3)
bar([best_W; used_W]')
xlabel('Light level')
ylabel('Power (W)')
legend('Best', 'Fixed load')

% Part 12: graph 4, one day
subplot(2, 2, 4)
plot(hour, power_day, 'b-', 'LineWidth', 2)
grid on
axis([5 19 0 1.1*max(power_day)])
xlabel('Hour')
ylabel('Power (W)')
title(sprintf('%.1f kWh in one day', energy_Wh/1000))
