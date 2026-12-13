# Evidence for `komet-actions` (Actions in menus and in the assistant)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/actions.adoc`.
Sources read: `ike-lab-documents/.../dev/komet-actions.adoc`, `ike-lab-documents/.../dev/rules-as-knowledge.adoc`
(only for what `rules.adoc` does not say), and the book's `rules.adoc`, `assistant.adoc`, `stamped-document.adoc`,
`kinds-of-data.adoc` and the other topics in the folder, so as not to repeat them.
All code read on `main` of `ike-komet-wsr` (komet at 97280b0d) and `ike-starter-set`; no sibling working set was read.

## Checked

1. Right-clicking the identicon of a concept window opens a menu built when it is asked for.
   `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/concept/ConceptController.java:353-405`;
   the identicon sits beside the name at the top: `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/concept/concept-details.fxml:172`.
2. The same for a pattern window. `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/pattern/PatternDetailsController.java:470-489`;
   `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/pattern/pattern-details.fxml:524-532`.
3. A concept's menu starts with *Add to* / *Remove from* items, one per membership pattern, and these commit (publish) at once.
   `ConceptController.java:362-390` (items), `ConceptController.java:1729-1750` (`composer.commit()` at 1749).
4. Then come the rules' offers, for the component's latest version in the window's view.
   `ConceptController.java:392-401`; `ike-komet-wsr/komet/framework/src/main/java/dev/ikm/komet/framework/context/AddToContextMenu.java:51`;
   `ike-komet-wsr/komet/framework/src/main/java/dev/ikm/komet/framework/context/EvreteRulesMenuProvider.java:65-92`.
5. *Inactivate component* is offered for an active component, *Activate component* for an inactive one.
   `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/annotated/ComponentFocusRules.java:49-73`.
6. Inactivate writes a new version, inactive, with every field as the latest has it; nothing is deleted; it can be activated again.
   `ike-komet-wsr/komet/actions/src/main/java/dev/ikm/komet/actions/component/ComponentStateAction.java:81-104`;
   definition in `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/ActionModelSet.java:398-410`.
7. Base-model items: *Add to Tinkar base model* / *Add to Komet base model* for a non-member (or inactive membership), *Remove from …* for a member.
   `ComponentFocusRules.java:79-159`; labels `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/actions/membership/AddToTinkarBaseModelAction.java:40`,
   `AddToKometBaseModelAction.java:41`, `RemoveFromTinkarBaseModelAction.java:38`, `RemoveFromKometBaseModelAction.java:38`.
8. A plugin's rules add *Copy as HTML (for email)*, which puts the component on the clipboard as HTML for an email.
   `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/zulip/rules/ZulipRules.java:81-89`;
   `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/html/CopyKonceptHtmlAction.java:65,77-80`;
   registered as a plugin rule provider `ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:192-193`.
9. *Inactivate component* and *Activate component* are named by their concept's preferred description in the view.
   `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/actions/KometActionMenuItem.java:45-49`;
   `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/annotated/RulesBase.java:107-113`.
10. A change the rules offer is written at once (an uncommitted version in its own transaction), with no message on success.
    `KometActionMenuItem.java:59-68` (completed run: no dialog); `ComponentStateAction.java:81-104`;
    `AddToTinkarBaseModelAction.java:46-101` (base-model items, also uncommitted);
    `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/actions/membership/PendingMembership.java:26-31`.
11. It waits in the journal's *Unpublished Changes* tray, tagged _Inactivated_ for an inactivation, until published or discarded there.
    Sidebar button `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/journal/journal.fxml:241-256` (tooltip "Unpublished Changes");
    `ike-komet-wsr/tinkar-core/entity/src/main/java/dev/ikm/tinkar/entity/transaction/Transaction.java:134-137` (a transaction is active once made);
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/changes/UnpublishedChangesController.java:383-395` (rows from active transactions), `:1113` (kind tag), `:1100-1101` and `:1115-1116` (publish/discard items);
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/mvvm/view/changes/UnpublishedChange.java:168-174,445-462` (_Inactivated_);
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/mvvm/view/changes/unpublished-changes.fxml:63-64` (*Discard all*, *Publish all*).
12. A refusal writes nothing and shows a dialog whose header is the action's name and whose text is the reason.
    `KometActionMenuItem.java:63-64`; `ike-komet-wsr/komet/framework/src/main/java/dev/ikm/komet/framework/Dialogs.java:55-67`.
13. The items of Komet's own rules never write on top of an unsettled change: Activate/Inactivate refuse a component whose latest version is uncommitted, with "<name> has an uncommitted change; commit or cancel it first."; the base-model items refuse a pending membership change.
    `ComponentStateAction.java:73-76`; `PendingMembership.java:35-42` and its callers `AddToTinkarBaseModelAction.java:54`, `AddToKometBaseModelAction.java:59`, `RemoveFromTinkarBaseModelAction.java:50`, `RemoveFromKometBaseModelAction.java:50`.
14. *Activate component* on a component whose inactivation is unpublished hits that refusal: the latest version is the uncommitted inactive one, so the rules offer Activate and the action refuses.
    `EvreteRulesMenuProvider.java:70-75` (latest version); `ComponentFocusRules.java:64-73`; `ComponentStateAction.java:73-76`.
15. Komet's actions are starter-set concepts beneath _Komet action_, each with a definition.
    `ActionModelSet.java:376-395` (Komet action and its kinds), `:698-703` (every concept has a synonym and a definition), `:741-760` (action concepts);
    `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/IkeSource.java:142-150` (composed into the starter set);
    `ike-komet-wsr/komet/komet-terms/src/main/java/dev/ikm/komet/terms/KometConcept.java:414,424,429` (Komet binds them).
16. Change action: writes a new component or version, uncommitted until the person commits it. `ActionModelSet.java:382-384`.
    In an IKE Document the edit is committed, saved or discarded: `ike-user-guide/.../komet/stamped-document.adoc` "Committing your edits" (book topic, not repeated).
    _Inactivate component_, _Edit document block_, _Add concept set_ are change actions: `ActionModelSet.java:404,411,471`.
17. Storage action: removes, shares, makes local, deletes a whole document, or imports from a file; complete when it ends, nothing left to commit.
    `ActionModelSet.java:391-395`; storage actions declared at `ActionModelSet.java:637-690` (Remove from knowledge base, Share document, Make document local, Delete document, Import from file at 683).
18. Most storage actions ask first: Share/Make Local/Delete ask, Import asks before replacing, Remove asks nothing.
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentSharing.java:283-291`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/storage/StorageGestures.java:116-137`;
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentRemoval.java:40-43`.
19. Read and navigate actions write nothing. `ActionModelSet.java:380-381,388-389`.
20. A storage action or an export reports in a brief notice (toast) in the window and as a line in *View › Warnings and Errors*.
    `StorageGestures.java:208-249`; `DocumentSharing.java:304-319`; `DocumentRemoval.java:105-108`;
    `ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:448-453` (View menu items *Warnings and Errors* and *Storage*).
21. *Edit block*, *Insert*, *Delete block…* (Reading view right-click) and *Edit sentence…* (Graph view right-click) perform Edit document block, Add document block, Delete document block and Edit document sentence.
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentSurfaceView.java:402-406,7503-7505,7596-7606`;
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentGraphView.java:229,989-990,1004`;
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/StampedDocumentCard.java:3287-3288,6794-6826,6843-6860,6955-6967,6979-6996,7020-7032`.
22. The assistant's document edits perform the same four actions.
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/documenttools/DocumentGraphTools.java:400,444-445,463,512,615,645,663,702`.
23. The concept set editor writes names and specifications through the same actions as the assistant's concept-set tools.
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/conceptset/editor/ConceptSetSpecificationArea.java:975,1106-1108,1124`;
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/conceptset/ConceptSetSpecificationTools.java:215,234-236,296`.
24. Storage gestures (*Share…*, *Make Local…* on an IKE Document or in *View › Storage*; *Export…* of a conversation) are what the assistant can only offer, as a button the person chooses; the button runs the same gesture.
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/storage/StorageOfferTools.java:37-44,90-99,112-123`;
    `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentStorage.java:101,128-161,170-172`;
    `DocumentSharing.java:94-98` (labels); `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ClaudeCard.java:850-869,4514`.
25. Both refuse an edit for the same reasons: the card's status line says _Edit not saved:_ and the reason; the assistant's tool is given the same reason.
    `StampedDocumentCard.java:6819,6826,6994,7028`; `DocumentGraphTools.java:436-447`;
    pending-edit refusal in the action `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/EditDocumentBlock.java:103-107`.
26. What the assistant writes carries its own name. `DocumentGraphTools.java:435,453` (assistant's edit coordinate, "pending under"); also stated in `assistant.adoc`.
27. The menu is worked out each time it opens. `ConceptController.java:353` (built in the context-menu handler); `EvreteRulesMenuProvider.java:70-78`.
28. Rules decide a stated definition's edit menus: right-click a row, or the *+* that fades in when you point at a row.
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/klauthoring/editable/ditreefield/KlStatedAxiomDiTreeField.java:113,125-160`;
    `ike-komet-wsr/komet/kview/src/main/java/dev/ikm/komet/kview/controls/skin/KLDiTreeControlSkin.java:369-420,435-443,1001-1035`;
    `ike-komet-wsr/komet/kview/src/main/resources/dev/ikm/komet/kview/controls/ditree-control.css:28-43`.
29. Example edits and labels: *Add is-a*, *Add role group* (on a set), *Change role type* (on a role), *Remove axiom* (any non-root).
    `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/annotated/AxiomFocusedRules.java:75,131,135,192`.
30. *Add necessary set* is offered only while the definition has none. `AxiomFocusedRules.java:90-95`.
31. A rule set saved or accepted in the Rules card takes part at once, in the same menus.
    `ike-komet-wsr/komet/rules/src/main/java/dev/ikm/komet/rules/evrete/EvreteRulesService.java:64-72,194-207,226-232`.
32. A rule can offer one of Komet's actions, e.g. *Inactivate component*, through the same menu item.
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/rules/RulesPane.java:81-106` (the new-rule template); `RulesBase.java:107-113`.
33. A rule written in Komet that fails while a menu is worked out is taken out of use and the menu is made from the other rules; the Rules card shows it as _Not in use_ after a reload (*Refresh*).
    `EvreteRulesService.java:194-207,536-553`; `RulesPane.java:579`;
    `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/rules/RulesCard.java:73-85,99-106` (cards reload only when asked).

## Left out

From `dev/komet-actions.adoc`:

- Each run recorded as an input semantic and a result semantic, replay and forking of runs, the audit trail: not built. An input's id is minted (`ike-komet-wsr/komet/actions/src/main/java/dev/ikm/komet/actions/KometActionInput.java:54-56`) but no code writes input or result semantics.
- The assistant's tools as the offers for the current context (a tool adapter), so that the assistant can do exactly what the menu offers: not built. The assistant has its own hand-written tools; `run_rules` lists offers and performs nothing (`ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/rules/RuleTools.java:232-237`). The topic says only that the card and the assistant perform the same actions where both offer them.
- Tool schemas generated from input patterns, tool descriptions from the action concept's definition and its _Model instructions_: not built (no code outside the bindings reads the Action definition pattern; only `ike-komet-wsr/komet/komet-terms/src/main/java/dev/ikm/komet/terms/KometPattern.java` names it).
- Moving the rules engine's other menu actions into the action shape family by family: only Activate/Inactivate are moved. The other 36 menu entries have concepts in the starter set (`RulesEngineActionSet.java`) "defined ahead of Komet" (`ike-komet-wsr/komet/actions/src/test/java/dev/ikm/komet/actions/KometActionConsistencyIT.java`), and their menus still show the code's labels, some unlike the concept names (menu *Add concrete role* vs concept _Add feature_; menu *Add to Tinkar base model* vs concept _Add to IKE base model_). So the topic claims names from concepts only for Activate/Inactivate.
- Check actions (and suggestions, warnings and errors as findings): the concept _Check action_ exists with no actions beneath it; not built. The layout editor's "Rules check" area (`EvreteCheckArea`) is obscure and left out.
- Navigate and read actions as actions (Open component, Open document, Copy link, Read document, Find in document, Move document block, Save concept set members): concepts only; reading is done by assistant tools, links are in an unlanded sibling. The topic only gives the kinds' definitions.
- Headless runner and test harness: internal.
- Vertex ids, axiom positions, the shared block model, the restorable-edit preference path: internal.
- The working-path alternative for where actions land, the decisions table, the order of work: design record and plan.
- Keyboard shortcuts: Komet action menu items carry none (`KometActionMenuItem.java`); the application menu's shortcuts (Save Layout, Landing Page, Resource Usage) are not part of the action shape. Out of scope.
- The application menu bar's commands as a whole (File, View, Tools, Exchange): not part of the action shape and not described by the design; out of scope.

From `dev/rules-as-knowledge.adoc` (only what `rules.adoc` does not already say):

- Declarative rule tier, rule families as patterns: not built.
- Bounded module layer and per-module admission (trusted, data, not admitted): not built as described; `rules.adoc` already covers per-person acceptance (_Not accepted here_).
- Declared rules API version: not built. (A rule set that no longer compiles is _Not in use_, already in `rules.adoc`.)
- Overrides as semantics, layout policy rules, one source for two engines: not built.
- Findings that become semantics when dismissed: not built.
- The compiler-in-the-image decision and the objections answered: rationale.
- Kept: "a failing rule is disabled, never the application", as Claim 33, which `rules.adoc` does not state for menus.

Other code left out:

- The assistant plugin's Zulip items (*Post state + history to Zulip*, *Configure Zulip connection…*) on every component's menu: need a Zulip connection; only *Copy as HTML (for email)* is given as an example.
- `komet-example-rules-plugin`: a developer template, not staged into the Komet image (`ike-komet-wsr/komet-desktop/pom.xml:37-83` stages the assistant and document plugins only).
- Classic Komet's version-panel pencil menu (`ComponentVersionIsFinalPanel`), its clause pencil (`ClauseView`) and builder nodes (*New concept from text*, *New pattern from text*): Classic Komet.
- A document paired with an assistant conversation shares one pending edit between the person and the assistant (`ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentEditor.java:1080-1093`): internal; the topic avoids claiming that every other author's pending edit blocks.
- Failure (as against refusal) of Activate/Inactivate: an error dialog and a cancelled transaction (`KometActionMenuItem.java:65-66`, `ComponentStateAction.java:105-108`); cut for length.

## Not checked

- The title of `xref:komet-concept-sets[Concept sets]`: that topic is not yet in the book's folder, so its title is assumed.
- That a concept is found by searching its name (_Komet action_): ordinary search, not traced for this concept.

## Figures

### komet-actions-identicon-menu

- Set up: open a fresh starter-set knowledge base (a memory-only store is fine). In a journal, search for _Komet action_ and open it in a concept window. Right-click the identicon beside the concept's name at the top of the window.
- Take: the concept window with the menu open. The identicon is `#identiconImageView` (`concept-details.fxml`); the menu has the style class `.kview-context-menu`.
- Caption: The identicon menu of a concept: membership items first, then what the rules offer, such as *Inactivate component*.
- Alt text: A concept window for Komet action with a menu open beside its identicon, listing Add to and Remove from items, then Inactivate component, the base model items and Copy as HTML (for email).

### komet-actions-unpublished-inactivated

- Set up: after the figure above, choose *Inactivate component*. Open the journal sidebar's *Unpublished Changes* tray (`#unpublishedChangesToggleButton`, tooltip "Unpublished Changes"). Afterwards choose *Discard all* to put the concept back.
- Take: the tray (`unpublished-changes.fxml`, title "Unpublished changes"), showing the row for _Komet action_ with its _Inactivated_ tag and the *Discard all* and *Publish all* buttons.
- Caption: An inactivation waits in the Unpublished Changes tray until you publish or discard it.
- Alt text: The Unpublished changes tray listing the concept Komet action tagged Inactivated, with Discard all and Publish all buttons at the bottom.
