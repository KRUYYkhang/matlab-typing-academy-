// Splits one line of MATLAB code into { text, kind }.
// A quote after a name, a bracket or a dot is a transpose. Any other quote starts text, and a % inside text is not a comment.
const PARTS = /((?<![\w)\].'}])'(?:[^']|'')*'|"(?:[^"]|"")*")|(%.*)|(?<=^\s*|[,;]\s*)(for|while|if|elseif|else|switch|case|otherwise|end|function|break|continue|return)\b/g;

export function tokens(line) {
  const found = [];
  let end = 0;
  for (const m of line.matchAll(PARTS)) {
    if (m.index > end) found.push({ text: line.slice(end, m.index), kind: '' });
    found.push({ text: m[0], kind: m[1] ? 'tok-string' : m[2] ? 'tok-comment' : 'tok-keyword' });
    end = m.index + m[0].length;
  }
  if (end < line.length) found.push({ text: line.slice(end), kind: '' });
  return found;
}
