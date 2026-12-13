# Evidence: komet-definitions

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/definitions.adoc`, "Stated and inferred definitions".
Design topics read: `ike-lab-documents/.../ikm/description-logic.adoc`, `ikm/identifier-definition-semantics.adoc`, `ikm/logical-expression-stack.adoc`, `ikm/meronomy-nesting.adoc` (ideas only).
Written from the code on main (Komet working set, every subproject on `main`), not from a running Komet.
Paths are relative to `~/ike-dev`; `wsr/` stands for `ike-komet-wsr/`, `kview/` for `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/`, `skin/` for `kview/controls/skin/`, `ss/` for `ike-starter-set/`, `koncepts.yml` for `ss/ike-changeset/target/ike-koncepts.yml` (extracted from the starter set's knowledge base, 2026-12-13 05:48), `terms/` for `ss/ike-terms/src/main/java/network/ike/foundation/ike/terms/`.

## Checked

What a definition is

1. A definition is a tree of EL++ statements; the stated one is "as its author stated it", the inferred one "as the reasoner inferred it from what was stated ... written by the reasoner, never by hand": `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelPattern.java:45-47,60-62`.
2. Komet's default logic is the EL++ profile, with the stated and inferred axiom patterns: `wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/Coordinates.java:53-61`.
3. The reasoner reads the stated definitions of every concept (all versions of the stated pattern, through the view) before reasoning: `wsr/tinkar-core/reasoner/reasoner-elk-snomed/src/main/java/dev/ikm/tinkar/reasoner/elksnomed/ElkSnomedDataBuilder.java:116-131`.
4. The reasoner is ELK: `ElkSnomedReasonerService.java:74-77` (same folder); it is chosen first and selected in the Reasoner tray's menu: `wsr/komet/classification/src/main/java/dev/ikm/komet/reasoner/ReasonerResultsNode.java:89-118`.

The parts of a definition

5. A definition is drawn as a tree with the concept's own chip at the top and its sets beneath: `skin/KLReadOnlyDiTreeControlSkin.java:167-200`; both fields set the root concept: `kview/klauthoring/readonly/ditreefield/KlReadOnlyDiTreeField.java:41`, `kview/klauthoring/editable/ditreefield/KlStatedAxiomDiTreeField.java:90`.
6. Headings are drawn in capitals: `skin/KLReadOnlyDiTreeControlSkin.java:510-511`; so are field titles: `skin/KLReadOnlyBaseControlSkin.java:40-52`.
7. ▾ folds a heading's part away and ▸ opens it: `skin/KLReadOnlyDiTreeControlSkin.java:293-302`.
8. Headings _Necessary set_, _Sufficient set_, _Role group_: `skin/KLReadOnlyDiTreeControlSkin.java:228-247`; a property set is headed by its concept's name, _Property set_: `skin/KLReadOnlyDiTreeControlSkin.java:256-259`, `koncepts.yml:22241`; regular names are shown by default: `Coordinates.java:132-140,247`.
9. Necessary set: "always true of a concept"; sufficient set: differentiates a concept, and a concept with one "is considered defined": `koncepts.yml:20745-20746,25326-25327`. The reasoner reads a sufficient set as an equivalence and a necessary set as a subclass statement: `ElkSnomedDataBuilder.java:384-406`.
10. A concept in a set is an is-a (a parent): `skin/KLReadOnlyDiTreeControlSkin.java:306-308`; reasoner: `ElkSnomedDataBuilder.java:562-567`.
11. A role is drawn `∃ (role type) → [value]`: `skin/KLReadOnlyDiTreeControlSkin.java:335-353`.
12. Role group: roles considered together: `koncepts.yml:23453-23454`; drawn as a heading over its roles: `skin/KLReadOnlyDiTreeControlSkin.java:242-247`; read by the reasoner: `ElkSnomedDataBuilder.java:571-574`.
13. A property set names the role's super role and marks it transitive (or reflexive): `ElkSnomedDataBuilder.java:490-505`.
14. _Author_'s stated definition: one necessary set of _Model concept_ and `∃ (Part of) → [STAMP]`, status primitive: `terms/foundation/Section6.java:21-27`; `koncepts.yml:2569-2575`.
15. _Module_, _Path_, _Status value_ and _Time_ have the same stated definition: `koncepts.yml:20338-20344` (Module), `21391-21397` (Path), `25057-25063` (Status value), `25714-25720` (Time).
16. _Part of_'s stated definition is a property set containing _Role type_ and _Transitive Feature_: `terms/foundation/Section41.java:312-330`; _Transitive Feature_ marks a role transitive: `ElkSnomedDataBuilder.java:499-500`; names: `koncepts.yml:21345` (Part of), `23491` (Role type), `26062` (Transitive Feature).
17. A role concept takes its hierarchy place from its super role, not from a necessary set (settled fact): `ElkSnomedDataBuilder.java:237-262`; `terms/foundation/Section41.java:319-324` (the source comment says the same, and that the reasoner refuses a definition that is both a class's and a role's).

Primitive and sufficiently defined

18. Only necessary sets: primitive; a sufficient set: sufficiently defined: `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/controls/KonceptBadge.java:1601-1606`. _Author_ is primitive: `koncepts.yml:2575`.
19. The hypothetical concept: a sufficient set is reasoned as an equivalence (item 9), and the five concepts each state _Model concept_ and `∃ (Part of) → [STAMP]` (items 14-15), so EL reasoning places them under it. Checked against the code and the starter set; not run (see Not checked 2).
20. A chip shows its mark before its identicon: `kview/controls/ComponentItemNode.java:106-108`; read from the inferred definition, falling back to the stated one: `kview/controls/ComponentItemNodeFactory.java:94-97`; `KonceptBadge.java:1587-1606`. A root has no parents: `KonceptBadge.java:1598-1600`.
21. Glyphs and names ≡ _Sufficiently defined_, ⊑ _Primitive_, ⊤ _Taxonomy root_: `ike-docs/koncept-core/src/main/java/network/ike/docs/konceptcore/KonceptStatus.java:54-60` at tag `v139` (the working tree is on a feature branch; identical there and on `main`); Komet uses koncept-core 139: `wsr/komet-bom/pom.xml:77`.
22. Pointing at the mark shows its name: `kview/controls/ComponentItemNode.java:112,232`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/controls/KonceptStatus.java:162-170`.
23. *Settings*, *Components* page, *Definition status* (on by default): `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/settings/settings-dialog.fxml:29,59,79-88`; `kview/mvvm/view/settings/SettingsDialogController.java:204`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/settings/KonceptGlyphSettings.java:44-45`; journal's *Settings* button: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:333-342`.

Seeing a concept's two definitions

24. Double-clicking a search result opens the standard Concept window (Alt for the classic one): `kview/mvvm/view/search/SortResultConceptEntryController.java:140-151`.
25. Its *Axiom* section: inferred definition on top, stated below: `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/editor/StandardEditorWindows.java:130-136,372-386`.
26. Field titles are the field meaning's name and a colon: `kview/klfields/BaseDefaultKlField.java:43`; meanings _EL++ Stated terminological axioms_ and _EL++ Inferred terminological axioms_: `terms/foundation/Section71.java:283-284,312-313`, `terms/foundation/Section10.java:33-35,204-206`, `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelConcept.java:97,147`; shown by default: `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/editor/model/EditorFieldModel.java:93`; `kview/mvvm/view/genpurpose/control/standard/PatternSemanticsStandardPresenter.java:170-195`.
27. The inferred definition is read-only, with a lock, _READ-ONLY_ and the tooltip _This field can't be edited_: `kview/klfields/KlFieldHelper.java:235-247`; `skin/KLReadOnlyDiTreeControlSkin.java:127-137`.
28. It names the concept's direct inferred parents (and its roles): `wsr/ikm-reasoner/elk-snomed/src/main/java/dev/ikm/elk/snomed/NecessaryNormalFormBuilder.java:212-224`; `wsr/tinkar-core/language-extensions/owl-extension/src/main/java/dev/ikm/tinkar/ext/lang/owl/OwlElToLogicalExpression.java:152-170`.
29. The stated definition is edited in place: `kview/klfields/KlFieldHelper.java:235-247`; `kview/klauthoring/editable/ditreefield/KlStatedAxiomDiTreeFieldFactory.java:31`; its read-only marker is hidden: `skin/KLDiTreeControlSkin.java:146`.
30. A change is a new active version of the definition (settled fact: superseded, not retired): `kview/klauthoring/editable/ditreefield/KlStatedAxiomDiTreeField.java:198-222`.
31. Resting on a concept chip opens that concept's stated definition beneath it; pin button _Keep open_; Esc closes: `skin/DiTreeDefinitionPeek.java:35-52,58,223,333`; installed on every chip: `skin/KLReadOnlyDiTreeControlSkin.java:368-373`; stated definitions: `KlReadOnlyDiTreeField.java:37-38`, `kview/controls/KLDiTreeControlFactory.java:58-59`.
32. A new concept has no inferred definition until the reasoner runs: `KonceptBadge.java:1596-1597`; the reasoner makes it: `wsr/tinkar-core/reasoner/reasoner-service/src/main/java/dev/ikm/tinkar/reasoner/service/InferredResultsWriter.java:922-942`; Komet's main code runs the reasoner only from the classification module (no other `ReasonerService` user in `wsr/komet`, `wsr/komet-desktop`, `wsr/komet-claude-plugin`).

Running the reasoner

33. A knowledge base assembled from the starter set is reasoned as it is assembled: `ss/ike-kb/pom.xml:18-21`.
34. Journal sidebar button, tooltip _Reasoner_: `journal.fxml:230-239`; its tray is loaded for every journal: `kview/mvvm/view/journal/JournalController.java:2127,2935-2984`; `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppPages.java:499`.
35. Tab _Reasoner Results_: `ReasonerResultsNode.java:71`; tabs take the node's title: `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/tabs/DetachableTab.java:35-43`.
36. The menu button sits at the upper left, before the label _Reasoner_: `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/TopPanelFactory.java:141,157`; `ReasonerResultsNode.java:83,156-157`; *Run reasoner*: `ReasonerResultsNode.java:133-137`; the test items are off: `ReasonerResultsNode.java:75`.
37. Step messages and the end message: `wsr/komet/classification/src/main/java/dev/ikm/komet/reasoner/ui/RunReasonerTaskBase.java:67,74,82,90`; `RunReasonerFullTask.java:38`; shown in the journal's progress pop-up with the cancel button's text: `kview/mvvm/view/progress/ProgressController.java:117-121`; _Cancel Reasoner_: `ReasonerResultsNode.java:214`.
38. A second run from the same tray is incremental and confirms first (OK/Cancel); with no edits, header _No edits to process._ and _Run full reasoner?_: `ReasonerResultsNode.java:175-191,274-294`; ready after a full run: `ElkSnomedReasonerService.java:203-205`.
39. The run reads through the tray's view, made from the journal's view and overridable: `wsr/komet/classification/src/main/java/dev/ikm/komet/reasoner/ReasonerResultsNodeFactory.java:55`; `JournalController.java:2943-2944`; `ReasonerResultsNode.java:208`; *Coordinates* in the menu: `TopPanelFactory.java:88-93`.
40. Only active stated definitions are read (settled fact): `ElkSnomedDataBuilder.java:119-131`.
41. The reasoner never changes a stated definition: it writes only the inferred axioms, inferred navigation and inferred equivalence patterns: `InferredResultsWriter.java:57-58,323-330`.
42. A concept with no stated definition has no inferred one: `InferredResultsWriter.java:64-66,527,721`.
43. Results are written at once (committed), as new versions where the view reads none, a retired one or a different one, with the classifier as author: `InferredResultsWriter.java:64-65,307-319,528`.
44. What is written: inferred definition, inferred parents and children, equivalences: `InferredResultsWriter.java:57-58,323-330`; equivalences are written only where the store has the inferred equivalence pattern, which the starter set has: `koncepts.yml:17266`, `terms/ClassificationModelSet.java:48,75`.
45. Panes _Concept set size:_ (concepts reasoned over), _Equivalencies_ (count of equivalent sets) and _Inferred changes_ (concepts with changed inferred definitions), each with a count or _none_: `wsr/komet/classification/src/main/java/dev/ikm/komet/reasoner/ReasonerResultsController.java:325,365-378`; `wsr/komet/classification/src/main/resources/dev/ikm/komet/reasoner/ReasonerResultsInterface.fxml:17,38,46`; `InferredResultsWriter.java:569-572`.

## Left out

- Inclusion sets (_Inclusion set_ heading), interval roles (`I (…) →`), features (`⒡ (…)`), data and interval property sets, disjointness: built (drawn and reasoned), but the starter set has none and the topic is long enough; cut for length.
- Nested role values (`∃ R.(…)`): the reasoner reads them (`ElkSnomedDataBuilder.java:576-583`), but the Concept window's tree draws only concept values of a role (`skin/KLReadOnlyDiTreeControlSkin.java:345-350`), so a nested value would not show. Not described; the caller may want to know.
- Editing a stated definition (its menus and *+* button): covered by `komet-actions`; cross-referenced.
- The marks _No stated definition_ (C) and the multiple-parents fork (⋎): the fork belongs to navigation; C is rare.
- The reasoner choices in the Reasoner tray's menu (*Use …* items for the ELK, absence and interval reasoners): the ELK reasoner is selected by default; the item names carry licensed-terminology wording, so not quoted.
- The *Cycles* and *Orphans* panes: never filled on main (the only results built in a run, `InferredResultsWriter.java:569-572`, go through `ClassifierResults.java:144-145`, which sets both empty), so they always read _none_. Not built.
- The *NextGen Reasoner* sidebar tray: a mock-up showing fixed sample numbers (`kview/mvvm/view/reasoner/NextGenReasonerController.java:69-77`). Not built.
- *Compare Concepts* on the *Equivalencies* tree, the *Activity* and *Completions* tabs, the *Stamp coordinate*, *Logic coordinate* and *Edit coordinate* panes: left out for length.
- The classic concept window (Alt+double-click) and its reasoner button (*Run full reasoner*, *Redo navigation*): older window.
- Reasoning on a remote datastore, the fix-up option, results left at a moment, the empty-sufficient-set filter: internals or not on a newcomer's path.
- Where results are written (the view's path and time): that is the `komet-stamps`/`komet-views` subject.
- From the design topics: negation and measurement kept out of description logic, individual names, the "Implication Set" (Komet has an inclusion set, not an implication set), identifier semantics and OWL string import (out of scope, `komet-concepts`), the five-layer logical expression stack (internals), part-whole proposals for packaging and laboratory panels and the anatomy model (plans; licensed content), reflexive and antisymmetric part-of, logical nesting (see above). Design rationale throughout.

## Not checked

1. The Concept window on screen. The book's existing picture `getting-started-concept-window.png` (Komet 26.1213.949) shows the classic concept window (*AXIOMS*, *EL++* with the tooltips _Inferred Axioms_ and _Stated Axioms_, rows such as _Necessary set: Decision tree_), not the standard window that main opens on double-click. The topic describes main's standard window from the code (section *Axiom*, field titles, _READ-ONLY_); confirm on screen when the figures are taken, and check that the section name shows as *Axiom*.
2. The hypothetical sufficiently defined concept was not run through the reasoner; the outcome follows from the code (item 19), not from a run.
3. That a second *Run reasoner* in a fresh session of the tray really goes the incremental way after a full run (traced in code only, item 38).

## Figures

1. `komet-definitions-author`
   - State: fresh starter-set knowledge base; a journal; the sidebar's *Nextgen Search* button (`journal.fxml:217`), type `Author`, press Enter, double-click the result named _Author_ (fully qualified name _Author_). In its Concept window, scroll to the *Axiom* section; leave the definition status marks on.
   - Take: the Concept window's *Axiom* section (the section's titled pane, style class `.pattern-titled-pane`, with both tree fields, `.ditree-container`).
   - Caption: The inferred and stated definitions of Author.
   - Alt text: The Axiom section of the Concept window for Author. Above, the inferred definition, marked read-only with a lock; below, the stated definition. Each starts with Author, and beneath it a necessary set containing Model concept and the role Part of with the value STAMP.
2. `komet-definitions-part-of`
   - State: same knowledge base; open _Part of_ (fully qualified name _Part of (SOLOR)_) in a Concept window; rest the pointer on the _Role type_ chip in its stated definition until its definition opens, and pin it with its *Keep open* button.
   - Take: the *Axiom* section with the open definition beneath the _Role type_ chip.
   - Caption: Part of is a role, defined by a property set; resting on Role type shows that concept's own definition.
   - Alt text: The stated definition of Part of: a property set containing Role type and Transitive Feature. Beneath the Role type chip, a pop-up shows Role type's own stated definition, a necessary set containing Role (`koncepts.yml:23491-23497`).
3. `komet-definitions-reasoner-results`
   - State: same knowledge base and journal; choose the sidebar's *Reasoner* button (`#reasonerToggleButton`); in the *Reasoner Results* tab open the menu at the upper left and choose *Run reasoner*; wait for _Reasoner run complete in_.
   - Take: the Reasoner tray (the *Reasoner Results* tab, style id `classification-results-node`, `ReasonerResultsNode.java:70`), with its three tabs visible.
   - Caption: The Reasoner tray after the reasoner has run on the starter set.
   - Alt text: The Reasoner tray with the tabs Reasoner Results, Activity and Completions. Reasoner Results shows the menu button and the label Reasoner, then Concept set size with a count, Equivalencies and Inferred changes with their counts or none, and the coordinate panes of the run.

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-definitions-author` is the _Author_ that is a model concept (the fifth search result): three concepts are named _Author_.
- `komet-definitions-reasoner-results` is taken after a run on the starter set: _Concept set size: 1,977_, and _none_ for cycles, orphans, equivalencies and inferred changes.
