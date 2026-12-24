// Refreshes the star counts and the "last refreshed" date in README.md.
// Run: node scripts/update-stars.mjs   (set GITHUB_TOKEN to avoid rate limits)
// No dependencies. Needs Node.js 18 or later.
import { readFileSync, writeFileSync, appendFileSync } from "node:fs";

const README = new URL("../README.md", import.meta.url);
const token = process.env.GITHUB_TOKEN || process.env.GH_TOKEN || "";

// A list row looks like: | [owner/repo](https://github.com/owner/repo) | 211k | What it does |
const ROW = /^\| \[([\w.-]+\/[\w.-]+)\]\(https:\/\/github\.com\/([\w.-]+\/[\w.-]+)\) \| ([^|]*) \|/;

function formatStars(n) {
  if (n < 1000) return String(n);
  if (n < 10000) return (n / 1000).toFixed(1) + "k";
  return Math.round(n / 1000) + "k";
}

async function fetchRepo(slug) {
  const res = await fetch(`https://api.github.com/repos/${slug}`, {
    headers: {
      accept: "application/vnd.github+json",
      "user-agent": "awesome-ai-design-repos-star-updater",
      ...(token ? { authorization: `Bearer ${token}` } : {}),
    },
  });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

const lines = readFileSync(README, "utf8").split("\n");
const problems = [];
let rows = 0;
let changed = 0;

for (let i = 0; i < lines.length; i++) {
  const m = lines[i].match(ROW);
  if (!m) continue;
  rows++;
  const slug = m[2];
  try {
    const repo = await fetchRepo(slug);
    if (repo.archived) problems.push(`${slug} is archived`);
    if (repo.full_name.toLowerCase() !== slug.toLowerCase()) {
      problems.push(`${slug} has moved to ${repo.full_name}`);
    }
    const stars = formatStars(repo.stargazers_count);
    if (stars !== m[3].trim()) {
      lines[i] = lines[i].replace(ROW, `| [${m[1]}](https://github.com/${slug}) | ${stars} |`);
      changed++;
    }
  } catch (err) {
    // Keep the old number so one failed lookup never blanks a row.
    problems.push(`${slug} could not be read (${err.message})`);
  }
}

if (rows === 0) {
  console.error("No list rows found in README.md. Has the table format changed?");
  process.exit(1);
}
if (problems.length === rows) {
  console.error("Every lookup failed. Leaving README.md untouched.");
  process.exit(1);
}

const today = new Date().toISOString().slice(0, 10);
const DATE_LINE = /(Star counts last refreshed: )\d{4}-\d{2}-\d{2}/;
const out = lines.join("\n");
if (!DATE_LINE.test(out)) {
  console.error('Could not find the "Star counts last refreshed" line in README.md.');
  process.exit(1);
}
writeFileSync(README, out.replace(DATE_LINE, `$1${today}`));

console.log(`Checked ${rows} repos, ${changed} star counts changed, ${problems.length} problems.`);
for (const p of problems) console.log(`  - ${p}`);

if (process.env.GITHUB_STEP_SUMMARY) {
  const summary = [
    `Checked **${rows}** repos, **${changed}** star counts changed.`,
    problems.length ? `\nNeeds a look:\n${problems.map((p) => `- ${p}`).join("\n")}` : "\nNo problems found.",
  ].join("\n");
  appendFileSync(process.env.GITHUB_STEP_SUMMARY, summary + "\n");
}
