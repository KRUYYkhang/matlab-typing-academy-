# Development log

## 24 December 2026, milestone 1

Decisions:

- **Mistakes:** the wrong character is marked and must be deleted. The cursor can run at most 5 characters past it.
- **Fair accuracy:** only the first try at each character counts, and only while the text before it is correct. Skipping one letter is one mistake, not five.
- **Enter:** a wrong or missing Enter never moves the cursor to another line.
- **Clock:** starts at the first key. A pause counts for at most 10 seconds.
- **Input:** the site reads the character produced, not the physical key, so other layouts and dead keys work.
- **Storage:** localStorage with the last 200 runs, instead of IndexedDB. It is simpler and enough for now.
- **Answers:** the first answer to each question is the one that counts for "Understanding".
- **Debug step:** compares text with a list of accepted fixes and says so. It cannot judge every valid MATLAB answer.
- **Touch devices:** the typing step is replaced by a short explanation, unless the user says a keyboard is attached.
- **Changed from the mock-ups:** no Practice or Progress menu until they exist, no sound panel until there is sound, automatic fading instead of a Focus button, statistics beside the code so the keyboard fits on a laptop.

## 24 December 2026, after the first review

- **Explanations are now MATLAB comments** inside `demo.m`, so they are typed, copied and run with the code (owner's request). This replaced the separate line-by-line text.
- Predict, Complete and Debug show the script without the explanation lines, because they would give away the answers.
- **Code can be selected and copied during typing.** Mistakes and Enter signs are never part of the copy.
- **My texts** uses the same typing exercise as lessons (`js/ui/exercise.js`). Long lines wrap. Curly quotes, long dashes and tabs are replaced by signs a keyboard can type.
- **Indentation** after Enter is filled in, as in an editor, and is not counted as speed.
- **Fixed:** when the browser refused one save (for example, storage full), older progress could have been treated as empty and overwritten.

## 24 December 2026, release audit

- **Fixed:** the clock kept running for up to 10 seconds after leaving the typing area, which lowered the speed.
- **Fixed:** a long text name without spaces made the page scroll sideways.
- **Fixed:** lesson step names for screen readers did not match the visible text.

## 24 December 2026, typing only

- The owner studies theory in books, so the seven-step course (quizzes, completion, debugging) was removed. It is still in the Git history.
- The site opens straight into random MATLAB code with three levels. The explanations are `%` comments inside the code, typed like the rest.
- A lesson is now one commented script on a topic. Keyboard lessons use real MATLAB words and lines, because code cannot be written with only F and J.
- Weak keys: a key counts after 10 presses and 2 misses. Lines and words with those keys become more likely.
- All MATLAB code is in normal `.m` files, so it can be run section by section.
- Progress saved by the earlier version still loads.

## 24 December 2026, version 2

- **Approved plan:** format, difficulty and mode are independent. Difficulty is a score and length is not part of it.
- **Typing screen:** the code takes about 80% of a 1536 × 730 window. Cards and the side column are gone. The keyboard guide opens on request.
- **Keyboard capture:** any key that writes something goes to the code, wherever the focus is. Fields, browser shortcuts and the Tab key keep their meaning.
- **Shortcuts** use Esc and then a letter, because no browser uses that.
- **Shuffling** counts how often each exercise was shown and prefers the least shown, so no separate list has to be saved.
- **A practice text** holds 6 Lines, 3 Codes, 1 Code Block or 1 Project, so single lines are not over in seconds.
- **Lessons are one text:** four lines, code and a block follow each other without a break.
- **Old exercises** were relabelled and moved into the units, except a few simple lines that were close to new ones.
- **Old progress** is copied to `mta.progress.v1`, then used with the new fields. An import keeps the replaced data in `mta.before-import`.
- **Colours:** comments green, text purple and keywords blue as in the MATLAB editor. The strip above the code uses MATLAB's parula colours.

## 24 December 2026, after the owner's test of version 2

- **Formats have a purpose** (owner's decision): Line teaches functions and features, Code reaches a goal, Code Block models a system, Project is never short. The former blocks and short projects are now Code.
- **A text** has 10 lines (Line) or at least 20 rows (Code). A Code Block or Project is one text.
- **No dead ends:** when a choice has no exercise, the setting changed last stays and the others open up.
- **Sounds** are calculated, so there is no licence to check and no file to load. The sound starts before the screen is drawn.
- **Timed sessions** stop at the limit. Only exercises typed to the end count as shown.
- **From memory** hides code but not comments, so the explanation is the question.
- **Functions in exercises** stand at the end of a text, because MATLAB before R2024a wants that. `check_matlab` writes them to a temporary script.
- **Own texts** can have 20000 characters, enough for a real program.
- **The 7-joint project** checks itself: forward kinematics confirms the angles, and small differences confirm the Jacobian.
- **Few exercises at one level:** other levels of the same topic fill the text, the nearest first, and a message says so.
- **Loading:** a short loading text replaces "The app has not started", which appeared for a moment on every visit.
- **Sound delay:** the owner's computer needs about 50 ms to play any browser sound (measured with `baseLatency` and `outputLatency`), and no browser setting changed that. On our side: the sound card now stays open while the page is visible, and Clicky is loudest after 3 ms instead of 12.
