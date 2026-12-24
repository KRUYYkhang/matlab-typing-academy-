% Unit 6: Array and matrix maths
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Element by element
%% line 0000 | row vector
a = [2 4 6]; b = [1 2 3]; % Stores two vectors of the same size.
%% line 1100 | element by element
a.*b % Multiplies the first elements, then the second, then the third.
%% line 1100 | element by element
a./b % Divides the elements in pairs.
%% line 1100 | element by element
a.^2 % Squares every element. Without the dot MATLAB gives an error.
%% code 0100 | one number with a list
a + 10
3*a
%% code 1100 | element by element
radius_mm = [5 10 20];
section_mm2 = pi*radius_mm.^2
%% code 1210 | element by element
% Energy of three moving cars
mass_kg = [900 1200 1500];
speed_ms = [20 15 10];
energy_kJ = 0.5*mass_kg.*speed_ms.^2/1000;
fprintf('%.1f kJ\n', energy_kJ)
%% lesson | Matrix maths
%% line 0000 | matrix, column vector
A = [2 1; 1 3]; x = [4; 5]; % Stores a matrix and a column vector.
%% line 1100 | matrix product
A*x % Multiplies the rows of A by the column x.
%% line 1101 | det
det(A) % Calculates the determinant. Zero would mean no single solution.
%% line 1210 | backslash
A\[13; 19] % Solves A*x = [13; 19] and gives 4 and 5 back.
%% code 1200 | backslash, check a solution
b = [13; 19];
solution = A\b;
difference = A*solution - b
%% code 1210 | backslash
% Prices of one bolt and one nut
% 3 bolts and 2 nuts cost 2.30, 1 bolt and 4 nuts cost 1.60
A = [3 2; 1 4];
b = [2.30; 1.60];
price = A\b;
fprintf('Bolt %.2f, nut %.2f\n', price(1), price(2))
%% lesson | Use it: a circuit with two loops
%% code 2210 | backslash, power check
% Currents in a circuit with two loops
% Stage 1: resistors and batteries
R1 = 4;
R2 = 6;
R3 = 2;
V1 = 10;
V2 = 5;

% Stage 2: voltage law for each loop, the loops share R3
A = [R1+R3 -R3; -R3 R2+R3];
b = [V1; -V2];

% Stage 3: solve
current = A\b;
fprintf('Loop currents: %.3f A and %.3f A\n', current(1), current(2))

% Stage 4: the batteries must supply what the resistors use
supplied = b'*current;
in_R3 = current(1) - current(2);
used = R1*current(1)^2 + R2*current(2)^2 + R3*in_R3^2;
fprintf('Supplied %.3f W, used %.3f W\n', supplied, used)

%% practice
%% line 1100 | element by element
w = [1 2 3 4 5 6];
%>
p = w.*w; % Multiplies the elements in pairs. The dot is needed.
%% line 1100 | element by element
w = [1 2 3 4 5 6];
%>
sq = w.^2; % Squares every element.
%% line 2100 | matrix product
A = [4 1; 2 3]; B = [1 2; 3 4];
%>
C = A*B; % Multiplies two matrices, rows by columns.
%% line 1101 | det
A = [4 1; 2 3];
%>
D = det(A); % Calculates the determinant of A.
%% line 1200 | backslash
A = [4 1; 2 3]; b = [1; 2];
%>
x = A\b; % Solves the equations A*x = b.
%% line 1201 | eig
A = [4 1; 2 3];
%>
lambda = eig(A); % Calculates the eigenvalues of A.
%% line 2211 | sum by dimension
A = [4 1; 2 3];
%>
row_total = sum(A, 2); % Adds along each row and gives a column.
%% line 2220 | size rules
A = [1 10; 3 30];
%>
B = A - mean(A); % Subtracts from each column its own average.
%% line 2222 | sort, vecnorm
points = [0 0; 3 4; 1 1]; target = [1 2];
%>
[~, order] = sort(vecnorm(points - target, 2, 2)); % Ranks the points from nearest to farthest.
%% code 1121 | linspace, element by element
position_m = linspace(0, 6, 13);
moment_kNm = 5*position_m.*(6 - position_m)/2;
peak = max(moment_kNm)
%% code 1110 | element by element
voltage_V = [12 24 48];
current_A = [2 1.5 0.5];
power_W = voltage_V.*current_A
%% code 1220 | element by element, diff
t = [0 2 5 9];
x = [0 10 22 50];
speed = diff(x)./diff(t)
%% code 1200 | backslash
% Solve two equations: 2x + y = 5 and x - 3y = -1
A = [2 1; 1 -3];
b = [5; -1];
u = A\b;
fprintf('x = %.1f, y = %.1f\n', u(1), u(2))
%% code 1211 | element by element, max
% Highest point of a ball thrown up at 12 m/s
t = 0:0.01:2;
y = 12*t - 0.5*9.81*t.^2;
[top, k] = max(y);
fprintf('Top %.2f m at %.2f s\n', top, t(k))
%% code 2211 | eig, diag
% Natural frequencies of two masses on springs
M = diag([2 1]);
K = [300 -100; -100 100];
[shapes, lambda] = eig(K, M);
f = sqrt(diag(lambda))/(2*pi);
shapes = shapes./max(abs(shapes));
fprintf('%.2f Hz\n', f)
%% code 1211 | backslash
% Forces under a loaded beam
% Stage 1: beam and load
length_m = 8;
load_kN = 30;
place_m = 3;

% Stage 2: two equations for the two supports
% The forces add up, and so do the moments about the left end.
A = [1 1; 0 length_m];
b = [load_kN; load_kN*place_m];

% Stage 3: solve
support = A\b;

% Stage 4: check and report
check = A*support - b;
fprintf('Left: %.2f kN\n', support(1))
fprintf('Right: %.2f kN\n', support(2))
fprintf('Largest difference: %.1e\n', max(abs(check)))
%% line 0100 | element by element
w = [1 2 3 4 5 6];
%>
inv_w = 1./w; % Divides 1 by every element.
%% line 1201 | inv
A = [4 1; 2 3];
%>
B = inv(A); % Calculates the inverse. To solve equations, use the backslash.
%% line 1100 | matrix product, transpose
w = [1 2 3 4 5 6];
%>
s = w*w'; % A row times a column gives one number, here 91.
%% code 1200 | matrix product, element by element
A = [1 2; 3 4];
A*A
A.*A
%% code 1101 | norm
force_N = [30 -40];
size_N = norm(force_N)
direction = force_N/size_N
%% code 1210 | matrix product, weights
marks = [12 15; 9 18; 14 11];
weights = [0.4 0.6];
final_marks = marks*weights'
%% code 2211 | matrix product, rotation
% Turn three points by 90 degrees
R = [cosd(90) -sind(90); sind(90) cosd(90)];
points = [1 2 0; 0 1 3];
turned = R*points;
disp(turned)
%% code 1220 | element by element, sum
% Work done by a changing force
force_N = [0 20 35 45 50];
step_m = 0.2;
between = (force_N(1:end-1) + force_N(2:end))/2;
work_J = sum(between*step_m);
fprintf('Work: %.1f J\n', work_J)
%% block 2211 | backslash, eig, element by element
% Three carts connected by springs
% wall --k1-- cart 1 --k2-- cart 2 --k3-- cart 3

% Part 1: spring stiffness in N/m, masses in kg, forces in N
k = [400 300 200];
m = [2 2 1];
F = [0; 0; 30];

% Part 2: build the stiffness matrix
% The diagonal adds the springs that touch a cart.
% The other places show the spring between two carts.
K = zeros(3);
K(1, 1) = k(1) + k(2);
K(2, 2) = k(2) + k(3);
K(3, 3) = k(3);
K(1, 2) = -k(2);
K(2, 3) = -k(3);
K(2, 1) = K(1, 2);
K(3, 2) = K(2, 3);
disp(K)

% Part 3: how far does each cart move? K*x = F
x = K\F;
fprintf('Moves: %.3f %.3f %.3f m\n', x)

% Part 4: the force in each spring
% A spring feels the difference between its two ends.
stretch = [x(1); x(2) - x(1); x(3) - x(2)];
spring_N = k'.*stretch;
fprintf('Spring forces: %.1f %.1f %.1f N\n', spring_N)

% Part 5: check the solution
misfit = norm(K*x - F);
fprintf('Misfit: %.1e N\n', misfit)

% Part 6: energy stored in the springs, two ways
by_spring = sum(0.5*k'.*stretch.^2);
by_matrix = 0.5*x'*K*x;
fprintf('Energy: %.4f J and %.4f J\n', by_spring, by_matrix)

% Part 7: natural frequencies without a force
M = diag(m);
lambda = eig(K, M);
f_Hz = sort(sqrt(lambda)/(2*pi));
fprintf('Natural frequency: %.2f Hz\n', f_Hz)

% Part 8: what if the second spring is twice as stiff?
K2 = K;
K2(1, 1) = k(1) + 2*k(2);
K2(2, 2) = 2*k(2) + k(3);
K2(1, 2) = -2*k(2);
K2(2, 1) = -2*k(2);
x2 = K2\F;
less_pct = 100*(1 - x2(3)/x(3));
fprintf('Cart 3 moves %.1f percent less\n', less_pct)
