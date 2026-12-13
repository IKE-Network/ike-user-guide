# Evidence for `komet-patterns-and-semantics` (Patterns and semantics)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/patterns-and-semantics.adoc`.
Sources read: `ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/ikm/tinkar-logical-model.adoc`,
`.../ikm/pattern-creation.adoc`, `.../ikm/tinkar-representation.adoc`, `.../ikm/tinkar-starter-data.adoc`;
the book's `assistant.adoc`, `stamped-document.adoc`, `getting-started.adoc`, `kinds-of-data.adoc`,
`knowledge-base-composition.adoc`, `actions.adoc` and `complex-clauses.adoc`, so as not to repeat them.
Code read on `main` of `ike-komet-wsr` (komet, knowledge-layout, kview, rules, tinkar-core) and `ike-starter-set`;
no sibling working set was read. Prose: 875 words, headings excluded (910 with headings).

Shorthand used below (all relative to `~/ike-dev`):

- `KV` = `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview`
- `KVR` = `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview`
- `KL` = `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout`
- `TE` = `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar`
- `SS` = `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms`
- `KONCEPTS` = `ike-starter-set/ike-changeset/target/ike-koncepts.yml` (the starter set's key file of concepts, generated from the knowledge base)

## Checked

1. A knowledge base's components are concepts, patterns and semantics, and each version carries a STAMP; a concept's version carries nothing but its STAMP, so its names are records about it, not part of it.
   `TE/entity/ConceptVersionRecord.java:26`; `TE/entity/PatternVersionRecord.java:31-33`;
   `TE/entity/SemanticRecord.java:36-39`; `TE/entity/SemanticVersionRecord.java:35-36`.
2. A STAMP gives status, time, author, module and path, as Komet shows them for a version.
   `KV/mvvm/view/genpurpose/WindowBanner.java:252-284`.
3. Nothing is overwritten; a change makes a new version (a component is a list of versions, each with its own STAMP).
   `TE/entity/SemanticRecord.java:39`; `TE/entity/SemanticVersionRecord.java:35`; settled fact in `ike-user-guide/review/drafting-brief-building-blocks.md:47`.
4. A pattern has a meaning (what a semantic of it is about), a purpose (why its semantics are kept) and its field definitions.
   `TE/entity/PatternVersionRecord.java:31-33`; definitions of the parts: `SS/DefinitionCompletionSet.java:172-180`.
5. Fields are in order; each field has its own meaning (what a value in it is about), purpose (why it is recorded) and data type (the kind of value it takes).
   `TE/entity/FieldDefinitionRecord.java:24-25` (`indexInPattern`); `SS/DefinitionCompletionSet.java:234-236`, `:249-254`.
6. Kinds of value: text, a whole number, true or false, a tree, a component — data types in the starter set under _Display Fields_.
   `KONCEPTS:25169` (String), `:17521` (Integer), `:3183` (Boolean), `:7764` (DiTree), `:4744` (Component), each with `broader: [DisplayFields]`; the field form's data type choices are the children of _Display Fields_: `KV/mvvm/view/pattern/PatternFieldsController.java:257`.
7. A pattern may have no fields.
   `SS/DefinitionCompletionSet.java:383-385`; `KL/editor/StandardEditorWindows.java:294-295` ("a membership pattern has no fields").
8. The _Identifier Pattern_: meaning _Identified Component_, purpose _External Identity Mapping_, two fields, the source (a component) and the value (text).
   `SS/foundation/Section71.java:222-223`; regular names `SS/PatternShapeRefinementSet.java:237-238`, `:256-257`; `KONCEPTS:16932-16949`.
9. A pattern has names and may have a definition, as a concept does.
   `SS/foundation/Section71.java:145-149` (Description Pattern's own fully qualified name, regular name and definition), `:224-228` (Identifier Pattern's); Pattern window's Description section `KL/editor/StandardEditorWindows.java:474-479`.
10. Once a pattern exists no field can be added and a field's data type cannot change.
    `KL/editor/StandardEditorWindows.java:293-298`, `:439-442`, `:447-455`.
11. A semantic has its pattern, its reference component and field values.
    `TE/entity/SemanticRecord.java:36-39` (`patternNid`, `referencedComponentNid`); `TE/entity/SemanticVersionRecord.java:35-36` (`fieldValues`).
12. The reference component can be a concept, a pattern or another semantic.
    `KV/mvvm/view/genpurpose/ReferenceComponentView.java:132-138`; a semantic on a description semantic: `SS/foundation/Section71.java:146`.
13. One value per field of the pattern, in the pattern's order (value _i_ answers field definition _i_).
    `KV/mvvm/view/navigation/SemanticTooltip.java:94-104`, `:113-126`; `TE/entity/SemanticVersionRecord.java:76-88`.
14. A semantic's pattern and reference component never change; a change to its values is a new version of the same semantic.
    Pattern and reference component sit on the chronology, values on each version: `TE/entity/SemanticRecord.java:36-39`, `TE/entity/SemanticVersionRecord.java:35-36`;
    on screen "The reference component cannot be changed once confirmed.": `KV/mvvm/view/genpurpose/ReferenceComponentView.java:79`.
15. Komet also calls a pattern's semantics its instances or semantic elements.
    `KV/mvvm/view/genpurpose/control/PropertiesTabsControlSkin.java:96`; `KV/mvvm/view/genpurpose/PatternInstancesPanel.java:84`;
    `KVR/mvvm/view/navigation/pattern-nav-entry.fxml:37`; `KV/mvvm/view/navigation/ConceptPatternNavController.java:198`.
16. Every fully qualified name, regular name and text definition is a semantic of the _Description Pattern_, whose four fields are language, text, case significance and description type.
    `SS/foundation/Section71.java:144-149`; `KONCEPTS:7235-7258`.
17. Acceptability (_Preferred_, _Acceptable_) in a dialect is a semantic of a dialect pattern such as the _US Dialect Pattern_, whose reference component is the description.
    `SS/foundation/Section71.java:337-338` (one field), `:146` (`semanticOn` a description, value PREFERRED); `KONCEPTS:26484-26498`;
    regular names _Preferred_ and _Acceptable_: `SS/foundation/Section40.java:35`, `:47`.
18. Stated and inferred definitions are semantics of the _Stated definition pattern_ and _Inferred definition pattern_ (their regular names), one field each, a tree of axioms; the reasoner writes the inferred one.
    `SS/foundation/Section71.java:283-287`, `:312-316`; `SS/DefinitionCompletionSet.java:331-337`; `KONCEPTS:8570-8611` (DiTree data type).
19. A semantic of the _Identifier Pattern_ gives one identifier of its reference component.
    `SS/foundation/Section71.java:228` (its definition); e.g. `SS/foundation/Section61.java:25` (an identifier semantic on a concept).
20. A pattern with no fields records a membership; an active semantic of it is the membership.
    `SS/DefinitionCompletionSet.java:383-385`; add writes an active version with no field values: `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/actions/membership/AddToKometBaseModelAction.java:73-76`;
    remove writes an inactive version: `.../membership/RemoveFromKometBaseModelAction.java:63`.
21. A concept in the Komet base model has a semantic of the _Komet base model component pattern_, written by *Add to Komet base model* / *Remove from Komet base model*.
    `KONCEPTS:18078-18088`; `ike-komet-wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelPattern.java:82`;
    labels `.../membership/AddToKometBaseModelAction.java:41`, `.../membership/RemoveFromKometBaseModelAction.java:38`;
    offered by `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/annotated/ComponentFocusRules.java:79-100`. Where the menu is: `komet-actions` (evidence item 7 of `actions.md`).
22. *Nextgen Navigator* in the journal's sidebar, then *Patterns*.
    `KVR/mvvm/view/journal/journal.fxml:219-228`; `KV/mvvm/view/journal/JournalController.java:2923-2924`; `KVR/mvvm/view/navigation/navigation-concept-pattern.fxml:29`.
23. *SEMANTIC ELEMENTS* under each pattern; absent for a pattern with no semantics; a long list ends with a line counting the semantics not listed.
    `KVR/mvvm/view/navigation/pattern-nav-entry.fxml:37`; `KV/mvvm/view/navigation/PatternNavEntryController.java:284-290`;
    `KV/mvvm/view/navigation/ConceptPatternNavController.java:212-219` ("… additional semantics suppressed...").
24. Each semantic is named for its reference component and its pattern ("… in Identifier Pattern").
    `KV/mvvm/view/navigation/PatternNavEntryController.java:272-277`; `KV/common/ViewCalculatorUtils.java:132-153`.
25. Hovering a semantic shows each field's meaning and value.
    `KV/mvvm/view/navigation/PatternSemanticListCell.java:67-72`; `KV/mvvm/view/navigation/SemanticTooltip.java:79-126`.
26. Double-click a pattern: Pattern window; a semantic: Semantic window.
    `KV/mvvm/view/navigation/PatternNavEntryController.java:218-237`, `:246-268`; `KV/mvvm/view/journal/JournalController.java:769-783`, `:1795-1816`, `:3402-3414`.
27. *Search instances by component*: choosing a component narrows each pattern's list to the semantics about it, and patterns with some come first.
    `KV/mvvm/view/navigation/ConceptPatternNavController.java:194-200`, `:511-526`; `KV/mvvm/view/navigation/PatternNavEntryController.java:305-345`.
28. The Pattern window's banner shows the pattern's name, identifiers and the STAMP of its latest version.
    `KV/mvvm/view/genpurpose/WindowBanner.java:66-72`, `:178-182`, `:248-250`.
29. Sections *Pattern Definition* (_Meaning_, _Purpose_), *Description* (_Fully qualified names:_, _Other names:_) and *Fields* (a table, a row per field: its meaning, then its data type).
    `KL/editor/StandardEditorWindows.java:285-322`, `:206-227`, `:431-472`, `:474-501`; section names are the section titles: `KV/mvvm/view/genpurpose/WindowSections.java:350`;
    a field is headed by its meaning's name: `KV/klauthoring/readonly/componentfield/KlReadOnlyComponentField.java:23-25`, `KV/klfields/BaseDefaultKlField.java:43`;
    the Meaning and Purpose fields are named by the concepts _Meaning_ and _Purpose_: `KL/PatternDefinitionSeeder.java:88-92`, `SS/foundation/Section41.java:21-23`, `SS/foundation/Section64.java:21-23`.
30. *PROPERTIES* at the right of the toolbar opens the properties tray; *INSTANCES* is one of its tabs for an existing pattern.
    `KV/controls/skin/KlWindowControlToolbarSkin.java:157-178`; `KV/mvvm/view/genpurpose/GenPurposeDetailsController.java:582-593`; `KV/mvvm/view/genpurpose/control/PropertiesTabsControlSkin.java:92-100`.
31. The number beside _Instances_ counts them all; *Search instances* narrows to one component; double-click opens a Semantic window.
    `KV/mvvm/view/genpurpose/PatternInstancesPanel.java:84-90`, `:125-147`; `KV/mvvm/view/genpurpose/control/PatternInstanceListCell.java:90-91`;
    `KV/mvvm/view/genpurpose/GenPurposeDetailsController.java:529-530`, `:897-908`.
32. The Semantic window's tab names its pattern ("Identifier semantic").
    `KV/mvvm/view/genpurpose/GenPurposeDetailsController.java:594-600`, `:653-659`; `KV/mvvm/view/genpurpose/PatternUIUtils.java:30-37`, `:52-57`.
33. Its title names the reference component and the pattern; the line beneath gives _Pattern:_ (a link that opens the pattern), _Meaning:_ and _Purpose:_.
    `KV/mvvm/view/genpurpose/WindowBanner.java:138-141`, `:188-203`, `:309-339`; `KV/mvvm/view/genpurpose/GenPurposeDetailsController.java:600`, `:393-402`.
34. *Reference Component* section: the component, headed _Concept_, _Pattern_ or _Semantic_; double-click opens it.
    `KL/editor/StandardEditorWindows.java:53-57`, `:341-370`; `KV/mvvm/view/genpurpose/ReferenceComponentView.java:93-100`, `:132-141`;
    `KV/mvvm/view/genpurpose/GenPurposeDetailsController.java:681`.
35. *Semantic Details* section: the field values, each headed by its field's meaning.
    `KL/editor/StandardEditorWindows.java:56-57`, `:349-367`; `KV/klauthoring/readonly/componentfield/KlReadOnlyComponentField.java:23-25`;
    `KV/klauthoring/readonly/stringfield/KlReadOnlyStringField.java:17`; `KV/klfields/BaseDefaultKlField.java:43`, `:60`.
36. The Concept window's *Description* section shows descriptions and its *Axiom* section the inferred and stated definitions.
    `KL/editor/StandardEditorWindows.java:130-154`, `:179-191`, `:372-387`.
37. The names quoted (_Stated definition pattern_, _External Identity Mapping_, _Preferred_ …) are regular names, which the default view shows.
    `TE/coordinate/Coordinates.java:243-249` (`UsEnglishRegularName`).

## Left out

- The classic (legacy) Pattern and Semantic windows: Alt + double-click, *New Pattern (legacy)*, *Add New Semantic Element (Classic Window)*,
  and the classic field form (*Field Order*, *Display Name*, *Data type*). Legacy; double-click opens the standard windows
  (`KV/mvvm/view/journal/JournalController.java:1795-1816`).
- Making a pattern (*New Pattern*, the field form) and a semantic (*Add New Semantic Element*, the *Reference component* chooser and *CONFIRM*):
  this is a concept topic about what patterns and semantics are and where Komet shows them; *New Pattern* is in `komet-getting-started`.
  A drafted paragraph on *Add New Semantic Element* was cut for length.
- The *DEFAULTS* tab and field default values of the Pattern window, and *COMMENTS*: out of scope.
- The pattern-definition patterns (_Meaning and Purpose Pattern_, _Fields Pattern_) through which the standard Pattern window shows a pattern, and their projection from each pattern: internal.
- That the Fields table leaves out each field's purpose: the topic describes the columns it shows.
- Public identifiers (UUIDs) of components, and a component having several: `komet-concepts`.
- STAMP parts, versions and paths in detail: `komet-stamps`. Descriptions, language, case significance and dialects in detail: `komet-concepts`.
  Definitions, axioms and the reasoner: `komet-definitions`. Stated and inferred navigation patterns: `komet-navigation`.
- The lab topics' picture of a pattern as a database table and semantics as its rows: replaced with a printed form, since readers are not developers.
- `tinkar-representation.adoc` and `pattern-creation.adoc` examples (terminology-specific patterns, measurement tests, drug and class-type patterns):
  licensed terminology, excluded by the brief.
- `pattern-creation.adoc`'s modelling guidance (filtering and grouping data elements, choosing a field type, when to make a membership pattern): authoring method, not Komet's screens.
- The names of data types on screen: the default view shows their regular names (_String display field_ …), their fully qualified names differ
  (_String data type_ …; `SS/foundation/Section19.java:99-104`), so the topic gives the kinds of value in plain words.
- The *Remove* item of a pattern's right-click menu in the navigator: not built (it only logs a to-do; `KV/mvvm/view/navigation/PatternNavEntryController.java:150`, `:170-172`).
- `pattern-creation.adoc` lists an _Instant_ field type; no data type for an instant is among the starter set's _Display Fields_ (`KONCEPTS`, `broader: [DisplayFields]`): not built as a choice.

## Not checked

1. That double-clicking a semantic in *SEMANTIC ELEMENTS* opens only a Semantic window. The list's click handler does not consume the event
   (`KV/mvvm/view/navigation/PatternNavEntryController.java:246-268`), and the pattern entry's own double-click handler, which opens the Pattern window,
   is on an ancestor of the list (`KVR/mvvm/view/navigation/pattern-nav-entry.fxml:13`, `:37-44`; `PatternNavEntryController.java:220-237`).
   If the event bubbles, both windows open. Confirm when taking the figures.

## Figures

### komet-patterns-and-semantics-navigator

- Set up: open a fresh starter-set knowledge base (*Open 64-bit SpinedArrayStore*), sign in, choose *NEW PROJECT JOURNAL*.
  In the journal's sidebar choose *Nextgen Navigator*, then *Patterns*.
  Scroll to _Identifier Pattern_ and click its *SEMANTIC ELEMENTS* to open it.
  Hover over the first semantic in the list until its tooltip shows.
- Take: the navigator tray, from the *Concepts* / *Patterns* toggles (`#conceptsToggleButton`, `#patternsToggleButton`) and the *Search instances by component* box
  down through the open _Identifier Pattern_ entry (`.search-entry-hbox`, `#instancesTitledPane`, `.pattern-instances-list-view`), with the tooltip (`.semantic-tooltip`).
- Caption: The navigator's Patterns, with the semantic elements of the Identifier Pattern.
- Alt text: "The Nextgen Navigator tray with Patterns chosen and the Search instances by component box at the top; the Identifier Pattern is open to its SEMANTIC ELEMENTS, a list of semantics each named for a component in Identifier Pattern, and a tooltip over one of them gives its two fields and their values."

### komet-patterns-and-semantics-pattern-window

- Set up: as above, then double-click the _Identifier Pattern_ row. In the Pattern window, turn on *PROPERTIES* and choose *INSTANCES*.
- Take: the whole Pattern window (`#detailsOuterBorderPane`, `.gen-purpose-window`; the grey Pattern chrome has no theme class), with its banner
  (`#windowTitle`, `#identifierControl`, `#stampViewControl`), its three sections (`.pattern-titled-pane`) and the open tray (`.pattern-instances`).
- Caption: The Identifier Pattern in a Pattern window, with its instances listed.
- Alt text: "A Pattern window for the Identifier Pattern: its name, identifiers and STAMP at the top; a Pattern Definition section giving the meaning, Identified Component, and the purpose, External Identity Mapping; a Description section with its fully qualified name and other names; a Fields table with two rows, the identifier's source and its value with their data types; at the right, the INSTANCES tab listing the pattern's semantics with their number."

### komet-patterns-and-semantics-semantic-window

- Set up: as for the first figure, then double-click the first semantic under the _Identifier Pattern_'s *SEMANTIC ELEMENTS* (close any Pattern window that opens with it; see Not checked).
- Take: the whole Semantic window (`#detailsOuterBorderPane` with `.semantic-window-theme`), including the banner's pattern line (`.window-banner-pattern-line`),
  the *Reference Component* section (`.semantic-reference`) and the *Semantic Details* section.
- Caption: An identifier semantic in a Semantic window: the component it is about and its two field values.
- Alt text: "A Semantic window whose tab reads Identifier semantic; its title names a concept in Identifier Pattern, and the line beneath reads Pattern: Identifier Pattern, Meaning: Identified Component, Purpose: External Identity Mapping; the Reference Component section shows the concept, headed Concept; the Semantic Details section shows the identifier's source and its value."

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-patterns-and-semantics-navigator`: narrowed to the semantics about _Decision tree_ (Block notation words pattern, Description Pattern, Expression Language Keyword Pattern), not the _Identifier Pattern_'s list.
- `komet-patterns-and-semantics-semantic-window` shows a description semantic, _Decision tree in Description Pattern_, not an identifier semantic: no single-click gesture opens an identifier semantic, while a changed description opens from the tray. The topic's example tab is now _Description semantic_.
- `komet-patterns-and-semantics-pattern-window` shows the _Description Pattern_, opened from that Semantic window's _Pattern:_ link, with *INSTANCES* counting 6,507.
