% Unit 3: Vectors

%% lesson | Making vectors
%% line 0000 | row vector
v = [4 8 15 16]; % Makes a row vector with four numbers.
%% line 1000 | column vector
c = [1; 2; 3]; % Makes a column vector. Each semicolon starts a new row.
%% line 1000 | colon range
k = 0:2:10; % Counts from 0 to 10 in steps of 2.
%% line 0101 | linspace
x = linspace(0, 10, 5); % Makes 5 equally spaced values from 0 to 10.
%% code 0100 | colon range, numel
t = 0:0.5:3;
n = numel(t)
%% code 1000 | transpose
row = [5 6 7];
column = row'
%% code 1111 | linspace
% Times of a test
start_s = 0;
end_s = 12;
count = 7;
times_s = linspace(start_s, end_s, count);
step_s = (end_s - start_s)/(count - 1);
disp(times_s)
disp(step_s)
%% lesson | Working with a whole vector
%% line 0000 | row vector
w = [3 7 2 9]; % Stores four measured values.
%% line 0000 | sum
total = sum(w); % Adds all the values and gives 21.
%% line 1110 | max, two outputs
[top, place] = max(w); % Gives the largest value and its position.
%% line 0100 | scale
w2 = 2*w; % Multiplies every value by 2.
%% code 0100 | add to all
temperature_C = [18 21 25 23];
temperature_K = temperature_C + 273.15
%% code 0111 | mean, max, min
% Summary of five lengths
length_mm = [20.1 19.8 20.0 20.3 19.9];
average = mean(length_mm);
spread = max(length_mm) - min(length_mm);
fprintf('Mean: %.2f mm\n', average)
fprintf('Spread: %.2f mm\n', spread)
%% lesson | Use it: a delivery robot
%% code 1111 | cumsum, sum, max
% Travel of a delivery robot
% Stage 1: measured distances
leg_m = [12.5 8.0 15.5 9.0];

% Stage 2: distance so far
distance_m = cumsum(leg_m);
total_m = sum(leg_m);

% Stage 3: time at constant speed
speed_ms = 1.5;
time_s = distance_m/speed_ms;

% Stage 4: report
[longest, place] = max(leg_m);
fprintf('Total: %.1f m in %.1f s\n', total_m, max(time_s))
fprintf('Longest leg: number %d, %.1f m\n', place, longest)

%% practice
%% line 0000 | row vector
u = [1, 2, 3]; % Makes a row vector. The commas are optional.
%% line 0000 | numel
n = numel([4 8 15]); % Counts the elements and gives 3.
%% line 0000 | mean
avg = mean([2 4 9]); % Calculates the average and gives 5.
%% line 0000 | zeros
z = zeros(1, 4); % Makes a row of four zeros.
%% line 0000 | colon range
s = 1:5; % Counts from 1 to 5 in steps of 1.
%% line 0000 | min
low = min([6 2 8]); % Finds the smallest value and gives 2.
%% line 0000 | ones
f = ones(1, 3); % Makes a row of three ones.
%% line 0100 | scale
y = [2 4 6]/2; % Divides every element by 2.
%% line 0101 | linspace
angle_deg = linspace(0, 180, 7); % Makes 7 equally spaced angles from 0 to 180.
%% line 1011 | sort
s = sort([3 9 1], 'descend'); % Sorts from the largest to the smallest.
%% line 1101 | diff
d = diff([2 5 9]); % Gives 3 and 4, the steps between neighbours.
%% line 1101 | cumsum
r = cumsum([2 3 4]); % Gives 2, 5 and 9, the running total.
%% line 1100 | colon range
k = 10:-2:0; % Counts down from 10 to 0 in steps of 2.
%% line 1010 | transpose
c = (1:4)'; % Makes a column. The quote mark turns a row into a column.
%% line 1100 | join vectors
b = [1:3 7 8]; % Joins a range and two more numbers in one row.
%% line 1101 | norm
len = norm([3 4]); % Gives 5, the length of the vector.
%% line 1101 | prod
p = prod([2 3 4]); % Multiplies all the elements and gives 24.
%% line 2210 | colon range, numel
m = numel(0:0.1:1); % Gives 11, because both ends are counted.
%% line 1211 | dot
p = dot([1 2 3], [4 5 6]); % Gives 32, the sum of the products in pairs.
%% line 2211 | sort, order
[~, order] = sort([7 3 5]); % Gives 2 3 1, the positions that sort the values.
%% line 2202 | logspace
f = logspace(0, 3, 4); % Gives 1, 10, 100 and 1000 in equal steps of the power.
%% line 1212 | cross
M = cross([2 0 0], [0 5 0]); % Gives [0 0 10], the moment of a force.
%% line 1221 | max, abs
e = max(abs([1.9 -2.4 0.3])); % Gives 2.4, the largest size without the sign.
%% line 1221 | mean, diff
g = mean(diff([0 4 9 12])); % Gives 4, the average step.
%% code 0100 | scale
width_mm = [30 45 60];
area_mm2 = 20*width_mm
%% code 0000 | sum
score = [12 15 9 14];
total = sum(score)
%% code 0000 | colon range, numel
angle_deg = 0:45:180;
n = numel(angle_deg)
%% code 0000 | max
load_N = [100 250 175];
largest = max(load_N)
%% code 1101 | diff
position = 0:0.25:1;
gap = diff(position)
%% code 1111 | max, min
height_m = [1.62 1.75 1.58];
spread_cm = 100*(max(height_m) - min(height_m))
%% code 1111 | cumsum
spent = [120 80 95 60];
money_left = 500 - cumsum(spent)
%% code 1111 | max, sum
mass_kg = [1.2 3.4 2.2];
[heaviest, place] = max(mass_kg);
share = 100*heaviest/sum(mass_kg)
%% code 1111 | norm
a = [1 2 2];
unit_a = a/norm(a)
%% code 1212 | cross, norm
force_N = [3 -1 4];
arm_m = [0.5 0 0];
turn_Nm = cross(arm_m, force_N);
size_Nm = norm(turn_Nm)
%% code 1222 | dot, norm, acosd
u = [1 2 3];
w = [2 3 4];
angle_deg = acosd(dot(u, w)/(norm(u)*norm(w)))
%% code 1222 | dot, sum
reading = [4 8 6 2];
weight = [1 2 2 1];
average = dot(reading, weight)/sum(weight)
%% code 2221 | sort, order, abs
reading = [9.8 10.4 10.1 9.7];
[~, order] = sort(abs(reading - 10))
%% code 0101 | sum, max
% Rain in one week
rain_mm = [0 12 5 0 8 20 3];
total_mm = sum(rain_mm);
most_mm = max(rain_mm);
fprintf('Total: %d mm\n', total_mm)
fprintf('Most in one day: %d mm\n', most_mm)
%% code 0100 | colon range, scale
% Marks on a ruler
marks_cm = 0:5:30;
marks_inch = marks_cm/2.54;
disp(marks_cm)
disp(marks_inch)
%% code 0101 | scale, sum
% Weight of four parts
mass_kg = [2.5 4.0 1.2 3.3];
weight_N = 9.81*mass_kg;
total_N = sum(weight_N);
fprintf('Total weight: %.1f N\n', total_N)
%% code 1111 | diff, max
% Speed in equal time steps
position_m = [0 4 9 15 19];
step_s = 2;
speed_ms = diff(position_m)/step_s;
[fastest, place] = max(speed_ms);
fprintf('Fastest: %.1f m/s in step %d\n', fastest, place)
%% code 1111 | median, mean
% One wrong sensor out of three
sensor = [20.4 35.0 20.6];
middle = median(sensor);
average = mean(sensor);
fprintf('Median: %.1f\n', middle)
fprintf('Mean: %.1f\n', average)
%% code 1121 | linspace, diff
% Holes along a plate
plate_mm = 300;
edge_mm = 20;
holes = 5;
position_mm = linspace(edge_mm, plate_mm - edge_mm, holes);
pitch_mm = max(diff(position_mm));
fprintf('Pitch: %.1f mm\n', pitch_mm)
disp(position_mm)
%% code 1222 | dot, norm, acosd
% Work done by a force
force_N = [6 2 -3];
from_m = [1 0 2];
to_m = [4 4 2];
path_m = to_m - from_m;
work_J = dot(force_N, path_m);
angle_deg = acosd(work_J/(norm(force_N)*norm(path_m)));
fprintf('Work: %.1f J at %.1f degrees\n', work_J, angle_deg)
%% code 2212 | dot, sum
% Centre of mass of three loads
mass_kg = [10 25 15];
position_m = [0.5 2.0 3.6];
total_kg = sum(mass_kg);
centre_m = dot(mass_kg, position_m)/total_kg;
offset_m = position_m - centre_m;
check = dot(mass_kg, offset_m);
fprintf('Centre: %.3f m\n', centre_m)
fprintf('Check, almost zero: %.1e\n', check)
%% code 2212 | std, sqrt
% Average with its uncertainty
reading = [9.79 9.82 9.80 9.83 9.81];
n = numel(reading);
average = mean(reading);
spread = std(reading);
uncertainty = 2*spread/sqrt(n);
fprintf('%.3f +/- %.3f\n', average, uncertainty)
%% code 0101 | sum, mean
% Electricity in one week
% Stage 1: measured energy
energy_kWh = [6.2 5.8 7.1 6.4 8.0 9.3 8.7];

% Stage 2: total and average
total_kWh = sum(energy_kWh);
average_kWh = mean(energy_kWh);

% Stage 3: cost
price = 0.18;
cost = price*total_kWh;

% Stage 4: report
fprintf('Total: %.1f kWh\n', total_kWh)
fprintf('Average: %.1f kWh per day\n', average_kWh)
fprintf('Cost: %.2f\n', cost)
%% code 1111 | diff, max, cumsum
% Climb of a cable car
% Stage 1: height at equal times
height_m = [200 260 340 430 500 540];
step_min = 2;

% Stage 2: climb in each step
climb_m = diff(height_m);
rate = climb_m/step_min;

% Stage 3: fastest part
[fastest, place] = max(rate);
total_m = sum(climb_m);

% Stage 4: report
fprintf('Total climb: %d m\n', total_m)
fprintf('Fastest: %.1f m/min in step %d\n', fastest, place)
disp(cumsum(climb_m))
%% code 2222 | dot, norm, atan2d
% Three cables on one ring
% Stage 1: size and direction of each pull
pull_N = [400 300 250];
angle_deg = [20 130 250];

% Stage 2: parts along x and y
fx = dot(pull_N, cosd(angle_deg));
fy = dot(pull_N, sind(angle_deg));

% Stage 3: total pull
total_N = norm([fx fy]);
total_deg = atan2d(fy, fx);

% Stage 4: force that balances the ring
balance_deg = mod(total_deg + 180, 360);

% Stage 5: report
fprintf('Total: %.1f N at %.1f degrees\n', total_N, total_deg)
fprintf('Balance: %.1f N at %.1f degrees\n', total_N, balance_deg)
%% block 0111 | mean, cumsum, diff
% Analysis of a test drive
% Two drivers follow the same road. We compare their speed records.

% Part 1: the first record, one value every 5 seconds
dt_s = 5;
speed_kmh = [0 18 35 48 55 60 62 62 58 45 28 10 0];
speed_ms = speed_kmh/3.6;
n = numel(speed_ms);
fprintf('%d values, %d seconds\n', n, (n - 1)*dt_s)

% Part 2: describe the speed
average_kmh = mean(speed_kmh);
middle_kmh = median(speed_kmh);
[top_kmh, k] = max(speed_kmh);
fprintf('Average: %.1f km/h\n', average_kmh)
fprintf('Median: %.1f km/h\n', middle_kmh)
fprintf('Top speed: %d km/h after %d s\n', top_kmh, (k - 1)*dt_s)

% Part 3: the distance grows with every step
position_m = cumsum(speed_ms)*dt_s;
total_m = max(position_m);
fprintf('Distance: %.0f m\n', total_m)

% Part 4: acceleration is the change of speed per second
accel_ms2 = diff(speed_ms)/dt_s;
hardest = max(accel_ms2);
braking = min(accel_ms2);
fprintf('Hardest acceleration: %.2f m/s2\n', hardest)
fprintf('Hardest braking: %.2f m/s2\n', braking)

% Part 5: the forces on a car of 1200 kg
mass_kg = 1200;
force_N = mass_kg*accel_ms2;
fprintf('Largest force: %.0f N\n', max(abs(force_N)))

% Part 6: the second driver on the same road
second_kmh = [0 25 48 60 66 64 60 63 65 50 22 5 0];
gap_kmh = second_kmh - speed_kmh;
fprintf('Largest difference: %d km/h\n', max(abs(gap_kmh)))
fprintf('Average difference: %.1f km/h\n', mean(gap_kmh))

% Part 7: who drives more smoothly?
% A small spread of the acceleration means a smooth drive.
second_accel = diff(second_kmh/3.6)/dt_s;
fprintf('Spread of driver 1: %.2f\n', std(accel_ms2))
fprintf('Spread of driver 2: %.2f\n', std(second_accel))
