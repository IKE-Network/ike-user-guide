# Evidence for `komet-views` (Views: which versions a window shows)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/views.adoc`.
Sources read: `ike-lab-documents/.../ikm/stamp-coordinates.adoc`, `ike-lab-documents/.../arch/coordinate-dimension-vocabulary.adoc`,
`ike-lab-documents/.../ikm/language-dialect.adoc` (ideas only), the chapter briefs' settled facts,
and the book's `getting-started.adoc`, `assistant.adoc`, `stamped-document.adoc`, `stamps.adoc` and `concepts.adoc`, so as not to repeat or contradict them.
All code read on `main`: komet 86b330e9, tinkar-core 1f8a8edf, komet-claude-plugin a5444f0, komet-stamped-document-plugin 284eb54, ike-starter-set 77b8a4e.
No sibling working set was read.
Paths are relative to `~/ike-dev`; `wsr/` stands for `ike-komet-wsr/`.

## Checked

1. A view is made of a STAMP coordinate, a logic coordinate, a navigation coordinate and language coordinates (plus an edit coordinate, out of scope).
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableView.java:45-58`
2. The STAMP coordinate's parts, in order: path, time (position), modules, excluded modules, allowed states, module priority order.
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableStampCoordinate.java:28-37`
3. The coordinate menu names each part by its concept's regular name in the view's language.
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ViewMenuTask.java:679-684,708-723`;
   `wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/language/calculator/LanguageCalculator.java:575-577`
4. Those regular names in the starter set: _Path_, _Modules_, _Module exclusions_, _Allowed states_, _Module order_; and for the position, _Position on path (SOLOR)_ (see Not checked 1).
   `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/foundation/Section3.java:35,59,146,230,254,315-317`
5. A path's origins are read up to the origin's time; versions on different paths are ordered by path precedence, not by time.
   `wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/stamp/calculator/StampCalculatorWithCache.java:775-830,1027-1052`
6. Versions later than the position's time are not read.
   `StampCalculatorWithCache.java:1336-1347` (`time <= this.endTime`)
7. No modules named means all modules; excluded modules are left out.
   `StampCalculatorWithCache.java:1336-1340`
8. The latest version is found first, then dropped if its status is not allowed, so a component whose latest version is inactive shows nothing under Active alone.
   `StampCalculatorWithCache.java:413-439` (`removeIf(... !allowedStates.contains ...)` at 429)
9. Module order is carried with the coordinate but read by no version calculation.
   `StampCalculatorWithCache.java:1112-1180` (the EQUAL case does not consult it); the only other read is a log line,
   `wsr/tinkar-core/reasoner/reasoner-service/src/main/java/dev/ikm/tinkar/reasoner/service/ReasonerServiceBase.java:60-66`
10. The language coordinate holds the language, dialect order and description type order.
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableLanguageCoordinate.java:39-46`
11. Description selection: the first description type in the order with a description in the language, then the one the first dialect marks Preferred, else the next dialect, else all of that type.
   `wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/coordinate/language/calculator/LanguageCalculatorWithCache.java:220-290`
12. _Decision tree_ is the regular name and _Decision tree (IkeFoundation)_ the fully qualified name of a starter-set concept.
   `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/DecisionTreeSet.java:103,394-403`
13. The logic coordinate names the stated and inferred definition patterns, the description logic profile, the root, the classifier and the navigation patterns.
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableLogicCoordinate.java:42-52`
14. The navigation coordinate names the navigation patterns and the vertex states (which concepts by status).
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableNavigationCoordinate.java:47-53`
15. Running the reasoner writes the inferred navigation.
   `wsr/tinkar-core/reasoner/reasoner-service/src/main/java/dev/ikm/tinkar/reasoner/service/InferredResultsWriter.java:324,443`
16. The crosshair button with tooltip _Coordinates_ is on the concept window's toolbar, every card's toolbar and the journal header, and opens *View Options*.
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/controls/skin/KlWindowControlToolbarSkin.java:91-96`;
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/genpurpose/GenPurposeWindowView.java:172-181`;
   `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:136-146`;
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/DynamicCard.java:171-189`;
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/ToolCard.java:96-110`;
   `wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ClaudeCard.java:1130-1150`;
   `wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/StampedDocumentCard.java:1588-1602`
17. On-screen words of *View Options*: _View Options_, *APPLY*, *REVERT*, *STATUS*, *TIME* (*Latest Date*, *Specific Date*, *Pre-inception*), *MODULE* (*Any*, *excluding ...*), *PATH*, *NAVIGATOR*, *LANGUAGE COORDINATES*, *PRIMARY*, _Language:_, _Dialect:_, _Description Type:_.
   `wsr/komet/knowledge-layout/src/main/resources/dev/ikm/komet/layout/controls/filter-options.properties:2,5,7,12,30,36,42-44,50,56-57,60,110,113,126,131,144`
18. A window, card or journal (not the Landing Page) shows the panes STATUS, TIME, MODULE, PATH, NAVIGATOR and the language accordion.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/skin/FilterOptionsPopupSkin.java:428-442`
19. Nothing changes until *APPLY*; the line above it reads _N pending change(s)_; *REVERT* discards; both are enabled only with unapplied changes.
   `FilterOptionsPopupSkin.java:188-206,216-221,509-519`
20. What each pane commits: STATUS to allowed states, TIME to the time, MODULE to modules (*Any* commits none, meaning all) and excluded modules, PATH to the path, NAVIGATOR to the navigation patterns, the PRIMARY language pane to language, dialect order and description type order.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/FilterOptionsUtils.java:261-337` (modules at 284-292)
21. No pane sets module order or the logic coordinate.
   `FilterOptionsUtils.java:261-337`; `FilterOptionsPopupSkin.java:428-442`
22. The time pane offers three items; a date range is not offered.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/FilterOptions.java:257`
23. The language pane offers English and Spanish; dialects US then GB; description types regular name then fully qualified name.
   `FilterOptions.java:418-447`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/temp/FxGet.java:37-61`
24. Dialect and description type entries are reordered by dragging.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/skin/LangFilterTitledPaneSkin.java:486-516,730-800`
25. The Landing Page's view is the parent of every journal's, and a change there reaches open journals.
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/landingpage/LandingPageController.java:364-371`
26. A journal's view is an override of the Landing Page's view.
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/journal/JournalController.java:608-644,3886-3891`
27. A concept or pattern window's view is a child override of its journal's view; unchanged parts follow the journal, and changed parts survive journal changes.
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/klwindows/AbstractEntityChapterKlWindow.java:83-160`;
   `JournalController.java:3416-3433`
28. Each part follows its parent until changed; setting the parent's value ends the change; a parent change does not undo a changed part.
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/OverrideOf.java:37-44,106-142`
29. A newly added or reopened card is given a fresh override of the Landing Page's view; a card restored when the journal opens is given the journal's view.
   `JournalController.java:994-1000,1153-1158,1195-1199` (new, reopened, tool) and `3146-3191` (restore);
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/klwindows/CardKlWindow.java:146-151`;
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/AbstractHostCard.java:681-694`
30. The crosshair turns orange (#ff9100) while the view differs from the one it follows.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/ViewOptionsPopupHelper.java:126-127`;
   `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/kview.css:1076-1078,10860-10862`;
   `wsr/komet/knowledge-layout/src/main/resources/dev/ikm/komet/layout_engine/host/dynamic-card.css:130-134`;
   `AbstractHostCard.java:879-904`
31. A dot marks each pane that differs, and each such pane shows a revert button.
   `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/skin/FilterTitledPaneSkin.java:354-361`;
   `wsr/komet/knowledge-layout/src/main/resources/dev/ikm/komet/layout/controls/filter-options-popup.css:399-419`
32. The header revert button's tooltip begins _Remove all overrides_; it stages every pane back, committed on *APPLY*.
   `FilterOptionsPopupSkin.java:128-155,494-506,526-529`
33. A journal and its cards keep their changed parts across a restart.
   `JournalController.java:3088-3098,3146-3159`; `AbstractHostCard.java:1026-1080`
34. Windows and cards are drawn again when their view changes.
   `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/genpurpose/GenPurposeDetailsController.java:226-234`;
   `AbstractHostCard.java:696-701`
35. The IKE Document card's crosshair tooltip: _Coordinates: the view the document is read under; its time reads the document as it stood then_.
   `StampedDocumentCard.java:1588-1602`
36. The Komet Assistant's tools query its own card's view.
   `ClaudeCard.java:161-162,1090`
37. The older *Navigator* and *Search* trays (journal tooltips _Navigator_ and _Search_) carry a menu button at the top left with a *Coordinates* menu.
   `journal.fxml:259-280`; `wsr/komet/navigator/src/main/resources/dev/ikm/komet/navigator/GraphView.fxml:29-41`;
   `wsr/komet/framework/src/main/resources/dev/ikm/komet/framework/search/SearchPanel.fxml:17-21`
38. That menu lists each part with its value, the STAMP parts under _Stamp filter_, then _Logic coordinate_, _Navigation coordinate_, _Language coordinate_, then change items such as *Change path* and *Change position*, applied at once.
   `ViewMenuTask.java:107,183,506,531,708-752`;
   `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/view/ObservableStampCoordinateNoOverride.java:36`;
   `ObservableView.java:45-58`
39. Those trays read the Landing Page's view, not the journal's.
   `JournalController.java:2118-2127`

## Left out

- The five statuses and their transitions (Premundane, Cancelled, Withdrawn rules), the starter paths and the promotion of work from path to path (`stamp-coordinates.adoc`): the STAMP topic owns statuses and paths, and promotion is not a view task.
- The dimension vocabulary of `coordinate-dimension-vocabulary.adoc` (dimension names, vertex-state and navigation-pattern dimensions as design terms): internal words; the topic names only what the screen shows.
- Language query features in `language-dialect.adoc` (word variants, misspellings, regular expressions, case handling) and its licensed-terminology examples: not part of a view, and not built in *View Options*.
- *SAVE TO LIST* and the saved-views toggle: the button is disabled (`FilterOptionsPopupSkin.java:166-169`).
- Secondary language coordinates (*SECONDARY* and later) and the _Pattern:_ choice: shown, but not committed on *APPLY* (`FilterOptionsUtils.java:261-337`).
- The Landing Page's *View Options*: covered by `komet-getting-started`.
- The edit coordinate (author, module and path of new work): not part of what a window shows.
- Default values of a new view: they come from saved preferences, not a fixed default, so the topic names none.
- The classic concept window's own view menu: disabled in code (`wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/concept/ConceptController.java:547`).

## Not checked

1. The topic names the position part _Position on path_, as the brief gives it, but the coordinate menu shows the concept's regular name, which in the starter set is _Position on path (SOLOR)_ (`Section3.java:317`). Either the topic or the starter-set name should change.
2. That a newly added card follows the Landing Page's view rather than its journal's (Checked 29) is read from code only; it looks like an oversight in Komet, and the sentence should be dropped if Komet changes.
3. *Pre-inception* is named but what it shows was not traced.
4. That the trays' change items apply at once (no *APPLY*) is read from code, not seen on screen.

## Figures

### komet-views-view-options

- Set up: a fresh starter-set knowledge base; in _Journal 1_, find _Decision tree_ with *Nextgen Search* and open it in a concept window. Choose the window toolbar's crosshair (`.coordinate.menu-button`, tooltip _Coordinates_) and open *LANGUAGE COORDINATES* › *PRIMARY*.
- Take: the window and the popup beside it (`.filter-options-popup`), with the pane list and *APPLY* / *REVERT* at the bottom.
- Caption: *View Options* for one concept window: each pane sets a part of the window's view, and *APPLY* commits the changes.
- Alt text: A concept window for Decision tree with the View Options popup beside it, listing STATUS, TIME, MODULE, PATH, NAVIGATOR and LANGUAGE COORDINATES, with Language, Dialect and Description Type showing under PRIMARY.

### komet-views-changed-window

- Set up: after the figure above, under _Description Type:_ drag the fully qualified name entry above the regular name entry, choose *APPLY*, and close the popup.
- Take: the top of the concept window: its title, now _Decision tree (IkeFoundation)_, and the toolbar's crosshair, now orange (`.coordinate.menu-button:filter-set`).
- Caption: The same concept window after its view puts fully qualified names first: the name changes, and the crosshair turns orange because the window's view now differs from the journal's.
- Alt text: The top of a concept window titled Decision tree (IkeFoundation), with an orange crosshair button in its toolbar.

### komet-views-coordinates-menu

- Set up: in _Journal 1_, open the *Navigator* tray (journal tooltip _Navigator_, `#conceptNavigatorToggleButton`), choose the button at its top left (`#navigationMenuButton`), then *Coordinates* › *Stamp filter*.
- Take: the open menu with its submenu.
- Caption: The older trays' *Coordinates* menu lists each part of the view by name, with its value.
- Alt text: The Navigator tray's menu opened to Coordinates and Stamp filter, listing Path, Position on path, Modules, Module exclusions, Allowed states and Module order with their values.

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-views-view-options` is the journal's *View Options* with *PATH* open and _Sandbox path_ chosen, one change pending.
- `komet-views-changed-window` shows a window whose own view reads the _Sandbox path_, with the window's *View Options* beside it. The planned picture, fully qualified names first, could not be taken: a window's _Description Type_ change leaves the title and the crosshair unchanged and is not marked (review finding 10).
