% Unit 7: Logic
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | True and false
%% line 0000 | store a number
x = 7; % Stores a number to compare.
%% line 0100 | greater than
x > 5 % Gives 1, which means true.
%% line 1100 | equal
x == 10 % Gives 0, which means false. One sign stores, two signs compare.
%% line 1110 | and
x > 5 && x < 10 % Gives 1, because both comparisons are true.
%% code 1110 | or, not
x < 0 || x > 5
~(x == 7)
%% code 1101 | strcmp
grade = 'S235';
same = strcmp(grade, 'S355')
%% code 1110 | and
% Is the pressure in the safe range?
pressure_bar = 6.2;
safe = pressure_bar >= 2 && pressure_bar <= 8;
fprintf('Safe: %d\n', safe)
%% lesson | Choosing elements with tests
%% line 0000 | row vector
t = [18 25 31 22 35]; % Stores five temperatures.
%% line 1100 | greater than
t > 24 % Tests each value and gives a list of ones and zeros.
%% line 1110 | logical indexing
t(t > 24) % Keeps only the values where the test is true.
%% line 1101 | find
find(t > 24) % Gives their positions: 2, 3 and 5.
%% code 1111 | count, any, all
sum(t > 24)
any(t > 40)
all(t > 10)
%% code 1211 | logical indexing, change elements
% Limit the temperatures to 30
too_hot = t > 30;
t(too_hot) = 30;
disp(t)
fprintf('%d values changed\n', sum(too_hot))
%% lesson | Use it: quality control
%% code 1211 | isnan, and, find
% Check the diameters of eight shafts
% Stage 1: measured diameters and the allowed limits
d_mm = [20.02 19.97 20.08 20.00 19.91 20.04 NaN 19.99];
low_mm = 19.95;
high_mm = 20.05;

% Stage 2: remove missing readings
d_mm = d_mm(~isnan(d_mm));

% Stage 3: test each shaft
good = d_mm >= low_mm & d_mm <= high_mm;
too_big = find(d_mm > high_mm);
too_small = find(d_mm < low_mm);

% Stage 4: report
fprintf('%d of %d shafts are good\n', sum(good), numel(d_mm))
fprintf('Too big: %d, too small: %d\n', numel(too_big), numel(too_small))

%% practice
%% line 1100 | equal
n = 5;
%>
same = (n == 5); % Tests if n is equal to 5. One = stores, two compare.
%% line 1100 | not equal
n = 5;
%>
other = (n ~= 5); % Tests if n is different from 5.
%% line 1100 | not
closed = ~true; % Turns true into false.
%% line 1110 | and
n = 5;
%>
ok = (n > 0) && (n < 10); % True only if both tests are true.
%% line 1110 | or
n = 5;
%>
outside = (n < 0) || (n > 10); % True if at least one test is true.
%% line 1101 | isempty, not
w = [1 2 3 4 5 6];
%>
ready = ~isempty(w); % True if w contains at least one element.
%% line 1110 | logical indexing
w = [1 2 3 4 5 6];
%>
big = w(w > 3); % Keeps only the values above 3.
%% line 1101 | find
w = [1 2 3 4 5 6];
%>
place = find(w >= 4); % Gives the positions of the values from 4 up.
%% line 1101 | any
w = [1 2 3 4 5 6];
%>
hit = any(w > 5); % True if at least one value is above 5.
%% line 1101 | all
w = [1 2 3 4 5 6];
%>
good = all(w > 0); % True if every value is positive.
%% line 2210 | and, or
w = [1 2 3 4 5 6];
%>
edges = (w < 2) | (w > 5); % Tests each value. Lists need | in place of ||.
%% line 2220 | logical indexing, or
w = [1 2 3 4 5 6];
%>
pick = w(w == 1 | w == 6); % Keeps the values that are 1 or 6.
%% line 2220 | count, and
w = [1 2 3 4 5 6];
%>
middle = sum(w > 2 & w < 5); % Counts the values between 2 and 5.
%% line 2211 | tolerance
same = abs(0.1 + 0.2 - 0.3) < 1e-9; % Compares decimals with a small tolerance.
%% code 1111 | find, and
temperature_C = [28 33 35 31];
humidity = [70 55 80 50];
hot_dry = find(temperature_C > 30 & humidity < 60)
%% code 1210 | logical indexing
stress_MPa = [120 260 180 310];
limit_MPa = 250;
too_high = stress_MPa(stress_MPa > limit_MPa)
%% code 1110 | logical indexing, delete elements
% Delete sensor errors above 10
x = [2 3 99 4 3 87 5];
bad = x > 10;
x(bad) = [];
disp(x)
%% code 1111 | isnan, median
% Remove bad temperature readings
raw = [20.1 20.4 95.0 20.3 NaN 20.6];
typical = median(raw(~isnan(raw)));
good = abs(raw - typical) < 5;
clean = raw(good);
fprintf('Kept %d of %d readings\n', numel(clean), numel(raw))
fprintf('Mean: %.2f C\n', mean(clean))
%% code 1110 | equal, count
answers = [2 4 4 1 3];
correct = [2 4 3 1 3];
score = sum(answers == correct)
%% code 1111 | find, isempty
speeds = [40 52 47];
too_fast = find(speeds > 60);
none = isempty(too_fast)
%% code 1210 | logical indexing
force_N = [10 20 30 40];
stretch_mm = [2 4 6.1 9.5];
straight_part = force_N(stretch_mm < 7)
%% code 1211 | ismember, not
needed = [4 7 9];
in_stock = [2 4 6 9];
found = ismember(needed, in_stock)
to_order = needed(~found)
%% code 1211 | and, find
% Days that were hot and dry
temperature_C = [33 29 35 31 36];
rain_mm = [0 5 2 0 0];
good_days = temperature_C > 30 & rain_mm == 0;
fprintf('%d days\n', sum(good_days))
disp(find(good_days))
%% code 2222 | find, sign change
% Find where a curve crosses zero
x = 0:0.5:6;
y = cos(x);
k = find(y(1:end-1).*y(2:end) < 0);
fprintf('Between x = %.1f and x = %.1f\n', [x(k); x(k + 1)])
%% code 1211 | find, exp
% First moment above 80 percent of the final value
t = 0:0.1:10;
y = 1 - exp(-t/2);
k = find(y > 0.8, 1);
fprintf('After %.1f s\n', t(k))
%% code 2221 | median, logical indexing
% Clean a force signal
% Stage 1: readings every 0.1 s, with two sensor errors
force_N = [5.1 5.3 5.2 48.0 5.6 5.5 5.9 -30.0 6.1 6.0];
t = (0:numel(force_N) - 1)*0.1;

% Stage 2: compare each reading with the median
distance_N = abs(force_N - median(force_N));
good = distance_N < 3;

% Stage 3: keep the good readings and their times
t_good = t(good);
force_good = force_N(good);

% Stage 4: results
fprintf('Removed %d readings\n', sum(~good))
fprintf('Error at %.1f s\n', t(~good))
fprintf('Mean force: %.2f N\n', mean(force_good))
fprintf('Last good reading at %.1f s\n', t_good(end))
%% block 1211 | logical indexing, find, isnan
% Quality control of a batch of springs
% Each spring has a measured length and a measured stiffness.

% Part 1: the measurements, NaN means that the sensor failed
length_mm = [50.1 49.8 50.0 51.2 50.3 NaN 49.9 50.2 48.7 50.0 50.4 49.6];
k_Nmm = [2.01 1.98 2.05 2.00 2.31 2.02 1.97 NaN 2.03 1.99 2.06 1.72];
n = numel(length_mm);
fprintf('%d springs\n', n)

% Part 2: the limits
length_min = 49.5;
length_max = 50.5;
k_min = 1.85;
k_max = 2.15;

% Part 3: find springs with missing data
missing_data = isnan(length_mm) | isnan(k_Nmm);
fprintf('Measure again: spring %d\n', find(missing_data))

% Part 4: test the length and the stiffness
% A comparison with NaN is always false.
length_ok = length_mm >= length_min & length_mm <= length_max;
k_ok = k_Nmm >= k_min & k_Nmm <= k_max;
good = length_ok & k_ok;
fprintf('%d springs are good\n', sum(good))

% Part 5: why did the others fail?
wrong_length = ~length_ok & ~missing_data;
wrong_k = ~k_ok & ~missing_data;
fprintf('Wrong length: spring %d\n', find(wrong_length))
fprintf('Wrong stiffness: spring %d\n', find(wrong_k))
both_wrong = any(wrong_length & wrong_k);
fprintf('A spring with both faults: %d\n', both_wrong)

% Part 6: describe the good springs only
fprintf('Mean length: %.2f mm\n', mean(length_mm(good)))
fprintf('Mean stiffness: %.3f N/mm\n', mean(k_Nmm(good)))

% Part 7: choose the two springs that are closest to 2 N/mm
distance = abs(k_Nmm - 2);
distance(~good) = 1000;
[~, order_k] = sort(distance);
best_two = order_k(1:2);
fprintf('Use spring %d\n', best_two)

% Part 8: accept or reject the batch
tested = sum(~missing_data);
good_pct = 100*sum(good)/tested;
accepted = good_pct >= 90;
fprintf('%.0f percent good, accepted: %d\n', good_pct, accepted)
