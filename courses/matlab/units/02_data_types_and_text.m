% Unit 2: Data types and text

%% lesson | Kinds of data
%% line 0000 | double
n = 7; % Stores a number. Its type is double.
%% line 0000 | logical
ok = true; % Stores a logical value, true or false.
%% line 0000 | char
name = 'steel'; % Stores text between single quotes.
%% line 0100 | class
class(name) % Shows the type of name, which is char.
%% code 2101 | int32
count = int32(12);
class(count)
part = count/5
%% code 0000 | upper
label = 'beam';
label = upper(label)
%% code 0101 | str2double
% Text into a number
answer = '12.5';
value = str2double(answer);
twice = 2*value;
disp(twice)
%% lesson | Printing results
%% line 0000 | fprintf
fprintf('Ready\n') % Prints a word. The \n starts a new line.
%% line 1000 | fprintf, %d
fprintf('n = %d\n', 12) % Prints a whole number in place of %d.
%% line 1000 | fprintf, %f
fprintf('x = %.2f\n', pi) % Prints pi with two decimals.
%% line 1000 | fprintf, %s
fprintf('%s\n', 'steel') % Prints text in place of %s.
%% code 1000 | fprintf, %f
stress_MPa = 38.197;
fprintf('Stress: %.1f MPa\n', stress_MPa)
%% code 1100 | fprintf
% A line for a test report
part = 'bolt M8';
load_kN = 14.25;
fprintf('Part: %s\n', part)
fprintf('Load: %.2f kN\n', load_kN)
%% lesson | Use it: a package label
%% code 1101 | fprintf, upper
% Label for a package
% Stage 1: data
item = 'bearing';
code = 6204;
mass_kg = 0.106;
count = 25;

% Stage 2: total mass
total_kg = count*mass_kg;

% Stage 3: print the label
fprintf('Item: %s %d\n', upper(item), code)
fprintf('Count: %d\n', count)
fprintf('Mass: %.2f kg\n', total_kg)

%% practice
%% line 0000 | char
metal = 'copper'; % Stores the word copper as text.
%% line 0000 | logical
done = false; % Stores the logical value false.
%% line 0000 | fprintf
fprintf('Done\n') % Prints Done and moves to the next line.
%% line 0000 | upper
U = upper('beam'); % Changes the text to capital letters.
%% line 1000 | num2str
txt = num2str(3.14); % Changes the number 3.14 to text.
%% line 0000 | length
n = length('bearing'); % Counts the characters and gives 7.
%% line 1000 | single
x = single(0.5); % Stores 0.5 with less memory and fewer digits.
%% line 1100 | complex
z = 3 + 4i; % Stores a complex number with real part 3 and imaginary part 4.
%% line 1000 R2016b | string
s = string(3.5); % Changes the number 3.5 to a string.
%% line 1000 R2017a | string, strlength
n = strlength("bearing"); % Counts the characters of a string and gives 7.
%% line 2011 | fprintf, %%
fprintf('Error: %.1f %%\n', 2.5) % Prints a percent sign, because two of them make one.
%% line 1101 | fprintf, %e
fprintf('E = %.1e Pa\n', 210e9) % Prints a large number in the form 2.1e+11.
%% line 2110 | quotes
disp('It''s ready') % Shows a quote mark, because two quotes inside text make one.
%% line 1111 | join text, num2str
msg = ['F = ' num2str(250) ' N']; % Joins two texts and a number into one text.
%% line 1111 | strcmp
same = strcmp('bolt', 'nut'); % Compares two texts and gives false.
%% line 2101 | int32
n = int32(7)/2; % Gives 4, because an integer type rounds to a whole number.
%% line 1101 | intmax
big = intmax('int8'); % Gives 127, the largest int8 number.
%% line 2110 R2017a | string, join text
label = "Force: " + 12 + " N"; % Joins strings and a number with the plus sign.
%% line 1111 | abs, complex
r = abs(3 + 4i); % Gives 5, the size of the complex number.
%% line 2211 | uint8
x = uint8(200) + uint8(100); % Gives 255, because uint8 stops at its largest value.
%% line 2201 | double, char
code = double('A'); % Gives 65, the number that stands for the letter A.
%% line 2211 | char
letter = char('A' + 1); % Adds 1 to the letter code and gives B.
%% line 2122 | fprintf, width
fprintf('%6.2f|%-8s|\n', 3.14159, 'm') % Prints a number and a text in columns of fixed width.
%% line 1222 | strrep, lower
t = strrep(lower('Steel BAR'), ' ', '_'); % Gives steel_bar by nesting two functions.
%% line 2122 | sprintf
txt = sprintf('%03d', 7); % Gives the text 007, filled with zeros.
%% code 1000 | fprintf
part = 'gear';
teeth = 24;
fprintf('%s: %d teeth\n', part, teeth)
%% code 1000 | str2double
answer = '15';
value = str2double(answer);
result = value + 1
%% code 0000 | class
door_open = false;
class(door_open)
%% code 0000 | length
city = 'Phnom Penh';
n = length(city)
%% code 1111 | fprintf, %f
radius = 3;
area_m2 = pi*radius^2;
fprintf('r = %d, area = %.3f\n', radius, area_m2)
%% code 1111 | join text
brand = 'SKF';
number = 6204;
label = [brand '-' num2str(number)]
%% code 2101 | int32
a = int32(10);
b = int32(4);
c = a/b
%% code 1111 | strtrim, str2double
typed = ' 42 ';
clean = strtrim(typed);
value = 2*str2double(clean)
%% code 2212 | single
x = single(pi);
difference = abs(double(x) - pi);
fprintf('%.2e\n', difference)
%% code 2222 | double, upper
letter = 'c';
place = double(upper(letter)) - double('A') + 1
%% code 1222 | sprintf, mod
total_s = 3725;
h = floor(total_s/3600);
m = floor(mod(total_s, 3600)/60);
clock_text = sprintf('%02d:%02d', h, m)
%% code 2211 | char, str2double
a = '3';
b = '4';
wrong = a + b
right = str2double(a) + str2double(b)
%% code 1000 | fprintf
% Print a temperature
temperature_C = 36.6;
temperature_F = temperature_C*9/5 + 32;
fprintf('%.1f C\n', temperature_C)
fprintf('%.1f F\n', temperature_F)
%% code 0101 | strtrim, upper
% A clean material name
metal = ' Aluminium ';
metal = strtrim(metal);
metal = upper(metal);
disp(metal)
%% code 0010 | class
% Types of three values
a = 4;
b = 'four';
c = true;
disp(class(a))
disp(class(b))
disp(class(c))
%% code 1100 | fprintf, comments
% Axial stress in a round bar
F = 12000; % axial load (N)
d = 20e-3; % diameter (m)
A = pi*d^2/4; % cross-section area (m^2)
sigma = F/A; % normal stress (Pa)
sigma_MPa = sigma/1e6;
fprintf('Stress = %.2f MPa\n', sigma_MPa)
%% code 2111 | fprintf, %%
% Share of good parts
good_parts = 188;
all_parts = 200;
share = 100*good_parts/all_parts;
fprintf('%d of %d parts\n', good_parts, all_parts)
fprintf('Share: %.1f %%\n', share)
%% code 1112 | strrep, join text
% File name for a test
test_name = 'spring test';
run_number = 4;
test_name = strrep(test_name, ' ', '_');
file_name = [test_name '_' num2str(run_number) '.txt'];
disp(file_name)
%% code 1111 | strrep, str2double
% Read a value with a unit
reading = '12.7 mm';
number_text = strrep(reading, ' mm', '');
value_mm = str2double(number_text);
value_m = value_mm/1000;
fprintf('%.4f m\n', value_m)
%% code 2222 | int32, idivide
% Money without decimal errors
price = 19.99;
cents = int32(round(100*price));
total = 3*cents;
whole = idivide(total, int32(100));
rest = mod(total, int32(100));
fprintf('%d.%02d\n', whole, rest)
%% code 2222 | double, char, mod
% Shift a secret letter
letter = 'X';
step = 5;
place = double(letter) - double('A');
place = mod(place + step, 26);
secret = char(place + double('A'));
fprintf('%s becomes %s\n', letter, secret)
%% code 2122 | sprintf, width
% Table row with fixed widths
name = 'Copper';
density = 8960;
melting_C = 1084.62;
row_text = sprintf('%-10s%8d%10.1f', name, density, melting_C);
disp(row_text)
disp(length(row_text))
%% code 1001 | fprintf
% Receipt for a workshop
% Stage 1: data
part = 'filter';
price = 8.5;
count = 4;

% Stage 2: cost
cost = price*count;
tax = 0.1*cost;
total = cost + tax;

% Stage 3: receipt
fprintf('Part: %s\n', part)
fprintf('Cost: %.2f\n', cost)
fprintf('Tax: %.2f\n', tax)
fprintf('Total: %.2f\n', total)
%% code 1111 | strrep, str2double
% Read one sensor message
% Stage 1: the message
received = 'TEMP=23.7 C';

% Stage 2: keep only the number
number_text = strrep(received, 'TEMP=', '');
number_text = strrep(number_text, ' C', '');
value_C = str2double(number_text);

% Stage 3: convert
value_K = value_C + 273.15;

% Stage 4: report
fprintf('Read: %s\n', received)
fprintf('%.1f C is %.2f K\n', value_C, value_K)
%% code 2212 | intmax, double, fprintf
% Memory for a data logger
% Stage 1: known values
channels = 8;
rate_Hz = 200;
hours_on = 6;

% Stage 2: number of values
value_count = channels*rate_Hz*hours_on*3600;

% Stage 3: memory for two types
double_MB = value_count*8/2^20;
int16_MB = value_count*2/2^20;

% Stage 4: smallest step of int16 for 10 V
largest = double(intmax('int16'));
step_V = 10/largest;

% Stage 5: report
fprintf('%d values\n', value_count)
fprintf('double: %.1f MB\n', double_MB)
fprintf('int16: %.1f MB\n', int16_MB)
fprintf('Smallest step: %.2e V\n', step_V)
%% block 0101 | text, str2double, fprintf
% Data sheet of a motor
% The data arrives as text, so it is cleaned and converted first.

% Part 1: the text from the label
raw_name = '  dc motor 24v ';
raw_power = '180 W';
raw_speed = '3000 rpm';
serial = 'MX-0427';

% Part 2: clean the text
clean_name = upper(strtrim(raw_name));
power_text = strrep(raw_power, ' W', '');
speed_text = strrep(raw_speed, ' rpm', '');

% Part 3: turn the text into numbers
power_W = str2double(power_text);
speed_rpm = str2double(speed_text);
disp(class(power_text))
disp(class(power_W))

% Part 4: calculate with the numbers
speed_rads = speed_rpm*2*pi/60;
torque_Nm = power_W/speed_rads;
voltage_V = 24;
current_A = power_W/voltage_V;

% Part 5: print the data sheet
% %-10s fills the text with spaces up to 10 characters.
fprintf('%s\n', clean_name)
fprintf('Serial number: %s\n', serial)
fprintf('%-10s %8.1f W\n', 'Power', power_W)
fprintf('%-10s %8.1f rpm\n', 'Speed', speed_rpm)
fprintf('%-10s %8.3f Nm\n', 'Torque', torque_Nm)
fprintf('%-10s %8.2f A\n', 'Current', current_A)

% Part 6: whole numbers have limits
% The type uint8 holds values from 0 to 255 only.
turns = uint8(250);
turns = turns + 10;
fprintf('Counter: %d\n', turns)
fprintf('Largest value: %d\n', intmax('uint8'))

% Part 7: compare the serial number
expected = 'MX-0427';
same = strcmp(serial, expected);
fprintf('Serial number is correct: %d\n', same)

% Part 8: build a file name
number_text = strrep(serial, 'MX-', '');
file_name = sprintf('motor_%s_%dV.txt', number_text, voltage_V);
disp(file_name)
fprintf('The file name has %d characters.\n', length(file_name))
%% project 0101 | arithmetic, fprintf, text
% Design of an electric cargo bicycle
% One value follows from the other: from the rider to the battery and the price.

% Part 1: the project data
project_name = 'Cargo bicycle';
version_no = 2;
fprintf('%s, version %d\n', project_name, version_no)

% Part 2: masses in kg
rider = 70;
frame = 14;
wheels = 6;
motor_unit = 4;
battery_guess = 3;
box = 5;
cargo = 60;
empty_mass = frame + wheels + motor_unit + battery_guess + box;
total_mass = empty_mass + rider + cargo;
fprintf('Empty: %d kg\n', empty_mass)
fprintf('Loaded: %d kg\n', total_mass)

% Part 3: the ride
speed_kmh = 22;
speed_ms = speed_kmh/3.6;
range_km = 40;
climb_pct = 6;
g = 9.81;
fprintf('Speed: %.2f m/s\n', speed_ms)

% Part 4: forces on a flat road
rolling = 0.008;
air_kgm3 = 1.2;
front_m2 = 0.8;
shape = 1.0;
F_rolling = rolling*total_mass*g;
F_air = 0.5*air_kgm3*shape*front_m2*speed_ms^2;
F_flat = F_rolling + F_air;
fprintf('Rolling: %.1f N\n', F_rolling)
fprintf('Air: %.1f N\n', F_air)
fprintf('Together: %.1f N\n', F_flat)

% Part 5: power on a flat road
% The rider gives 75 W, the motor gives the rest.
rider_W = 75;
road_W = F_flat*speed_ms;
drive_efficiency = 0.80;
motor_W = (road_W - rider_W)/drive_efficiency;
fprintf('Power at the road: %.0f W\n', road_W)
fprintf('Power from the battery: %.0f W\n', motor_W)

% Part 6: a hill at 10 km/h
hill_ms = 10/3.6;
hill_rad = atan(climb_pct/100);
F_hill = total_mass*g*sin(hill_rad);
F_sum = F_hill + rolling*total_mass*g*cos(hill_rad);
hill_W = (F_sum*hill_ms - rider_W)/drive_efficiency;
fprintf('Force of the hill: %.0f N\n', F_hill)
fprintf('Power on the hill: %.0f W\n', hill_W)

% Part 7: torque at the wheel
wheel_diameter = 0.50;
wheel_Nm = F_sum*wheel_diameter/2;
turns_per_min = hill_ms/(pi*wheel_diameter)*60;
fprintf('Torque at the wheel: %.1f Nm\n', wheel_Nm)
fprintf('Speed of the wheel: %.0f rpm\n', turns_per_min)

% Part 8: the size of the battery
ride_h = range_km/speed_kmh;
energy_Wh = motor_W*ride_h;
reserve = 1.25;
battery_Wh = energy_Wh*reserve;
fprintf('Time for %d km: %.1f h\n', range_km, ride_h)
fprintf('Battery: %.0f Wh\n', battery_Wh)

% Part 9: cells in the battery
% One cell has 3.6 V and 3.4 Ah.
cell_V = 3.6;
cell_Ah = 3.4;
cell_Wh = cell_V*cell_Ah;
in_series = 10;
strings = ceil(battery_Wh/(in_series*cell_Wh));
cells = in_series*strings;
voltage_V = in_series*cell_V;
fprintf('%d cells: %d in series, %d strings\n', cells, in_series, strings)
fprintf('Voltage: %.0f V\n', voltage_V)

% Part 10: check the guess for the battery mass
cell_kg = 0.048;
battery_kg = 1.4*cells*cell_kg;
fprintf('Battery mass: %.1f kg, guess: %d kg\n', battery_kg, battery_guess)

% Part 11: currents on the flat road and on the hill
flat_A = motor_W/voltage_V;
hill_A = hill_W/voltage_V;
cell_A = hill_A/strings;
fprintf('Current on the flat road: %.1f A\n', flat_A)
fprintf('Current on the hill: %.1f A\n', hill_A)
fprintf('Current in each cell: %.1f A\n', cell_A)

% Part 12: charging
charger_A = 4;
charge_h = strings*cell_Ah/charger_A;
fprintf('Charging time: %.1f h\n', charge_h)

% Part 13: the price
price_frame = 320;
price_motor = 210;
price_cell = 3.50;
price_other = 180;
price = price_frame + price_motor + cells*price_cell + price_other;
fprintf('Parts: %.2f\n', price)

% Part 14: energy cost for 100 km
socket_efficiency = 0.88;
kWh_100 = energy_Wh/range_km*100/1000/socket_efficiency;
cost_100 = kWh_100*0.19;
fprintf('100 km need %.2f kWh and cost %.2f\n', kWh_100, cost_100)

% Part 15: a label for the frame
label = sprintf('%s v%d, %.0f V, %d cells', upper(project_name), version_no, voltage_V, cells);
disp(label)
