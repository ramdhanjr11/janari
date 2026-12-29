// Fails when a hand-written Dart file is longer than the limit in
// docs/en/code-guidelines.md.
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { join } from 'node:path';

const root = process.argv[2] ?? '.';
const maxLines = 300;
const generated = /\.(g|freezed|gr|mocks)\.dart$|[\\/]l10n[\\/]generated[\\/]/;

function dartFiles(dir) {
  if (!existsSync(dir)) return [];
  return readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    const path = join(dir, entry.name);
    if (entry.isDirectory()) return dartFiles(path);
    return path.endsWith('.dart') && !generated.test(path) ? [path] : [];
  });
}

const files = dartFiles(join(root, 'lib'));
const tooLong = files
  .map((file) => [file, readFileSync(file, 'utf8').trimEnd().split('\n').length])
  .filter(([, lines]) => lines > maxLines);

tooLong.forEach(([file, lines]) => console.error(`${file}: ${lines} lines, limit ${maxLines}`));
console.log(`${files.length} Dart files checked, ${tooLong.length} too long`);
process.exit(tooLong.length ? 1 : 0);
