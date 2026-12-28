// prepare.mjs <content folder> <layout> <new layout>: gets the copied pages ready for Quartz. The README becomes the
// home page, each page ends with what it holds for and what is unproven, and the sidebar gets the README's order.
import fs from "node:fs"
import path from "node:path"
import matter from "gray-matter"
import yaml from "js-yaml"

const [content, layout, newLayout] = process.argv.slice(2)
const engines = { yaml: (text) => yaml.load(text, { schema: yaml.JSON_SCHEMA }) }

const readme = fs.readFileSync(path.join(content, "README.md"), "utf8")
const pages = [...readme.split("## Pages").pop().matchAll(/\]\(([a-z0-9/-]+)\.md\)/g)].map((link) => link[1])
const order = [...new Set(pages.flatMap((page) => page.split("/")))]
fs.writeFileSync(newLayout, fs.readFileSync(layout, "utf8").replace("README_ORDER", JSON.stringify(order)))

for (const page of pages) {
  const file = path.join(content, page + ".md")
  const text = fs.readFileSync(file, "utf8")
  const { holds_for: holdsFor, unproven = [] } = matter(text, { engines }).data
  const lines = [`> Holds for ${holdsFor}.`]
  if (unproven.length > 0) {
    lines.push(">", "> **Unproven:**", ...unproven.map((claim) => `> - ${claim}`))
  }
  fs.writeFileSync(file, `${text.trimEnd()}\n\n> [!info] How far this page goes\n${lines.join("\n")}\n`)
}

for (const name of fs.readdirSync(content, { recursive: true }).filter((name) => name.endsWith(".md"))) {
  const file = path.join(content, name)
  const text = fs.readFileSync(file, "utf8")
  // Quartz shows the title itself, so the page's own first heading would repeat it.
  fs.writeFileSync(file, text.replace(/\]\(((?:\.\.\/)*)README\.md/g, "]($1index.md").replace(/^# .*\n+/m, ""))
}
fs.renameSync(path.join(content, "README.md"), path.join(content, "index.md"))
