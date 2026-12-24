% Unit 9: Loops
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Repeat with for
%% line 1100 | for
for k = 1:4, disp(k), end % Shows 1, 2, 3 and 4.
%% line 1110 | for, count down
for k = 10:-5:0, disp(k), end % Counts down: 10, 5, 0.
%% line 0000 | running total
total = 0; % Starts a sum at zero.
%% line 1110 | for, running total
for k = 1:5, total = total + k; end % Adds 1 to 5. The total becomes 15.
%% code 1110 | for, list of values
for speed = [20 40 60]
    fprintf('%d km/h\n', speed)
end
%% code 1110 | for, preallocation
cubes = zeros(1, 4);
for k = 1:4
    cubes(k) = k^3;
end
disp(cubes)
%% code 1211 | for, if, count
% Count the values above the mean
x = [4 9 6 11 5];
average = mean(x);
above = 0;
for k = 1:numel(x)
    if x(k) > average
        above = above + 1;
    end
end
fprintf('%d values above %.1f\n', above, average)
%% lesson | Repeat with while
%% line 0000 | store a number
n = 20; % Stores the start value.
%% line 1110 | while
while n > 3, n = n/2; end % Halves n as long as it is above 3.
%% line 0000 | show a variable
n % Shows 2.5, the first value that is not above 3.
%% line 2220 | while, break
while true, n = n + 1; if n > 6, break, end, end % Leaves the loop as soon as n is above 6.
%% code 1210 | while, count
amount = 1000;
years_n = 0;
while amount < 2000
    amount = amount*1.07;
    years_n = years_n + 1;
end
disp(years_n)
%% code 1211 | for, continue
% Skip bad readings in a loop
readings = [5.2 NaN 4.9 5.4];
total = 0;
used = 0;
for r = readings
    if isnan(r)
        continue
    end
    total = total + r;
    used = used + 1;
end
fprintf('Mean of %d readings: %.2f\n', used, total/used)
%% lesson | Use it: a tank with a pump
%% code 2220 | for, if, and
% Water level in a tank with a pump
% Stage 1: known values in m, s and m3/s
section_m2 = 0.5;
pump_in = 0.004;
leak = 0.001;
dt = 10;

% Stage 2: storage for one hour
steps = 360;
level = zeros(1, steps + 1);
pump_on = true;
starts = 1;

% Stage 3: the pump stops at 1 m and starts again at 0.6 m
for n = 1:steps
    if level(n) > 1
        pump_on = false;
    elseif level(n) < 0.6 && ~pump_on
        pump_on = true;
        starts = starts + 1;
    end
    flow = pump_on*pump_in - leak;
    level(n + 1) = level(n) + flow*dt/section_m2;
end

% Stage 4: report
fprintf('Highest level: %.2f m\n', max(level))
fprintf('The pump started %d times\n', starts)

%% practice
%% line 1100 | for
for k = 1:3, disp(k), end % Shows 1, 2 and 3, one per turn.
%% line 1110 | for, change an element
for j = 1:4, f(j) = j^2; end % Fills f with 1, 4, 9 and 16.
%% line 1210 | while
n = 5;
%>
while n > 1, n = n/2; end % Halves n until it is 1 or less.
%% code 1100 | for, fprintf
for k = 1:3
    fprintf('Step %d\n', k)
end
%% code 1110 | preallocation, for
y = zeros(1, 5);
for k = 1:5
    y(k) = k^2;
end
disp(y)
%% code 1210 | while
level = 0;
while level < 10
    level = level + 4;
end
disp(level)
%% code 1100 | for, running total
% Add the squares from 1 to 10
total = 0;
for k = 1:10
    total = total + k^2;
end
disp(total)
%% code 1211 | for, if, mod
% Even or odd
for k = 1:4
    if mod(k, 2) == 0
        fprintf('%d is even\n', k)
    else
        fprintf('%d is odd\n', k)
    end
end
%% code 1210 | while, count
% Count how many halvings bring 100 below 1
x = 100;
n = 0;
while x >= 1
    x = x/2;
    n = n + 1;
end
fprintf('%d halvings\n', n)
%% code 1111 | for, fprintf
% Table of temperatures
C = 0:10:30;
F = C*9/5 + 32;
for k = 1:numel(C)
    fprintf('%4.0f C = %4.0f F\n', C(k), F(k))
end
%% code 2220 | for, method
% Square root of 2 with Newton's method
x = 1;
for k = 1:5
    x = x - (x^2 - 2)/(2*x);
end
fprintf('%.6f\n', x)
%% code 2211 | for, preallocation, exp
% Cooling of a hot part in small time steps
% Stage 1: known values
T0 = 90;
T_room = 25;
k = 0.1;

% Stage 2: time steps of 0.5 minutes for 40 minutes
dt = 0.5;
t = 0:dt:40;
T = zeros(size(t));
T(1) = T0;

% Stage 3: each value comes from the one before it
for n = 1:numel(t) - 1
    dTdt = -k*(T(n) - T_room);
    T(n+1) = T(n) + dTdt*dt;
end

% Stage 4: compare with the exact solution
exact = T_room + (T0 - T_room)*exp(-k*t);
fprintf('After 40 min: %.1f C\n', T(end))
fprintf('Largest error: %.2f C\n', max(abs(T - exact)))
%% line 1100 | for, list of values
for k = [2 5 9], disp(k), end % Goes through a list of values instead of a range.
%% line 1110 | for, running total
s = 0;
%>
for k = 1:100, s = s + k; end % Adds the numbers from 1 to 100 and gives 5050.
%% line 1110 | for, product
p = 1;
%>
for k = 1:5, p = p*k; end % Multiplies 1 to 5, which gives 120.
%% line 1200 | while
x = 1;
%>
while x < 100, x = 3*x; end % Triples x until it is at least 100 and gives 243.
%% line 2220 | nested for
for r = 1:2, for c = 1:3, T(r, c) = r*c; end, end % A loop inside a loop fills 2 rows and 3 columns.
%% code 1210 | for, times table
for r = 1:3
    fprintf('%4d', r*(1:5))
    fprintf('\n')
end
%% code 2210 | nested for
A = zeros(3);
for r = 1:3
    for c = 1:3
        A(r, c) = 10*r + c;
    end
end
disp(A)
%% code 2220 | while, break, tolerance
x = 1;
while true
    next_x = cos(x);
    if abs(next_x - x) < 1e-6
        break
    end
    x = next_x;
end
disp(x)
%% code 1200 | for, running total
% Save money for a laptop
% Stage 1: the plan
target = 600;
per_month = 45;

% Stage 2: save month by month
saved = 0;
month_no = 0;
while saved < target
    month_no = month_no + 1;
    saved = saved + per_month;
end

% Stage 3: result
fprintf('Ready after %d months\n', month_no)
fprintf('Left over: %d\n', saved - target)
%% block 1220 | for, while, if
% A greenhouse with a heater, simulated minute by minute
% The heater follows a simple rule: on below 18 C, off above 21 C.

% Part 1: known values
heater_W = 1500;
loss_W_per_C = 60;
heat_J_per_C = 200e3;
T_start = 15;
minutes_n = 24*60;

% Part 2: outside temperature, coldest at 4 h and warmest at 16 h
t_h = (0:minutes_n)/60;
T_out = 8 - 6*cos(2*pi*(t_h - 4)/24);

% Part 3: storage and start values
T = zeros(1, minutes_n + 1);
T(1) = T_start;
heater_on = false;
switches = 0;
running_min = 0;

% Part 4: the simulation
for k = 1:minutes_n
    % the thermostat
    if T(k) < 18 && ~heater_on
        heater_on = true;
        switches = switches + 1;
    elseif T(k) > 21 && heater_on
        heater_on = false;
        switches = switches + 1;
    end

    % heat in and heat out during one minute
    heat_W = -loss_W_per_C*(T(k) - T_out(k));
    if heater_on
        heat_W = heat_W + heater_W;
        running_min = running_min + 1;
    end
    T(k + 1) = T(k) + heat_W*60/heat_J_per_C;
end

% Part 5: results
energy_kWh = heater_W*running_min/60/1000;
fprintf('Lowest: %.1f C, highest: %.1f C\n', min(T), max(T))
fprintf('The heater ran %.1f hours\n', running_min/60)
fprintf('It switched %d times\n', switches)
fprintf('Energy: %.1f kWh\n', energy_kWh)

% Part 6: a small table, one row every 4 hours
fprintf('Hour  Outside  Inside\n')
for h = 0:4:24
    k = h*60 + 1;
    fprintf('%4d  %7.1f  %6.1f\n', h, T_out(k), T(k))
end

% Part 7: when is the greenhouse warm for the first time?
k = 1;
while T(k) < 18
    k = k + 1;
end
fprintf('18 C after %d minutes\n', k - 1)
%% block 1211 | feedback control, for, if
% Cruise control of a car
% A controller reads the speed and changes the engine force. This is feedback:
% the result comes back to the input.

% Part 1: the car
mass_kg = 1300;
drag = 0.42;
rolling_N = 180;
force_max = 4000;

% Part 2: the controller
% The first part reacts to the error now, the second to the sum of errors.
Kp = 900;
Ki = 60;
target_ms = 25;

% Part 3: the simulation, 60 seconds in steps of 0.1 s
dt = 0.1;
n = 600;
t = (0:n)*dt;
v = zeros(1, n + 1);
force = zeros(1, n + 1);
v(1) = 20;
sum_e = 0;
for k = 1:n
    % after 30 s a hill of 4 percent begins
    hill_N = 0;
    if t(k) > 30
        hill_N = mass_kg*9.81*0.04;
    end

    % the controller, the engine can only push between 0 and its limit
    e = target_ms - v(k);
    wish = Kp*e + Ki*sum_e;
    F = min(max(wish, 0), force_max);
    if F == wish
        sum_e = sum_e + e*dt;
    end

    % the car
    a = (F - drag*v(k)^2 - rolling_N - hill_N)/mass_kg;
    v(k + 1) = v(k) + a*dt;
    force(k + 1) = F;
end

% Part 4: how good is the controller?
before_hill = t > 20 & t <= 30;
on_hill = t > 30;
fprintf('Speed before the hill: %.2f m/s\n', mean(v(before_hill)))
fprintf('Lowest speed on the hill: %.2f m/s\n', min(v(on_hill)))
fprintf('Speed at the end: %.2f m/s\n', v(end))
fprintf('Force at the end: %.0f N\n', force(end))

% Part 5: the same hill without the sum of errors
v_simple = 25;
for k = 1:n
    F = min(max(Kp*(target_ms - v_simple), 0), force_max);
    a = (F - drag*v_simple^2 - rolling_N - mass_kg*9.81*0.04)/mass_kg;
    v_simple = v_simple + a*dt;
end
fprintf('Without the sum the car stays at %.2f m/s\n', v_simple)
%% project 2222 | nested for, while, tolerance
% Temperature in a metal plate with a hole
% The plate is cut into small squares. Without a heat source, each square has
% the mean temperature of its four neighbours. We repeat this rule until
% nothing changes.

% Part 1: the plate, 41 by 61 points with 5 mm between them
rows = 41;
cols = 61;
step_m = 0.005;
fprintf('Plate: %.0f mm by %.0f mm\n', 1000*(cols - 1)*step_m, 1000*(rows - 1)*step_m)

% Part 2: temperatures at the edges
T_left = 100;
T_right = 20;
T_top = 60;
T_bottom = 20;
T_hole = 5;

% Part 3: the start values, a first guess for the inside
T = 40*ones(rows, cols);
T(1, :) = T_top;
T(end, :) = T_bottom;
T(:, 1) = T_left;
T(:, end) = T_right;

% Part 4: mark the points of a round hole with cold water
hole = false(rows, cols);
hole_row = 21;
hole_col = 40;
hole_points = 6;
for r = 1:rows
    for c = 1:cols
        distance = sqrt((r - hole_row)^2 + (c - hole_col)^2);
        if distance <= hole_points
            hole(r, c) = true;
        end
    end
end
T(hole) = T_hole;
fprintf('%d points belong to the hole\n', sum(hole(:)))

% Part 5: a point may change only if it is inside and not in the hole
can_change = true(rows, cols);
can_change([1 end], :) = false;
can_change(:, [1 end]) = false;
can_change(hole) = false;
fprintf('%d unknown temperatures\n', sum(can_change(:)))

% Part 6: repeat the rule
% The factor makes each step a little larger, which saves many rounds.
speed_up = 1.85;
tolerance = 1e-5;
biggest = 1;
rounds = 0;
while biggest > tolerance
    biggest = 0;
    for r = 2:rows-1
        for c = 2:cols-1
            if ~can_change(r, c)
                continue
            end
            around = (T(r-1, c) + T(r+1, c) + T(r, c-1) + T(r, c+1))/4;
            change = speed_up*(around - T(r, c));
            T(r, c) = T(r, c) + change;
            if abs(change) > biggest
                biggest = abs(change);
            end
        end
    end
    rounds = rounds + 1;
    if rounds > 5000
        error('The temperatures do not settle.')
    end
end
fprintf('Ready after %d rounds\n', rounds)

% Part 7: check the rule at every free point
worst = 0;
for r = 2:rows-1
    for c = 2:cols-1
        if can_change(r, c)
            around = (T(r-1, c) + T(r+1, c) + T(r, c-1) + T(r, c+1))/4;
            worst = max(worst, abs(around - T(r, c)));
        end
    end
end
fprintf('Worst difference from the rule: %.1e C\n', worst)

% Part 8: the temperature must stay between the edge values
lowest = min(T(:));
highest = max(T(:));
fprintf('From %.1f C to %.1f C\n', lowest, highest)

% Part 9: heat that flows into the water, per metre of thickness
% Heat flows from each free point to the hole points beside it.
k_steel = 50;
heat_W = 0;
for r = 2:rows-1
    for c = 2:cols-1
        if ~hole(r, c)
            continue
        end
        for side = 1:4
            switch side
                case 1
                    outside = [r-1 c];
                case 2
                    outside = [r+1 c];
                case 3
                    outside = [r c-1];
                case 4
                    outside = [r c+1];
            end
            if ~hole(outside(1), outside(2))
                heat_W = heat_W + k_steel*(T(outside(1), outside(2)) - T_hole);
            end
        end
    end
end
fprintf('Heat into the water: %.0f W per metre\n', heat_W)

% Part 10: print a small map, every 5th row and every 10th column
for r = 1:5:rows
    for c = 1:10:cols
        fprintf('%6.1f', T(r, c))
    end
    fprintf('\n')
end

% Part 11: how much of the plate is warmer than 50 C?
warm = T > 50 & ~hole;
share_pct = 100*sum(warm(:))/sum(~hole(:));
fprintf('%.0f percent of the metal is warmer than 50 C\n', share_pct)
%% project 1211 | while, if, switch, state
% An elevator that serves five floors
% The program is a machine with states: waiting, moving, doors open.
% In every step of one second it looks at its state and decides what to do.

% Part 1: the building and the calls
% Every row is one person: time of the call, from floor, to floor.
calls = [
    0 1 4
    5 3 1
    8 5 2
    40 2 5
    42 1 3
    90 4 1
    ];
people = size(calls, 1);
floor_m = 3;
speed_ms = 1;
door_s = 4;

% Part 2: start values
position_m = 0;
state = 'waiting';
target = 0;
door_left = 0;
clock_s = 0;
way_m = 0;
stops = 0;
picked_up = zeros(1, people);
arrived = zeros(1, people);
fprintf('Time  Floor  Event\n')

% Part 3: the main loop runs until everybody has arrived
while any(arrived == 0)
    now_floor = position_m/floor_m + 1;

    % Part 4: which floors have work to do?
    wanted = false(1, 5);
    for k = 1:people
        called = calls(k, 1) <= clock_s;
        if called && picked_up(k) == 0
            wanted(calls(k, 2)) = true;
        elseif picked_up(k) > 0 && arrived(k) == 0
            wanted(calls(k, 3)) = true;
        end
    end

    % Part 5: act according to the state
    switch state
        case 'waiting'
            if any(wanted)
                % go to the nearest floor with work
                floors = find(wanted);
                [~, k] = min(abs(floors - now_floor));
                target = floors(k);
                state = 'moving';
            end

        case 'moving'
            gap_m = (target - 1)*floor_m - position_m;
            if abs(gap_m) < 1e-9
                state = 'open';
                door_left = door_s;
                stops = stops + 1;
                fprintf('%4d  %5d  doors open\n', clock_s, target)
            elseif gap_m > 0
                position_m = position_m + speed_ms;
                way_m = way_m + speed_ms;
            else
                position_m = position_m - speed_ms;
                way_m = way_m + speed_ms;
            end

        case 'open'
            % Part 6: people leave first, then others enter
            for k = 1:people
                inside = picked_up(k) > 0 && arrived(k) == 0;
                if inside && calls(k, 3) == target
                    arrived(k) = clock_s;
                    fprintf('%4d  %5d  person %d leaves\n', clock_s, target, k)
                end
                waiting = picked_up(k) == 0 && calls(k, 1) <= clock_s;
                if waiting && calls(k, 2) == target
                    % time 0 means "not yet", so the clock starts at 1 here
                    picked_up(k) = max(clock_s, 1);
                    fprintf('%4d  %5d  person %d enters\n', clock_s, target, k)
                end
            end
            door_left = door_left - 1;
            if door_left == 0
                state = 'waiting';
            end
    end

    % Part 7: next second, with an emergency exit for the program
    clock_s = clock_s + 1;
    if clock_s > 1000
        error('The elevator does not finish its work.')
    end
end

% Part 8: how long did the people wait and ride?
wait_s = zeros(1, people);
ride_s = zeros(1, people);
for k = 1:people
    wait_s(k) = picked_up(k) - calls(k, 1);
    ride_s(k) = arrived(k) - picked_up(k);
    fprintf('Person %d: waited %d s, rode %d s\n', k, wait_s(k), ride_s(k))
end

% Part 9: summary
fprintf('Mean waiting time: %.1f s\n', mean(wait_s))
fprintf('Longest waiting time: %d s\n', max(wait_s))
fprintf('Way of the cabin: %d m, stops: %d\n', way_m, stops)
if max(wait_s) > 60
    disp('Somebody waited more than one minute.')
else
    disp('Nobody waited more than one minute.')
end
