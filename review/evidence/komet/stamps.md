# Evidence for `komet-stamps` (STAMPs: every version and who made it)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/stamps.adoc`.
Sources read: `ike-lab-documents/.../ikm/stamp-coordinates.adoc`, `ike-lab-documents/.../anf/tinkar-versioning.adoc`,
`ike-lab-documents/.../arch/knowledge-stamp-changesets.adoc` and `ike-lab-documents/.../arch/versioned-graphs.adoc` (ideas only),
the chapter brief's settled facts, and the book's `actions.adoc`, `getting-started.adoc`, `kinds-of-data.adoc`, `stores.adoc`
and `views.adoc`, so as not to repeat them.
All code read on `main` of `ike-komet-wsr` (komet at 86b330e9, tinkar-core at 1f8a8edf) and `ike-starter-set`; no sibling working set was read.

## Checked

1. A concept, pattern or semantic is a chronology of versions, and each version carries a STAMP of status, time, author, module and path.
   `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/transaction/Transaction.java:769-772`
   (a stamp version is state, time, author, module, path);
   `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/stamp/calculator/StampCalculator.java:704-743`
   (a change chronology has one record per version, against the version it supersedes).
2. A change adds a version and keeps the earlier ones.
   `ike-komet-wsr/komet/actions/src/main/java/dev/ikm/komet/actions/component/ComponentStateAction.java:84-101`
   (`concept.with(new ConceptVersionRecord(...))`, the same for semantics and patterns); `StampCalculator.java:704-743`.
3. Status is _Active_, or _Inactive_ for a retired component; the statuses are starter-set concepts with those regular names.
   `ike-komet-wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/State.java:24-30`;
   `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/foundation/Section16.java:59,71`.
4. The time of your own work is the moment you publish it.
   `Transaction.java:575-600` (`commitTime = System.currentTimeMillis()` at 582, stamps finalized with it).
5. The starter set's versions show _Inception_ for their time.
   `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/Ike.java:89-110` (the one inception stamp, `INCEPTION_EPOCH`, "renders as the word 'Inception'");
   `ike-komet-wsr/tinkar-core/common/src/main/java/dev/ikm/tinkar/common/util/time/DateTimeUtil.java:81,179-193`;
   every entry of `ike-starter-set/ike-changeset/target/ike-koncepts.yml` reads `since: "Inception"` (for example 6797).
6. Your changes are written with the author set in *Edit Options*.
   `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/getting-started.adoc:79`;
   `ComponentStateAction.java:82-83` (`edit.getAuthorNidForChanges()`);
   `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/viewmodel/stamp/StampAddFormViewModelBase.java:114-115`.
7. The module decides who else gets the version.
   `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/kinds-of-data.adoc:29`.
8. A path is a line of work, like a branch; the _Development path_ is one.
   `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/foundation/Section26.java:21-31` (definition of Path: paths "branch" from other paths), `:47-59` (Development path); `ike-koncepts.yml:7582`, `:21391`.
9. A stated definition is superseded version by version, never retired and written again.
   Settled fact: `ike-user-guide/review/drafting-brief-building-blocks.md:46-47`.
10. Nothing ubiquitous (concepts, descriptions, definitions) is deleted; retiring writes one more version, the same in every field, with the status _Inactive_, through *Inactivate component* on the identicon menu.
    `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/kinds-of-data.adoc:39-47`;
    `ComponentStateAction.java:81-104`;
    `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/annotated/ComponentFocusRules.java:49-73`;
    `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/actions.adoc:43,59`.
11. Every path but the _Primordial path_ names its origin, a path and a time.
    `Section26.java:41` (Master path from Development path), `:55` (Development path from Sandbox path), `:82` (Sandbox path from Primordial path), `:61-72` (Primordial path, no origin).
12. A view reads its own path up to its time, and each origin up to the time the branch names.
    `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/stamp/calculator/StampCalculatorWithCache.java:1027-1071`
    (one segment for the view's path at the view's time, one per origin at the origin's time),
    `:1336-1348` (a version counts when its time is not after the segment's end).
13. The _Primordial path_ contains the starter set's content.
    `Ike.java:100-101` ("the starter set is the only content there"), `:109-110`.
14. The starter set's branches read their origins with no end in time, so a view on any of these paths reads the starter set.
    `Section26.java:41,55,82` (origin time `+1000000000-12-31T23:59:59.999999999Z`); `Ike.java:101-103`.
15. On one path, time orders versions; on different paths, the version on the path nearer the view's position comes after, whatever the times.
    `StampCalculatorWithCache.java:775-829`; settled fact `drafting-brief-building-blocks.md:48-50`.
16. For a view on the _Development path_, a change made there supersedes the starter set's version on the _Primordial path_.
    `Ike.java:105-107` (content on a path nearer the view "is the one read, whatever its time"); Claim 15.
17. A view on the _Sandbox path_ reads none of the _Development path_'s versions.
    `Section26.java:82` (the Sandbox path's only origin is the Primordial path); `StampCalculatorWithCache.java:688-706` (a version is read only on a route of the view's segments).
18. A concept window shows, beside the name, the STAMP of the latest version its view reads, with _Status:_, _Last Updated:_, _Author:_, _Module:_ and _Path:_.
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/concept/concept-details.fxml:172-188`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/controls/skin/StampViewControlSkin.java:31-82`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/concept/ConceptController.java:1036-1059`.
19. For _Decision tree_ it shows _Inception_ and the _Primordial path_.
    `ike-koncepts.yml:6790-6797`; `Ike.java:109-110`; `ConceptController.java:1052-1059` (the path and time of the version's own stamp).
20. With no version for the view, each part says _No version for view_.
    `ConceptController.java:166,1060-1066`.
21. Pattern and semantic windows show a STAMP too.
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/pattern/pattern-details.fxml:547`;
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/genediting/genediting-details.fxml:243`.
22. Each name has a _Date Added:_ line; pointing at it shows the STAMP of the name's latest version.
    `ConceptController.java:1221-1251`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/common/ViewCalculatorUtils.java:117-130`.
23. *PROPERTIES* in the header opens the panel, on *HISTORY*.
    `concept-details.fxml:114-128`;
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/properties/properties.fxml:37`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/properties/PropertiesController.java:372-376`.
24. *HISTORY* lists the versions of the concept, its descriptions and its definitions, newest first.
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/properties/HistoryChangeController.java:204-252`.
25. Each row is headed like _Description Created_ or _Concept Changed_, with the values it set, its time and its author; pointing at the author shows the whole STAMP.
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/properties/ChangeListItemController.java:147-263` (title 246-262, time 154, STAMP tooltip 155-156, author 164);
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/properties/change-list-item.fxml:35-46` (time and author inside the box that carries the tooltip).
26. The choice above the list narrows it to *Concept*, *Description* or *Axiom* versions.
    `HistoryChangeController.java:81-82,207-226`.
27. *Timeline* in the header draws the versions as points by date, one path at a time; choosing a point marks its versions in *HISTORY*.
    `concept-details.fxml:102-112`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/timeline/TimelineController.java:549-556,590-651,729-804`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/timeline/FilterMenuController.java:70-135` (one path chosen at a time);
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/concept/ConceptNode.java:143-151`.
28. Clicking the STAMP opens the form _Latest Concept Version_.
    `StampViewControlSkin.java:87-92`; `ConceptController.java:1548-1566`; `PropertiesController.java:381-389`;
    `StampAddFormViewModelBase.java:107-108`.
29. Choosing another *Status*, *Module* or *Path* and *SUBMIT* writes a new version and publishes it at once; *CANCEL* writes nothing.
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/common/stamp-form.fxml:26-29,61-70`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/viewmodel/stamp/StampAddSubmitFormViewModel.java:28,104` (`composer.commit()`);
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/viewmodel/stamp/StampFormViewModelBase.java:147-160`.
30. An edit saved in a concept, pattern or semantic window, or *Inactivate component*, is uncommitted at first.
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/changes/unpublished-changes.fxml:43-44`;
    `ComponentStateAction.java:103-104` ("in an uncommitted version; commit to keep it").
31. An uncommitted STAMP has no time yet; Komet shows _Latest_ or _Uncommitted_.
    `Transaction.java:72,370`; `DateTimeUtil.java:58-62,179-181`; `StampAddFormViewModelBase.java:113`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/genediting/GenEditingDetailsController.java:649-654`.
32. The journal's *Unpublished Changes* tray lists uncommitted work until it is published (committed) or discarded (cancelled).
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:241-256`;
    `unpublished-changes.fxml:25-64`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/changes/UnpublishedChangesController.java:381-402,626-667`.
33. *Publish all* gives each version the time of the publish.
    `UnpublishedChangesController.java:626-638`; `Transaction.java:575-600`.
34. *Publish to* is the path the work is published on, and starts on the path your changes are written on.
    `UnpublishedChangesController.java:284-324` (tooltip 310, edit coordinate's default path 312-313), `:731-744`.
35. *Discard all* asks first: "The edits are lost and cannot be recovered."
    `UnpublishedChangesController.java:640-667` (text at 661).
36. A discarded version's status becomes _Canceled_, and no view or history reads it.
    `Transaction.java:726-772` (`State.CANCELED`, time `Long.MIN_VALUE`);
    `StampCalculatorWithCache.java:417-421,463-467,834-840`; `StampCalculator.java:704-743` (change chronology skips cancelled versions).
37. Each row's menu button publishes or discards just that row: a reach, a module, a component or one change.
    `UnpublishedChangesController.java:1013-1024,1062-1116`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/changes/UnpublishedSection.java:64-70`.
38. Uncommitted work is kept when Komet quits, by design, and is listed again when the knowledge base next opens.
    `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/transaction/PendingWork.java:34-42`;
    `Transaction.java:875-913,944-960`;
    `ike-komet-wsr/tinkar-core/provider/entity-provider/src/main/java/dev/ikm/tinkar/provider/entity/TransactionRecordsController.java:61-69`;
    settled fact `drafting-brief-building-blocks.md:55`.
39. A memory-only store keeps nothing.
    `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/stores.adoc:60-64`.

## Left out

From the design topics:

- The Release and Prerequisite paths and the path lifecycle of `stamp-coordinates.adoc`: not built; the starter set has the Primordial, Sandbox, Development and Master paths only (`Section26.java`).
- The status transition rules of `stamp-coordinates.adoc` (which status may follow which): not built; the STAMP form offers all five statuses freely (`StampFormViewModelBase.java:124-126`).
- The change-set messages, change types, the further statuses (development, trial use, candidate), provenance, quality measures, checkpoints and federation of `knowledge-stamp-changesets.adoc`: not built as described, or internal.
- Merging paths (the Path definition says paths can be "merged"): no merge offered in Komet's windows was found.
- Modules spanning several domains (`tinkar-versioning.adoc`) and how coordinates partition the graph (`versioned-graphs.adoc`): design rationale; choosing versions belongs to `komet-views`.

Other code left out:

- The Master path (`Section26.java:41`): cut for length; it changes nothing in the ordering example.
- The _Withdrawn_ and _Primordial_ statuses, offered in the STAMP form: not explained; the topic keeps to active, inactive and cancelled.
- The STAMP form's *RESET* button, its confirmation, its _New Concept Version_ title and _Uncommitted_ time once a value changes, and its refusal "Cannot submit stamp because the data is the same." (`StampAddFormViewModelBase.java:36-47,97-118`, `StampFormViewModelBase.java:51-57`): cut for length.
- The timeline's *PATH* / *EXTENSIONS* filter menu and its *RANGE* sliders, which filter *HISTORY* (`timeline.fxml:24-40`, `ConceptNode.java:153-161`): cut for length.
- *HISTORY*'s _Search_ field and filter toggle: their handlers are empty (`HistoryChangeController.java:349-362`).
- The note field _Describe these changes (optional)_ of the tray (`UnpublishedChangesController.java:632-634`), double-click to review a row, and Alt + double-click to open it in Classic Komet (`:1027-1039`): cut for length.
- The STAMP tooltip's _Status:_ shows the status's internal word (for example `ACTIVE`, `ViewCalculatorUtils.java:117-130`): not said, so as not to describe an internal word.
- The default path a view reads and an edit writes on (`ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/Coordinates.java:40-45,198-202,244-251`): Komet may set its own; left to `komet-views` and *Edit Options*.

## Not checked

- Whether the concept window's _Status:_ and _Path:_ read the regular names (_Active_, _Primordial path_) or the fully qualified names (_Active state_) on a fresh starter-set knowledge base: it follows the view's language coordinate, not traced. The two path names are the same either way.

## Figures

### komet-stamps-concept-stamp

- Set up: open a fresh starter-set knowledge base (a memory-only store is fine). In a journal, search for _Decision tree_ and open it in a concept window.
- Take: the top of the concept window: the identicon (`#identiconImageView`), the name (`#fqnTitleText`) and the STAMP at the right (`#stampViewControl`, style class `.stamp-view-control`, inside `.stamp-container`; `concept-details.fxml:172-188`).
- Caption: A concept window shows the STAMP of the concept's latest version: this one came with the starter set, at Inception, on the Primordial path.
- Alt text: The top of the concept window for Decision tree, with its STAMP at the right: Status Active, Last Updated Inception, Author IKE Community, Module IkeFoundation module, Path Primordial path.

### komet-stamps-history

- Set up: after the figure above, turn on *PROPERTIES* in the window's header (`#propertiesToggleButton`); the panel opens on *HISTORY* (`#historyButton`). Point at the author of the top row to show its STAMP.
- Take: the window with the panel open, showing the list (`#changeChronologyPane`, rows from `change-list-item.fxml`) and the STAMP tooltip.
- Caption: *HISTORY* lists every version of the concept, its descriptions and its definitions, newest first; pointing at an author shows that version's STAMP.
- Alt text: The properties panel of Decision tree on its History tab, listing Concept Created, Description Created and Axiom Created rows with time and author, and a tooltip showing a version's status, time, author, module and path.

### komet-stamps-unpublished

- Set up: after the first figure, right-click the identicon and choose *Inactivate component*. Open the journal sidebar's *Unpublished Changes* tray (`#unpublishedChangesToggleButton`, tooltip "Unpublished Changes") and click the menu button at the right of the _Decision tree_ row (style class `.row-menu-button`). Afterwards choose *Discard all* and confirm, to put the concept back.
- Take: the tray (`unpublished-changes.fxml`) with the row's menu open, showing *Open*, *Publish this component* and *Discard this component*, and the *Publish to*, *Discard all* and *Publish all* controls below.
- Caption: Uncommitted work waits in the Unpublished Changes tray; each row's menu publishes or discards just that row.
- Alt text: The Unpublished changes tray listing Decision tree tagged Inactivated, with its row menu open on Open, Publish this component and Discard this component, and a Publish to path list with Discard all and Publish all buttons below.

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-stamps-history` is taken in Komet's earlier concept window: the standard window's *HISTORY* tab shows nothing (review finding 12). The topic now says that the history, the _Date Added:_ STAMPs and the STAMP form are in the earlier window, opened by *Populate concept*.
- No tooltip is shown: the driver cannot rest the pointer on an author.
