// Checks that docs/en and docs/id hold the same pages and headings,
// and that every relative link, image and anchor in Markdown exists.
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';

const root = process.argv[2] ?? '.';
const skipped = new Set(['.git', 'node_modules', 'build', '.dart_tool']);
const errors = [];

function markdownFiles(dir) {
  return readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    if (skipped.has(entry.name)) return [];
    const path = join(dir, entry.name);
    if (entry.isDirectory()) return markdownFiles(path);
    return entry.name.endsWith('.md') ? [path] : [];
  });
}

const withoutCode = (text) => text.replace(/^```[^]*?^```/gm, '');
const headings = (text) => [...withoutCode(text).matchAll(/^(#+) (.+)$/gm)];
const slug = (title) =>
  title.toLowerCase().replace(/[^\p{L}\p{N}\s_-]/gu, '').trim().replace(/\s/g, '-');

function checkLanguagePairs() {
  const [en, id] = ['en', 'id'].map((lang) => readdirSync(join(root, 'docs', lang)));
  for (const page of new Set([...en, ...id])) {
    if (!en.includes(page) || !id.includes(page)) {
      errors.push(`docs: ${page} is missing in one language`);
      continue;
    }
    const [a, b] = ['en', 'id'].map((lang) =>
      headings(readFileSync(join(root, 'docs', lang, page), 'utf8')).map((h) => h[1]).join(' '));
    if (a !== b) errors.push(`docs: ${page} has a different heading structure in en and id`);
  }
}

function checkLinks(file) {
  const text = withoutCode(readFileSync(file, 'utf8')).replace(/`[^`\n]*`/g, '');
  const links = [
    ...[...text.matchAll(/\]\(([^)\s]+)\)/g)].map((m) => m[1]),
    ...[...text.matchAll(/(?:src|srcset|href)="([^"]+)"/g)].map((m) => m[1]),
  ].filter((link) => !/^(https?:|mailto:)/.test(link));
  for (const link of links) {
    const [path, anchor] = link.split('#');
    const target = path ? resolve(dirname(file), decodeURI(path)) : file;
    if (!existsSync(target)) errors.push(`${file}: ${link} does not exist`);
    else if (anchor && target.endsWith('.md')) {
      const known = headings(readFileSync(target, 'utf8')).map((h) => slug(h[2]));
      if (!known.includes(decodeURI(anchor))) errors.push(`${file}: no heading for ${link}`);
    }
  }
}

checkLanguagePairs();
const files = markdownFiles(root);
files.forEach(checkLinks);
errors.forEach((error) => console.error(error));
console.log(`${files.length} Markdown files checked, ${errors.length} problems`);
process.exit(errors.length ? 1 : 0);
