% Unit 1: First statements
% Header of each exercise: format, four difficulty points, concepts.
% The points are MATLAB knowledge, idea, syntax and functions, 0 to 2 each.

%% lesson | Variables and the semicolon
%% line 0000 | variable
x = 3; % Creates a variable named x and stores the value 3.
%% line 0100 | overwrite
x = x + 1; % Adds 1 to x and stores the new value in x.
%% line 0000 | semicolon
y = 2*x % Shows the result, because there is no semicolon at the end.
%% line 0000 | clear
clear x % Removes x from the workspace.
%% code 0000 | multiply
length_m = 2.5;
width_m = 1.2;
area_m2 = length_m*width_m
%% code 0000 | divide
distance_km = 150;
time_h = 2.5;
speed_kmh = distance_km/time_h
%% code 0100 | power, pi
% Stress in a steel bar
force_N = 12000;
diameter_mm = 20;
area_mm2 = pi*diameter_mm^2/4;
stress_MPa = force_N/area_mm2;
disp(stress_MPa)
%% lesson | Operator order and functions
%% line 1000 | operator order
a = 2 + 3*4; % Gives 14, because * comes before +.
%% line 0010 | operator order
b = (2 + 3)*4; % Gives 20, because brackets come first.
%% line 0000 | sqrt
r = sqrt(16); % Calculates the square root of 16.
%% line 0000 | sind
h = sind(30); % Calculates the sine of 30 degrees.
%% code 0100 | sind
weight_N = 75*9.81;
slope_deg = 15;
pull_N = weight_N*sind(slope_deg)
%% code 0111 | sqrt, atand
% Length and angle of a ladder
height_m = 4;
base_m = 1.5;
ladder_m = sqrt(height_m^2 + base_m^2);
angle_deg = atand(height_m/base_m);
disp(ladder_m)
disp(angle_deg)
%% lesson | Use it: a water heater
%% code 0100 | multiply, units
% Energy used by a water heater
% Stage 1: known values
mass_kg = 50;
start_C = 20;
end_C = 60;
heat_capacity = 4186;

% Stage 2: energy for the water
change_C = end_C - start_C;
energy_J = mass_kg*heat_capacity*change_C;

% Stage 3: a unit from the electricity bill
energy_kWh = energy_J/3.6e6;

% Stage 4: cost
price_per_kWh = 0.20;
cost = energy_kWh*price_per_kWh

%% practice
%% line 0000 | variable
mass_kg = 5; % Stores a mass of 5 kg.
%% line 0000 | arithmetic
total = 12 + 7.5; % Adds two numbers and stores the sum.
%% line 0000 | divide
half = 9/2; % Divides 9 by 2 and gives 4.5.
%% line 0000 | power
p = 2^10; % Raises 2 to the power 10 and gives 1024.
%% line 0000 | abs
r = abs(-12.5); % Removes the minus sign and gives 12.5.
%% line 0000 | pi
disp(pi) % Shows the value of pi in the Command Window.
%% line 1000 | e notation
E = 210e9; % Stores 210 times 10 to the power 9, the stiffness of steel in Pa.
%% line 0000 | units
speed_ms = 72/3.6; % Converts 72 km/h to 20 m/s.
%% line 0100 | radians
theta = 30*pi/180; % Converts 30 degrees to radians.
%% line 0000 | clc
clc % Clears the Command Window. The variables stay.
%% line 2100 | operator order
q = -2^2; % Gives -4, because the power comes before the minus sign.
%% line 1101 | mod
r = mod(17, 5); % Gives 2, the remainder of 17 divided by 5.
%% line 1101 | floor
n = floor(7.8); % Rounds down and gives 7.
%% line 1101 | fix
f = fix(-3.7); % Removes the decimals and gives -3.
%% line 1101 | log10
dB = 20*log10(100); % Converts a ratio of 100 to 40 decibels.
%% line 1111 | log, exp
y = log(exp(2)); % Gives 2, because log undoes exp.
%% line 1101 | hypot
c = hypot(3, 4); % Gives 5, the long side of a right triangle.
%% line 2110 | power, brackets
r = 27^(1/3); % Gives the cube root of 27. The brackets are needed.
%% line 2200 | rounding error
gap = 0.1 + 0.2 - 0.3 % Shows a tiny number instead of 0, because decimals are rounded.
%% line 1222 | exp, cos
y = 3*exp(-0.5*2)*cos(2*pi*2); % Gives the height of a fading wave after 2 seconds.
%% line 2221 | mod
wait_min = mod(60 - mod(47, 60), 60); % Counts the minutes left until the next full hour.
%% line 2211 | round
x = round(3.14159*100)/100; % Rounds to two decimals and gives 3.14.
%% line 2202 | atan2d
angle_deg = atan2d(-1, -1); % Gives -135, because atan2d checks both signs.
%% line 1222 | cosd, sqrt
side = sqrt(5^2 + 7^2 - 2*5*7*cosd(60)); % Finds the third side of a triangle.
%% line 2222 | log10, floor
y = 10^floor(log10(4700)); % Gives 1000, the size of the number 4700.
%% code 0000 | divide
voltage_V = 12;
resistance_ohm = 48;
current_A = voltage_V/resistance_ohm
%% code 0000 | pi, power
radius_m = 0.5;
area_m2 = pi*radius_m^2
%% code 0000 | units
speed_kmh = 90;
speed_ms = speed_kmh/3.6
%% code 0000 | arithmetic
temperature_C = 25;
temperature_K = temperature_C + 273.15
%% code 1111 | floor, mod
total_min = 135;
whole_h = floor(total_min/60);
rest_min = mod(total_min, 60)
%% code 1110 | brackets
R1 = 100;
R2 = 220;
R_total = 1/(1/R1 + 1/R2)
%% code 1111 | sqrt
height_m = 20;
fall_s = sqrt(2*height_m/9.81)
impact_ms = 9.81*fall_s
%% code 1210 | power, units
mass_kg = 1200;
speed_ms = 90/3.6;
energy_kJ = 0.5*mass_kg*speed_ms^2/1000
%% code 1212 | sqrt, pi
zeta = 0.05;
wn = sqrt(800/2);
wd = wn*sqrt(1 - zeta^2);
period_s = 2*pi/wd
%% code 2211 | operator order, sqrt
a = 1; b = -5; c = 6;
d = sqrt(b^2 - 4*a*c);
x1 = (-b + d)/(2*a)
x2 = (-b - d)/(2*a)
%% code 2212 | exp, log
half_life_h = 6;
k = log(2)/half_life_h;
percent_left = 100*exp(-k*24)
%% code 2222 | atan2d, mod
east = -3;
north = 4;
heading_deg = mod(90 - atan2d(north, east), 360)
%% code 0000 | arithmetic
% Paint for a wall
wall_m2 = 6*2.5;
door_m2 = 0.9*2.1;
paint_m2 = wall_m2 - door_m2;
litres = paint_m2/10;
disp(litres)
%% code 0000 | multiply, units
% Power of a heater
voltage_V = 230;
current_A = 8.7;
power_W = voltage_V*current_A;
power_kW = power_W/1000;
disp(power_kW)
%% code 0010 | brackets
% Mean of three readings
reading_1 = 20.1;
reading_2 = 19.8;
reading_3 = 20.4;
average = (reading_1 + reading_2 + reading_3)/3;
disp(average)
%% code 1112 | cosd, sind, hypot
% Parts of an inclined force
force_N = 500;
angle_deg = 40;
across_N = force_N*cosd(angle_deg);
up_N = force_N*sind(angle_deg);
check_N = hypot(across_N, up_N);
disp(check_N)
%% code 1211 | floor, mod
% Seconds into hours, minutes and seconds
total_s = 7384;
h = floor(total_s/3600)
rest_s = mod(total_s, 3600);
m = floor(rest_s/60)
s = mod(rest_s, 60)
%% code 1111 | ceil
% Boxes of bolts
bolts = 137;
per_box = 25;
boxes = ceil(bolts/per_box);
spare = boxes*per_box - bolts;
disp(boxes)
disp(spare)
%% code 2222 | log10, power
% Noise of two machines together
level_1 = 85;
level_2 = 88;
power_1 = 10^(level_1/10);
power_2 = 10^(level_2/10);
total_dB = 10*log10(power_1 + power_2);
disp(round(total_dB*10)/10)
%% code 1221 | acosd, brackets
% Angles of a triangle
a = 5; b = 6; c = 7;
A = acosd((b^2 + c^2 - a^2)/(2*b*c))
B = acosd((a^2 + c^2 - b^2)/(2*a*c))
C = 180 - A - B
%% code 2220 | power, units
% Load that bends a slender column
E = 210e9;
diameter_m = 0.03;
length_m = 2;
I = pi*diameter_m^4/64;
load_kN = pi^2*E*I/length_m^2/1000;
area_m2 = pi*diameter_m^2/4;
stress_MPa = load_kN*1000/area_m2/1e6;
disp(load_kN)
disp(stress_MPa)
%% code 0100 | arithmetic, power
% Stopping distance of a car
% Stage 1: known values
speed_kmh = 50;
reaction_time = 1.5;
friction = 0.7;
g = 9.81;

% Stage 2: distance before braking
speed = speed_kmh/3.6;
reaction_m = speed*reaction_time;

% Stage 3: distance while braking
braking_m = speed^2/(2*friction*g);

% Stage 4: result
total_m = reaction_m + braking_m
%% code 1211 | ceil, units
% Pump for a water tank
% Stage 1: known values
volume_m3 = 3;
fill_min = 20;
height_m = 12;
efficiency = 0.65;

% Stage 2: flow rate
fill_s = fill_min*60;
flow_m3s = volume_m3/fill_s;

% Stage 3: power for the water
density = 1000;
water_W = density*9.81*height_m*flow_m3s;

% Stage 4: motor size in steps of 50 W
motor_W = water_W/efficiency;
motor_W = ceil(motor_W/50)*50
%% code 2212 | sqrt, floor, mod
% Orbit of a satellite
% Stage 1: known values
mu = 3.986e14;
earth_radius = 6.371e6;
height = 550e3;

% Stage 2: speed and time of one turn
r = earth_radius + height;
speed = sqrt(mu/r);
period_min = 2*pi*r/speed/60;

% Stage 3: full turns in one day
day_min = 24*60;
turns = floor(day_min/period_min);
rest_min = mod(day_min, period_min);

% Stage 4: angle covered in the rest of the day
angle_deg = 360*rest_min/period_min;

% Stage 5: results
disp(period_min)
disp(turns)
disp(round(angle_deg))
%% block 1100 | arithmetic, units, power
% Trip of an electric car
% The names show the units. Names without a unit are plain numbers.

% Part 1: the trip
distance_km = 180;
speed_kmh = 90;
speed_ms = speed_kmh/3.6;
time_h = distance_km/speed_kmh;
time_min = time_h*60;
disp('Driving time in minutes:')
disp(time_min)

% Part 2: the car and the air
mass_kg = 1600;
front_m2 = 2.3;
drag = 0.28;
rolling = 0.010;
air_kgm3 = 1.2;
g = 9.81;

% Part 3: the forces against the car at constant speed
% The air force grows with the square of the speed.
F_air = 0.5*air_kgm3*drag*front_m2*speed_ms^2;
F_rolling = rolling*mass_kg*g;
F_total = F_air + F_rolling;
disp('Force in N:')
disp(F_total)

% Part 4: the energy from the battery
% The motor and the battery lose 15 percent.
efficiency = 0.85;
work_J = F_total*distance_km*1000;
energy_kWh = work_J/3.6e6/efficiency;
disp('Energy in kWh:')
disp(energy_kWh)

% Part 5: the charging stops
battery_kWh = 25;
usable_kWh = 0.8*battery_kWh;
stops = ceil(energy_kWh/usable_kWh) - 1;
disp('Charging stops:')
disp(stops)

% Part 6: the same trip at 120 km/h
fast_ms = 120/3.6;
F_fast = 0.5*air_kgm3*drag*front_m2*fast_ms^2 + F_rolling;
fast_kWh = F_fast*distance_km*1000/3.6e6/efficiency;
saved_min = time_min - distance_km/120*60;
extra_pct = 100*(fast_kWh - energy_kWh)/energy_kWh;
disp('Minutes saved:')
disp(saved_min)
disp('Extra energy in percent:')
disp(round(extra_pct))

% Part 7: the cost of both trips
price_kWh = 0.20;
cost_normal = energy_kWh*price_kWh;
cost_fast = fast_kWh*price_kWh;
disp('Cost at 90 km/h, then at 120 km/h:')
disp(cost_normal)
disp(cost_fast)
