% Unit 15: Statistics and signals
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Describing data
%% line 0000 | row vector
d_mm = [20.1 19.8 20.3 20.0 19.9 20.2]; % Stores six measured diameters.
%% line 0101 | mean
mean(d_mm) % Shows the average, 20.05.
%% line 0101 | std
std(d_mm) % Shows how much the values spread around the average.
%% line 0101 | max, min
max(d_mm) - min(d_mm) % Shows the distance from smallest to largest, 0.5.
%% code 1211 | uncertainty of a mean
n = numel(d_mm);
uncertainty = std(d_mm)/sqrt(n)
%% code 1111 | randn
rng(5)
x = 100 + 15*randn(1, 1000);
average = mean(x)
%% code 1221 | std, logical values
% How many values lie within one standard deviation?
near = abs(x - mean(x)) < std(x);
share_pct = 100*mean(near);
fprintf('%.1f percent\n', share_pct)
%% lesson | Signals
%% line 1000 | samples per second
fs = 100; % Takes 100 samples per second.
%% line 1210 | sample times
t = 0:1/fs:1-1/fs; % Makes the times of one second.
%% line 1100 | sine wave
x = sin(2*pi*5*t); % Makes a wave with 5 cycles per second.
%% line 2202 | fft
X = abs(fft(x)); % Finds how strong each frequency is.
%% code 0101 | plot, axis labels
plot(t, x)
xlabel('Time (s)')
ylabel('Signal')
%% code 2222 | fft, plot
% Draw the strength of each frequency
f = 0:fs/2-1;
plot(f, 2*X(1:fs/2)/numel(x))
grid on
xlabel('Frequency (Hz)')
ylabel('Amplitude')
%% lesson | Use it: a fault in a motor
%% code 2222 | fft, logical indexing
% Find a fault in a motor from its vibration
% Stage 1: the signal (simulated): turning speed, bad bearing and noise
rng(2)
fs = 1000;
t = 0:1/fs:2-1/fs;
x = 1.5*sin(2*pi*25*t) + 0.6*sin(2*pi*120*t) + 0.3*randn(size(t));

% Stage 2: strength of each frequency
N = numel(x);
amplitude = 2*abs(fft(x))/N;
f = (0:N-1)*fs/N;

% Stage 3: look only above the turning speed
high = f > 40 & f < fs/2;
f_high = f(high);
[strongest, place] = max(amplitude(high));

% Stage 4: report
fprintf('Fault at %.1f Hz, amplitude %.2f\n', f_high(place), strongest)

% Stage 5: graph
shown = f < fs/2;
plot(f(shown), amplitude(shown))
grid on
xlabel('Frequency (Hz)')
ylabel('Amplitude')

%% practice
%% code 2222 | fft, max
% Find the frequency in a signal
rate_Hz = 200;
t = 0:1/rate_Hz:1-1/rate_Hz;
signal = 2*sin(2*pi*12*t) + 0.5*sin(2*pi*40*t);
size_f = abs(fft(signal));
[~, place] = max(size_f(1:end/2));
fprintf('Strongest: %d Hz\n', place - 1)
%% code 2211 | rand, for, backslash
% Period of a variable star
% Stage 1: make the observations (simulated)
rng(1)
time_d = sort(60*rand(1, 80));
brightness = 10 + 0.8*sin(2*pi*time_d/7.3) + 0.1*randn(1, 80);
brightness([12 40]) = [99 NaN];

% Stage 2: remove impossible readings
good = brightness > 0 & brightness < 20;
time_d = time_d(good);
brightness = brightness(good);

% Stage 3: test many periods
trial = 2:0.01:15;
misfit = zeros(size(trial));
for k = 1:numel(trial)
    w = 2*pi/trial(k);
    X = [ones(numel(time_d), 1), sin(w*time_d'), cos(w*time_d')];
    misfit(k) = norm(brightness' - X*(X\brightness'));
end

% Stage 4: choose the best period
[~, best] = min(misfit);
period = trial(best);
fprintf('Period: %.2f days from %d readings\n', period, numel(time_d))

% Stage 5: draw one cycle
phase = mod(time_d/period, 1);
plot(phase, brightness, 'o')
xlabel('Phase'), ylabel('Brightness'), grid on
%% line 0101 | rand
r = rand(1, 5); % Makes five random numbers between 0 and 1.
%% line 1101 | randi
rolls = randi(6, 1, 10); % Makes ten random whole numbers from 1 to 6, like rolling a die.
%% line 1211 | randn
z = 50 + 5*randn(1, 200); % Makes 200 values around 50 with a spread of 5.
%% line 1100 | rng
rng(1) % Starts the random numbers at a fixed point, so results repeat.
%% line 0101 | median
x = [3 5 4 8 5 6];
%>
m = median(x); % Sorts the values and takes the middle, here 5.
%% line 1101 | var
x = [3 5 4 8 5 6];
%>
v = var(x); % Calculates the variance, the square of the standard deviation.
%% line 0101 | mode
x = [3 5 4 8 5 6];
%>
most = mode(x); % Gives the value that appears most often, here 5.
%% line 2221 | mean, std
x = [3 5 4 8 5 6];
%>
z = (x - mean(x))/std(x); % Shifts and scales the values to mean 0 and standard deviation 1.
%% line 2212 | corrcoef
c = corrcoef([1 2 3 4], [2 4 5 9]); % Measures how closely two lists follow a straight line.
%% line 2220 | fft frequencies
N = 100; fs = 200;
%>
f = (0:N-1)*fs/N; % Gives the frequency in Hz that belongs to each fft value.
%% line 0101 | randperm
seats = randperm(5); % Puts the numbers 1 to 5 in random order.
%% code 1111 | randi, count
rolls = randi(6, 1, 600);
sixes = sum(rolls == 6);
share_six = sixes/600
%% code 1211 | mean, std
x = [9.7 10.1 9.9 10.3 10.0];
spread = std(x);
limits = mean(x) + [-2 2]*spread
%% code 2221 | rand, estimate of pi
rng(3)
p = rand(2, 10000);
inside = sum(p.^2) < 1;
pi_value = 4*mean(inside)
%% code 2212 | conv
x = [1 5 2 8 3 7];
weights = ones(1, 3)/3;
smoothed = conv(x, weights, 'valid')
%% code 1111 | sort, middle value
waits_min = [3 8 5 12 4 7 6];
sorted = sort(waits_min);
middle = sorted((end + 1)/2)
%% code 0101 | mean, std
% Compare two machines
A_mm = [10.1 9.9 10.0 10.2];
B_mm = [10.6 9.5 10.3 9.8];
fprintf('A: %.2f, spread %.2f\n', mean(A_mm), std(A_mm))
fprintf('B: %.2f, spread %.2f\n', mean(B_mm), std(B_mm))
%% code 1211 R2014b | histogram, randn
% Distribution of 1000 measurements
x = 20 + 0.1*randn(1, 1000);
histogram(x, 20)
xlabel('Diameter (mm)')
ylabel('Number of parts')
%% code 2221 | rand, cumsum
% Random walk of 100 steps
rng(4)
steps = 2*(rand(1, 100) > 0.5) - 1;
position = cumsum(steps);
plot(0:100, [0 position])
grid on
fprintf('Final position: %d\n', position(end))
%% code 1221 | randn, simulation
% Will a shaft fit its hole? 10000 random pairs
rng(6)
shaft_mm = 19.98 + 0.01*randn(1, 10000);
hole_mm = 20.01 + 0.01*randn(1, 10000);
gap_mm = hole_mm - shaft_mm;
fprintf('%.1f percent do not fit\n', 100*mean(gap_mm < 0))
%% code 2222 | fft, ifft
% Remove fast noise from a slow signal
t = (0:199)/100;
slow = sin(2*pi*2*t);
x = slow + 0.4*sin(2*pi*30*t);
X = fft(x);
f = (0:199)*100/200;
X(f > 10 & f < 90) = 0;
clean = real(ifft(X));
fprintf('Largest error: %.3f\n', max(abs(clean - slow)))
%% block 2222 | fft, std, for, logical indexing
% Vibration check of three machines
% Each signal is simulated: a turning speed, sometimes a fault, and noise.

% Part 1: settings
rng(10)
fs = 1000;
N = 2000;
t = (0:N-1)/fs;
turning_Hz = [25 30 48];
fault_Hz = [140 210 170];
fault_size = [0.05 0.9 0.4];
names = {'pump', 'fan', 'saw'};

% Part 2: make the signals, one row per machine
x = zeros(3, N);
for m = 1:3
    turning = 1.2*sin(2*pi*turning_Hz(m)*t);
    fault = fault_size(m)*sin(2*pi*fault_Hz(m)*t);
    x(m, :) = turning + fault + 0.3*randn(1, N);
end

% Part 3: frequencies from 0 to half the sampling rate
f = (0:N/2-1)*fs/N;
spectrum = zeros(3, N/2);
for m = 1:3
    X = abs(fft(x(m, :)))/N;
    spectrum(m, :) = 2*X(1:N/2);
end

% Part 4: find the turning speed and the strongest other frequency
for m = 1:3
    s = spectrum(m, :);
    [~, k] = max(s);
    f_main = f(k);
    other = s;
    other(abs(f - f_main) < 5) = 0;
    [size_2, k] = max(other);
    fprintf('%s: turns at %.1f Hz, second %.1f Hz, size %.2f\n', names{m}, f_main, f(k), size_2)
end

% Part 5: how strong is the noise between the peaks?
quiet = f > 300 & f < 450;
noise_level = mean(spectrum(:, quiet), 2);
fprintf('Noise level: %.4f\n', noise_level)

% Part 6: a warning needs a peak far above the noise
for m = 1:3
    above = f > 100 & spectrum(m, :) > 15*noise_level(m);
    if any(above)
        fprintf('%s: check the bearing, %.0f Hz\n', names{m}, f(find(above, 1)))
    else
        fprintf('%s: no fault found\n', names{m})
    end
end

% Part 7: strength of the whole vibration
rms_x = sqrt(mean(x.^2, 2));
[~, order_m] = sort(rms_x, 'descend');
fprintf('Strongest vibration: %s\n', names{order_m(1)})

% Part 8: graphs
for m = 1:3
    subplot(3, 1, m)
    plot(f, spectrum(m, :))
    ylabel(names{m})
    grid on
end
xlabel('Frequency (Hz)')
%% block 2222 | machine learning, neural network, for
% A small neural network learns a curve
% It has one input, one layer with 8 neurons and one output.

% Part 1: 60 noisy points of a curve that the network does not know
rng(1)
x = linspace(-1, 1, 60);
y = sin(3*x) + 0.05*randn(1, 60);

% Part 2: start with random weights
neurons = 8;
W1 = 2*randn(neurons, 1);
b1 = randn(neurons, 1);
W2 = 0.5*randn(1, neurons);
b2 = 0;

% Part 3: learning
step = 0.1;
rounds = 4000;
misfit = zeros(1, rounds);
for r = 1:rounds
    % forward: from the input to the output
    h = tanh(W1*x + b1);
    guess = W2*h + b2;
    e = guess - y;
    misfit(r) = mean(e.^2);

    % backward: how does the error change with each weight?
    d2 = 2*e/numel(x);
    dW2 = d2*h';
    db2 = sum(d2);
    d1 = (W2'*d2).*(1 - h.^2);
    dW1 = d1*x';
    db1 = sum(d1, 2);

    % a small step against the error
    W1 = W1 - step*dW1;
    b1 = b1 - step*db1;
    W2 = W2 - step*dW2;
    b2 = b2 - step*db2;
end
fprintf('Error at the start: %.3f, at the end: %.4f\n', misfit(1), misfit(end))

% Part 4: ask the network for values between the known points
x_new = [-0.75 -0.2 0.33 0.9];
answer = W2*tanh(W1*x_new + b1) + b2;
for k = 1:numel(x_new)
    fprintf('x = %5.2f: network %6.3f, real %6.3f\n', x_new(k), answer(k), sin(3*x_new(k)))
end

% Part 5: outside the known points the answer is only a guess
far = W2*tanh(W1*2 + b1) + b2;
fprintf('x = 2: network %.2f, real %.2f\n', far, sin(6))

% Part 6: graphs
subplot(1, 2, 1)
plot(x, y, 'k.', x, guess, 'b-', 'LineWidth', 2)
legend('Points', 'Network', 'Location', 'northwest')
subplot(1, 2, 2)
semilogy(misfit)
xlabel('Round')
ylabel('Error')
%% block 2212 | machine learning, nearest neighbours, sort
% Is the bearing good or worn?
% The program compares a new machine with known machines. The most similar
% ones decide. This method is called k nearest neighbours.

% Part 1: known machines (simulated): vibration, temperature, state
rng(5)
good = [2 + 0.5*randn(40, 1), 45 + 4*randn(40, 1)];
worn = [3 + 0.9*randn(40, 1), 51 + 6*randn(40, 1)];
data = [good; worn];
state = [zeros(40, 1); ones(40, 1)];

% Part 2: give both columns the same importance
% Without this step the large temperature numbers would decide alone.
middle = mean(data);
spread = std(data);
scaled = (data - middle)./spread;

% Part 3: choose the test machines, every 4th one
n = size(scaled, 1);
is_test = mod(1:n, 4) == 0;
known = scaled(~is_test, :);
known_state = state(~is_test);
test = scaled(is_test, :);
test_state = state(is_test);

% Part 4: try several numbers of neighbours
for k = [1 3 5 9]
    guess = zeros(size(test_state));
    for m = 1:numel(guess)
        distance = sqrt(sum((known - test(m, :)).^2, 2));
        [~, place] = sort(distance);
        votes = known_state(place(1:k));
        guess(m) = mean(votes) > 0.5;
    end
    right_pct = 100*mean(guess == test_state);
    fprintf('%d neighbours: %.0f percent right\n', k, right_pct)
end

% Part 5: which kind of mistake happens with 9 neighbours?
missed = sum(guess == 0 & test_state == 1);
false_alarm = sum(guess == 1 & test_state == 0);
fprintf('Worn but not found: %d\n', missed)
fprintf('Good but reported: %d\n', false_alarm)

% Part 6: a new machine with vibration 2.8 and 52 C
new_one = ([2.8 52] - middle)./spread;
distance = sqrt(sum((scaled - new_one).^2, 2));
[~, place] = sort(distance);
worn_votes = sum(state(place(1:9)));
fprintf('%d of 9 similar machines were worn\n', worn_votes)
if worn_votes >= 5
    disp('Change the bearing.')
else
    disp('The bearing can stay.')
end
%% block 2211 | machine learning, groups, while
% Find groups in data without knowing them
% The method is called k-means: every point joins the nearest centre, then
% every centre moves to the middle of its points.

% Part 1: trips of delivery vehicles (simulated): distance and number of stops
rng(8)
city = [12 + 3*randn(30, 1), 25 + 4*randn(30, 1)];
region = [60 + 8*randn(30, 1), 12 + 3*randn(30, 1)];
long = [140 + 12*randn(20, 1), 3 + randn(20, 1)];
trips = [city; region; long];
n = size(trips, 1);

% Part 2: the same scale for both columns
scaled = trips./max(trips);

% Part 3: start with three points of the data as centres
groups = 3;
centre = scaled([1 40 75], :);
group = zeros(n, 1);
changed = true;
rounds = 0;

% Part 4: repeat until no point changes its group
while changed
    distance = zeros(n, groups);
    for g = 1:groups
        distance(:, g) = sqrt(sum((scaled - centre(g, :)).^2, 2));
    end
    [~, nearest] = min(distance, [], 2);
    changed = any(nearest ~= group);
    group = nearest;
    for g = 1:groups
        centre(g, :) = mean(scaled(group == g, :), 1);
    end
    rounds = rounds + 1;
end
fprintf('Ready after %d rounds\n', rounds)

% Part 5: describe the groups in real units
for g = 1:groups
    members = trips(group == g, :);
    typical = mean(members, 1);
    fprintf('Group %d: %d trips, %.0f km, %.0f stops\n', g, size(members, 1), typical)
end

% Part 6: to which group does a new trip belong?
new_trip = [75 10]./max(trips);
[~, g] = min(sqrt(sum((centre - new_trip).^2, 2)));
fprintf('A trip of 75 km with 10 stops belongs to group %d\n', g)

% Part 7: graph
hold on
for g = 1:groups
    scatter(trips(group == g, 1), trips(group == g, 2), 'filled')
end
hold off
grid on
xlabel('Distance (km)')
ylabel('Stops')
%% project 2222 | Kalman filter, function, randn
% Where is the vehicle? A Kalman filter joins two poor sensors
% A position sensor is noisy but does not drift. An acceleration sensor is
% smooth but drifts. Together they give a good position and a good speed.

% Part 1: settings
rng(7)
dt = 0.1;
n = 600;
t = (0:n-1)*dt;

% Part 2: the real movement, unknown to the filter
accel_real = 0.8*sin(0.25*t).*(t < 45);
speed_real = cumtrapz(t, accel_real);
place_real = cumtrapz(t, speed_real);

% Part 3: what the sensors show
place_noise = 3.0;
accel_noise = 0.15;
drift = 0.08;
place_seen = place_real + place_noise*randn(1, n);
accel_seen = accel_real + drift + accel_noise*randn(1, n);

% Part 4: between 25 s and 32 s the position sensor fails
place_seen(t > 25 & t < 32) = NaN;
fprintf('%d of %d positions are missing\n', sum(isnan(place_seen)), n)

% Part 5: the simple way, integrate the acceleration twice
speed_simple = cumtrapz(t, accel_seen);
place_simple = cumtrapz(t, speed_simple);
fprintf('Error of the simple way at the end: %.0f m\n', abs(place_simple(end) - place_real(end)))

% Part 6: the model of the filter
% The state has three values: position, speed and drift of the sensor.
A = [1 dt -dt^2/2; 0 1 -dt; 0 0 1];
B = [dt^2/2; dt; 0];
H = [1 0 0];
Q = accel_noise^2*(B*B') + diag([0 0 1e-8]);
R = place_noise^2;

% Part 7: run the filter
x = [0; 0; 0];
P = diag([10 1 0.05]);
x_all = zeros(3, n);
spread = zeros(1, n);
for k = 1:n
    [x, P] = predict(x, P, A, B, accel_seen(k), Q);
    if ~isnan(place_seen(k))
        [x, P] = correct(x, P, place_seen(k), H, R);
    end
    x_all(:, k) = x;
    spread(k) = sqrt(P(1, 1));
end

% Part 8: compare the errors after the first 5 seconds
later = t > 5;
seen = later & ~isnan(place_seen);
e_sensor = place_seen(seen) - place_real(seen);
e_filter = x_all(1, later) - place_real(later);
fprintf('Typical error of the sensor: %.2f m\n', rms_of(e_sensor))
fprintf('Typical error of the filter: %.2f m\n', rms_of(e_filter))
e_speed = x_all(2, later) - speed_real(later);
fprintf('Typical error of the speed: %.2f m/s\n', rms_of(e_speed))
fprintf('Drift found: %.3f, real %.3f\n', x_all(3, end), drift)

% Part 9: is the filter honest about its own error?
% About 95 percent of the errors should be smaller than 2 spreads.
inside = abs(x_all(1, :) - place_real) < 2*spread;
fprintf('Inside the band: %.0f percent\n', 100*mean(inside(later)))

% Part 10: what happens while the sensor fails?
gap = t > 25 & t < 32;
gap_error = max(abs(x_all(1, gap) - place_real(gap)));
fprintf('Largest error without the position sensor: %.1f m\n', gap_error)

% Part 11: graphs
subplot(3, 1, 1)
plot(t, place_seen, 'k.', t, place_real, 'g-', t, x_all(1, :), 'b-')
grid on
ylabel('Position (m)')
legend('Sensor', 'Real', 'Filter', 'Location', 'northwest')
subplot(3, 1, 2)
e_all = x_all(1, :) - place_real;
plot(t, e_all, 'b-', t, 2*spread, 'r--', t, -2*spread, 'r--')
grid on
ylabel('Error (m)')
legend('Filter', '2 spreads')
subplot(3, 1, 3)
plot(t, x_all(3, :), 'b-', [0 t(end)], [drift drift], 'g--')
grid on
xlabel('Time (s)')
ylabel('Drift (m/s2)')

% Part 12: the functions

function [x, P] = predict(x, P, A, B, u, Q)
    % Moves the state one step ahead. The uncertainty grows.
    x = A*x + B*u;
    P = A*P*A' + Q;
end

function [x, P] = correct(x, P, z, H, R)
    % Uses one measurement. The uncertainty shrinks.
    S = H*P*H' + R;
    K = P*H'/S;
    x = x + K*(z - H*x);
    P = (eye(numel(x)) - K*H)*P;
end

function r = rms_of(e)
    r = sqrt(mean(e.^2));
end
%% block 2211 | prediction, backslash, machine learning
% Predict the electricity use of the next days
% The program learns from 60 known days and is tested with 14 later days.

% Part 1: the data (simulated): temperature, weekend or not, use in kWh
rng(3)
day = (1:74)';
temperature = 28 + 5*sin(2*pi*day/60) + 1.5*randn(74, 1);
weekend = mod(day, 7) == 6 | mod(day, 7) == 0;
use_kWh = 40 + 2.2*(temperature - 24) - 9*weekend + 1.5*randn(74, 1);

% Part 2: split the days, never test with days used for learning
learn = day <= 60;
test = ~learn;

% Part 3: every row of X describes one day with three numbers
% The temperature counts from 24 C.
X = [ones(74, 1) temperature-24 weekend];

% Part 4: learning means finding the weights with the smallest squared error
weights = X(learn, :)\use_kWh(learn);
fprintf('Base use at 24 C: %.1f kWh\n', weights(1))
fprintf('Per degree: %.2f kWh\n', weights(2))
fprintf('Weekend: %.1f kWh\n', weights(3))

% Part 5: predict the days that the program has never seen
guess = X(test, :)*weights;
errors = use_kWh(test) - guess;
fprintf('Typical error: %.2f kWh\n', sqrt(mean(errors.^2)))

% Part 6: compare with a very simple prediction, the mean of all known days
simple = mean(use_kWh(learn));
simple_error = sqrt(mean((use_kWh(test) - simple).^2));
fprintf('Error of the simple way: %.2f kWh\n', simple_error)

% Part 7: how much of the change is explained?
left_over = sum(errors.^2);
total = sum((use_kWh(test) - mean(use_kWh(test))).^2);
fprintf('Explained: %.0f percent\n', 100*(1 - left_over/total))

% Part 8: ask for one new day, a Saturday with 33 C
new_day = [1 33-24 1];
fprintf('A Saturday with 33 C: %.1f kWh\n', new_day*weights)

% Part 9: graph
plot(day(learn), use_kWh(learn), 'k.', day(test), use_kWh(test), 'ko')
hold on
plot(day(test), guess, 'r-', 'LineWidth', 2)
hold off
xlabel('Day')
ylabel('Use (kWh)')
legend('Learning days', 'Test days', 'Prediction', 'Location', 'southwest')
