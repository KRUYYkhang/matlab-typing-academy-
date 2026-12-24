% Unit 5: Matrices
% Lines above %> prepare the variables. They are copied for MATLAB but not typed.

%% lesson | Building matrices
%% line 0000 | matrix
A = [4 1; 2 3]; % Makes two rows. The semicolon starts a new row.
%% line 0000 | zeros
Z = zeros(2, 3); % Makes 2 rows and 3 columns of zeros.
%% line 0000 | eye
I = eye(2); % Makes the identity matrix: ones on the diagonal, zeros elsewhere.
%% line 1101 | size
[rows, cols] = size(Z); % Counts the rows and columns of Z: 2 and 3.
%% code 1100 | join matrices
B = [A; 7 8]
wide = [A I]
%% code 0101 | size, numel
C = ones(4, 2);
size(C)
numel(C)
%% code 1111 | join matrices, size
% Put the readings of two days in one matrix
day_1 = [21 24 26];
day_2 = [20 25 28];
both = [day_1; day_2];
[days_n, per_day] = size(both);
fprintf('%d days with %d readings each\n', days_n, per_day)
%% lesson | Rows, columns and elements
%% line 0000 | matrix
M = [10 20 30; 40 50 60]; % Stores two rows with three values each.
%% line 0100 | one element
M(2, 3) % Shows the element in row 2 and column 3.
%% line 1100 | whole row
M(1, :) % Shows all columns of row 1.
%% line 1100 | whole column, end
M(:, end) % Shows the last column.
%% code 1110 | change an element, whole column
M(1, 2) = 25;
M(:, 3) = 0
%% code 1211 | sum by dimension
% Total of each row and each column
per_column = sum(M);
per_row = sum(M, 2);
fprintf('Columns: %d %d %d\n', per_column)
fprintf('Rows: %d %d\n', per_row)
%% lesson | Use it: parts per machine
%% code 1211 | matrix, sum by dimension, max
% Parts made by three machines in four days
% Stage 1: one row per machine, one column per day
parts = [52 48 50 47; 61 59 63 60; 45 49 44 46];

% Stage 2: totals
per_machine = sum(parts, 2);
per_day = sum(parts);

% Stage 3: the best machine and the best day
[most, machine] = max(per_machine);
[~, best_day] = max(per_day);

% Stage 4: report
fprintf('Machine %d made %d parts\n', machine, most)
fprintf('Best day: %d\n', best_day)

%% practice
%% line 0000 | matrix
M = [1 2; 3 4]; % Makes a matrix with two rows and two columns.
%% line 0000 | zeros
A = zeros(3, 4); % Creates a 3-by-4 matrix filled with zeros.
%% line 0000 | ones
J = ones(2, 4); % Creates a 2-by-4 matrix filled with ones.
%% line 0000 | eye
I = eye(3); % Creates the identity matrix with three rows and columns.
%% line 0100 | one element
A = [4 1; 2 3];
%>
a21 = A(2, 1); % Reads the element in row 2 and column 1.
%% line 1100 | whole row
A = [4 1; 2 3];
%>
top_row = A(1, :); % Reads the whole first row.
%% line 1100 | whole column
A = [4 1; 2 3];
%>
right = A(:, 2); % Reads the whole second column.
%% line 1100 | transpose
A = [4 1; 2 3];
%>
At = A'; % Turns the rows of A into columns.
%% line 1111 | size
A = [4 1; 2 3];
%>
[rows, cols] = size(A); % Gives the number of rows and columns.
%% line 1100 | delete a column
A = magic(4);
%>
A(:, 2) = []; % Deletes the whole second column of A.
%% line 1110 | join matrices
A = [4 1; 2 3];
%>
B = [A; 5 6]; % Adds a new row below A.
%% line 2211 | reshape
R = reshape(1:6, 2, 3); % Fills 2 rows and 3 columns, one column after the other.
%% line 2221 | part of a matrix
A = magic(4);
%>
ends_A = A(end-1:end, [1 end]); % Reads the last two rows of the first and last column.
%% code 1101 | size
load_N = [100 250; 180 90; 60 75];
[rows, cols] = size(load_N)
%% code 1110 | whole row, sum
load_N = [100 250; 180 90; 60 75];
second_beam = sum(load_N(2, :))
%% code 1210 | matrix, whole row, whole column
% Change one part of a stiffness matrix
K = [300 -100; -100 100];
K(1, 1) = K(1, 1) + 50;
row_2 = K(2, :);
column_1 = K(:, 1);
disp(row_2)
disp(column_1)
%% code 1110 | part of a matrix
A = magic(4);
middle = A(2:3, 2:3)
%% code 1100 | transpose, join matrices
time_s = [0 1 2 3];
height_m = [0 4 6 5];
readings = [time_s' height_m']
%% code 1111 | reshape, transpose
hourly = 1:24;
half_days = reshape(hourly, 12, 2)';
size(half_days)
%% code 0100 | eye, change an element
K = 5*eye(3);
K(1, 3) = 2;
disp(K)
%% code 1111 | delete a row, size
% Remove the second test bar from the results
results = [12.1 0.9; 11.4 1.6; 12.6 0.8];
results(2, :) = [];
disp(results)
fprintf('%d bars left\n', size(results, 1))
%% code 0101 | matrix, mean
% Average mark of each exam
marks = [14 12 17; 9 15 11; 16 13 18];
per_exam = mean(marks);
fprintf('Exam averages: %.1f %.1f %.1f\n', per_exam)
%% code 2222 | max, whole matrix, ind2sub
% Hottest point of a plate
plate_C = [60 72 65; 75 98 80; 62 74 66];
[top_C, place] = max(plate_C(:));
[r, c] = ind2sub(size(plate_C), place);
fprintf('%d C in row %d, column %d\n', top_C, r, c)
%% code 1210 | swap rows
% Swap the first and the last row
A = [1 2 3; 4 5 6; 7 8 9];
A([1 3], :) = A([3 1], :);
disp(A)
%% code 1111 | matrix, transpose, sum by dimension
% Distances between three cities
% Stage 1: known distances in km, above the diagonal
D = zeros(3);
D(1, 2) = 120;
D(1, 3) = 230;
D(2, 3) = 150;

% Stage 2: the way back is as long as the way there
D = D + D';

% Stage 3: total from each city
total = sum(D, 2);
[least, city] = min(total);

% Stage 4: result
disp(D)
fprintf('City %d is closest to the others: %d km in total\n', city, least)
%% block 1211 | matrix, whole row, whole column, sum by dimension
% Production plan of a small factory
% Rows are products, columns are machines.

% Part 1: machine hours for one piece of each product
hours_each = [0.5 0.2 0.0; 0.3 0.4 0.1; 0.0 0.6 0.5; 0.2 0.1 0.3];
[products, machines] = size(hours_each);
fprintf('%d products on %d machines\n', products, machines)

% Part 2: how many pieces do we want?
pieces = [100; 80; 40; 60];

% Part 3: copy the pieces into every column, then multiply by hand
plan = zeros(products, machines);
plan(:, 1) = [100*0.5; 80*0.3; 40*0.0; 60*0.2];
plan(:, 2) = [100*0.2; 80*0.4; 40*0.6; 60*0.1];
plan(:, 3) = [100*0.0; 80*0.1; 40*0.5; 60*0.3];
disp(plan)

% Part 4: hours per machine and per product
per_machine = sum(plan);
per_product = sum(plan, 2);
fprintf('Machine hours: %.0f %.0f %.0f\n', per_machine)
fprintf('Product hours: %.0f %.0f %.0f %.0f\n', per_product)

% Part 5: the machine with the most work
[most_h, busiest] = max(per_machine);
fprintf('Machine %d works most: %.0f hours\n', busiest, most_h)

% Part 6: which single job is the longest?
[longest_h, place] = max(plan(:));
[r, c] = ind2sub(size(plan), place);
fprintf('Longest job: product %d on machine %d, %.0f hours\n', r, c, longest_h)

% Part 7: product 3 is cancelled, so its row goes away
plan(3, :) = [];
pieces(3) = [];
fprintf('%d products are left\n', size(plan, 1))
fprintf('Machine hours now: %.0f %.0f %.0f\n', sum(plan))

% Part 8: add a column with the total and show the final table
final_table = [pieces plan sum(plan, 2)];
disp(final_table)
