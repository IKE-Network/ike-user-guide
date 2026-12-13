# Evidence: komet-getting-started

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/getting-started.adoc`, "Getting started with Komet".
No design topic. Written from the code on main and from what the released Komet 26.1213.949 showed the caller (starter set knowledge base).
Paths are relative to `~/ike-dev`; `wsr/` stands for `ike-komet-wsr/`.

## Checked

Opening a knowledge base

1. Without `--kb`, Komet opens the knowledge base picker: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/App.java:624-631`.
2. The picker window is titled *KOMET Startup*: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppPages.java:129`.
3. It has the *data source:* choice, a list, *OK* and *Cancel*: `wsr/komet-desktop/src/main/resources/dev/ikm/komet/desktop/SelectDataSource.fxml:19-30,47`.
4. Knowledge bases are listed from the `Solor` folder of the home folder: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/SelectDataSourceController.java:167`; `wsr/tinkar-core/provider/data-spinedarray64-provider/src/main/java/dev/ikm/tinkar/provider/spinedarray64/SpinedArray64Provider.java:1080-1082`.
5. The choice is named *Open 64-bit SpinedArrayStore*: `SpinedArray64Provider.java:1063`. The other choices (*New 64-bit SpinedArrayStore*, *Load Memory-Only 64-bit Store*, *Open Rocks KB*, *New Rocks KB*) make or load a knowledge base: `SpinedArray64Provider.java:1110,1205`; `wsr/rocks-kb/rocks-kb-engine/src/main/java/.../RocksProvider.java:1188,1244`.
6. Double-click in the list is the same as *OK*: `SelectDataSourceController.java:232-236`.
7. A knowledge base open in another Komet process is greyed, with the conflict after its name: `SelectDataSourceController.java:247-272`.
8. After loading, Komet goes to author selection: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/LoadDataSourceTask.java:83-115`; `App.java:753-757`.
9. The author window is titled *KOMET Author selection*: `AppPages.java:162`.
10. It has the user chooser, a password field and *SIGN IN*: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/loginauthor/LoginAuthor.fxml:21-23`.
11. The password is accepted when it equals the author's name (placeholder authentication; at least four characters): `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/viewmodel/LoginAuthorViewModel.java:49-50,78-81`.
12. Next time, the picker preselects the last data source and knowledge base, and the author window the last author: `SelectDataSourceController.java:276-292,410-414`; `LoginAuthorController.java:94-97,142-200`.
13. Journals open at the last quit reopen unless the Startup setting is off or `--no-restore` is given: `App.java:897-929`; `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/settings/settings-dialog.fxml:31,140-145`; `KometSettings.java:98` (default on).

Starting from a command line

14. `--kb`, `--user`, `--password-file` options: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/LaunchOptions.java:79-83`; `--no-restore`: `LaunchOptions.java:55-58`.
15. `--kb` takes a folder name under `Solor` or a path, and skips the picker: `KnowledgeBaseResolver.java:89-129`; `App.java:624-631`.
16. `--user` signs in when the password checks; otherwise the author window opens, with the author selected when it is found: `AppPages.java:189-265`.
17. The password comes from `KOMET_PASSWORD` first, else the first line of the password file: `LaunchOptions.java:46,324-330`.
18. `--password` is ignored, with a logged error: `LaunchOptions.java:226-230`.

The Landing Page

19. Title *Landing Page*: `AppPages.java:365`. Closing it shuts Komet down: `AppPages.java:373-376`.
20. Header _User:_ and dataset name: `AppPages.java:359-361`; _Dataset:_, _GitHub Status:_, _Warnings and Errors:_: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/landingpage/landing-page.fxml:184,193-209`.
21. The GitHub link connects (text _Disconnected, Select to connect_ / _Connected_): `AppPages.java:362`; `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppGithub.java:122,140,248-251`. The Exchange menu's *Pull* and *Sync* exchange change sets: `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:229-241`.
22. The warnings link opens the list: `AppPages.java:363`; `wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/alerts/WarningsAndErrorsWindow.java:69-76`.
23. Left bar *Edit Options*, *View Options*, *Settings*: `landing-page.fxml:85-137`.
24. Edit Options sets author for changes, modules and paths: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/controls/edit-coordinate-options.properties:50-82`; `LandingPageController.java:401-404`.
25. View Options: title, *APPLY*, STATUS, TIME, MODULE, PATH, LANGUAGE COORDINATES: `wsr/komet/knowledge-layout/src/main/resources/dev/ikm/komet/layout/controls/filter-options.properties:2,5,30-60,110`; changes take effect only on Apply: `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/controls/ViewOptionsPopupHelper.java:57`.
26. The Landing Page's view is the one journals start from: `LandingPageController.java:364-397`; a journal's view overrides it: `JournalController.java:3887-3891`.
27. Settings opens the Settings dialog with *Appearance*, *Components*, *Language*, *Startup*: `LandingPageController.java:214-218`; `settings-dialog.fxml:25-31`.
28. *IMPORT* is File › Import Dataset…: `landing-page.fxml:228`; `LandingPageController.java:775-777`; `AppMenu.java:192`.
29. Spark button, tooltip _Open Komet Assistant_, top right of the working area, opens the assistant docked at the right: `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/sidebar/KlAssistantSidebar.java:41,114-143,286`; installed on the Landing Page: `AppPages.java:384-388`; in a journal: `JournalController.java:668-673`.
30. Menus at the top of the screen on macOS, in the window elsewhere: `AppMenu.java:163-204`; `ike-desktop` (tag v3) `StandardMenus.java` `setUseSystemMenuBar(true)`; Komet uses ike-desktop 3: `wsr/komet-bom/pom.xml:91`. In a journal the menu bar goes before *New*: `JournalController.java:1275-1287`.
31. The *Window* menu lists open windows and brings the chosen one to the front: `ike-desktop/src/main/java/network/ike/desktop/WindowMenu.java` (tag v3) lines 262-280.

Making a project journal

32. *NEW PROJECT JOURNAL* and the *Create project journal* card make a journal: `landing-page.fxml:219,404`; `LandingPageController.java:717-734`.
33. Default names _Journal 1_, _Journal 2_…: `wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/model/JournalDefaultNames.java:33-60`.
34. Renaming in the header, Enter commits: `JournalController.java:1233-1266`; field prompt _Journal name_: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:131`.
35. *My project journals*, click a card to open: `landing-page.fxml:246`; `LandingPageController.java:280-293`.
36. Card menu *Rename*, *Delete*; Delete disabled while the journal is open, and done with no confirmation: `JournalCardController.java:104-111,246-262`; `LandingPageController.java:301-336`.

The journal window

37. *New* button (tooltip _Create_) and its items *New Concept*, *New Pattern*, legacy items: `journal.fxml:49-108`.
38. *New Concept* / *New Pattern* open the standard Concept / Pattern window to create one: `JournalController.java:3289-3313`.
39. Tool and card names added to *New*: *Complex Clause* `wsr/complex-clause-plugin/.../ComplexClauseArea.java:70`; *Narrative Lift to ANF* `wsr/komet-claude-plugin/.../anf/AnfArea.java:1293`; *Semantic Lift* `.../semantic/SemanticLiftArea.java:504`; *Concept Set Specification* `.../conceptset/editor/ConceptSetSpecificationArea.java:1435`; *Komet Assistant* `ClaudeCard.java:167`; *Instruction Editor* `InstructionEditorCard.java:95`; *Knowledge Base Composition* `KnowledgeBaseCompositionCard.java:74`; *Rules* `RulesCard.java:54`; *IKE Document* `wsr/komet-stamped-document-plugin/.../StampedDocumentCard.java:161`; inserted before the legacy items: `JournalController.java:838-903`.
40. *Tiles* submenu: show, reopen, delete: `JournalController.java:901-958`.
41. Crosshair button, tooltip _Coordinates_, opens View Options for the journal: `journal.fxml:141-146`; `JournalController.java:626-644`.
42. Journal map at the lower right; blocks per window; click goes to the window; drag the rectangle to pan: `JournalController.java:2250-2282`; `JournalMap.java:43-50,213-218`.
43. Sidebar buttons and tooltips (*Nextgen Search*, *Nextgen Navigator*, *Unpublished Changes*, *Windows*, *Trash*): `journal.fxml:205-256,312-370`; *Documents* tray: `DocumentNavigatorTrayProvider.java:35`; trays toggle open and closed: `JournalController.java:676-689,1981-2016`.
44. *Nextgen Navigator* shows *Concepts* or *Patterns*: `wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/navigation/navigation-concept-pattern.fxml:20,29`.
45. *Unpublished Changes* tray: _Edits saved in windows that are not published yet_, *Discard all*, *Publish all*: `.../mvvm/view/changes/unpublished-changes.fxml:29,63-64`.
46. *Windows* tray: *Go to window*, *Bring window here*, *Close*: `JournalWindowsPanel.java:448-451`.

Finding and opening a concept

47. Search placeholder _Type a name or an identifier and press Enter._: `NextGenSearchController.java:248-252`.
48. Double-click a result opens the standard Concept window: `SortResultConceptEntryController.java:140-173`; results can be dragged: `NextGenSearchController.java:444-479`; a drop on the canvas opens the window: `JournalController.java:1574,1805`.
49. Double-click in the Nextgen Navigator tree opens the Concept window: `KLConceptNavigatorTreeCell.java:141-157`.
50. Concept window labels _Fully qualified names:_, _Other names:_, _Definition:_ and the *Axiom* section with inferred and stated definitions: `wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/editor/StandardEditorWindows.java:41,184-226,372-386`.
51. The starter set has the concept _Decision tree_ (fully qualified name _Decision tree (IkeFoundation)_): `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/DecisionTreeSet.java:103-109,394-403`.

## Left out

- Inert controls: the Landing Page search field and the _Last Opened_ sort (no handler or items), the *Profile* button, the journal's *Home* sidebar button; card menu items *Open in new window*, *Star selection*, *Copy link*, *Share*, *Duplicate*, *Move file...*; search result menu items *Send to Journal*, *Send to Chapter*, *Copy*, *Save to Favorites*. They do nothing today.
- The Landing Page's *Home* and *Knowledge Layout Editor* buttons, and the layout editor: not on a newcomer's path to a first concept.
- The older *Search*, *Navigator*, *Reasoner* and *NextGen Reasoner* trays, the classic concept window and Alt+double-click: older windows, left out for length.
- The *Warnings and Errors* and *Settings* sidebar buttons in a journal: the same as the Landing Page's link and button.
- Each menu's items (File, Edit, View, Tools, Exchange, Help): left out for length; the Help menu on main differs from released ike-desktop 3 (main's working tree adds an item), so it is not described.
- Journal card details (_Windows: N_, _Edited …_), hiding the map into the *Windows* tray, the tray's map controls.
- *Download from Maven…* in the picker, the _Datastore in use_ alert, the legacy-layout migration prompt, the messages when `--kb` cannot be resolved, the `-Dkomet.*` system property forms of the options.
- *Narrative Lift to ANF*, *Semantic Lift* and the _(legacy)_ items: named in passing only, as the brief asks.
- The Settings Appearance page's preview text: it quotes licensed terminology.
- Internals: class names, the app states, event buses.

## Not checked

1. That the author list shows each author by the same name the password must equal (the list cell text was not traced; the check uses the preferred name).
2. Whether a fresh install preselects *Open 64-bit SpinedArrayStore* or *Open SpinedArrayStore* (the first "Open Spined…" controller in the choice box's order), so the topic tells the reader to choose it.
3. What connecting through the _GitHub Status:_ link asks the user for.
4. That clicking an open tray's button again closes it, on screen (inferred from toggle buttons in a group).
5. The look of a dimmed knowledge base in the picker.
6. That the spark button sits at the top right on the Landing Page itself (the code places it at the top right of each window's working area).

## Figures

1. `komet-getting-started-landing-page`
   - State: fresh starter set knowledge base, signed in as any author, one journal made (_Journal 1_) so *My project journals* has a card.
   - Take: the whole Landing Page window.
   - Caption: The Landing Page, with one project journal.
   - Alt text: The Komet Landing Page: user and dataset at the top, a bar of buttons at the left, the NEW PROJECT JOURNAL and IMPORT buttons, and a card for Journal 1 under My project journals.
2. `komet-getting-started-new-menu`
   - State: same knowledge base, _Journal 1_ open and empty, the *New* menu open.
   - Take: the journal window's upper left with the open menu: `#addButton` and its context menu.
   - Caption: The New menu of a journal.
   - Alt text: A journal window with its New menu open, listing New Concept, New Pattern, Complex Clause, Concept Set Specification, Komet Assistant and the other windows a journal can add.
3. `komet-getting-started-concept-window`
   - State: same knowledge base; in _Journal 1_ open *Nextgen Search* (`#nextGenSearchToggleButton`), type `Decision tree`, press Enter, double-click the result _Decision tree (IkeFoundation)_.
   - Take: the journal with the search tray and the Concept window for Decision tree.
   - Caption: The concept Decision tree, found with Nextgen Search.
   - Alt text: A journal with the Nextgen Search tray open at the left, showing results for Decision tree, and a Concept window showing the concept's fully qualified name, other names, definition and axioms.
