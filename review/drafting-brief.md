# Drafting brief for a topic of "Using Komet"

This is the brief every drafting agent of the first book was given, so a topic can be
drafted again the same way when Komet changes. The per-topic part (id, sources, scope)
is given with each request.

## The task

You draft ONE topic of "Using Komet", a public user-help book, in the help repository
`~/ike-dev/ike-user-guide`. The book is read on the web and in Komet's own help window.
Readers are people who use Komet, not its developers.

## What to read

- The design topics named for your topic, under
  `~/ike-dev/ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/dev/`.
  They describe intent, plans and decisions; much of what they describe is not built.
  They are sources, not text to copy.
- The house style: two topics of the book,
  `~/ike-dev/ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/stamped-document.adoc`
  and `.../komet/assistant.adoc`. Match their voice, their use of bold and italics,
  and their description lists.
- The other topics of the book in that folder, so you do not repeat them:
  cross-reference them instead.
- The code, to check every claim: the Komet working set on main at `~/ike-dev/ike-komet-wsr`,
  and, for the names the starter set gives its concepts, `~/ike-dev/ike-starter-set`.
  Never read or cite a folder under `~/ike-dev` whose name contains `꞉` (U+A789):
  those are sibling working sets whose work is not landed on main.

## What to write

Describe only what the code on main does today.
Write every on-screen word exactly as the code has it: buttons, menu items, labels,
prompts, tooltips, status lines.
Put the names of controls, menus, cards and windows in bold (`*Save*`), and words the
screen shows as text or status in italics (`_Replied in_`), as the house style does.

Wording rules:

- Second person, present tense, task first: start a section with what the reader wants
  to do, then the steps (`. step`) or the controls (`Name:: what it does`).
- "contains", never "holds". "terminology", never "vocabulary". "IKE Document", never
  "Komet doc". "version", not "build". Plain words: never slot, filler or facet.
- Kinds of data by reach: knowledge, shared, local; shared data is removed, ubiquitous
  data is retired.
- Name the parts of a view's STAMP as the STAMP coordinate menu does.

Leave out: design rationale, plans, open questions, decisions, internals (class,
module and method names, threads, data structures, file formats a user never sees),
anything not built on main, host names, real people's names (a fictional example name
such as Ada Lovelace is fine, as the house style does), email addresses, issue numbers,
file paths, and licensed terminology (no SNOMED CT, LOINC or RxNorm names or codes in
examples: use the starter set's own concepts).

**General terms only (2026-12-13):** no topic, sample or picture may name a regulator or a review
programme, or describe a regulatory decision, an inspection, a medical product or its testing. Many lab
topics, and Komet's own test models, were written for such work: never draw an example from them. Describe
every capability in general terms, with examples from everyday clinical or operational choices, and say
in each sample that its numbers are invented.

Length: 500 to 900 words of prose (never more than 1,000). One sentence per line.
Sections with `==`; no deeper than `===`.

The file starts with exactly this header (fill in the angle brackets; 3 to 8 keywords
that do not repeat words of the title). The summary is ONE sentence, written for a person
choosing which topic to read: what the topic lets them do. It goes in twice, the same both
times: the Komet Assistant reads `:description:`, the registry reads `:topic-summary:`.

```
// komet-<name>
// Topic: <Title>
// Type: <task | concept | reference>
// Status: draft
:topic-id: komet-<name>
:topic-type: <task | concept | reference>
:topic-status: draft
:topic-keywords: <keyword>, <keyword>, <keyword>
:topic-summary: <One sentence.>
:description: <The same sentence.>

[[komet-<name>]]
= <Title>
```

Cross-reference another topic of the book as `xref:komet-<id>[Its title]`, using only
the ids listed with your request.

## Figures

Do not write `image::` lines. Where a picture would help a reader follow the steps, put
a comment line `// FIGURE: <figure-name>` at that point (figure names are lowercase words
joined by hyphens, starting with your topic's name). At most three per topic.
A picture supports the steps and never replaces them: the text must read completely
without it, because Komet's help window does not show pictures.
The pictures are taken from a Komet opened on the starter set's own knowledge base, with
no licensed terminology, on a window of modest size.

## The evidence file

Write `~/ike-dev/ike-user-guide/review/evidence/komet/<name>.md` with four sections:

- **Checked**: each claim the topic makes, numbered, with `path:line` of the code that
  confirms it. Paths relative to `~/ike-dev`, never absolute.
- **Left out**: what the design topics describe that the topic does not say, and why
  (not built on main; internal; plan; out of this topic's scope).
- **Not checked**: each claim you could not confirm in the code. Prefer cutting a claim
  to leaving it here.
- **Figures**: for each `// FIGURE:` line, its name; the Komet state to set up from a
  fresh starter-set knowledge base (what to open, choose, type or select); what to take
  (the whole window or one control; give the control's `#id` or `.style-class` from the
  code where you can); a caption; and alt text.

## Rules of the work

- Write only your topic file and your evidence file. Read only under `~/ike-dev`.
- Do not build, run Komet, or run any git command that changes anything.
- If the feature is not built on main, write no topic: write the evidence file saying
  what is and is not built, and report that.
- Report back in a few lines: the title, the word count, the numbers of Checked and
  Not checked items, and what the design topics describe that you found not built.
