# Evidence: komet-concepts

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/concepts.adoc`, "Concepts and their descriptions".
Design sources read: `ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/ikm/tinkar-logical-model.adoc`, `ikm/description-semantics.adoc`, `ikm/language-dialect.adoc`, `ikm/concepts-codes.adoc`, `ikm/identifier-definition-semantics.adoc`, `arch/identity-as-assertion.adoc`.
Checked against the Komet working set on main (root 399bc78, komet 86b330e9, tinkar-core 1f8a8edf) and the starter set on main.

Paths are relative to `~/ike-dev`. Abbreviations:
`wsr/` = `ike-komet-wsr/`;
`kv/` = `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/`;
`gp/` = `kv/mvvm/view/genpurpose/`;
`te/` = `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/`;
`kl/` = `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/`;
`ss/` = `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/`.

## Checked

One idea, one identity

1. The example concepts exist in the starter set: _Decision tree_ (fully qualified name _Decision tree (IkeFoundation)_, regular name _Decision tree_): `ss/DecisionTreeSet.java:103-109,395-404`; _English Language_ with regular name _English language_: `ss/foundation/Section2.java:45-47`.
2. A concept's identity is one or more UUIDs, any of which identifies it; a component may gain UUIDs when two are found equivalent; within a knowledge base a UUID maps to one component: `wsr/tinkar-core/common/src/main/java/dev/ikm/tinkar/common/id/PublicId.java:32-34,50-52`.
3. Decision tree's UUID is `700949d7-c16c-5274-8409-6e8f78a464a7`: `ike-starter-set/ike-changeset/target/ike-koncepts.yml:6789-6799` (the starter set's generated key file of concepts).
4. A concept contains only its identity and its versions, and a concept version only its STAMP: `te/entity/ConceptRecord.java:35-39`; `te/entity/ConceptVersionRecord.java:26`.
5. Names, definitions and identifiers are semantics that refer to the concept: `te/entity/SemanticRecord.java:36-39` (`referencedComponentNid`); the descriptions, identifier and dialect semantics written on one concept: `ss/foundation/Section18.java:96-105`.
6. The identicon is drawn from the component's UUIDs (sorted), not from its name: `gp/WindowBanner.java:314-323`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/Identicon.java:206-235`.

Seeing a concept's identifiers

7. The identifiers are listed under the name at the top of the window (grid row 1, under the title row): `gp/WindowBanner.java:111-122,150-157,178-182,229-232`; `gp/GenPurposeWindowView.java:183-189`.
8. The first line is _Komet ID:_ and the first UUID; every UUID is listed, then the external identifiers; one control per line in a column: `kv/controls/PublicIDListControl.java:18,30-49`; `kv/controls/skin/PublicIDListControlSkin.java:34-44`.
9. An identifier from another source is shown as the source's name, a colon and the value, and UUID-source identifiers are left out: `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/observable/read/SnapshotReads.java:93-125`.
10. _English Language_ has three UUIDs: `ss/foundation/Section2.java:45`; `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelConcept.java:32`.
11. Pointing at an identifier shows a button with the tooltip _Copy to Clipboard_; it copies the text after the first colon, trimmed: `kv/controls/skin/PublicIDControlSkin.java:62-85,97-121`.
12. *Nextgen Search* finds the component named by a typed or pasted UUID: `kv/mvvm/view/search/NextGenSearchController.java:248-252,287-293`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/search/IdentifierQuery.java:31-45,108-130`.

Descriptions

13. A description is a semantic of the Description Pattern, whose four fields are language, text, case significance and description type: `ss/foundation/Section71.java:143-144`; `ss/NarrativeContentSet.java:80-90`.
14. The three description types and their regular names (_Fully qualified name_, _Regular name description type_, _Definition_): `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelConcept.java:202,212,227`; `ss/foundation/Section18.java:96-99,180-183,216-219`.
15. A fully qualified name tells a concept apart from concepts with similar names (the starter set's definition of the type): `ss/foundation/Section18.java:99`.
16. Komet does not publish a new concept until it has a fully qualified name: the fully qualified name column is required, and *Publish* stays disabled in create mode until required patterns are satisfied: `kl/editor/StandardEditorWindows.java:202-220,389-406`; `gp/GenPurposeDetailsController.java:953-962`.
17. A regular name is a synonym, and a concept can have several (each `synonym(...)` adds one): `te/entity/builder/ConceptBuilder.java:84-90,215-223`.
18. A definition description is text in the Description Pattern; the definition reasoned with is the EL++ stated axioms semantic, shown separately under *Axiom*: `kl/editor/StandardEditorWindows.java:179-191,372-387`; `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelPattern.java:47`.
19. A description's language is a concept (a component field), such as _English Language_; other language concepts exist: `ss/foundation/Section71.java:144`; `ss/foundation/Section18.java:97`; `KernelConcept.java:22-72`.
20. Case significance says whether capitalization matters: `ss/foundation/Section45.java:21-24,45-48`.
21. A description is not overwritten: a rewording is a new version of the same description semantic, and retiring is a new version with an inactive STAMP; the Concept window's edit form composes a new version of the same semantic: `te/entity/builder/ConceptBuilder.java:239-254,503-515`; `gp/GenPurposeFieldsController.java:275-283`.

Dialect and acceptability

22. A dialect is "the dialect of the language"; the starter set's dialects are named _US English dialect_ and _GB English dialect_: `ss/foundation/Section42.java:21-24,69-71,93-95`.
23. Acceptability values _Preferred_ and _Acceptable_ ("acceptable, but not preferred"): `ss/foundation/Section40.java:33-35,45-48`.
24. Acceptability is a separate semantic on the description, one per dialect pattern, each with one acceptability field: `ss/foundation/Section71.java:337-342,401-402`; for example `ss/foundation/Section18.java:103-105`.
25. Two dialect patterns, each recording its own acceptability, let one concept carry a spelling Preferred in each dialect: item 24; `te/coordinate/language/calculator/LanguageCalculatorWithCache.java:261-284`; `ss/NarrativeContentSet.java:91-95`.
26. The name Komet shows: descriptions in the view's language, of the first description type in the view's order that has any, then the one Preferred, trying the view's dialect patterns in order (any of them when none is Preferred): `te/coordinate/language/calculator/LanguageCalculator.java:344-346`; `LanguageCalculatorWithCache.java:194-204,219-291,315-335`. The top of the Concept window names the concept this way: `gp/WindowBanner.java:309-317`.
27. The view Komet starts with: English, regular name before fully qualified name, US dialect before GB dialect: `te/coordinate/Coordinates.java:132-141,243-251`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/window/WindowSettings.java:75`; `kl/preferences/KlGlobalPreferenceKeys.java:19`. The view options start the same way: `kl/controls/FilterOptions.java:420-444`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/temp/FxGet.java:46-48`.

The Concept window

28. The window's tab reads *Concept*: `kl/editor/StandardEditorWindows.java:41,142`; `gp/GenPurposeDetailsController.java:566`.
29. The top shows the identicon and the view's name, the identifiers under them, and at the right the STAMP of the latest committed version: `gp/WindowBanner.java:66-72,159-171,178-182,234-286,309-327`.
30. The *Description* section: _Fully qualified names:_ and _Other names:_ in two columns, each filtered to its description type and showing only the text; _Definition:_ on the row below, spanning both columns: `kl/editor/StandardEditorWindows.java:60,130-138,179-191,206-227,234-283`. The screen shows these titles in capitals (`gp/WindowSections.java:580-583`); the topic writes them as the code has them, as the getting-started topic does.
31. The *Axiom* section, inferred definition above, stated below: `kl/editor/StandardEditorWindows.java:372-387`.
32. A section's title shows its name, and its pencil button, tooltip _Edit Fields_, stands at the right end of the title bar: `gp/WindowSections.java:350,388`; `kv/controls/skin/SectionTitledPaneSkin.java:245-249,553-582`.
33. The pencil's menu lists the concept's semantics of the section's pattern, here its descriptions: `gp/SectionEditMenu.java:100-133`; `gp/GenPurposeDetailsController.java:214-220`.
34. Choosing one opens its edit form in the properties panel at the window's right, titled _Pattern Fields_, with one editor for each field: `gp/GenPurposeDetailsController.java:839-846`; `gp/GenPurposePropertiesController.java:143-147`; `gp/GenPurposeFieldsController.java:76,210-222,286-291`; `gp/GenPurposeFieldsView.java:133`; `gp/GenPurposeWindowView.java:443-451,493-503`.
35. *Cancel* puts the fields back and closes the panel: `gp/GenPurposeFieldsView.java:55,102`; `gp/GenPurposeFieldsController.java:353-357`.

## Left out

- Identity as an assertion (`arch/identity-as-assertion.adoc`): equivalence between keys as a versioned, attributed claim that can hold on one path and not another, degrees of resolution, and reversible logical merges. Not built as anything a user does on main: no control asserts or retracts an equivalence. Only the model's part is built (a public ID can gain UUIDs), and the topic says only that.
- Every example in the IKM sources from SNOMED CT, LOINC and RxNorm (terms, identifier sources and values, case-significance and description-type mappings, US and GB reference sets): licensed terminology.
- Creating a new language, identifier source or description type concept: authoring, not this topic's scope.
- Language query requirements (word variants, misspellings, word order, regular expressions, grouping by hierarchy) and naming guidance (consistent fully qualified names, no synonym narrower than its concept) from `ikm/language-dialect.adoc`: modelling guidance and search design, not checked as built. The topic says only that a UUID typed into Nextgen Search finds its concept.
- Value sets, hierarchies, URU principles and description logic (`ikm/concepts-codes.adoc`), and patterns, semantics, STAMPs and stated-definition sets (`ikm/tinkar-logical-model.adoc`, `ikm/identifier-definition-semantics.adoc`): the topics komet-concept-sets, komet-navigation, komet-definitions, komet-patterns-and-semantics and komet-stamps.
- The third case significance value: its starter-set regular name, _Initial character case insensitive_, contradicts its fully qualified name, _Description initial character case sensitive (SOLOR)_ (`ss/foundation/Section45.java:69-72`), so naming it would mislead.
- The language coordinate's module tie-break and description pattern list, and how to change a view's language, dialect and description type: internal detail or the views topic.
- The properties panel's other tabs (*HIERARCHY*, *HISTORY*, *COMMENTS*), the timeline, *Publish*, create mode, the *Add …* items of the *Edit Fields* menu, *Submit* and *Reset form*, the preview a description gets when you point at it in the menu: editing and other topics.
- The older concept window and its description forms with dialect and acceptability boxes (`kv/mvvm/view/properties/EditDescriptionFormController.java`, `kv/mvvm/view/descriptionname/DescriptionNameController.java`): an older window. The standard Concept window has no control that shows a description's acceptability, so the topic says where acceptability takes effect (the name Komet shows), not where it is displayed.
- The Komet Assistant's description changes: see komet-assistant.
- Nids and how a UUID maps to one: internal.

## Not checked

1. That every reference to a concept is by its identity rather than by a name (for example, the concepts inside a stated definition's tree). Checked only for a semantic's referenced component (item 5) and for the identicon (item 6).

## Figures

1. `komet-concepts-identifiers`
   - State: a fresh starter-set knowledge base, a journal open. Open *Nextgen Search*, paste `02018e5a-46ba-5297-92f1-6931b9f98a12`, press Enter, and double-click the result _English language_. In its Concept window, point at the first identifier line so the copy button shows.
   - Take: the top of the Concept window, the banner: `.concept-detail-banner-background` (the `WindowBanner`), which contains `#windowTitle`, `#identifierControl` and `#stampViewControl`; the copy button is `.copy-to-clipboard-button`.
   - Caption: The top of the Concept window for English language, with its three UUIDs.
   - Alt text: The top of a Concept window: the identicon and the name English language, three identifier lines under it, the first starting Komet ID:, a copy button beside the first line, and the STAMP of the latest version at the right.
2. `komet-concepts-concept-window`
   - State: same knowledge base; in *Nextgen Search* type `Decision tree`, press Enter, and double-click the result _Decision tree_. Leave the window at its opening size, with the *Description* and *Axiom* sections open.
   - Take: the whole Concept window, `#detailsOuterBorderPane` (style class `.gen-purpose-window` with `.concept-window-theme`).
   - Caption: The Concept window for Decision tree.
   - Alt text: A Concept window: the tab reads Concept; at the top the identicon, the name Decision tree, its Komet ID and its STAMP; a Description section with the fully qualified name Decision tree (IkeFoundation), the other name Decision tree and the definition below them; and an Axiom section with the inferred and stated definitions.
3. `komet-concepts-description-fields`
   - State: the window of figure 2. Choose the pencil on the *Description* section's title bar (`.add-pencil-button`), and choose _Decision tree (IkeFoundation)_ in the menu. Take the picture, then choose *Cancel*.
   - Take: the whole Concept window with the panel open at its right (`#detailsOuterBorderPane`, the panel in `#propertiesSlideoutTrayPane`).
   - Caption: The fields of the fully qualified name of Decision tree.
   - Alt text: A Concept window with a panel open at its right, titled Pattern Fields, showing the description's language English language, its text Decision tree (IkeFoundation), its case significance and its description type, with Cancel, Reset form and Submit buttons below.

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-concepts-description-fields` shows the fields of _decision-tree_, a regular name, not the fully qualified name: the *Edit Fields* menu names every description _Decision tree in Description Pattern_, and the first is this one.
- All three are taken in the standard Concept window, reached through the *Unpublished changes* tray (`figures/README.adoc`).
