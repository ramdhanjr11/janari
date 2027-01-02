// Fails when an Android manifest asks for a permission that
// docs/en/security.md does not allow.
// Usage: node tool/check_permissions.mjs [manifest], the source one by default.
import { readFileSync } from 'node:fs';

const manifest = process.argv[2] ?? 'android/app/src/main/AndroidManifest.xml';
const allowed = new Set([
  'android.permission.RECORD_AUDIO',
  'android.permission.ACCESS_COARSE_LOCATION',
  'android.permission.POST_NOTIFICATIONS',
  'android.permission.SCHEDULE_EXACT_ALARM',
]);
// AndroidX adds this one to protect the app's own broadcasts.
const internal = /\.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION$/;

const used = [...readFileSync(manifest, 'utf8')
  .matchAll(/<uses-permission[^>]*android:name="([^"]+)"/g)].map((m) => m[1]);
const unknown = used.filter((name) => !allowed.has(name) && !internal.test(name));

unknown.forEach((name) => console.error(`${manifest}: ${name} is not allowed`));
console.log(`${used.length} Android permissions checked, ${unknown.length} not allowed`);
process.exit(unknown.length ? 1 : 0);
