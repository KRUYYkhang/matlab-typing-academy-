# Testing checklist

## For the owner

- [ ] The site opens with code. The first key counts without a click
- [ ] Click on an empty place, then type: no key is lost
- [ ] Switch dark and light with the button, and with Esc then T in the middle of a text
- [ ] Esc then K, F, R, N and P
- [ ] Practice: Line, Code, Code Block and Project, each in Easy, Medium and Advanced. Do the labels and lengths feel right?
- [ ] Sessions: 1 minute, No mistakes, From memory
- [ ] Turn the sound on. Try Deep, Clicky and Soft in Settings. Is the sound in time with the keys?
- [ ] Lessons: finish unit 1
- [ ] Miss one key often, then choose "My weak keys"
- [ ] Settings: download a backup, erase progress, bring the backup back
- [ ] Copy the 7-joint robot project, paste it into a new MATLAB script and run it
- [ ] Run `check_matlab` in MATLAB

## Before each release

- [ ] `node --test` passes, and `check_matlab` has no errors in Octave
- [ ] Chrome, Edge and Firefox on a real computer, and one real phone
- [ ] Every new asset is listed in `CREDITS.md` with its licence
