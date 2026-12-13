# Evidence: komet-complex-clauses

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/complex-clauses.adoc`.
Code read on main: `ike-komet-wsr/complex-clause-plugin` (branch main, 2c2fad2), `ike-komet-wsr/komet`,
`ike-komet-wsr/tinkar-core`, `ike-komet-wsr/komet-claude-plugin`, `ike-komet-wsr/komet-desktop`, and
`ike-starter-set` (branch main). Below, `CCA` is
`ike-komet-wsr/complex-clause-plugin/src/main/java/network/ike/komet/complexclause/ui/ComplexClauseArea.java`
and `CCP` is `ike-komet-wsr/complex-clause-plugin/src/main/java/network/ike/komet/complexclause`.

## Checked

1. A clause is "what a concept adds that its definition cannot say, as one expression that can be evaluated" (the starter set's definition of Complex concept clause). `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/ComplexConceptClauseSet.java:75-78`
2. It is kept on the concept it is about, beside the stated and inferred definitions. `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/ComplexConceptClauseSet.java:85-92`; the semantic references the concept: `CCP/ClauseStore.java:109-110`
3. A concept has at most one clause: the clause semantic's identity is derived from the pattern and the concept, so every save writes the same semantic. `CCP/ClauseStore.java:83-86`, `CCP/ClauseStore.java:109`
4. Each part of a clause is named by a concept of the starter set. `CCP/terms/ComplexClauseTerms.java:30-35`, `CCP/terms/ComplexClauseTerms.java:83-140`, `CCP/model/ClauseSemantic.java:30-54`
5. The plugin ships in Komet's plugins layer. `ike-komet-wsr/komet-desktop/pom.xml:671-678`
6. The journal's *+* menu has an entry named after each tool area; this one is *Complex Clause*. `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/journal/JournalController.java:873-882`; `CCA:70`, `CCA:385-388`
7. The card's title is the tool's name. `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/ToolCard.java:73-81`
8. The card has its own view, set by the coordinate (crosshair) button with tooltip _Coordinates_, and the tool reads through it. `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/ToolCard.java:92-108`, `ToolCard.java:145`; `CCA:99-112`
9. The view chooses the names shown (tree rows, CQL) and decides kinds (evaluation). `CCA:307-309`, `CCA:222-224`, `CCA:236-237`; `CCP/eval/EvaluationContext.java:85-94`
10. Toolbar order: field, Load, Insert sample, Explicate → CQL, Evaluate, Save clause, then the status/verdict label. `CCA:119-138`
11. The field's prompt is _Concept UUID_. `CCA:120`
12. Any one of the concept's UUIDs loads it. `CCA:299-305`; test `ike-komet-wsr/complex-clause-plugin/src/test/java/network/ike/komet/complexclause/ui/ComplexClauseAreaLoadTest.java:60-71`
13. The last item shows _—_ at first, then messages and verdicts. `CCA:134-135`, `CCA:271-285`
14. Load shows the latest version of the clause the card's view sees. `CCA:188`; `CCP/ClauseStore.java:66-80`
15. _Loaded clause_. `CCA:194`
16. The tree is at the left, the CQL pane at the right. `CCA:155-159`
17. The tree's top row is the clause's top operator, and every part is open beneath its parent. `CCA:257-268`; `CCP/model/ClauseExpression.java:90-93`
18. Row text: connectives, comparisons, aggregates and range operators by their operator name (_OR_, _AND_, _GREATER_OR_EQUAL_, ...); _Not_; _Exists_; _In value set_; _ValueSetRef: <name>_; _Retrieve: <name>_; _Property: <source>.<path>_; _Quantity <value> <unit>_; _Code: <name>_. `CCA:311-336`; operator names are the enum constants `CCP/model/ClauseSemantic.java:32-54`
19. _Quantity 40.0 kg/m2_: a quantity's value is kept as a float, so 40 is shown as 40.0. `CCP/model/ClauseExpressionBuilder.java:266-275`; `CCP/model/ClauseAdaptor.java:278-280`; `CCA:331`
20. _Enter a concept UUID_ for an empty field. `CCA:166-169`
21. _Not a valid UUID_. `CCA:197-198`; `ComplexClauseAreaLoadTest.java` (textThatIsNotAUuidIsRefused)
22. _No concept with that UUID in this knowledge base_, and the card clears what it showed so no clause is saved on a concept the field does not name. `CCA:176-186`; `CCA:242-244`
23. _No clause on this concept — use "Insert sample" to start one_ with the concept loaded. `CCA:187-192`
24. _This knowledge base has no clause model: its starter set is older than the clause editor needs_ when the knowledge base lacks the starter set's clause pattern. `CCA:171-174`; `CCP/ClauseStore.java:53-57`
25. The card does not change a clause's parts one by one: the tree has no editing, and only Load and Insert sample set the clause shown. `CCA:140-148`, `CCA:188`, `CCA:210`
26. Insert sample needs a loaded concept (_Load a concept first_), replaces the clause shown, and says _Inserted sample clause (not yet saved)_. `CCA:205-214`
27. The sample: the loaded concept (as a code) in the set of the loaded concept's kinds, or "BMI determination".value at least 40 kg/m2. `CCA:338-346`
28. Explicate → CQL writes CQL into the pane: one `valueset "<name>" = ECL{ << <name> }` per set the clause refers to, then one `define "<loaded concept's name>":` with the clause as its body. `CCA:216-229`; `ike-komet-wsr/complex-clause-plugin/src/main/java/network/ike/komet/complexclause/cql/ClauseToCqlProjector.java:81-96`, `ClauseToCqlProjector.java:198-202`
29. A concept is named by the description the view chooses, else its own description, else its least UUID. `CCP/model/ConceptText.java:55-59`, `ConceptText.java:68-74`
30. Loading a concept or inserting the sample empties the pane. `CCA:183`, `CCA:196`, `CCA:212`
31. _// Explication failed:_ and the reason. `CCA:225-228`
32. Verdicts _MET_ (green #1b8a3a), _NOT MET_ (red #b3261e), _INDETERMINATE_ (amber #8a6d00). `CCA:271-280`; `CCP/eval/Verdict.java:23-27`
33. The card evaluates about the loaded concept. `CCA:236-237`
34. In value set: tests the concept of a Code part, else the loaded concept; met when it is a kind of the set's concept, else not met. `CCP/eval/ClauseEvaluator.java:150-168`; `CCP/eval/EvaluationContext.java:85-94`; a concept is a kind of itself: `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/navigation/calculator/NavigationCalculatorWithCache.java:160-170`
35. Exists over a retrieve with a set: met or not met by kind; over anything else indeterminate. `CCP/eval/ClauseEvaluator.java:140-148`
36. Comparisons compare two numbers; the card supplies no recorded values, so a comparison that reads a property is indeterminate, as are counts, sums and ranges. `CCP/eval/ClauseEvaluator.java:120-136`, `ClauseEvaluator.java:172-182`, `ClauseEvaluator.java:74-76`; the card's context is made with no values: `CCA:236-237`, `CCP/eval/EvaluationContext.java:40`, `EvaluationContext.java:74-76`
37. AND, OR and Not follow the three outcomes as stated. `CCP/eval/ClauseEvaluator.java:82-116`
38. _Nothing to explicate_, _Nothing to evaluate_, _Nothing to save_ with no clause shown. `CCA:217-220`, `CCA:232-235`, `CCA:242-245`
39. _Saved clause_; the save is committed at once (no pending change to publish). `CCA:246-250`; `CCP/ClauseStore.java:108-111`; `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/transaction/StampedWriter.java:50-67`
40. The saved clause is a new version of the concept's one clause. `CCP/ClauseStore.java:109`; `StampedWriter.java:55-57`
41. The save's STAMP: author, module and path are fixed (KernelConcept.USER, KometConcept.DEVELOPMENT_MODULE, KernelConcept.DEVELOPMENT_PATH), whose starter set names are _Author_, _Development module_ and _Development path_. `CCA:248-249`; `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/foundation/Section6.java:21-23`, `foundation/Section56.java:46-48`, `foundation/Section26.java:47-49`. The edit coordinate menu names these Author, Module and Path: `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/controls/EditCoordinateOptions.java:24-28`
42. _Save failed:_ and the reason. `CCA:251-254`
43. The Komet Assistant has no tools of its own for clauses: no module outside the plugin refers to the clause model (searched `komet-claude-plugin/src`, `komet/*/src`, `komet-stamped-document-plugin/src`, `komet-text-knowledge-plugin/src` for COMPLEX_CONCEPT_CLAUSE, ClauseStore, complexclause, ClauseToCqlProjector, ClauseEvaluator: no match).
44. The Assistant's concept_semantics tool lists every semantic on a concept, writing a tree field out by the names of its vertices; change_history shows how a semantic changed. `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/tools/GraphTools.java:404-430`, `GraphTools.java:1000-1012`, `GraphTools.java:1094-1099`, `GraphTools.java:542-546`; `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/koncept/DefinitionText.java:60-63`

## Left out

- Plugin packaging (JPMS module, PluggableService, KlToolArea, ServiceLoader), the adaptor layer, the vertex/property model and the identity table: internal.
- Richer graphical editing (operand pickers, value-set search, drag reordering) from `dev/clause-editor.adoc` "Later": not built; the card edits no part of a clause.
- A read-only renderer that shows a clause in a concept's details wherever the semantic appears: not built (the plugin provides only the tool area, its layout-editor factory and an identity table, `ike-komet-wsr/complex-clause-plugin/src/main/java/module-info.java:62-69`).
- A live FHIR-engine round trip over the projected CQL: not built.
- Saving "with the journal's STAMP context" (`dev/clause-editor.adoc`): not as built; the save uses a fixed author, module and path, which the topic states.
- The Layer 1 header of explication (a value set "from the inferred EL++ classification" of the concept): the static `ClauseToCqlProjector.project(concept, calculator)` writes it, but the card's Explicate does not call it, so no reader sees it.
- Re-emitting to ECL or FHIRPath; numeric bounds through the Value Constraint pattern: not built.
- Evaluation over ANF statements or recorded instance values: not built; the card supplies no values (stated in the topic as its effect).
- Three-valued mapping onto CQL's null semantics, the Layer 1 / Layer 2 placement rule, "CQL is a projection, never the store", native evaluation without a FHIR runtime: design rationale.
- The bootstrap of terms by the plugin and a `.pb.zip` distribution (`dev/clause-starter-set.adoc`): superseded; the plugin writes no terms and reads the starter set's (`CCP/terms/ComplexClauseTerms.java:30-35`). That a clause saved under the plugin's old identities is not read: history, left out.
- The starter set's own names for the operators (Presence AND, Concept set membership, ...): the card shows operator names, not these.
- _Load failed:_ and the reason (`CCA:199-202`): an unexpected-error path, left out for length.
- The knowledge layout editor's Controls palette also lists *Complex Clause* (`ike-komet-wsr/complex-clause-plugin/src/main/java/module-info.java:64-65`; `ike-komet-wsr/komet/knowledge-layout-editor/src/main/java/dev/ikm/komet/kleditorapp/view/ControlBrowserItem.java:29-39`): layout design, out of this topic's scope.
- Complex concept specifications in `komet-claude-plugin` (the `complex-concept` block, its editor with Uniform and Focused expansions, the Promote to complex concept action, the concept disclosure): a different model (Complex concept pattern, not the clause pattern), out of this topic's scope; partly topic `komet-decision-blocks`.
- Concept set specifications: topic `komet-concept-sets`.

## Not checked

- That the coordinate button shows a crosshair: the code names it "the coordinate crosshair" (`ToolCard.java:93`) and gives it the style class `coordinate` (`ToolCard.java:100`); the icon itself comes from a stylesheet not read.
- The cross-reference titles _Concept sets_ and _Decision tree blocks_: the second matches what other drafts of the book use; the first is a guess, since `komet-concept-sets` was not yet in the folder.

## Figures

### komet-complex-clauses-sample

- Set up: fresh starter-set knowledge base; open a journal; *+* › *Complex Clause*. Paste `06d905ea-c647-3af9-bfe5-2514e135b558` (one of the UUIDs of the starter set's English language concept) into the field; choose *Load* (the label says _No clause on this concept — use "Insert sample" to start one_); choose *Insert sample*; choose *Explicate → CQL*. Widen the divider if the CQL line is cut off.
- Take: the whole Complex Clause card (the card's own chrome; the tool sets no `#id` or style class of its own, its parts are a JavaFX `ToolBar`, `TreeView` and `TextArea` in a `SplitPane`, `CCA:137-159`).
- Expected, from the code (not observed): the tree reads _OR_ › _In value set_ › _Code: English language_, _ValueSetRef: English language_; _GREATER_OR_EQUAL_ › _Property: BMI determination.value_, _Quantity 40.0 kg/m2_. The pane reads `valueset "English language" = ECL{ << English language }`, a blank line, `define "English language":` and `(("English language" in "English language") or ("BMI determination".value >= 40 'kg/m2'))` (the name is whatever the view chooses).
- Caption: The Complex Clause card with the sample clause on a concept, its tree at the left and its CQL at the right.
- Alt text: A Complex Clause card. Its toolbar has a UUID field and the buttons Load, Insert sample, Explicate → CQL, Evaluate and Save clause. At the left, a tree with OR at the top and two branches, In value set and GREATER_OR_EQUAL, each with its two parts. At the right, CQL text with a valueset line and a define.

### komet-complex-clauses-verdict

- Set up: as for the first figure, then choose *Evaluate*.
- Take: the card's toolbar only (the JavaFX `ToolBar`, style class `.tool-bar`; the verdict is the last `Label` on it, styled inline, `CCA:271-280`).
- Expected, from the code (not observed): _MET_ in white on green, since the concept tested is a kind of itself and OR is met by one met part.
- Caption: The verdict of Evaluate, at the end of the toolbar.
- Alt text: The Complex Clause toolbar, ending in a green rounded label that reads MET.
