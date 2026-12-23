%% Setup
x = 0:0.1:2; y = sin(x); v = [4 8 15 16 23 42]; w = [1 2 3 4 5 6];
A = [4 1; 2 3]; B = [1 2; 3 4]; b = [1; 2]; t = 0:0.5:2; n = 5; F = 12000; m = 5;
%% Lines
% Store a mass of 5 kg in the variable m.
m = 5;
% Weight is mass times gravity.
W = m*9.81;
% Convert 30 degrees to radians.
theta = 30*pi/180;
% Convert 72 km/h to m/s.
speed = 72/3.6;
% Convert 60 Hz to radians per second.
omega = 2*pi*60;
% Convert 1500 rpm to radians per second.
omega = 1500*2*pi/60;
% The square root of 2.
r = sqrt(2);
% A power: 2 raised to 10 gives 1024.
p = 2^10;
% The brackets are worked out first, so this gives 20.
q = (2 + 3)*4;
% The remainder of 17 divided by 5 is 2.
r = mod(17, 5);
% Round 7.8 down to 7.
f = floor(7.8);
% Round toward zero, so fix gives -3 here.
f = fix(-3.7);
% abs gives the size of a number without its sign.
a = abs(-12.5);
% exp(1) is the number e, about 2.7183.
e1 = exp(1);
% log is the natural logarithm in MATLAB.
L = log(10);
% log10 is the logarithm in base 10.
dB = 20*log10(100);
% The imaginary unit is written 1j or 1i.
z = 3 + 4j;
% The size of a complex number: 5 for 3 + 4j.
r = abs(3 + 4j);
% The conjugate changes the sign of the imaginary part.
zc = conj(3 + 4j);
% A row vector uses spaces or commas.
u = [1, 2, 3];
% A column vector uses semicolons.
c = [1; 2; 3];
% Count from 0 to 10 in steps of 2.
k = 0:2:10;
% 50 evenly spaced values from 0 to 1.
s = linspace(0, 1, 50);
% The first element has index 1, not 0.
first = v(1);
% end means the last index.
last = v(end);
% Take elements 2 to 4.
part = v(2:4);
% Change the third element to 0.
v(3) = 0;
% Add one more value at the end.
v(end+1) = 50;
% The number of elements in a vector.
n = numel(v);
% Add up all the elements.
total = sum(w);
% The average value.
avg = mean(w);
% The largest value and its position.
[top, idx] = max(w);
% Sort from large to small.
s = sort(w, 'descend');
% .* multiplies element by element.
p = w.*w;
% .^ raises each element to a power.
sq = w.^2;
% ./ divides element by element.
r = w./2;
% The differences between neighbours.
g = diff(w);
% The running total.
c = cumsum(w);
% A 2 by 2 matrix: a semicolon starts a new row.
M = [1 2; 3 4];
% Read the element in row 2, column 1.
a21 = A(2, 1);
% A colon takes the whole row.
row = A(1, :);
% A colon takes the whole column.
col = A(:, 2);
% A 3 by 3 matrix of zeros.
Z = zeros(3);
% A 2 by 4 matrix of ones.
J = ones(2, 4);
% The 3 by 3 identity matrix.
I = eye(3);
% * is the matrix product, not element by element.
C = A*B;
% The apostrophe swaps rows and columns.
At = A';
% A matrix has no inverse if its determinant is 0.
D = det(A);
% The backslash solves A*x = b.
xs = A\b;
% The number of rows and columns.
[rows, cols] = size(A);
% The eigenvalues of a matrix.
lambda = eig(A);
% == asks if two values are equal.
same = (n == 5);
% ~= asks if two values are different.
other = (n ~= 5);
% && means and: both parts must be true.
ok = (n > 0) && (n < 10);
% || means or: one true part is enough.
out = (n < 0) || (n > 10);
% ~ means not. It turns true into false.
flag = ~true;
% isempty is true for an empty list. ~ reverses it.
ready = ~isempty(w);
% Keep only the values above 3.
big = w(w > 3);
% find gives the positions, not the values.
idx = find(w >= 4);
% any is true if at least one element is above 5.
hit = any(w > 5);
% all is true if every element is positive.
good = all(w > 0);
% | works element by element on vectors.
ends = (w < 2) | (w > 5);
% & works element by element on vectors.
mid = (w >= 2) & (w <= 5);
% Count how many values lie between 2 and 5.
count = sum(w > 2 & w < 5);
% Keep the values that are 1 or 6.
pick = w(w == 1 | w == 6);
% Repeat for k = 1, 2 and 3.
for k = 1:3, disp(k), end
% The loop index j takes each value once.
for j = 1:4, f(j) = j^2; end
% Run a command only if the test is true.
if n > 3, disp('big'), end
% Repeat while the test stays true.
while n > 1, n = n/2; end
% Single quotes make a character vector.
name = 'steel';
% Double quotes make a string.
label = "beam";
% disp prints text or numbers.
disp("Ready")
% upper changes text to capital letters.
U = upper("beam");
% Print text and start a new line with \n.
fprintf('Done\n')
% %d prints a whole number.
fprintf('n = %d\n', 5)
% %.3f prints three decimals.
fprintf('pi is about %.3f\n', pi)
% %e prints in powers of ten.
fprintf('E = %.1e Pa\n', 210e9)
% %% prints one percent sign.
fprintf('Error: %.1f %%\n', 2.5)
% %s prints text.
fprintf('Material: %s\n', 'steel')
% Turn a number into text.
txt = num2str(3.14);
% Join two pieces of text.
msg = ['F = ' num2str(F) ' N'];
% Two quotes inside text print one quote.
disp('It''s ready')
% @ makes a small function in one line.
f = @(x) x.^2 + 1;
% A function with two inputs: the area of a triangle.
tri = @(b, h) b*h/2;
% Find where a function crosses zero, near 1.
x0 = fzero(@(x) cos(x) - x, 1);
% Integrate a function from 0 to 1.
I = integral(@(x) x.^2, 0, 1);
% A cell array can mix text and numbers.
c = {'steel', 210e9, 0.3};
% Curly brackets take the content of a cell.
c = {'steel', 7850}; rho = c{2};
% Count the items in a cell array.
n = numel({'bolt', 'nut', 'washer'});
% A structure keeps named values together.
rod.length = 2.5;
% Read a value from a structure with a dot.
beam.h = 0.3; h = beam.h;
% The area under the points (x, y).
S = trapz(x, y);
% Fit a straight line. c(1) is the slope.
c = polyfit(w, 2*w + 1, 1);
% The roots of x^2 - 5*x + 6 are 3 and 2.
r = roots([1 -5 6]);
% Evaluate 2*x + 1 at x = 4.
y4 = polyval([2 1], 4);
% Read between two data points.
yi = interp1(x, y, 0.25);
% Draw a blue line with circles.
plot(x, y, 'b-o')
% Name the axes, with units.
xlabel('Time (s)'), ylabel('Height (m)')
% Show the grid.
grid on
% Keep the plot and add another curve.
hold on, plot(x, cos(x), 'r--')
