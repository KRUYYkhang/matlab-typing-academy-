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

## Use it without a mouse

| Where | Keys |
| --- | --- |
| Any page | `Enter` goes to the next step |
| Predict | `1`, `2`, `3` choose an answer |
| Type | Type the code. `Backspace` fixes, `Ctrl+Backspace` removes a word, `Esc` leaves the typing area |
| Copy to MATLAB | Drag over the code and press `Ctrl+C`, or press `Ctrl+C` while typing to copy the whole script |
| After typing | `Enter` continues, `R` types it again |
| Complete | `Enter` goes to the next blank, then checks |
| My texts | `Ctrl+Enter` saves and starts typing |
| Debug | Type the line number, `Enter`, correct the line, `Enter` |

If `^`, `'` or `"` do not appear at once, Windows is set to ENG INTL. Switch to ENG US, or press Space after the symbol.

## Practise your own text

Open **My texts**. Paste a text or import a plain text file, give it a name or topic, and press `Ctrl+Enter`.
For Word or PDF, copy the text and paste it. A text can have up to 5000 characters. Texts stay in your browser and are not uploaded.
Name it with `.m` at the end to get MATLAB colours.

## Folders

```
index.html            the page
start.bat, serve.py   open the site on your computer
css/                  tokens (colours, fonts), layout, components
js/main.js            chooses the page, applies settings, Enter = next
js/lesson-rules.js    checks answers by comparing text
js/custom-text.js     cleans imported text
js/engine/typing.js   typing engine, knows nothing about MATLAB or the screen
js/progress/store.js  saves settings and progress in the browser
js/ui/                pages, lesson steps, typing area, keyboard with hands
courses/matlab/       course.json and one folder per lesson
assets/               icon and fonts with their licences
tests/                automatic tests
```

## Automatic tests (optional)

They need Node.js 22 or newer. In this folder, run `node --test`.

## Mark a lesson as verified

Only after its `demo.m` has been run in real MATLAB. In `lesson.json`, replace `"verified": null` with the MATLAB
release, the date and the SHA-256 fingerprint of the code. A test fails if the code changes afterwards.
Ask Claude to do this and send your MATLAB release and the output.

## Start version control (optional, local only)

If Git is installed, run `git init` in this folder. This creates a history on your computer only and uploads nothing.
