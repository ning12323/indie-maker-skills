#!/usr/bin/env node
/**
 * Dry-run verifier: ensures install.js resolves category-skill names correctly.
 * Usage: node bin/verify-install.js
 */

const fs = require("fs");
const path = require("path");

const repoRoot = path.resolve(__dirname, "..");
const skillsSource = path.join(repoRoot, "skills");

const EXPECTED = [
  "product-product-grill",
  "product-competitor-research",
  "engineering-vertical-slice-dev",
  "engineering-indie-saas-stack",
  "ship-vercel-ship",
  "ship-github-readme-star",
  "setup-setup-indie-skills",
];

function findSkillFiles(dir) {
  const results = [];
  if (!fs.existsSync(dir)) return results;
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      results.push(...findSkillFiles(full));
    } else if (entry.name === "SKILL.md") {
      results.push(full);
    }
  }
  return results;
}

function resolveTargetNames() {
  const names = [];
  for (const skillFile of findSkillFiles(skillsSource)) {
    const skillDir = path.dirname(skillFile);
    const skillName = path.basename(skillDir);
    const category = path.basename(path.dirname(skillDir));
    names.push(`${category}-${skillName}`);
  }
  return names.sort();
}

const actual = resolveTargetNames();
const expected = [...EXPECTED].sort();

let failed = false;

if (actual.length !== expected.length) {
  console.error(`Expected ${expected.length} skills, found ${actual.length}`);
  failed = true;
}

for (const name of expected) {
  if (!actual.includes(name)) {
    console.error(`Missing expected skill name: ${name}`);
    failed = true;
  }
}

for (const name of actual) {
  if (name.startsWith("skills-")) {
    console.error(`Invalid category prefix (should not be 'skills-'): ${name}`);
    failed = true;
  }
  if (!expected.includes(name)) {
    console.error(`Unexpected skill name: ${name}`);
    failed = true;
  }
}

if (failed) {
  console.error("\nverify-install: FAILED");
  console.error("Expected:", expected.join(", "));
  console.error("Actual:  ", actual.join(", "));
  process.exit(1);
}

console.log("verify-install: OK");
console.log(`  ${actual.length} skills with correct names:`);
for (const name of actual) {
  console.log(`    - ${name}`);
}
