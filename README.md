# MATLAB Typing Academy

A free website for practising real MATLAB code: type it accurately and understand every line.
It does **not** run MATLAB. You run the code yourself in MATLAB or MATLAB Online.

## Open the site on Windows

1. Unzip the folder, for example into `Documents\matlab-typing-academy`.
2. Double-click `start.bat`. A black window opens, then your browser opens <http://localhost:8123>.
3. Keep the black window open while you use the site. Close it to stop.

Do not open `index.html` directly. Browsers block this kind of site when it is opened as a plain file.

### If Python is missing

Install Python from <https://www.python.org/downloads/>, tick "Add python.exe to PATH", then try `start.bat` again.
Or open the folder in VS Code, install the extension "Live Server" and press "Go Live".

## Put it online and get a link (GitHub Pages)

1. Unzip the folder first. GitHub does not open a ZIP for you.
2. On <https://github.com>, create a new **public** repository named `matlab-typing-academy`.
3. Choose **uploading an existing file**. Open the unzipped folder, select everything **inside** it, and drag it in. `index.html` must be at the top level, not inside another folder.
4. Press **Commit changes**.
5. Open **Settings**, then **Pages**. Under "Deploy from a branch", choose `main` and `/ (root)`, then **Save**.
6. Wait a few minutes. Your link is `https://YOUR-USERNAME.github.io/matlab-typing-academy/`.

Anyone with the link can use the site. Each person's progress and texts stay in their own browser.

## How it works

| Page | What you type |
| --- | --- |
| Practice | Random MATLAB code. Easy: single lines. Medium: blocks. Advanced: small projects. My weak keys: more of the keys you miss |
| Lessons | 10 scripts on one topic each, for example "Plot a graph", and 12 keyboard lessons from F and J to symbols |
| My texts | Your own text or code. Paste it or import a plain text file, up to 5000 characters |
| Progress | Speed, accuracy, practice days and weak keys |

The `%` lines explain the code. You type them too, so you read while you type.

## Keys

| Where | Keys |
| --- | --- |
| While typing | `Backspace` fixes, `Ctrl+Backspace` removes a word, `Ctrl+C` copies all the code, `Esc` stops |
| After a text | `Enter` for the next text, `R` to type it again |
| My texts | `Ctrl+Enter` saves and starts typing |

If `^`, `'` or `"` do not appear at once, Windows is set to ENG INTL. Switch to ENG US, or press Space after the symbol.

## Add your own MATLAB code to the site

The code is in normal MATLAB files in `courses/matlab/`. You can open and run them in MATLAB, one section at a time.

- `topic_lessons.m`, `practice_blocks.m`, `practice_projects.m`: start each text with a line `%% Title`.
- `practice_lines.m`: under `%% Lines`, write one comment line, then one code line.
- Use only characters from a US keyboard, no empty lines, and at most 62 characters per line.

## Folders

```
index.html            the page
start.bat, serve.py   open the site on your computer
css/                  tokens (colours, fonts), layout, components
js/main.js            chooses the page, applies settings, Enter = next
js/practice.js        chooses random code, finds weak keys
js/custom-text.js     cleans imported text
js/engine/typing.js   typing engine, knows nothing about MATLAB or the screen
js/progress/store.js  saves settings, progress and texts in the browser
js/ui/                pages, typing area, keyboard with hands
courses/matlab/       all MATLAB code to type
assets/               icon and fonts with their licences
tests/                automatic tests
```

## Automatic tests (optional)

They need Node.js 22 or newer. In this folder, run `node --test`.

## The label "Not yet run in MATLAB"

All code was run in GNU Octave, a free program that is close to MATLAB but not the same.
Remove the label (`notRunTag` in `js/ui/dom.js`) only after the four `.m` files have been run in real MATLAB.

## Start version control (optional, local only)

If Git is installed, run `git init` in this folder. This creates a history on your computer only and uploads nothing.
