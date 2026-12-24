# MATLAB Typing Academy

A free website for typing real MATLAB code: get faster and more familiar with MATLAB at the same time.
It does **not** run MATLAB. You run the code yourself in MATLAB or MATLAB Online.

## Open the site on Windows

1. Unzip the folder, for example into `Documents\matlab-typing-academy`.
2. Double-click `start.bat`. A black window opens, then your browser opens <http://localhost:8123>.
3. Keep the black window open while you use the site. Close it to stop.

Do not open `index.html` directly. Browsers block this kind of site when it is opened as a plain file.

If Python is missing, install it from <https://www.python.org/downloads/>, tick "Add python.exe to PATH", then try `start.bat` again.

## Use it

The site opens with code on the screen. Press the first key and the clock starts. No click is needed.

| Page | What it does |
| --- | --- |
| Practice | You choose topic, format, difficulty, keys and session. The site shuffles and does not repeat an exercise before the others had a turn |
| Lessons | 16 units in order. Each lesson has lines that explain themselves, then code that uses them. Also key drills |
| My texts | Your own code or text, up to 20000 characters |
| Progress | Speed, accuracy, practice days, difficult keys and pairs, MATLAB concepts you have typed |
| Settings | Dark or light, typing sound, code size, keyboard guide, backup of your data |

**Format** is what you type, and it sets the length.

| Format | Purpose | Length of a text |
| --- | --- | --- |
| Line | Learn functions, variables and features | 7 to 10 single lines |
| Code | Reach one goal | 20 lines or more |
| Code Block | Model something, for example a feedback control or a prediction | 42 to 77 lines |
| Project | A complete project | 111 to 204 lines |

**Difficulty** is how hard the MATLAB is: Easy, Medium or Advanced.

**Session** is how you type it: the full text, 1, 3 or 5 minutes without a break, No mistakes (a mistake starts the line again), or From memory (the code of a line hides when you start it).

| Keys | Action |
| --- | --- |
| `Enter` | Next line. After a text: next text |
| `Backspace`, `Ctrl+Backspace` | Remove one character, or one word |
| `Ctrl+C` | Copy the code, with the variables it needs |
| `Esc`, then a letter | `R` restart, `N` next, `P` previous, `F` focus mode, `K` keyboard guide, `S` sound, `T` dark or light, `,` settings |

If `^`, `'` or `"` do not appear at once, Windows is set to ENG INTL. Switch to ENG US, or press Space after the symbol.

Your results stay in your browser. Clearing browser data erases them, so save a copy in Settings now and then.

## Check the exercises in MATLAB

All exercises ran in GNU Octave, which is close to MATLAB but not the same. Six of them use functions that Octave does not have, so they have not run anywhere yet.

1. In MATLAB, open the folder `courses/matlab`.
2. Type `check_matlab` and press Enter.
3. It writes `matlab_report.txt`. Every exercise is listed as `ok` or `ERROR`.

After a report without errors, remove the text "Not yet run in MATLAB" (`notRun` in `js/ui/typing-page.js`).

## Add or change exercises

The exercises are normal MATLAB files in `courses/matlab/units/`. You can open them in MATLAB and run one section at a time. Files with functions between the sections need R2024a or newer for that. `check_matlab` works in older releases too.

```matlab
%% practice
%% line 1100 | delete an element
v = [4 8 15 16 23 42];
%>
v(2) = []; % Deletes the second element.
```

- The header is `%% format points | concepts`. The format is `line`, `code`, `block` or `project`. Blocks and projects start with a title and have numbered parts (`% Part 1: ...`).
- The four digits are points from 0 to 2 for MATLAB knowledge, idea, syntax and functions. The site adds 0 to 2 points for symbols. 0 to 3 is Easy, 4 to 6 is Medium, 7 to 10 is Advanced.
- Code above `%>` prepares variables. It is copied for MATLAB but not typed.
- An exercise that needs a newer MATLAB has its release in the header, for example `%% line 1000 R2017a | string`.
- `%% lesson | Title` starts a lesson. `%% practice` starts the practice set.
- `courses/matlab/units.json` lists the units and the functions each unit teaches. The tests fail if an exercise uses a function too early.

## Folders

```
index.html, start.bat   the page, and the way to open it on your computer
css/                    colours and fonts, layout, components
js/main.js              chooses the page
js/library.js           reads the exercises, difficulty, shuffling, weak keys
js/key-sounds.js        calculates the typing sounds, there are no audio files
js/engine/typing.js     typing engine, knows nothing about MATLAB or the screen
js/progress/            saved data and backup files
js/ui/                  pages, typing screen, keyboard guide
courses/matlab/         units, key drills and check_matlab.m
assets/                 icon and fonts with their licences
tests/                  automatic tests: run "node --test" with Node.js 22 or newer
```

Licence: MIT, see `LICENSE`. Fonts: see `CREDITS.md`.
