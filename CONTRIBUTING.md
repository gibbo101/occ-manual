---
title: Contributing
description: How to report a mistake in the OCC manual, tell us that something unproven works, or add a page.
---

> [!NOTE]
> EA has not endorsed and does not support this product.

# Contributing

The manual is only useful if it is right. The most valuable thing you can send is a report that something on a page is
wrong, or that a step didn't work for you. That something unproven worked is worth telling too: [Still
open](still-open.md) has the list.

## Report a mistake
Open an [issue](https://github.com/gibbo101/occ-manual/issues) with:

- **The page and the claim:** a link, and the sentence or step that is wrong.
- **What you saw instead,** and how you checked: a run, the log, or OCC's code. Say what you did, step by step.
- **The version and build of OCC.** Both stand under Exit Game on its main menu.
- **Your mods**, in their order, if it is about one.

Look through a log or a picture before you send it: [what they can say about
you](playing/reporting-problems.md#what-a-log-says-about-you).

"This didn't work for me" is welcome as well. Say what you tried and what happened.

## Add a fact or a page
Small additions are easiest as an issue: what you found, and how you saw it. Pull requests are welcome too.

- **Facts about OCC go here.** Facts about EA's own client go in the
  [Field Manual](https://gibbo101.github.io/remastered-modding-field-manual/), and are linked from here.
- **One home per fact.** Search first, and add to the page that covers it.
- **Say how you know.** A claim nobody has seen work goes in marked unproven.
- **Write for any mod**, not for one, and for someone who has never seen OCC.

Every page has, in this order:
1. Frontmatter: `title`, `description`, `tags`, `holds_for` (OCC's commit), `status` and `unproven`, a list that may be
   empty.
2. EA's disclaimer, exactly: "EA has not endorsed and does not support this product."
3. "When you need this": who the page is for.
4. The facts, in short sentences.
5. "How it was verified".

A new page also gets a line in the README's page list and in `llms.txt`. To see the website, run `site/build.sh
--serve`, which needs git, rsync and Node 22.

## What can't go in
- **Nothing private**, in text or pictures: no Steam names or numbers, IP addresses, emails, real names or folders of
  your own PC.
- **Nothing of EA's:** no logos, music, films or files of the game.

## Who reviews it
The maintainer, Gibbo101, reviews every change. The manual is written with an AI assistant, Anthropic's Claude, which
also checks what you send against OCC's code. You are credited under the name you choose, if you want to be. What you
send is published under the manual's licence, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
