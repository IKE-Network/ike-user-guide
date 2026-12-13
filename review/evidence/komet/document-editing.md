# Evidence: komet-document-editing (Editing an IKE Document)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-editing.adoc`.
Code read on `main` of `ike-komet-wsr` (komet-stamped-document-plugin, komet-claude-plugin,
komet-text-knowledge-plugin, komet-desktop) and of `ike-desktop` (the standard menus; Komet uses
release 3, `ike-komet-wsr/komet-bom/pom.xml:91`, which has the same `StandardMenus` as `main`).
Paths below are relative to `~/ike-dev`; `DSV` is
`ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentSurfaceView.java`,
`SDC` is `.../document/StampedDocumentCard.java` in the same folder, and `DBK` is
`ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ui/DocumentBlockKinds.java`.

## Checked

1. One right-click menu, the same in the Source, Reading and Page layout views: every non-bare
   `Area` is wired (`DSV:790-813`), including the Source ledger's areas (`DSV:1539`) and the page
   line areas (`DSV:5358`); the context-menu request shows the one `menu` (`DSV:6659-6686`,
   `DSV:6690-6705`).
2. The menu's groups and order: Affirm…, Refute…, Comment…, Retract…, Bookmark… | Edit block,
   Delete block… | Insert, Format | Fold, Layers | the four views | Show history, Print to PDF…,
   Sign annotations (`DSV:7494-7565`, labels `DSV:395-407`, `DSV:7497-7500`, `DSV:7555-7556`).
3. The view items read Reading, Source, Page layout, Graph, the current one checked, and choosing
   one switches the card: `View` order `DSV:231`, `LinkedHashMap` `DSV:410`, items and action
   `DSV:7509-7522`, check set on show `DSV:6704`.
4. Edit block and Delete block… are disabled when the selection is in no editable block or while
   an edit is open (`DSV:6692-6694`).
5. Edit block opens the block in the Reading view, switching from Source or Page layout
   (`DSV:7657-7677`).
6. One block open at a time; the status says _Finish the edit in progress first: Save or Cancel
   it._ (`DSV:7668-7670`).
7. A drawn (structured) block is edited as its text: every kind of komet-claude-plugin returns no
   editor of its own (`DBK:151-154`, `final`), the match table neither
   (`ike-komet-wsr/komet-text-knowledge-plugin/src/main/java/network/ike/komet/text/ui/MatchesBlockKind.java:226-229`),
   so `startEdit` edits the source (`DSV:7698-7706`); a double-click on the drawing opens it
   (`DSV:8020-8023`), and the drawing is attached to Reading-view areas.
8. In an open block the bar of marks stands above Save and Cancel (`DSV:7745-7766`); a right-click
   in the editor shows the marks and _Cancel edit_ (`DSV:6659-6666`, `DSV:7525-7534`).
9. Typing `*`, `_`, backtick or `#` over a selection in the editor marks it (`DSV:7732-7744`;
   `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/InlineMarks.java:90-98`).
10. Lines left as they were keep their identity and STAMP: the edit diffs old and new lines and a
    KEEP step keeps the old line (`.../document/DocumentEditor.java:759`, `:784`, and `:840` for a
    document stored as vertices).
11. Insert adds after the block the selection starts in; in a document of its title alone, after
    the title (`SDC:6850-6866`; `DSV:7635-7638`; `.../document/AddDocumentBlock.java:101-108`).
12. The status line reads _Pending:_ and the action's message, as in _a paragraph of 1 line added;
    uncommitted until you commit the document in git._ (`SDC:6997`; `AddDocumentBlock.java:128-136`).
13. Most new blocks open for editing at once (`SDC:6865`, `SDC:6923-6937`, `DSV:7680-7691`); a
    paragraph starts as _Text._ (`.../document/DocumentInserts.java:53`, `:67`).
14. Cancel leaves the inserted block: the block is added before the editor opens (`SDC:6863-6865`)
    and Cancel only closes the editor (`DSV:7940-7970`).
15. Insert's entries Paragraph, Listing (between `----`), Literal (between `....`)
    (`DocumentInserts.java:65-71`); Admonition submenu Note, Tip, Important, Warning, Caution, each
    `LABEL: Text.` (`DocumentInserts.java:56`, `:78-85`; `DSV:7600-7605`); Include Document…
    (`DSV:7606-7609`).
16. Komet's own blocks below a separator (`DSV:7610-7618`), named by `menuName()`, the kind's name
    with a capital (`.../document/StructuredBlockKind.java:227-230`): decision tree, graphlet model,
    tornado, complex concept, ANF statement, calculator, calculation, value tree, effects table,
    forest plot, koncept tree, koncept definition
    (`DBK:188`, `250`, `311`, `339`, `377`, `495`, `525`, `585`, `605`, `619`, `674`, `700`), in the
    order provided (`ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:235-250`;
    `.../document/StructuredBlocks.java:120-128`). The match table offers no skeleton (default
    `StructuredBlockKind.java:241-243`), so it is not listed. Insert offers no mock blocks since 2026-12-13:
    the change is in sibling `ike-komet-wsr꞉insert-menu-mocks`, not landed, and the line numbers are main's;
    the picture was taken with that change (see Figures).
17. Each starts as an example skeleton opened for editing (`DBK:213-219`, `277-292`, `330-333`,
    `362-364`, `470-476`, `500-507`, `530-536`, `566-568`, `692-694`, `710-717`); a decision tree or
    tornado in a document with a model names the model and does not open (`DBK:214-216`,
    `DBK:331-332`).
18. The menu adds no heading, list, table or image: only the entries above are built
    (`DSV:7595-7619`; `DocumentInserts.java:32-35`).
19. Delete block…: a confirmation titled Delete Block, _Delete this paragraph of 3 lines?_ and
    _It leaves the document as your pending edit: Commit records the removal in git, Discard…
    brings it back._, OK to proceed (`SDC:6946-6968`).
20. Emptying a block refuses with _A block keeps at least one line; removing a block is not an edit
    of its text._ (`DocumentEditor.java:754-757`), shown after _Edit not saved:_ (`SDC:6825-6826`).
21. The Graph view's own menu, with Edit block and Edit sentence… among its items
    (`.../document/DocumentGraphView.java:228-230`, `:976-1005`); its Edit block and a double-click
    on a block's row open the block in the Reading view (`DocumentGraphView.java:159-160`,
    `:1090-1097`; `SDC:3282-3284`).
22. Elements mode shows stored sentences as rows while _Sentences in Elements mode_, in the
    toolbar's Layer menu, is checked (`DocumentGraphView.java:286-299`, `:339`; `SDC:184-185`,
    `SDC:421`, `SDC:1488-1498`); Edit sentence… applies to a stored sentence row
    (`DocumentGraphView.java:944-951`).
23. Edit sentence… opens a dialog for the new words, saved on OK (`SDC:7002-7008`); only the lines
    it changes are rewritten (dialog header `SDC:7005`; `DocumentEditor.java:181-188` recomposes and
    edits the block through the line diff of item 10).
24. A sentence keeps some text; removing one is an edit of its block (`DocumentEditor.java:141-143`).
25. No step-by-step undo of saved edits: nothing in the plugin's source names undo or redo (a
    case-insensitive search of `komet-stamped-document-plugin/src/main` finds none).
26. Cancel or Esc closes the editor without saving; with changes, the first Esc says _Esc again
    discards your changes; Save keeps them._ and a second discards (`DSV:7767`, `DSV:7786`,
    `DSV:7799-7829`).
27. Discard… and Restore as pending in the bar (`.../document/PendingEditBar.java:77-78`,
    `:241`, `:251-252`).
28. The menu bar's Edit menu: Undo, Redo, Cut, Copy, Paste, Select All, each acting on the focused
    `TextInputControl` (`ike-desktop/src/main/java/network/ike/desktop/StandardMenus.java:354-367`,
    `:405-411`), present when a knowledge base is open
    (`ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:185-203`). The
    find field and the commit message are `TextField`s (`SDC:1629`; `PendingEditBar.java:73`).
    The document's text is a `RichTextArea`, whose `getSelection()` returns a `SelectionSegment`
    (`DSV:7736`), not the `IndexRange` of a `TextInputControl`, so the Edit menu does not act on it.
29. While another author's edit is pending, Insert and Save are refused, naming the author
    (`AddDocumentBlock.java:110-115`; `.../document/EditDocumentBlock.java:102-107`;
    `DocumentEditor.java:1080-1093`; shown by `SDC:6993-6995` and `SDC:6825-6826`).
30. A refused or failed save leaves the editor open with _Edit not saved:_ and the reason
    (`SDC:6816-6831`: the editor closes only on success at `:6831`).

## Left out

- `dev-document-edit-menu`: a menu built once from a verb list in six families, with a Record
  family offering Export HTML — not built: the menu is hand-built and there is no HTML export.
- Insert's planned Heading, Bulleted list, Numbered list, Table (with a rows-and-columns dialog),
  Image (file chooser copying into the repository), Example, Sidebar, Quote, and an Include
  chooser over the library — not built (`DocumentInserts.java:32-35`: they wait on an insertion
  that writes a subtree). Include Document… by ID is built and is the card topic's subject.
- Mark up family: Toggle Title, Toggle Superscript, Toggle Subscript, Create Link dialog, Create
  Table, Paste Image, Command Shift V — not built. The seven marks that are built, their keys,
  and the Format menu belong to `komet-stamped-document`.
- Editing in Page layout with the page held still, and editing in place in the Source ledger with
  the header as a block — not built: Edit block switches to Reading (`DSV:7672-7675`).
- Move block up / Move block down and a Move document block action — not built.
- Kinds opening in their own editors (the tree's editor, the statement editor, the complex concept
  editor) — not built: every kind is edited as its text.
- Koncept tree inserted at a concept picked in a search — not built; its skeleton names a fixed
  example concept from licensed terminology, so the topic does not describe its content.
- Typing words where prose stands, with undo — not built (the design says so itself).
- The verbs as Komet actions shared with the assistant and the test harness; menu item ids —
  internal.
- `dev-stamped-document-surface`: the older context menu, toolbar and Close/switch-while-pending
  rules — superseded or out of scope.
- `dev-document-surface-pages`: figure and document areas inserted into named-region spans, flow
  and fit embedding — internal layout or the pages topic's subject; table rows and cells as
  blocks — `komet-document-tables`; provenance across a reflow — `komet-document-pages`;
  annotations on changed lines going stale — `komet-document-annotations`.
- Keyboard undo inside an open block's editor: that would be JavaFX's own `RichTextArea`
  behaviour, which no code under `~/ike-dev` shows, so the topic says nothing of it.
- The design's wish that the application's Edit menu carry the document verbs — not built: the
  Edit menu is the standard text commands only.

## Not checked

- The OK button of the Delete Block confirmation and of the Edit sentence dialog: the code uses
  JavaFX's `Alert` (`ButtonType.OK`, `SDC:6964`) and `TextInputDialog` (`SDC:7003`), whose button
  labels come from JavaFX, not from code under `~/ike-dev`.

## Figures

1. `komet-document-editing-insert-menu`
   - Set up: on a fresh starter-set knowledge base, open an IKE Document card, choose
     *More › New Document*, and give the title `Clinic notes`. Right-click in the card, choose
     *Insert › Paragraph*, type `The visit is recorded below.` and choose *Save*. In the Reading
     view, click in that paragraph, right-click it, and point at *Insert* so its submenu opens.
   - Take: the context menu with its Insert submenu open (`#stampedDocumentContextMenu`,
     `#stampedDocumentInsertMenu`), with the paragraph beside it.
   - Taken 2026-12-13 on Komet 26.1213.949 with the two plugin jars of sibling
     `ike-komet-wsr꞉insert-menu-mocks` and their patches (`figures/launch.sh`'s `KOMET_FIGURES_JAVA_OPTS`):
     the submenu ends with Forest plot, Koncept tree, Koncept definition. The released 26.1213.949 still
     shows three more entries; take it again from the first release that has the change.
   - Caption: The Insert menu, on a block's right-click menu.
   - Alt text: A paragraph's right-click menu in the Reading view with Insert open, listing
     Paragraph, Listing, Literal, Admonition and Include Document…, then, below a line, Komet's own
     blocks from Decision tree to Koncept definition.
2. `komet-document-editing-new-paragraph`
   - Set up: as above, then right-click the paragraph and choose *Insert › Paragraph*, so the new
     paragraph opens for editing holding _Text._ beneath the first one.
   - Take: the open block with its editor and the controls beneath it (`#stampedDocumentBlockEditor`
     and `#stampedDocumentEditButtons`), with the paragraph above it in the frame.
   - Caption: A new paragraph, open for editing.
   - Alt text: A paragraph open for editing showing the word Text., with a row of mark buttons
     (B, I, U, S, backtick, #, Link) and below it Save, Cancel and the note that saved edits stay
     uncommitted until the document is committed in git.
