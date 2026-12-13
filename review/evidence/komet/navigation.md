# Evidence: komet-navigation

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/navigation.adoc`, "Navigating the hierarchy".
Design sources read: `ike-lab-documents/topics/src/docs/asciidoc/network.ike.lab/ikm/tinkar-starter-data.adoc` (the Navigation entry, lines 150-155), `ikm/description-logic.adoc`.
Checked against the Komet working set on main (root 399bc78, komet 86b330e9, tinkar-core 1f8a8edf, ike-knowledge-provider 4f94219) and the starter set on main (77b8a4e), including its generated `ike-starter-set/ike-changeset/target/ike-koncepts.yml`.

Paths are relative to `~/ike-dev`. Abbreviations:
`wsr/` = `ike-komet-wsr/`;
`kv/` = `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/`;
`kvr/` = `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/`;
`kl/` = `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/`;
`klr/` = `ike-komet-wsr/komet/knowledge-layout/src/main/resources/dev/ikm/komet/layout/`;
`te/` = `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/`;
`ss/` = `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/`;
`ky` = `ike-starter-set/ike-changeset/target/ike-koncepts.yml`.

## Checked

The hierarchy

1. Each concept has parents and children; a concept can have more than one parent (the navigator flags a concept with more than one): `wsr/komet/navigator/src/main/java/dev/ikm/komet/navigator/graph/ViewNavigator.java:33-71`; `kv/controls/KLConceptNavigatorControl.java:669-681`.
2. _Directed tree_ is stated a kind of _Directed graph_ and of _Tree_, with the regular names _Directed tree_ and _DiTree_, both Preferred: `ss/GraphModelSet.java:89-98`; `te/entity/builder/ConceptBuilder.java:214-224`; `ky:7871-7878`. _Tree_ and _Directed graph_ are each stated a kind of _Graph_: `ss/GraphModelSet.java:80-87`; `ss/foundation/Section66.java:39-45`.

Where the hierarchy comes from

3. Two navigation patterns, _Stated Navigation Pattern_ and _Inferred Navigation Pattern_ (fully qualified and regular names the same): `ss/foundation/Section71.java:234-252`; `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelPattern.java:37,42`. The design source: "Stated Navigation and Inferred Navigation Patterns and Semantics" (`tinkar-starter-data.adoc:150-155`).
4. A stated navigation semantic records a concept's parents and the concepts that name it as a parent; parents are the concepts in a necessary or sufficient set of the latest active stated definition: `wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/StatedNavigationDeriver.java:51-86`.
5. A role concept's stated parents are the super roles its property set names, leaving out the transitive and reflexive markers: `StatedNavigationDeriver.java:176-212`. _Part of_'s property set contains _Role type_ and _Transitive Feature_: `ss/foundation/Section41.java:319-330`. The definitions topic says the same (`komet/definitions.adoc:38-39`).
6. Stated navigation is derived when a knowledge base is assembled, and nothing else rewrites it ("the reasoner writes inferred navigation only"): `StatedNavigationDeriver.java:51-60`; called from `wsr/ike-knowledge-provider/src/main/java/network/ike/knowledge/provider/ChronologyStoreAssembler.java:58-61,379,713` only (grep of `komet`, `komet-desktop`, `komet-claude-plugin` and `tinkar-core` finds no other writer).
7. The reasoner writes each concept's inferred definition, inferred parents and children: `wsr/tinkar-core/reasoner/reasoner-service/src/main/java/dev/ikm/tinkar/reasoner/service/InferredResultsWriter.java:55-73,324,443`. It records direct parents: `wsr/tinkar-core/reasoner/reasoner-elk-snomed/src/main/java/dev/ikm/tinkar/reasoner/elksnomed/ElkSnomedReasonerService.java:375-376`.
8. A result is written only where the view reads none, a retired one, or a different one, so earlier versions stay; a concept with no stated form has no inferred form: `InferredResultsWriter.java:59-66`. The reasoner reads only definitions the view reads as active and never changes a stated definition: chapter brief's settled facts; `komet/definitions.adoc` and its evidence.
9. A new or changed concept gets its inferred place when the reasoner runs: `InferredResultsWriter.java:55-66`; the definitions topic ("A concept you have just made has a stated definition only, until the reasoner runs").
10. An assembled knowledge base already has inferred navigation (a full classification by default): `ChronologyStoreAssembler.java:58-61`.

Choosing stated or inferred

11. Komet's default view uses inferred navigation: `te/coordinate/Coordinates.java:233-251`; `te/coordinate/navigation/NavigationCoordinateRecord.java:56-66`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/window/WindowSettings.java:75`.
12. The navigator's view is an override of the view journals are given, which mirrors the Landing Page's view: `kv/mvvm/view/journal/JournalController.java:609-610,2921-2930,3887-3891`; `kv/mvvm/view/landingpage/LandingPageController.java:173,368-371,567,725`.
13. The filter button at the right end of the navigator's search box opens *View Options* for the navigator's view: `kv/controls/skin/KLConceptSearchControlSkin.java:147,161-175,232-250,322-338`; title `klr/controls/filter-options.properties:2`.
14. That popup's first pane is *NAVIGATOR*: `kl/controls/skin/FilterOptionsPopupSkin.java:401-412`; `filter-options.properties:12`. Its two options are the two navigation patterns, named by their descriptions: `kl/controls/FilterOptions.java:229-231`; `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/temp/FxGet.java:37-44`; `kl/controls/FilterOptionsUtils.java:450-466`.
15. *APPLY* commits the choice to the view: `FilterOptionsPopupSkin.java:189-198`; `FilterOptionsUtils.java:300-305`; `filter-options.properties:5`. The tree is rebuilt when the view changes: `kv/mvvm/view/navigation/ConceptPatternNavController.java:405-411`.

The top of the hierarchy

16. The navigator's root is the root concept, and the tree hides it and opens its children: `ViewNavigator.java:69-71`; `KLConceptNavigatorControl.java:156,528-537`.
17. The root's regular name is _IKE root concept_: `ss/foundation/Section70.java:425-440`.
18. The root's stated children are _Model concept_, _Nothing_ and _Phenomenon_ (only these three name it): `ky:20109-20115,20870-20876,21749-21755` (grep of `broader:.*IntegratedKnowledgeManagement`); `ss/foundation/Section55.java:21-27`; `ss/foundation/Section67.java:21-26`; `ss/ClassificationModelSet.java:61-73`.
19. _Model concept_ is the terminology a knowledge base uses to describe itself; _Author_, _Module_ and _Path_ are under it: `ss/foundation/Section55.java:25`; `ky:2568-2574,20337-20343,21390-21396`; `ss/NarrativeContentSet.java:975-985`.
20. _Phenomenon_ is domain content; _Health concept_ is under it: `ss/NarrativeContentSet.java:979-984`; `ky:16613-16619`; `ss/foundation/Section67.java:57-59`.
21. _Nothing_: the concept with no instances, a kind of every concept; a concept found equivalent to it has a self-contradicting definition: `ss/ClassificationModelSet.java:61-73`; `wsr/tinkar-core/terms/src/main/java/dev/ikm/tinkar/terms/KernelConcept.java:544-547`.

Browsing the tree

22. The sidebar button *Nextgen Navigator*: `kvr/mvvm/view/journal/journal.fxml:219-229`. *Concepts* (selected at first) and *Patterns*: `kvr/mvvm/view/navigation/navigation-concept-pattern.fxml:20,29`.
23. The arrow shows and hides children; a concept with no children shows a short dash: `kv/controls/ConceptTile.java:104-119,265`; `kvr/controls/concept-navigator.css:489-493`.
24. Double-click opens the standard Concept window: `kv/controls/KLConceptNavigatorTreeCell.java:141-157`. A row drags, and dropped on the journal opens the same window: `ConceptTile.java:214-219`; `JournalController.java:1574-1590,1694-1703,1786-1806`.
25. Children are sorted by name: `NavigationCoordinateRecord.java:56-66` (sortVertices); `te/coordinate/navigation/calculator/NavigationCalculatorWithCache.java:173-190`. A row shows the view's name for the concept: `ConceptTile.java:285-286,392-394`.
26. The green dot sits between identicon and name and marks a concept whose definition has a sufficient set: `ConceptTile.java:180-188`; `kvr/controls/concept-navigator.css:364-380`; `te/coordinate/view/calculator/ViewCalculator.java:37-45`.
27. Pointing at the name shows _Defined Concept_ or _Primitive Concept_: `ConceptTile.java:190,369-371`; `kv/controls/ConceptNavigatorTooltip.java:76-84`; `kvr/controls/concept-navigator.properties:2-3`.
28. Selecting a row, or resting on it, marks it and its ancestors: `KLConceptNavigatorControl.java:155-222`; `ConceptTile.java:270-283`; `kv/controls/skin/KLConceptNavigatorTreeViewSkin.java:454-474`.
29. While scrolling, the top row's nearest ancestors stay pinned, and clicking one scrolls to it: `kv/controls/skin/PinnedAncestorsPane.java:30-41`; `kv/controls/PinnedAncestorsLayout.java:19`.

Seeing all of a concept's parents

30. A concept appears under each parent, as each parent's children load: `KLConceptNavigatorControl.java:575-607`.
31. A concept with more than one parent shows the tree button, tooltip _View alternate parents_: `ConceptTile.java:135-159,345-348`; `concept-navigator.properties:4`. It is shown by default (setting on by default): `wsr/komet/framework/src/main/java/dev/ikm/komet/framework/settings/KometSettings.java:93-94`.
32. The button lists the other parents beneath the row; a parent's name opens its ancestors, and again folds them: `kv/controls/LineageBox.java:28-57,136-166,274-311`.

Finding a concept in the tree

33. The navigator's search box, prompt _Search_, searches on Enter and lists one result per parent, the parent above the concept: `ConceptPatternNavController.java:268-308`; `kvr/controls/search-control.properties:2`; `KLConceptSearchControlSkin.java:413-421,479-486`.
34. Resting on a result opens the tree to the concept under that parent and marks it: `KLConceptSearchControlSkin.java:428-441`; `ConceptPatternNavController.java:373-376`.
35. *Open in Concept Navigator* on a Nextgen Search result: `kv/mvvm/view/search/SearchCellBase.java:54-59`; `kv/mvvm/view/search/SortResultConceptEntryController.java:185-188`. And on a concept in a definition (definitions are drawn with component chips whose menu has it): `kv/controls/skin/KLReadOnlyDiTreeControlSkin.java:35,113`; `kv/controls/ComponentItemNode.java:241-245`; `kv/controls/ComponentItemActions.java:45-58`; `kv/mvvm/view/JournalNavigationUtils.java:40-52`. Both open the navigator at the concept: `JournalController.java:792-799`.
36. A concept dragged from Nextgen Search and dropped on the *Nextgen Navigator* button opens the navigator at it: `JournalController.java:1600-1645`; `kv/mvvm/view/search/NextGenSearchController.java:454-461`.
37. *Follow Window*, in the row under the search box, goes to the concept of each Concept window that gets the focus: `kvr/controls/concept-filter.properties:12-13`; `ConceptPatternNavController.java:323-326`; `kv/controls/ConceptFilterBar.java:26-33,127`.

## Left out

- The design source's description-logic primer (`ikm/description-logic.adoc`): what concepts, roles and axioms are, expressiveness, negation and measurement. That is the definitions topic's subject, and its examples come from licensed clinical terminology.
- The *SHOW* row's filter (*All concepts*, *Show only concepts*, *Pattern*, *Narrow by a field value*, *Apply*, the dashed context rows, the *Tree* / *List* switch and *Matching concepts* list): built, but left out for length; a candidate for its own short section or topic.
- Pinned ancestors' *Show N more ancestors* / *Show fewer ancestors* button and _{0} of {1} shown_ count (`concept-navigator.properties`, `PinnedAncestorsPane.java:225-251`): cut for length.
- The full-colour identicon of the focused window's concept (`ConceptPatternNavController.java:322-323`): cut for length.
- *Show in navigator* on concept badges (`JournalController.java:3764-3788`): which windows on main draw concepts with that badge was not settled, so the topic names only *Open in Concept Navigator*.
- The navigator's right-click menu: *Show Related Concepts* lists the parents but choosing one does nothing (`ConceptPatternNavController.java:336-353`); *Open in Workspace* opens the older concept window. Not built, or an older window.
- The multiple-selection menu (*Populate Selection*, *Send to Journal...*, *Send to Chapter...*, *Copy*, *Save to Favorites*): *Send to Journal...*, *Send to Chapter...*, *Copy* and *Save to Favorites* do nothing (`ConceptPatternNavController.java:352`). Not built.
- Tags (_Added_, _Retired_): set at random and hidden (`KLConceptNavigatorControl.java:676-679`; `ConceptPatternNavController.java:321`). Not built.
- The *HIERARCHY* tab of the Concept window's properties panel: listed but has no content (`kv/mvvm/view/genpurpose/GenPurposeDetailsController.java:260-266,579-581`). Not built.
- Updating stated navigation after a stated definition is edited in Komet: nothing on main does it (item 6). Not built; the topic says only that stated navigation is worked out when a knowledge base is made.
- The navigator's *View Options* panes other than *NAVIGATOR* (*STATUS*, *TIME*, *MODULE*, *PATH*, *KIND OF*, *MEMBERSHIP* and the header pane): the views topic covers view parts; *KIND OF* and *MEMBERSHIP* are placeholders whose items look like licensed hierarchy names.
- Changing navigation from a window's older view menu (*Change navigation*) and the journal's crosshair *Coordinates* button (which sets the journal's windows' view, not the navigator's): the views topic.
- The older *Navigator*, *Search*, *Reasoner* and *NextGen Reasoner* trays, and Alt+double-click to the older concept window: older windows, left out as the getting-started topic does.
- The message the navigator shows when it cannot place a concept (`kv/controls/ConceptNavigatorUtils.java:341-375`): cut for length.
- Running the reasoner, and the moments a knowledge base's reasoner runs at: the definitions topic and internals.

## Not checked

1. Whether _Nothing_ stays directly under the root in the inferred navigation. The starter set states it there and its definition says unsatisfiable concepts share that place, but how the reasoner writes the bottom concept's own inferred parents was not traced; the topic says only that it is one of the root's stated children.

## Figures

1. `komet-navigation-view-options`
   - State: a fresh starter-set knowledge base, a journal open, *Nextgen Navigator* open. Choose the filter button at the right end of the navigator's search box (`.search-control > .filter-region`). Open the *NAVIGATOR* pane if it is not open.
   - Take: the *View Options* popup (`.filter-options-popup`) beside the navigator tray.
   - Caption: View Options for the navigator, with the NAVIGATOR pane open.
   - Alt text: A popup titled View Options beside the navigator, its NAVIGATOR pane open with two choices, Inferred Navigation Pattern, selected, and Stated Navigation Pattern, and an APPLY button at the bottom.
2. `komet-navigation-tree`
   - State: same knowledge base and journal. In *Nextgen Navigator*, *Concepts*, open _Model concept_, then _IKE base model concept_, then _Graph_, then _Tree_; select _Directed tree_ (or _DiTree_, whichever name the view shows). Keep the tray at its usual width.
   - Take: the navigator panel, `.concept-navigator-container`, with the sidebar button `#navigatorToggleButton` in view.
   - Caption: The concept hierarchy in the Nextgen Navigator, open down to Directed tree.
   - Alt text: The Nextgen Navigator tray: a search box, then a tree whose top rows are Model concept, Nothing and Phenomenon; Model concept is open down through IKE base model concept, Graph and Tree to Directed tree, which is selected, with lines marking its ancestors; a green dot before some names, and a small tree button at the right of the Directed tree row.
3. `komet-navigation-alternate-parents`
   - State: the tree of figure 2. Choose the tree button at the right of the _Directed tree_ row (`.concept-tile > .tree`), then choose _Directed graph_ in the list it opens.
   - Take: the navigator panel, `.concept-navigator-container`, with the list (`.lineage-pane`) under the row.
   - Caption: The other parent of Directed tree, Directed graph, with its own ancestors.
   - Alt text: The Directed tree row in the navigator with a small list opened beneath it: Directed graph, and above it Graph and the concepts up to the root, joined by angled lines.

## Pictures as taken (2026-12-13, Komet 26.1213.949)

- `komet-navigation-view-options` is taken after the tree pictures, so the navigator is open down to _Directed tree_. Before a choice neither hierarchy is marked, and after choosing _Stated Navigation Pattern_ *APPLY* stays unavailable (review finding 11).
- `komet-navigation-tree` also shows the search results for _Directed tree_ above the tree.
- `komet-navigation-alternate-parents`: the box lists the other parent, _Tree_, with its parent _Graph_ shown above it; the topic now says the box is above the row.
