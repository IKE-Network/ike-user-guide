# Drafting brief for a topic of "Using the IKE Dashboard"

This is the brief every drafting agent of the IKE Dashboard's help book is given, so a topic
can be drafted again the same way when the Dashboard changes. The per-topic part (id, title,
scope) is given with each request.

## The task

You draft ONE topic of "Using the IKE Dashboard", a public user-help book, in the help
repository `~/ike-dev/ike-user-guide`. The book's id is `ike-dashboard`. It is read as one HTML page
that the Dashboard carries and opens in the browser, and on the web. Readers are people who use
the Dashboard to keep Komet and their knowledge bases current, not its developers.

## What to read

- The code, to check every claim: the Dashboard on `main` at `~/ike-dev/ike-dashboard`, above all
  `ike-dashboard-app/src/main/java/network/ike/dashboard/app/` (`DashboardView.java` builds the
  window; `DashboardCommand.java` and `WindowCommands.java` the command line).
- Its `README.md`, which describes most features in one place.
- The design topic `dev-ike-dashboard` in
  `~/ike-dev/ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/dev/ike-dashboard.adoc`
  (and the design topics it names, if they help). It describes intent, plans and decisions; much
  of it may not be built. It is a source, not text to copy.
- The house style: two topics of the first book,
  `~/ike-dev/ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/stamped-document.adoc`
  and `.../komet/getting-started.adoc`. Match their voice, their use of bold and italics, and
  their description lists.
- The other topics of this book, under `.../network.ike.guides/dashboard/`, as they appear (other
  agents write them at the same time): cross-reference them instead of repeating them.
- Never read or cite a folder under `~/ike-dev` whose name contains `꞉` (U+A789): those are
  sibling working sets whose work is not landed on main.

## What to write

Describe only what the code on main does today.
Write every on-screen word exactly as the code has it: buttons, menu items, labels, prompts,
tooltips, status lines, notice titles.
Put the names of controls, menus, views and windows in bold (`*Get from Nexus…*`), and words the
screen shows as text or status in italics (`_New on Nexus_`).
Where the words differ by operating system (the code's `Finder.name()` and `Finder.trashName()`:
Finder and Trash on a Mac, other names on Windows), give the Mac words and say once what Windows
shows, as the code has it.

Wording rules:

- Second person, present tense, task first: start a section with what the reader wants to do,
  then the steps (`. step`) or the controls (`Name:: what it does`).
- "contains", never "holds". "terminology", never "vocabulary". "version", not "build", for a
  Komet or a knowledge base the reader chooses (the screen's own words stay as they are).
  Plain words: never slot, filler or facet.
- Kinds of data by reach: knowledge, shared, local.
- A fictional name where an example needs a person: _Robin Example_. Never a real person's name.

Leave out: design rationale, plans, open questions, decisions, internals (class, module and
method names, threads, data structures, file formats a user never sees), anything not built on
main, host names (say *Nexus*, as the screen does; the one public address you may give is the
download page `https://ike.network/dashboard`), real people's names, email addresses, issue
numbers, and licensed terminology (no SNOMED CT, LOINC or RxNorm names; for a knowledge base in
an example use _ike-starter-set_, _pizza-kb_ or a made-up name).
Folder names the screen itself shows, such as `~/Solor`, may be given as the screen gives them.

**General terms only (2026-12-13):** no topic, sample or picture may name a regulator or a review
programme, or describe a regulatory decision, an inspection, a medical product or its testing. Many lab
topics, and Komet's own test models, were written for such work: never draw an example from them. Describe
every capability in general terms, with examples from everyday clinical or operational choices, and say
in each sample that its numbers are invented.

Length: 400 to 900 words of prose (never more than 1,000). One sentence per line.
Sections with `==`; no deeper than `===`.

The file starts with exactly this header (fill in the angle brackets; 3 to 8 keywords that do
not repeat words of the title). The summary is ONE sentence, written for a person choosing which
topic to read: what the topic lets them do. It goes in twice, the same both times: the Komet
Assistant reads `:description:` to choose and open topics, and the registry reads
`:topic-summary:`.

```
// dashboard-<name>
// Topic: <Title>
// Type: <task | concept | reference>
// Status: draft
:topic-id: dashboard-<name>
:topic-type: <task | concept | reference>
:topic-status: draft
:topic-keywords: <keyword>, <keyword>, <keyword>
:topic-summary: <One sentence.>
:description: <The same sentence.>

[[dashboard-<name>]]
= <Title>
```

The title names the task or the thing, as the first book's titles do. Keep the topic id given
to you exactly: the Assistant and links open topics by id.

Cross-reference another topic of this book as `xref:dashboard-<id>[Its title]`, using only the
ids and titles listed with your request.

## Figures

Do not write `image::` lines. Where a picture would help a reader follow the steps, put a
comment line `// FIGURE: <figure-name>` at that point (figure names are lowercase words joined by
hyphens, starting with `dashboard-` and your topic's name). At most three per topic.
A picture supports the steps and never replaces them: the text must read completely without it.

## The evidence file

Write `~/ike-dev/ike-user-guide/review/evidence/dashboard/<name>.md` with four sections:

- **Checked**: each claim the topic makes, numbered, with `path:line` of the code that confirms
  it. Paths relative to `~/ike-dev`, never absolute.
- **Left out**: what the README and the design describe that the topic does not say, and why
  (not built on main; internal; plan; out of this topic's scope; another topic's).
- **Not checked**: each claim you could not confirm in the code. Prefer cutting a claim to
  leaving it here.
- **Figures**: for each `// FIGURE:` line, its name; the state to set up in the Dashboard (which
  view, what to choose); what to take (the whole window or one part; give the control's text or
  style class from the code where you can); a caption; and alt text. No licensed knowledge base
  may show in a picture.

## Rules of the work

- Write only your topic file and your evidence file. Read only under `~/ike-dev`.
- Do not build, run the Dashboard or Komet, or run any git command that changes anything.
  Use `/usr/bin/grep` (the shell's `grep` skips files).
- If the feature is not built on main, write no topic: write the evidence file saying what is
  and is not built, and report that.
- Report back in a few lines: the title, the summary, the word count, the numbers of Checked
  and Not checked items, and what the README or design describes that you found not built.
