% Unit 12: Working with data
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Cells and structures
%% line 1100 | cell array
parts = {'bolt', 40, 'nut', 35}; % Stores text and numbers together in curly brackets.
%% line 1100 | cell array
parts{1} % Shows the content of the first cell.
%% line 1100 | structure
motor.name = 'M1'; % Creates a structure with the field name.
%% line 0100 | structure
motor.power_kW = 2.2; % Adds a second field.
%% code 0100 | structure
motor.speed_rpm = 1450;
disp(motor)
%% code 1220 | list of structures
motor(2).name = 'M2';
motor(2).power_kW = 4;
total_kW = sum([motor.power_kW])
%% code 1221 | list of structures, for
% Print the power of every motor
for k = 1:numel(motor)
    fprintf('%s: %.1f kW\n', motor(k).name, motor(k).power_kW)
end
%% lesson | Sorting and counting
%% line 0000 | row vector
marks = [12 15 9 15 12 15]; % Stores six marks.
%% line 0101 | sort
sort(marks, 'descend') % Shows the marks from high to low.
%% line 1101 | unique
unique(marks) % Shows each different mark once: 9, 12 and 15.
%% line 1111 | min
[~, first] = min(marks); % Gives the position of the lowest mark, here 3.
%% code 2222 | unique, accumarray
[values, ~, group] = unique(marks);
how_often = accumarray(group(:), 1)'
%% code 1221 | sort, cell array
% Rank students by their marks
student = {'Dara', 'Sok', 'Mealea'};
mark = [14 17 12];
[sorted, place] = sort(mark, 'descend');
for k = 1:numel(mark)
    fprintf('%d. %s: %d\n', k, student{place(k)}, sorted(k))
end
%% lesson | Use it: an order list
%% code 2222 | list of structures, find
% Order list for a workshop
% Stage 1: one structure per part
part(1) = struct('name', 'bolt', 'stock', 40, 'needed', 100, 'price', 0.15);
part(2) = struct('name', 'bearing', 'stock', 12, 'needed', 8, 'price', 4.50);
part(3) = struct('name', 'belt', 'stock', 1, 'needed', 3, 'price', 7.20);

% Stage 2: how many are missing
to_buy = max([part.needed] - [part.stock], 0);

% Stage 3: print only the parts to order
for k = find(to_buy)
    fprintf('Order %d x %s\n', to_buy(k), part(k).name)
end

% Stage 4: total price
cost = sum(to_buy.*[part.price]);
fprintf('Total: %.2f\n', cost)

%% practice
%% line 1110 | cell array
c = {'steel', 210e9, 0.3}; % Stores text and numbers together in a cell array.
%% line 1110 | cell array
c = {'steel', 7850};
%>
rho = c{2}; % Curly brackets take the content out of the second cell.
%% line 1110 | cell array, numel
n = numel({'bolt', 'nut', 'washer'}); % Counts the cells and gives 3.
%% line 1100 | structure
rod.length = 2.5; % Creates a structure named rod with the field length.
%% line 1100 | structure
beam.h = 0.3;
%>
h = beam.h; % Reads the field h of the structure beam.
%% code 1110 | structure
part.name = 'shaft';
part.mass_kg = 1.8;
fprintf('%s: %.1f kg\n', part.name, part.mass_kg)
%% code 1211 | cell array, for
% Number and name of each part
parts = {'bolt', 'nut', 'washer'};
for k = 1:numel(parts)
    fprintf('%d: %s\n', k, parts{k})
end
%% code 2211 R2017a | table, logical indexing
% A table of three test bars
sample = ["A"; "B"; "C"];
force_kN = [12.1; 11.8; 12.6];
T = table(sample, force_kN);
strong = T(T.force_kN > 12, :);
disp(strong)
%% line 1101 | structure, isfield
beam.h = 0.3;
%>
known = isfield(beam, 'h'); % Tests if the structure has the field h.
%% line 1212 | structure, fieldnames
names = fieldnames(struct('a', 1, 'b', 2)); % Lists the field names of a structure: a and b.
%% line 1211 | sort
[sorted, place] = sort([7 2 9]); % Sorts and keeps the old positions: 2, 1 and 3.
%% line 2222 | unique
[values, ~, group] = unique([5 3 5]); % Gives 3 and 5, and which of them each element has.
%% line 1111 | strsplit
words = strsplit('12;7;9', ';'); % Cuts the text at each semicolon into three cells.
%% line 1211 | cell array, str2double
numbers = str2double({'12', '7.5', 'x'}); % Turns text into numbers. Text that is no number becomes NaN.
%% line 1212 | cellfun
long = cellfun(@numel, {'bolt', 'nut'}) > 3; % Tests for each cell if the word has more than 3 letters.
%% code 1111 | cellfun
words = {'bolt', 'nut', 'washer'};
letters = cellfun(@numel, words)
%% code 1211 | strsplit, str2double
row = '21.5,22.1,20.9';
values = str2double(strsplit(row, ','));
average = mean(values)
%% code 1220 | cell array, add an element
tasks = {'cut', 'drill'};
tasks{end + 1} = 'paint';
tasks(1) = [];
disp(tasks)
%% code 2222 | accumarray, mean
machine = [1 2 1 2 1];
time_min = [5 8 7 9 6];
average_min = accumarray(machine', time_min', [], @mean)'
%% code 0100 | structure
bolt.d_mm = 8;
bolt.price = 0.15;
disp(bolt.price*100)
%% code 1221 | strsplit, for
% Read numbers from lines of text
rows = {'A 12.5', 'B 9.8', 'C 14.1'};
values = zeros(1, 3);
for k = 1:3
    words = strsplit(rows{k});
    values(k) = str2double(words{2});
end
fprintf('Largest: %.1f\n', max(values))
%% code 1201 | movmean
% Smooth a noisy signal with a moving average
x = [4 6 5 9 7 8 6];
smooth_x = movmean(x, 3);
fprintf('%.2f\n', smooth_x)
%% code 1211 R2013b | table, logical indexing
% Slow jobs of two machines, from a table
machine = [1; 2; 1; 2];
time_min = [5; 8; 7; 9];
T = table(machine, time_min);
slow = T(T.time_min > 6, :);
fprintf('%d slow jobs\n', size(slow, 1))
%% code 0100 | structure
% Describe one beam with a structure
beam.length_m = 4;
beam.mass_kg = 62;
fprintf('%.1f kg per metre\n', beam.mass_kg/beam.length_m)
%% code 2212 | accumarray, sort
% Fuel use of three cars
% Stage 1: trips, each with the car number, distance and fuel
car = [1 2 1 3 2 3 1];
distance_km = [120 80 200 150 60 90 40];
fuel_L = [7.1 6.0 11.5 13.2 4.7 8.1 2.6];

% Stage 2: add up the trips of each car
km = accumarray(car', distance_km');
litres = accumarray(car', fuel_L');

% Stage 3: litres per 100 km, best car first
use = 100*litres./km;
[use, place] = sort(use);

% Stage 4: report
for k = 1:numel(use)
    fprintf('Car %d: %.1f L/100 km\n', place(k), use(k))
end
%% block 2222 | list of structures, accumarray, strsplit
% Maintenance log of a workshop
% Each row of the log is one text: machine, type of work, hours, cost.

% Part 1: the log
rows = {
    'lathe;oil;0.5;12'
    'mill;bearing;3.0;85'
    'lathe;belt;1.5;30'
    'drill;oil;0.3;8'
    'mill;oil;0.5;12'
    'press;seal;2.0;40'
    'lathe;bearing;3.5;90'
    'mill;belt;1.0;28'
    };

% Part 2: cut every row into its four parts
n = numel(rows);
machine = cell(1, n);
work = cell(1, n);
hours_n = zeros(1, n);
cost = zeros(1, n);
for k = 1:n
    piece = strsplit(rows{k}, ';');
    machine{k} = piece{1};
    work{k} = piece{2};
    hours_n(k) = str2double(piece{3});
    cost(k) = str2double(piece{4});
end
fprintf('%d entries, total cost %d\n', n, sum(cost))

% Part 3: add up the entries of each machine
[machine_names, ~, id] = unique(machine);
total_h = accumarray(id(:), hours_n(:));
total_cost = accumarray(id(:), cost(:));
visits = accumarray(id(:), 1);

% Part 4: store the result as a list of structures
report = struct('name', machine_names);
for k = 1:numel(report)
    report(k).total_h = total_h(k);
    report(k).cost = total_cost(k);
    report(k).visits = visits(k);
end

% Part 5: print the machines, the most expensive one first
[~, place] = sort([report.cost], 'descend');
fprintf('%-8s %6s %6s %6s\n', 'Machine', 'Visits', 'Hours', 'Cost')
for k = place
    r = report(k);
    fprintf('%-8s %6d %6.1f %6d\n', r.name, r.visits, r.total_h, r.cost)
end

% Part 6: which work do we do most often?
[work_names, ~, id] = unique(work);
how_often = accumarray(id(:), 1);
[most, k] = max(how_often);
fprintf('Most frequent work: %s, %d times\n', work_names{k}, most)

% Part 7: machines that cost more than the average
limit = mean([report.cost]);
for k = 1:numel(report)
    if report(k).cost > limit
        fprintf('Check the %s: %d is above %.1f\n', report(k).name, report(k).cost, limit)
    end
end
%% project 2222 | list of structures, accumarray, sort, function
% Energy report of a building
% The data covers four weeks with one value per hour and room. The program
% finds the largest users, wasted energy at night and unusual days.

% Part 1: the rooms
room = struct('name', {'workshop', 'office', 'server', 'kitchen'}, 'area_m2', {120, 60, 15, 25});
rooms_n = numel(room);
days_n = 28;
hours_n = 24*days_n;

% Part 2: make the data (simulated), one row per hour, one column per room
hour_of = mod((0:hours_n-1)', 24);
day_of = floor((0:hours_n-1)'/24) + 1;
weekday_of = mod(day_of - 1, 7) + 1;
working = weekday_of <= 5 & hour_of >= 8 & hour_of < 18;
noon = weekday_of <= 5 & hour_of >= 11 & hour_of < 14;
use_kWh = zeros(hours_n, rooms_n);
use_kWh(:, 1) = 1.5 + 14*working;
use_kWh(:, 2) = 0.4 + 3*working;
use_kWh(:, 3) = 2.8;
use_kWh(:, 4) = 0.3 + 6*noon;

% Part 3: three events that the report must find
% The workshop forgot a machine on day 10, the office its heater on day 13,
% and the meter of the kitchen failed on day 20.
night_10 = day_of == 10 & hour_of >= 18;
use_kWh(night_10, 1) = use_kWh(night_10, 1) + 9;
use_kWh(day_of == 13, 2) = 3.4;
use_kWh(day_of == 20, 4) = NaN;

% Part 4: repair missing values with the same hour one week earlier
missing = isnan(use_kWh);
for r = 1:rooms_n
    for h = find(missing(:, r))'
        use_kWh(h, r) = use_kWh(h - 7*24, r);
    end
end
fprintf('Repaired %d values\n', sum(missing(:)))

% Part 5: total of each room
total = sum(use_kWh);
[~, place] = sort(total, 'descend');
fprintf('%-10s %9s %9s %7s\n', 'Room', 'kWh', 'kWh/m2', 'Share')
for r = place
    room(r).total = total(r);
    room(r).per_m2 = total(r)/room(r).area_m2;
    share_pct = 100*total(r)/sum(total);
    fprintf('%-10s %9.0f %9.1f %6.0f%%\n', room(r).name, room(r).total, room(r).per_m2, share_pct)
end

% Part 6: energy per day and room
per_day = zeros(days_n, rooms_n);
for r = 1:rooms_n
    per_day(:, r) = accumarray(day_of, use_kWh(:, r));
end
[top_kWh, top_day] = max(sum(per_day, 2));
fprintf('Highest day: %d with %.0f kWh\n', top_day, top_kWh)

% Part 7: the typical week, mean of each weekday
day_names = {'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'};
weekday_of_day = mod((1:days_n)' - 1, 7) + 1;
typical = zeros(7, rooms_n);
for r = 1:rooms_n
    typical(:, r) = accumarray(weekday_of_day, per_day(:, r), [7 1], @median);
end
for d = 1:7
    fprintf('%s %6.0f kWh\n', day_names{d}, sum(typical(d, :)))
end

% Part 8: days that are far from the typical day
events = find_events(per_day, typical, weekday_of_day, 10);
for k = 1:numel(events)
    e = events(k);
    fprintf('Day %d, %s: %+.0f kWh\n', e.day, room(e.room).name, e.extra)
end

% Part 9: energy outside the working hours
idle = ~working;
idle_kWh = sum(use_kWh(idle, :));
for r = 1:rooms_n
    fprintf('%-10s %3.0f%% outside working hours\n', room(r).name, 100*idle_kWh(r)/total(r))
end

% Part 10: what does it cost?
price_day = 0.20;
price_night = 0.12;
cheap = hour_of >= 22 | hour_of < 6;
price = price_day*ones(hours_n, 1);
price(cheap) = price_night;
cost = price'*use_kWh;
fprintf('Four weeks cost %.2f\n', sum(cost))
[~, r] = max(cost);
fprintf('Most expensive: %s, %.2f\n', room(r).name, cost(r))

% Part 11: how much would a better night save?
% The workshop could go down from 1.5 to 0.5 kWh per hour at night.
night_h = sum(idle);
saved = sum(price(idle))*(1.5 - 0.5);
fprintf('Saving in the workshop: %.2f in %d hours\n', saved, night_h)

% Part 12: graphs
subplot(2, 1, 1)
bar(per_day, 'stacked')
xlabel('Day')
ylabel('Energy (kWh)')
legend({room.name})
subplot(2, 1, 2)
profile = accumarray(hour_of + 1, sum(use_kWh, 2))/days_n;
plot(0:23, profile, 'b-o')
grid on
xlabel('Hour')
ylabel('Mean use (kWh)')

% Part 13: the function

function events = find_events(per_day, typical, weekday_of_day, limit)
    % Lists every day and room that differs by more than the limit
    events = struct('day', {}, 'room', {}, 'extra', {});
    [days_n, rooms_n] = size(per_day);
    for d = 1:days_n
        for r = 1:rooms_n
            extra = per_day(d, r) - typical(weekday_of_day(d), r);
            if abs(extra) > limit
                events(end + 1) = struct('day', d, 'room', r, 'extra', extra);
            end
        end
    end
end
