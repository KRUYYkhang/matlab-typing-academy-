% Unit 8: Decisions
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | if and else
%% line 0000 | store a number
n = 12; % Stores a number to test.
%% line 1100 | if
if n > 10, disp('big'), end % Shows the text only if the test is true.
%% line 1110 | if, else
if n < 0, disp('negative'), else, disp('not negative'), end % Shows one of the two texts.
%% line 1111 | if, mod
if mod(n, 2) == 0, disp('even'), end % Shows even, because 12/2 leaves no remainder.
%% code 1100 | if
if n > 10
    n = 10;
end
disp(n)
%% code 0100 | if, else
speed_kmh = 64;
if speed_kmh <= 50
    disp('Allowed')
else
    disp('Too fast')
end
%% code 1210 | elseif
% Result of an exam out of 20
mark = 13;
if mark >= 16
    result = 'very good';
elseif mark >= 10
    result = 'passed';
else
    result = 'failed';
end
fprintf('%d of 20: %s\n', mark, result)
%% lesson | Choosing one of many cases
%% line 0000 | store a number
day_no = 6; % Stores the number of a day. 1 is Monday.
%% line 1100 | logical variable
weekend = day_no > 5; % Stores true, because 6 is above 5.
%% line 1100 | if
if weekend, disp('No class'), end % A logical variable can be the whole test.
%% line 1110 | if, not
if ~weekend, disp('Class'), end % Shows nothing here, because weekend is true.
%% code 1210 | switch
switch day_no
    case {6, 7}
        disp('Weekend')
    otherwise
        disp('Working day')
end
%% code 1210 | switch
% Convert a length to metres
value = 12;
unit_name = 'cm';
switch unit_name
    case 'mm'
        value_m = value/1000;
    case 'cm'
        value_m = value/100;
    otherwise
        value_m = value;
end
fprintf('%.3f m\n', value_m)
%% lesson | Use it: a quadratic equation
%% code 1211 | elseif, sqrt
% Real solutions of a*x^2 + b*x + c = 0
% Stage 1: the three numbers
a = 1;
b = -3;
c = 2;

% Stage 2: this number decides how many solutions exist
D = b^2 - 4*a*c;

% Stage 3: calculate and report
if D > 0
    x1 = (-b + sqrt(D))/(2*a);
    x2 = (-b - sqrt(D))/(2*a);
    fprintf('Two solutions: %.2f and %.2f\n', x1, x2)
elseif D == 0
    fprintf('One solution: %.2f\n', -b/(2*a))
else
    disp('No real solution')
end

%% practice
%% line 1100 | if
n = 5;
%>
if n > 3, disp('big'), end % Shows big only if n is above 3.
%% code 0100 | if, else
temperature_C = 104;
if temperature_C > 100
    disp('Steam')
else
    disp('Water')
end
%% code 0100 | if, else
% Check a safe load
sigma = 120;
limit = 250;
if sigma < limit
    disp('Safe')
else
    disp('Not safe')
end
%% code 1110 | switch
% Choose the density of a metal
metal = 'steel';
switch metal
    case 'steel'
        rho = 7850;
    case 'aluminium'
        rho = 2700;
    otherwise
        rho = NaN;
end
disp(rho)
%% code 1210 | elseif, and
% State of a cooling system
T = 85;
if T > 100
    disp('Too hot')
elseif T > 80
    disp('Warning')
else
    disp('Normal')
end
if T > 0 && T < 100
    disp('The water is liquid')
end
%% code 1210 | elseif
% Type of flow in a pipe
speed = 0.5;
diameter = 0.02;
reynolds = 1000*speed*diameter/0.001;
if reynolds < 2300
    disp('Laminar')
elseif reynolds < 4000
    disp('In between')
else
    disp('Turbulent')
end
%% code 1211 | if, power
% Simply supported beam
% Stage 1: steel beam with a load in the middle
L = 4;
P = 10e3;
E = 210e9;

% Stage 2: rectangular section, width b and height h
b = 0.1;
h = 0.2;
I = b*h^3/12;

% Stage 3: moment, deflection and stress in the middle
M = P*L/4;
delta = P*L^3/(48*E*I);
sigma = M*(h/2)/I;

% Stage 4: report and check against span/360
fprintf('Stress: %.1f MPa\n', sigma/1e6)
fprintf('Deflection: %.2f mm\n', delta*1000)
if delta < L/360
    disp('The deflection is acceptable.')
else
    disp('The beam is too flexible.')
end
%% line 1110 | if
x = -4;
%>
if x < 0, x = -x; end % Makes x positive, as abs does.
%% line 1110 | if, else
n = 5;
%>
if n == 5, disp('five'), else, disp('other'), end % Compares n with 5 and shows one text.
%% line 1210 | if, and
n = 5;
%>
if n > 0 && n < 10, disp('one digit'), end % Needs both tests to be true.
%% line 1211 | if, any
w = [1 2 3 4 5 6];
%>
if any(w > 5), disp('limit passed'), end % Reacts if at least one value is above 5.
%% line 0101 | if, isempty
w = [1 2 3 4 5 6];
%>
if isempty(w), disp('no data'), end % Shows the text only when w has no elements.
%% line 2220 | elseif
p = 1.2;
%>
if p > 1, p = 1; elseif p < 0, p = 0; end % Keeps p between 0 and 1.
%% code 1200 | nested if
age = 20;
has_card = true;
if age >= 18
    if has_card
        disp('Enter')
    end
end
%% code 0101 | if, strcmp
answer = 'yes';
if strcmp(answer, 'yes')
    disp('Start')
else
    disp('Stop')
end
%% code 0200 | if, compare
a = 7;
b = 9;
if a > b
    largest = a;
else
    largest = b;
end
disp(largest)
%% code 1200 | elseif
T = 15;
if T < 0
    disp('Ice')
elseif T < 100
    disp('Water')
else
    disp('Steam')
end
%% code 2220 | try and catch
try
    x = [1 2 3] + [1 2];
catch problem
    disp('The sizes do not match')
end
%% code 1220 | elseif, or
% Is the resistor strong enough?
voltage_V = 12;
resistance_ohm = 220;
limit_W = 0.5;
power_W = voltage_V^2/resistance_ohm;
if resistance_ohm <= 0
    disp('The resistance must be positive')
elseif power_W > limit_W
    fprintf('Too hot: %.2f W\n', power_W)
else
    disp('The resistor is safe')
end
%% code 2222 | try and catch, error
% Stop with a clear message when the input is wrong
mass_kg = -2;
try
    if mass_kg <= 0
        error('The mass must be positive, but it is %g.', mass_kg)
    end
    disp('The input is fine')
catch problem
    disp(problem.message)
end
%% block 1211 | if, elseif, switch
% Design check of a simple beam
% The program chooses a material, tests the beam and gives advice.

% Part 1: the input
material_name = 'aluminium';
length_m = 3;
load_N = 2500;
b_m = 0.05;
h_m = 0.10;

% Part 2: stop early if the input makes no sense
if length_m <= 0 || load_N <= 0 || b_m <= 0 || h_m <= 0
    error('All sizes and loads must be positive.')
end

% Part 3: material values
switch material_name
    case 'steel'
        E = 210e9;
        yield_MPa = 235;
        rho = 7850;
    case 'aluminium'
        E = 70e9;
        yield_MPa = 160;
        rho = 2700;
    case {'oak', 'pine'}
        E = 11e9;
        yield_MPa = 30;
        rho = 650;
    otherwise
        error('Unknown material: %s', material_name)
end

% Part 4: stress and deflection with the load in the middle
I = b_m*h_m^3/12;
M = load_N*length_m/4;
stress_MPa = M*(h_m/2)/I/1e6;
sag_mm = load_N*length_m^3/(48*E*I)*1000;
mass_kg = rho*b_m*h_m*length_m;
fprintf('Stress: %.1f MPa\n', stress_MPa)
fprintf('Deflection: %.2f mm\n', sag_mm)
fprintf('Mass: %.1f kg\n', mass_kg)

% Part 5: is the beam strong enough?
safety = yield_MPa/stress_MPa;
if safety < 1
    disp('The beam will bend for good.')
elseif safety < 1.5
    disp('The beam holds, but the safety is too low.')
else
    fprintf('Strong enough, safety %.1f\n', safety)
end

% Part 6: is the beam stiff enough?
allowed_mm = length_m*1000/300;
stiff_enough = sag_mm <= allowed_mm;
if stiff_enough
    disp('Stiff enough')
else
    fprintf('Too flexible: %.1f mm allowed\n', allowed_mm)
end

% Part 7: advice
if safety >= 1.5 && stiff_enough
    disp('Build it.')
elseif safety >= 1.5
    % The deflection falls with the cube of the depth.
    new_h_mm = 1000*h_m*(sag_mm/allowed_mm)^(1/3);
    fprintf('Make the beam %.0f mm deep.\n', ceil(new_h_mm))
else
    disp('Choose a stronger material or a deeper beam.')
end
