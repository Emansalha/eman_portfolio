// Opens the running site in Chromium, scrolls through the whole page and saves screenshots
// for a phone and a desktop width. Also records console output (Flutter errors such as overflows).
import { chromium } from 'playwright';
import fs from 'fs';
const out = process.argv[2] || 'shots';
fs.mkdirSync(out, { recursive: true });
const url = process.argv[3] || 'http://localhost:8080/';
const sizes = [
  { name: 'phone', width: 390, height: 844, scale: 2 },
  { name: 'desktop', width: 1440, height: 900, scale: 1 },
];
const browser = await chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader'] });
for (const s of sizes) {
  const page = await browser.newPage({ viewport: { width: s.width, height: s.height }, deviceScaleFactor: s.scale });
  const log = [];
  page.on('console', (m) => log.push(`[${m.type()}] ${m.text()}`));
  page.on('pageerror', (e) => log.push(`[pageerror] ${e.message}`));
  await page.goto(url, { waitUntil: 'load', timeout: 180000 });
  await page.waitForTimeout(25000);
  let prev = null;
  for (let i = 0; i < 60; i++) {
    const buf = await page.screenshot();
    if (prev && Buffer.compare(prev, buf) === 0) break;
    fs.writeFileSync(`${out}/${s.name}_${String(i).padStart(2, '0')}.png`, buf);
    prev = buf;
    await page.mouse.move(s.width / 2, s.height / 2);
    await page.mouse.wheel(0, s.height * 0.8);
    await page.waitForTimeout(1600);
  }
  fs.writeFileSync(`${out}/${s.name}_console.txt`, log.join('\n'));
  await page.close();
}
await browser.close();
