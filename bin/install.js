#!/usr/bin/env node
/**
 * Cross-platform installer for indie-maker-skills
 * Usage: node bin/install.js [--cursor|--claude|--agents|--all]
 */

const fs = require("fs");
const path = require("path");
const os = require("os");
const { execSync } = require("child_process");

const repoRoot = path.resolve(__dirname, "..");
const skillsSource = path.join(repoRoot, "skills");
const home = os.homedir();

const args = process.argv.slice(2);
const target = args.includes("--all")
  ? "all"
  : args.includes("--agents")
    ? "agents"
    : args.includes("--claude")
      ? "claude"
      : "cursor";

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

function installTo(destDir) {
  fs.mkdirSync(destDir, { recursive: true });

  for (const entry of fs.readdirSync(destDir, { withFileTypes: true })) {
    if (entry.isDirectory() && entry.name.startsWith("skills-")) {
      const legacyPath = path.join(destDir, entry.name);
      fs.rmSync(legacyPath, { recursive: true, force: true });
      console.log(`  [cleanup] removing legacy ${entry.name}`);
    }
  }

  let count = 0;

  for (const skillFile of findSkillFiles(skillsSource)) {
    const skillDir = path.dirname(skillFile);
    const skillName = path.basename(skillDir);
    const category = path.basename(path.dirname(skillDir));
    const targetName = `${category}-${skillName}`;
    const targetPath = path.join(destDir, targetName);

    fs.rmSync(targetPath, { recursive: true, force: true });
    fs.cpSync(skillDir, targetPath, { recursive: true });
    console.log(`  [ok] ${category}/${skillName} -> ${targetName}`);
    count++;
  }

  console.log(`  -> ${count} skills installed`);
}

console.log("");
console.log("indie-maker-skills installer");
console.log("============================");
console.log("");

const targets = [];
if (target === "cursor" || target === "all") {
  targets.push({ name: "Cursor", path: path.join(home, ".cursor", "skills") });
}
if (target === "claude" || target === "all") {
  targets.push({ name: "Claude Code", path: path.join(home, ".claude", "skills") });
}
if (target === "agents" || target === "all") {
  targets.push({ name: "Codex / cross-agent", path: path.join(home, ".agents", "skills") });
}

for (const t of targets) {
  console.log(`Installing to ${t.name}: ${t.path}`);
  installTo(t.path);
  console.log("");
}

console.log("Done!");
console.log("");
console.log("Next steps:");
console.log("  1. Restart Cursor (or reload window)");
console.log("  2. Run /setup-indie-skills (Cursor/Claude) or $setup-indie-skills (Codex)");
console.log("  3. Start with /product-grill for new projects");
console.log("");
