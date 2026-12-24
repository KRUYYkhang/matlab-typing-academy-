% Unit 4: Indexing
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Reading elements
%% line 0000 | row vector
v = [12 15 11 18 14]; % Stores five readings in a row vector.
%% line 0000 | one element
v(1) % Shows the first reading.
%% line 0100 | end
v(end) % Shows the last reading.
%% line 0100 | range of elements
v(2:4) % Shows readings 2 to 4.
%% code 0110 | end
last_change = v(end) - v(end - 1)
%% code 1000 | list of positions
two_values = v([1 5])
%% code 1221 | range of elements, end, max
% Largest change between two readings
change = v(2:end) - v(1:end-1);
[biggest, place] = max(abs(change));
fprintf('Largest change: %d after reading %d\n', biggest, place)
%% lesson | Changing elements
%% line 0000 | row vector
v = [5 9 2 7 4]; % Stores five values.
%% line 0000 | change an element
v(3) = 6; % Replaces the third value with 6.
%% line 1110 | add an element
v(end + 1) = 8; % Adds 8 as a new last element.
%% line 1100 | delete an element
v(1) = []; % Deletes the first element. The others move forward.
%% code 1000 | change several elements
v(1:2) = 0;
disp(v)
%% code 1100 | change an element, end
% Swap the two ends
kept = v(1);
v(1) = v(end);
v(end) = kept;
disp(v)
%% lesson | Use it: daily temperatures
%% code 0101 | change an element, range of elements
% Temperatures of one week
% Stage 1: seven readings
temperature_C = [31 33 34 29 28 30 32];

% Stage 2: correct a wrong reading
temperature_C(4) = 31;

% Stage 3: working days and weekend
work_days = temperature_C(1:5);
weekend = temperature_C(6:7);

% Stage 4: compare
change = mean(weekend) - mean(work_days);
fprintf('Weekend: %.1f C\n', mean(weekend))
fprintf('Change: %.1f C\n', change)

%% practice
%% line 0000 | one element
v = [4 8 15 16 23 42];
%>
a = v(1); % Reads the first element.
%% line 0000 | end
v = [4 8 15 16 23 42];
%>
b = v(end); % Reads the last element.
%% line 0100 | range of elements
v = [4 8 15 16 23 42];
%>
part = v(2:4); % Reads elements 2, 3 and 4.
%% line 0000 | change an element
v = [4 8 15 16 23 42];
%>
v(3) = 0; % Changes the third element to 0.
%% line 0000 | one element
v = [4 8 15 16 23 42];
%>
x = v(5); % Reads the fifth element.
%% line 0100 | change an element
v = [4 8 15 16 23 42];
%>
v(2) = v(1); % Copies the first element into the second place.
%% line 0100 | range of elements, end
v = [4 8 15 16 23 42];
%>
rest = v(2:end); % Reads everything after the first element.
%% line 1110 | add an element
v = [4 8 15 16 23 42];
%>
v(end + 1) = 50; % Adds 50 as a new last element.
%% line 1100 | delete an element
v = [4 8 15 16 23 42];
%>
v(2) = []; % Deletes the second element.
%% line 1110 | every second element
v = [4 8 15 16 23 42];
%>
odd = v(1:2:end); % Reads every second element, starting with the first.
%% line 1110 | list of positions, end
v = [4 8 15 16 23 42];
%>
two_ends = v([1 end]); % Reads the first and the last element.
%% line 1110 | reverse order
v = [4 8 15 16 23 42];
%>
back = v(end:-1:1); % Reads the elements in reverse order.
%% line 1110 | change several elements
v = [4 8 15 16 23 42];
%>
v([2 4]) = 0; % Changes elements 2 and 4 to 0.
%% line 1110 | delete an element
v = [4 8 15 16 23 42];
%>
v(1:2) = []; % Deletes the first two elements.
%% line 2220 | swap elements
v = [4 8 15 16 23 42];
%>
v([1 end]) = v([end 1]); % Swaps the first and the last element.
%% line 1220 | neighbours
v = [4 8 15 16 23 42];
%>
d = v(2:end) - v(1:end-1); % Subtracts each element from the next one.
%% line 1220 | range of elements, mean
v = [4 8 15 16 23 42];
%>
m = mean(v(end-2:end)); % Averages the last three elements.
%% line 2220 | reorder
v = [4 8 15 16 23 42];
%>
v = v([2:end 1]); % Moves the first element to the end.
%% line 2120 | add an element
v = [4 8 15 16 23 42];
%>
v(end+1:end+2) = [7 9]; % Adds two new elements at the end.
%% line 2221 | end, ceil
v = [4 8 15 16 23 42];
%>
mid = v(ceil(end/2)); % Reads an element from the middle.
%% code 0000 | one element
reading = [5 7 6 9];
second_value = reading(2)
%% code 0000 | change an element
mass_kg = [2 4 6];
mass_kg(1) = 3
%% code 0100 | end
rain_mm = [310 250 180];
last_mm = rain_mm(end)
%% code 1000 | list of positions
score = [8 6 9 7];
two_scores = score([1 3])
%% code 1110 | range of elements, mean
signal = [0 0 5 6 5 0];
average = mean(signal(3:5))
%% code 1110 | delete an element, add an element
queue = [11 12 13];
queue(1) = [];
queue(end + 1) = 14
%% code 1120 | change an element, end
price = [12 15 11 18];
price(end) = 0.9*price(end);
last_two = price(end-1:end)
%% code 1121 | end, ceil
x = 0:5:50;
middle = x(ceil(end/2))
%% code 1110 | every second element, sum
data = [3 8 1 9 4];
total = sum(data(2:2:end))
%% code 1220 | neighbours, max
t = [0 2 5 9];
longest_gap = max(t(2:end) - t(1:end-1))
%% code 2221 | sort, order
s = [6 2 9 4];
[~, order] = sort(s, 'descend');
best_two = s(order(1:2))
%% code 2221 | mod, one element
ring = [10 20 30 40];
k = 6;
value = ring(mod(k - 1, numel(ring)) + 1)
%% code 2221 | text positions, str2double
name = 'pump_07';
number = str2double(name(end-1:end))
%% code 0001 | one element, end
% First and last temperature
temperature_C = [18 21 25 23 19];
morning = temperature_C(1);
evening = temperature_C(end);
fprintf('Morning: %d C, evening: %d C\n', morning, evening)
%% code 0101 | change an element
% Correct one wrong value
length_mm = [50.1 50.0 5.1 49.9];
length_mm(3) = 50.1;
average = mean(length_mm);
fprintf('Mean: %.3f mm\n', average)
%% code 0100 | range of elements, sum
% Results of the final round
points = [12 9 15 11 18];
final_round = points(4:5);
disp(final_round)
disp(sum(final_round))
%% code 1111 | range of elements, end
% Drop the first and last reading
reading = [2.0 5.1 5.3 5.2 5.1 1.4];
steady = reading(2:end-1);
average = mean(steady);
fprintf('Kept %d readings\n', numel(steady))
fprintf('Mean: %.3f\n', average)
%% code 1110 | add an element, delete an element
% Keep the last three values
last_three = [14 15 13];
new_value = 17;
last_three(end + 1) = new_value;
last_three(1) = [];
disp(last_three)
disp(mean(last_three))
%% code 1111 | range of elements, numel
% Two halves of a signal
signal = [1 3 5 7 6 4 2 0];
n = numel(signal);
first_half = signal(1:n/2);
second_half = signal(n/2+1:end);
fprintf('Means: %.2f and %.2f\n', mean(first_half), mean(second_half))
%% code 2212 | sort, order
% Best three results
result_s = [12.9 11.8 12.4 13.1 11.9];
[sorted_s, order] = sort(result_s);
best_s = sorted_s(1:3);
runner = order(1:3);
gap_s = best_s(end) - best_s(1);
fprintf('Runners: %d %d %d\n', runner)
fprintf('Gap: %.1f s\n', gap_s)
%% code 2221 | neighbours, change several elements
% Smooth a signal with its neighbours
x = [4 6 5 9 5 6 4];
smooth_x = x;
smooth_x(2:end-1) = (x(1:end-2) + x(2:end-1) + x(3:end))/3;
disp(smooth_x)
fprintf('Peak: %.2f to %.2f\n', max(x), max(smooth_x))
%% code 2221 | mod, reorder
% Shift a repeating pattern
marks = [1 0 0 1 1];
step = 2;
n = numel(marks);
order = mod((0:n-1) - step, n) + 1;
shifted = marks(order);
disp(shifted)
%% code 0101 | one element, end
% Fuel level of a truck
% Stage 1: level at each stop
fuel_L = [120 95 70 140 110];

% Stage 2: start and end
start_L = fuel_L(1);
end_L = fuel_L(end);

% Stage 3: amount added at stop 4
added_L = fuel_L(4) - fuel_L(3);

% Stage 4: fuel used
used_L = start_L + added_L - end_L;
fprintf('Added: %d L\n', added_L)
fprintf('Used: %d L\n', used_L)
%% code 1111 | neighbours, max
% Check of a water meter
% Stage 1: meter value each day
meter_m3 = [410 412 415 415 421 424 426];

% Stage 2: use per day
use_m3 = meter_m3(2:end) - meter_m3(1:end-1);

% Stage 3: highest use
[highest, place] = max(use_m3);
before_m3 = meter_m3(place);
after_m3 = meter_m3(place + 1);

% Stage 4: report
fprintf('Highest use: %d m3 on day %d\n', highest, place)
fprintf('Meter: %d to %d\n', before_m3, after_m3)
fprintf('Average: %.2f m3\n', mean(use_m3))
%% code 2221 | neighbours, change several elements
% Speed of a robot joint
% Stage 1: angle every 0.1 s
angle_deg = [0 1 4 9 16 24 31 36 39 40];
step_s = 0.1;

% Stage 2: speed at the inner points
speed = zeros(1, numel(angle_deg));
speed(2:end-1) = (angle_deg(3:end) - angle_deg(1:end-2))/(2*step_s);

% Stage 3: speed at the two ends
speed(1) = (angle_deg(2) - angle_deg(1))/step_s;
speed(end) = (angle_deg(end) - angle_deg(end-1))/step_s;

% Stage 4: fastest moment
[fastest, place] = max(speed);
time_s = (place - 1)*step_s;

% Stage 5: report
fprintf('Fastest: %.0f deg/s at %.1f s\n', fastest, time_s)
disp(speed)
%% block 1211 | range of elements, neighbours, change an element
% Temperature record of a workshop
% One sensor sends a value every hour. We clean the record and use it.

% Part 1: one day, from 0 h to 23 h
T_C = [22 21 21 20 20 21 23 25 27 29 31 32 33 34 34 33 32 30 28 27 26 25 24 23];
n = numel(T_C);
fprintf('%d values\n', n)
fprintf('First: %d C, last: %d C\n', T_C(1), T_C(end))

% Part 2: repair two values
% The sensor sent wrong values at 6 h and 15 h.
% Hour 0 has position 1, so hour h has position h + 1.
T_C(7) = (T_C(6) + T_C(8))/2;
T_C(16) = (T_C(15) + T_C(17))/2;
disp(T_C([7 16]))

% Part 3: cut the day into parts
night = T_C(1:6);
morning = T_C(7:12);
afternoon = T_C(13:18);
evening = T_C(19:end);
fprintf('Night: %.1f C\n', mean(night))
fprintf('Morning: %.1f C\n', mean(morning))
fprintf('Afternoon: %.1f C\n', mean(afternoon))
fprintf('Evening: %.1f C\n', mean(evening))

% Part 4: the hottest hour
[hottest, k] = max(T_C);
fprintf('Hottest: %d C at %d h\n', hottest, k - 1)

% Part 5: the change from hour to hour
change = T_C(2:end) - T_C(1:end-1);
[fastest, k] = max(change);
fprintf('Fastest rise: %.1f C, from %d h to %d h\n', fastest, k - 1, k)

% Part 6: keep every third value only
short_record = T_C(1:3:end);
fprintf('Short record: %d values\n', numel(short_record))
fprintf('Its mean: %.2f C, full mean: %.2f C\n', mean(short_record), mean(T_C))

% Part 7: put the day in reverse order and compare
backwards = T_C(end:-1:1);
largest_gap = max(abs(backwards - T_C));
fprintf('Largest gap between the day and its mirror: %.1f C\n', largest_gap)

% Part 8: add the first hours of the next day
T_C(end+1:end+3) = [22 22 21];
fprintf('Now %d values, last: %d C\n', numel(T_C), T_C(end))
%% project 0101 | row vector, sum, range of elements, fprintf
% Solar panels for a small house: is it worth it?
% The project follows one year, month by month.

% Part 1: energy from the sun in kWh per square metre, January to December
sun = [150 152 171 165 158 140 142 138 135 141 144 147];
months_n = numel(sun);
fprintf('%d months, %d kWh per square metre in one year\n', months_n, sum(sun))

% Part 2: the panels
panels = 4;
panel_m2 = 1.9;
efficiency = 0.20;
losses = 0.14;
area_m2 = panels*panel_m2;
fprintf('Panel area: %.1f square metres\n', area_m2)

% Part 3: energy from the panels in each month
made_kWh = area_m2*efficiency*(1 - losses)*sun;
fprintf('January: %.0f kWh\n', made_kWh(1))
fprintf('December: %.0f kWh\n', made_kWh(end))
fprintf('Whole year: %.0f kWh\n', sum(made_kWh))

% Part 4: the best and the worst month
[best_kWh, best_month] = max(made_kWh);
[worst_kWh, worst_month] = min(made_kWh);
fprintf('Best: month %d with %.0f kWh\n', best_month, best_kWh)
fprintf('Worst: month %d with %.0f kWh\n', worst_month, worst_kWh)

% Part 5: what the house needs in each month
fridge = 35;
light = 18;
cooking = 60;
washing = 15;
computer = 22;
cooling = [40 45 90 120 125 95 80 75 70 65 45 35];
need_kWh = fridge + light + cooking + washing + computer + cooling;
fprintf('The house needs %.0f kWh a year\n', sum(need_kWh))

% Part 6: which month needs the most?
[most_kWh, most_month] = max(need_kWh);
fprintf('Largest need: month %d with %.0f kWh\n', most_month, most_kWh)

% Part 7: difference between production and need
rest_kWh = made_kWh - need_kWh;
disp(round(rest_kWh))
fprintf('Balance of the year: %.0f kWh\n', sum(rest_kWh))

% Part 8: look at the seasons
% The year is cut into four parts with three months each.
season_1 = sum(rest_kWh(1:3));
season_2 = sum(rest_kWh(4:6));
season_3 = sum(rest_kWh(7:9));
season_4 = sum(rest_kWh(10:12));
fprintf('January to March: %.0f kWh\n', season_1)
fprintf('April to June: %.0f kWh\n', season_2)
fprintf('July to September: %.0f kWh\n', season_3)
fprintf('October to December: %.0f kWh\n', season_4)

% Part 9: how much of the solar energy is used at once?
% Without a battery only 40 percent is used in the moment it is made.
direct_share = 0.40;
used_kWh = direct_share*sum(made_kWh);
sold_kWh = sum(made_kWh) - used_kWh;
bought_kWh = sum(need_kWh) - used_kWh;
fprintf('Used directly: %.0f kWh\n', used_kWh)
fprintf('Sold: %.0f kWh\n', sold_kWh)
fprintf('Bought: %.0f kWh\n', bought_kWh)

% Part 10: the electricity bill
price_buy = 0.19;
price_sell = 0.05;
bill_before = sum(need_kWh)*price_buy;
bill_after = bought_kWh*price_buy - sold_kWh*price_sell;
saving = bill_before - bill_after;
fprintf('Bill without panels: %.0f\n', bill_before)
fprintf('Bill with panels: %.0f\n', bill_after)
fprintf('Saving in one year: %.0f\n', saving)

% Part 11: after how many years is the system paid?
price_panel = 110;
price_inverter = 600;
price_work = 450;
cost = panels*price_panel + price_inverter + price_work;
payback = cost/saving;
fprintf('Cost: %.0f\n', cost)
fprintf('Paid after %.1f years\n', payback)

% Part 12: money after each of the first 10 years
% The panels lose half a percent of their output every year.
year_no = 1:10;
saving_each = saving*(1 - 0.005*(year_no - 1));
money = cumsum(saving_each) - cost;
fprintf('After 1 year: %.0f\n', money(1))
fprintf('After 5 years: %.0f\n', money(5))
fprintf('After 10 years: %.0f\n', money(end))

% Part 13: the same with a battery
% The battery raises the direct share to 75 percent.
battery_cost = 1500;
used_battery = 0.75*sum(made_kWh);
sold_battery = sum(made_kWh) - used_battery;
bought_battery = sum(need_kWh) - used_battery;
bill_battery = bought_battery*price_buy - sold_battery*price_sell;
extra_saving = bill_after - bill_battery;
fprintf('The battery saves %.0f more every year\n', extra_saving)
fprintf('The battery alone is paid after %.1f years\n', battery_cost/extra_saving)

% Part 14: summary
fprintf('Panels: %d\n', panels)
fprintf('Share of the need covered: %.0f percent\n', 100*used_kWh/sum(need_kWh))
fprintf('Paid after %.1f years without a battery\n', payback)
