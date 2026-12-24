function check_matlab
% Runs every exercise of the typing site once and writes matlab_report.txt.
% In MATLAB: open the folder courses/matlab, type check_matlab and press Enter.
% The same file also runs in GNU Octave, which skips exercises that need newer MATLAB.
in_octave = exist('OCTAVE_VERSION', 'builtin') > 0;
set(0, 'DefaultFigureVisible', 'off');
files = dir(fullfile('units', '*.m'));
report = fopen('matlab_report.txt', 'w');
if in_octave, name = 'Octave'; else, name = 'MATLAB'; end
fprintf(report, '%s %s, %s\n', name, version, datestr(now, 'yyyy-mm-dd'));
good = 0; bad = 0; skipped = 0;
for f = 1:numel(files)
    text = strrep(fileread(fullfile('units', files(f).name)), char(13), '');
    parts = regexp([char(10) text], '\n%% ', 'split');
    lesson = false;
    before = '';
    for p = 2:numel(parts)
        cut = find([parts{p} char(10)] == char(10), 1);
        head = strtrim(parts{p}(1:cut-1));
        code = strtrim(parts{p}(cut+1:end));
        if strncmp(head, 'lesson', 6), lesson = true; before = ''; continue, end
        if strncmp(head, 'practice', 8), lesson = false; before = ''; continue, end
        if in_octave && ~isempty(regexp(head, ' R20\d\d[ab] ', 'once')), skipped = skipped + 1; continue, end
        % The exercises of one lesson continue each other, so run them together.
        [output, problem] = run_code([before char(10) code]);
        if lesson, before = [before char(10) code]; end %#ok<AGROW>
        first = strtok(regexprep(code, '^.*?\n%>\n', ''), char(10));
        if isempty(problem)
            good = good + 1;
            fprintf(report, 'ok     %s | %s | %s\n', files(f).name(1:2), first, strtrim(regexprep(output, '\s+', ' ')));
        else
            bad = bad + 1;
            fprintf(report, 'ERROR  %s | %s | %s\n', files(f).name(1:2), first, strrep(problem, char(10), ' '));
        end
        close all
    end
end
total = sprintf('%d ran without errors, %d errors, %d skipped', good, bad, skipped);
fprintf(report, '%s\n', total);
fclose(report);
disp(total)
disp('Send the file matlab_report.txt to get the exercises marked as checked.')
end

function [output_, problem_] = run_code(code_)
% Its own workspace, so exercises cannot change each other.
output_ = ''; problem_ = '';
try
    at_ = regexp(code_, '\nfunction ', 'once');
    if isempty(at_)
        output_ = evalc(code_);
    elseif exist('OCTAVE_VERSION', 'builtin') % Octave wants the functions first
        eval(code_(at_:end));
        output_ = evalc(code_(1:at_));
    else % MATLAB accepts functions only in a script file
        file_ = fopen('exercise_run.m', 'w'); fprintf(file_, '%s', code_); fclose(file_);
        clean_ = onCleanup(@() delete('exercise_run.m')); clear exercise_run, rehash
        output_ = evalc('exercise_run');
    end
catch err_
    problem_ = err_.message;
end
end
