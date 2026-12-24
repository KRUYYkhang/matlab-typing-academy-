// Loads the exercise files once and keeps them.
import { parseUnit } from '../library.js';

async function get(file) {
  const res = await fetch(`courses/matlab/${file}`);
  if (!res.ok) throw new Error(`${file}: ${res.status}`);
  return res.text();
}

let units;
// [{ n, name, lessons, practice }]
export async function loadUnits() {
  try {
    return await (units ??= (async () => Promise.all(JSON.parse(await get('units.json'))
      .map(async (u) => ({ ...u, ...parseUnit(await get(`units/${u.file}`), u.n) }))))());
  } catch (error) {
    units = undefined; // try again next time, the connection may be back
    throw error;
  }
}

let keys;
export const loadKeys = async () => (keys ??= JSON.parse(await get('keys.json')));
