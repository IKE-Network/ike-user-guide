# Drafting brief: the chapter "The building blocks" of "Using Komet"

KEC, 2026-12-13: the book does not say up front what Komet contains. It needs an introduction to
the building blocks (concepts, STAMPs, patterns, semantics), to description logic, to stated and
inferred definitions, and to navigation. This chapter comes right after _Getting started_.

Every drafting agent of this chapter follows `review/drafting-brief.md` (read it first: task,
sources, wording rules, the general-terms rule, header, figures, evidence file, rules of the work),
with what follows added.

## The chapter

| id | Title (a working title; improve it if a plainer one names the thing) | Type |
|---|---|---|
| `komet-concepts` | Concepts and their descriptions | concept |
| `komet-patterns-and-semantics` | Patterns and semantics | concept |
| `komet-stamps` | STAMPs: every version and who made it | concept |
| `komet-views` | Views: which versions a window shows | concept |
| `komet-definitions` | Stated and inferred definitions | concept |
| `komet-navigation` | Navigating the hierarchy | task |

Cross-reference only these ids and the book's existing ones: komet-actions komet-assistant
komet-benefit-risk-blocks komet-calculator-blocks komet-complex-clauses komet-concept-sets
komet-decision-blocks komet-document-annotations komet-document-editing komet-document-pages
komet-document-tables komet-getting-started komet-instruction-editor komet-kinds-of-data
komet-knowledge-base-composition komet-knowledge-sets komet-opening-a-document komet-rules
komet-side-panel komet-stamped-document komet-stores komet-trash. Titles of the new ones are in the
table above.

## For this chapter

- The reader is new to knowledge bases. Explain each idea once, in plain words, before using its
  name, then show where Komet shows it on screen. Teach the idea first; the controls second.
- Each topic stays within its own subject and points to its neighbours for theirs: concepts do not
  explain STAMPs; STAMPs do not explain views; definitions do not explain navigation.
- Name the knowledge base's own parts with its own words: concept, pattern, semantic, field,
  STAMP, version, Description, fully qualified name, regular name, definition, dialect,
  acceptability (Preferred, Acceptable), module, path, author, status. Plain words for what Komet
  does; the knowledge base's words for what it contains.
- Say "run the reasoner" (or "the ELK reasoner"), never "classify" or "classification".
- Never "slot", "filler" or "facet": a pattern has **fields**.
- Name the parts of a view's STAMP as the view's coordinate menu names them, in its order (Path,
  Position on path, Modules, Module exclusions, Allowed states, Module order), and confirm the
  words in the code (the menu is built from the STAMP coordinate's base properties).
- Facts settled for this knowledge base, which the text must not contradict:
  - Nothing is overwritten: a change makes a new version with its own STAMP. A concept's stated
    definition is superseded version by version; it is not retired and rewritten.
  - Time orders versions only within one path. On different paths, the version on the path nearer
    the view's position comes after, whatever the times (path origins). Do not explain this
    with times alone.
  - The reasoner reasons each stated definition exactly as stated, and never changes one. It reads
    only the definitions the view reads as active.
  - A role concept (such as _Part of_) gets its place in the hierarchy from the super role named in
    its property set, not from a necessary set.
  - Uncommitted work is kept across a restart, by design.
- Examples come from the starter set's own knowledge base (`~/ike-dev/ike-starter-set`; its key file
  of concepts, `ike-koncepts.yml`, names them). Check that an example concept exists there with the
  name you use. No SNOMED CT, LOINC or RxNorm names or codes, and nothing from Komet's test models.
- The lab sources under `~/ike-dev/ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/` include
  topics adapted from IKM's material (`ikm/`). Use them for ideas only; write your own sentences.
- On-screen words come from the Komet working set on main (`~/ike-dev/ike-komet-wsr`, including its
  `komet/` framework and `tinkar-core/`), never a folder whose name contains `꞉`.
- Pictures matter more here than elsewhere: mark up to three `// FIGURE:` lines where seeing the
  screen helps most (a concept window, a stated and an inferred definition, the navigator), and
  give each a full entry in the evidence file's Figures section.

## Sources by topic (start here; follow references as needed)

- `komet-concepts`: `ikm/tinkar-logical-model.adoc`, `ikm/description-semantics.adoc`,
  `ikm/language-dialect.adoc`, `ikm/concepts-codes.adoc`, `ikm/identifier-definition-semantics.adoc`,
  `arch/identity-as-assertion.adoc`; Komet's concept window and its descriptions area.
- `komet-patterns-and-semantics`: `ikm/tinkar-logical-model.adoc`, `ikm/pattern-creation.adoc`,
  `ikm/tinkar-representation.adoc`, `ikm/tinkar-starter-data.adoc`; Komet's pattern and semantic
  windows.
- `komet-stamps`: `ikm/stamp-coordinates.adoc`, `anf/tinkar-versioning.adoc`,
  `arch/knowledge-stamp-changesets.adoc`, `arch/versioned-graphs.adoc`; how Komet shows a version's
  STAMP, its history, and committing or cancelling uncommitted work.
- `komet-views`: `ikm/stamp-coordinates.adoc`, `arch/coordinate-dimension-vocabulary.adoc`,
  `ikm/language-dialect.adoc`; the view menu of a window or card and its coordinates (STAMP,
  language, logic, navigation).
- `komet-definitions`: `ikm/description-logic.adoc`, `ikm/identifier-definition-semantics.adoc`,
  `ikm/logical-expression-stack.adoc`, `ikm/meronomy-nesting.adoc`; Komet's display of a concept's
  stated and inferred definitions (necessary and sufficient sets, role groups, property sets), and
  how a person runs the reasoner in Komet, if they can.
- `komet-navigation`: `ikm/tinkar-starter-data.adoc` (navigation), `ikm/description-logic.adoc`;
  Komet's navigator, a concept's parents and children, and how a view chooses stated or inferred
  navigation.
