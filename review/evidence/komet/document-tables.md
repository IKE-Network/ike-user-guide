# Evidence: komet-document-tables (Tables)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-tables.adoc`.
Code read on main: `komet` 97280b0d, `komet-stamped-document-plugin` a9fcf9c, `komet-claude-plugin` 8570c6d.

Path prefixes used below, relative to `~/ike-dev`:

- `RT/` = `ike-komet-wsr/komet/komet-markdown-richtext/src/main/java/dev/ikm/komet/markdown/richtext/`
- `DOC/` = `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/`
- `DOCRES/` = `ike-komet-wsr/komet-stamped-document-plugin/src/main/resources/network/ike/komet/document/`
- `CL/` = `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/`
- `KL/` = `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/`

## Checked

### Reading a table in an IKE Document

1. In the Reading view a titled table stands under its caption, numbered as the document numbers its tables ("Table 2. Title"): `DOC/DocumentSurfaceView.java:2146-2161`, `DOC/DocumentSurfaceView.java:3587`, `DOC/Captions.java:38-48`, `DOC/Captions.java:57-60`.
2. A table with no title has no caption and is not counted: `DOC/Captions.java:41-43`, `DOC/DocumentSurfaceView.java:2150`.
3. Rules part the rows and the cells; the header row is on a tint: `DOCRES/surface/document-surface.css:69-95`. Header cells are bold: `DOC/DocumentSurfaceView.java:4125`, `DOC/DocumentSurfaceView.java:258-266`. A header row only when the table has one: `DOC/DocumentSurfaceView.java:2145`, `DOC/DocumentSurfaceView.java:4117`.
4. Each column takes the share the `cols` attribute gives it, widened where that is too narrow for its longest word: `DOC/print/StoredDocumentModel.java:915-940`, `DOC/DocumentSurfaceView.java:4109-4114`, `DOC/DocumentSurfaceView.java:4205-4213`, `DOC/DocumentSurfaceView.java:4325-4334`, `DOC/DocumentSurfaceView.java:4357-4383`, `DOC/TableColumnFit.java:20-28`, `DOC/TableColumnFit.java:88-115`.
5. Marks in a cell read as in a paragraph; a concept a cell names is a chip whose name folds to the column: `DOC/DocumentSurfaceView.java:4165-4171`, `DOC/DocumentSurfaceView.java:4798-4817`.
6. On a card too narrow for the columns each row is drawn by itself (the rule itself is in `stamped-document.adoc`); then the header row is not drawn and a cell with no words is left out: `DOC/TableColumnFit.java:43-49`, `DOC/DocumentSurfaceView.java:4338-4344`, `DOC/DocumentSurfaceView.java:4385-4447`; test `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/TableStackIT.java:122-226`.
7. Each row is a block of its own, with its date and STAMPs in the margins: one area per row `DOC/DocumentSurfaceView.java:4127-4128`, built by `DOC/DocumentSurfaceView.java:4691-4702`, its date label `DOC/DocumentSurfaceView.java:4749-4750`.
8. Right-clicking a row gives the text's menu (Affirm…, Refute…, Comment…, Fold): each cell is wired as its row's area `DOC/DocumentSurfaceView.java:6542-6553`, the menu `DOC/DocumentSurfaceView.java:6659-6686`, `DOC/DocumentSurfaceView.java:7497-7499`, `DOC/DocumentSurfaceView.java:395`, folds that take in a whole table `DOC/DocumentSurfaceView.java:399`.
9. *Find…* finds words in a table's cells: `DOC/DocumentSurfaceView.java:2668-2685`.
10. The side panel lists the titled tables: `DOC/DocumentSurfaceView.java:2262-2263`, `DOC/StampedDocumentCard.java:212`.
11. On pages the caption stands above the table: `DOC/print/TypstWriter.java:640`, `DOC/DocumentSurfaceView.java:2162-2169`.
12. On pages a column too narrow for its longest word is widened where the page has room: `DOC/TableColumnFit.java:51-78`, `DOC/DocumentSurfaceView.java:3698-3725`.
13. The header row is set again at the top of each page a table runs onto: `DOC/print/TypstWriter.java:826-833` (Print to PDF), `DOC/DocumentSurfaceView.java:5311` (Page layout).

### Changing a table in an IKE Document

14. *Edit block* is unavailable on a table's rows: rows are added not editable `DOC/DocumentSurfaceView.java:4127-4128` (sixth argument `false`; signature `DOC/DocumentSurfaceView.java:4573`), the caption area too `DOC/DocumentSurfaceView.java:2153`; `editable` is final `DOC/DocumentSurfaceView.java:650`; Edit block looks only for an editable area `DOC/DocumentSurfaceView.java:7646-7655` and is disabled when there is none `DOC/DocumentSurfaceView.java:6692-6694`.
15. The *Insert* menu adds no table: `DOC/DocumentInserts.java:32-34`, `DOC/DocumentInserts.java:61-68`, `DOC/DocumentEditor.java:224-251`, `DOC/DocumentSurfaceView.java:406`.
16. *Find and Replace…* leaves a cell's words as they stand: `DOC/DocumentSurfaceView.java:2836-2838`, `DOC/StampedDocumentCard.java:1948-1950`.
17. A table cannot be pasted into a document: the only table paste, `RT/TableClipboard.java:51-71`, has no caller outside its module's tests (searched `komet`, `komet-stamped-document-plugin`, `komet-claude-plugin`, `komet-desktop`, `komet-text-knowledge-plugin`, `complex-clause-plugin`); see also 15.
18. A table is not copied out of an IKE Document as a table: the only *Copy table* is `RT/MarkdownRichTextRenderer.java:405-408`; the Reading view builds its table rows itself, `DOC/DocumentSurfaceView.java:4098-4202`, with no such item, and the plugin has no other "Copy table".
19. *More › Materialize* writes the commits the knowledge base lacks of the shown file: `DOC/StampedDocumentCard.java:1532`.

### A table in a reply

20. A reply's table is drawn as a grid, its header row bold on a tint: reply path `DOC/surface/MarkdownRichText.java:361`, `RT/MarkdownRichTextRenderer.java:229-232`, `DOC/surface/BlockFactory.java:290`; grid and cells `RT/MarkdownRichTextRenderer.java:339-342`, `RT/MarkdownRichTextRenderer.java:607-618`.
21. Each column keeps the alignment the reply gives it: `RT/MarkdownRichTextRenderer.java:612`, `RT/MarkdownRichTextRenderer.java:770`.
22. A concept in a cell is a chip whose name folds to the column: `RT/MarkdownRichTextRenderer.java:619-680`.
23. A wide table is fitted to the card, its cells wrapping: `DOC/surface/BlockFactory.java:290-305`, `RT/MarkdownRichTextRenderer.java:380-393`.
24. A scroll bar appears under the table when the columns can be narrowed no further: `DOC/surface/BlockFactory.java:296-310`.
25. An expand icon, *Expand*, at the table's lower right corner, shown as the pointer nears it: the assistant's factory is interactive `CL/ClaudeCard.java:2343`, `DOC/surface/BlockFactory.java:89-92`; figures expandable `DOC/surface/BlockFactory.java:342-350`; icon and tooltip `KL/KlExpandable.java:215-249`; corner `KL/ExpansionCorner.java:43`.
26. The expanded table is shown by itself at its full size, scrolled or dragged: `DOC/surface/BlockFactory.java:358-390` (a fresh table in a pannable, unfitted scroll pane).
27. *↙ Collapse*, *Close* or Esc puts it back: `KL/KlExpandable.java:297-303`, `KL/KlExpandable.java:414`, `KL/KlExpandable.java:436-443`.
28. A selection dragged through a reply takes a table whole, and Command-C copies it as the Markdown text: `CL/ClaudeCard.java:1940`, `DOC/surface/DocumentSurface.java:60-67`, `DOC/surface/DragSelection.java:99`, `DOC/surface/DragSelection.java:162`, `DOC/surface/DragSelection.java:238-241`, `DOC/surface/DragSelection.java:528-553`, `DOC/surface/DragSelection.java:572-580`, `DOC/surface/DocumentBlock.java:97-99`, `DOC/surface/DocumentBlock.java:150-153`, `DOC/surface/BlockFactory.java:350`, `RT/MarkdownRichTextRenderer.java:229-232`.
29. *Save…* makes each table a table of the IKE Document, with its header row: `DOC/ConversationFile.java:46`, `DOC/ConversationFile.java:353`, `DOC/MarkdownToAsciiDoc.java:197`, `DOC/MarkdownToAsciiDoc.java:269-298`.

### Resizing columns

30. Near the rule between two columns the pointer becomes a resize pointer: `RT/MarkdownRichTextRenderer.java:482-484`, `RT/MarkdownRichTextRenderer.java:539-547` (within 5 px of a column's right edge).
31. Dragging the rule widens or narrows the column on its left: `RT/MarkdownRichTextRenderer.java:490-515`.
32. The other columns give way down to their least widths, then a scroll bar appears: `RT/MarkdownRichTextRenderer.java:505-513`, `RT/MarkdownRichTextRenderer.java:392`, `DOC/surface/BlockFactory.java:296-310`.
33. The table's right edge cannot be dragged: `RT/MarkdownRichTextRenderer.java:534-541`.
34. Widths are kept with the conversation, across restarts: `CL/ClaudeCard.java:2350`, `CL/ClaudeCard.java:4160-4208` (the conversation's preferences node, flushed), `RT/MarkdownRichTextRenderer.java:447-470`, `RT/MarkdownRichTextRenderer.java:516-530`.
35. A table with the same headings in the conversation takes the same widths: `RT/MarkdownRichTextRenderer.java:412-444`.
36. Help-window tables resize the same way, widths not kept: `DOC/help/AsciiDocHelpViewer.java:111`, `DOC/help/AsciiDocHelpViewer.java:247-251` (no width store is set), `RT/MarkdownRichTextRenderer.java:88-98`, `RT/MarkdownRichTextRenderer.java:291`, `RT/MarkdownRichTextRenderer.java:333-336`, `DOC/AsciiDocMarkdown.java:244-277`.

### Copying a table

37. Right-click a table in a reply or in the help window and choose *Copy table*: `RT/MarkdownRichTextRenderer.java:403-408`.
38. Two forms on the clipboard, HTML and plain text: `RT/TableClipboard.java:37-43`.
39. HTML: header row as headings, then the rows, alignment per column: `RT/HtmlTable.java:45-69`, `RT/HtmlTable.java:134-150`.
40. Markdown: one line to a row, cells between `|`, a dash line with colons for alignment: `RT/GfmTableSerializer.java:34-80`. A `|` in a cell is written `\|`: `RT/GfmTableSerializer.java:82-91`.
41. Only a cell's words are copied (bold, italics, a link's address left behind): `RT/TableModel.java:186-200` (Text and Code literals only; other inline nodes give only their text).
42. A concept is copied as its `k:` token, `k:uuid=<id>[Name]`: `RT/TableModel.java:35`, `RT/TableModel.java:127`; token form `DOC/ConceptChipInlineDecorator.java:84-86`, `DOC/KonceptTokens.java:79`.

## Left out

- The design's five-layer architecture, the canonical table model, the decoration layer and the Zulip digest path (`table-interchange.adoc`): internal.
- Paste of a table (GFM, TSV from a spreadsheet, HTML from a web page or word processor) into Komet: the parsers exist (`RT/GfmTableParser.java`, `RT/TsvTable.java`, `RT/HtmlTable.java:72-115`, `RT/TableClipboard.java:51-71`) but nothing on main calls them: not built. The topic says only that a table cannot be pasted into a document.
- TSV export and the AsciiDoc table serializer (`RT/TsvTable.java:32-48`, `RT/AsciiDocTableSerializer.java`): no caller on main: not built for the reader.
- Table interchange with Zulip and AsciiDoc export of a copied table: plan.
- Pixel fidelity, spanning and nested blocks as out of scope: design rationale.
- The surface topic's table parts: row virtualization, table cells as runs (internal); the Documents tray preview that shows a table as one line saying what it is (belongs to `komet-opening-a-document` / the tray, not built as a reader task with tables).
- Cells that span columns and footnotes in a cell standing beneath their row (`DOC/DocumentSurfaceView.java:4151-4153`, `DOC/DocumentSurfaceView.java:4192-4196`): built, left out for length.
- The Graph view's and Source view's showing of a table: covered by `stamped-document.adoc` as lines and blocks; nothing table-specific a reader does there.
- The *Expand further* and *Full screen* steps of the expanded view: built, left out for length.
- Whether the Komet Assistant can change a table row through the *Edit document block* action: `DOC/DocumentEditor.java:550-557` suggests a row whose members are all lines is editable as text, and a table is refused as "contains other blocks and has no heading" (`DOC/DocumentEditor.java:739-742`), but which blocks the assistant is shown was not traced; out of scope (assistant edits are in `assistant.adoc`).

## Not checked

1. What each receiving application takes from the clipboard (a word processor, a spreadsheet or an email message pastes the HTML form as cells; a text editor pastes the plain-text form). Komet's side, that both forms are put, is checked (item 38); the choice is the receiving application's and cannot be confirmed in Komet's code.
2. In the help window, the table is an inline node inside a text area; that a right-click on it shows *Copy table* without a competing menu from the text area was not confirmed (no context menu is installed by `DOC/help/AsciiDocHelpViewer.java`, but the text control's default menu was not traced).

## Code inconsistency to report

The status lines promise that *Edit block* opens a table cell's source (`DOC/DocumentSurfaceView.java:2837`, `DOC/StampedDocumentCard.java:1948-1950`), and a test message says "a table row's cell is edited with Edit block" (`ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/SidePanelIT.java:232`), but the Reading view adds every table row and the table's caption as not editable (item 14), so *Edit block* is disabled on a table. The topic describes the behaviour, not the status line.

## Figures

### komet-document-tables-reading

- Set up: from a fresh starter-set knowledge base, make a folder that is a git repository with one committed file `clinic-hours.adoc` (`figures/samples/clinic-hours.adoc`; it replaced an earlier sample, 2026-12-13):

  ```
  = Clinic hours

  The clinic is open on two weekdays this month.

  .Clinic hours by weekday
  [%header,cols="1,3,1"]
  |===
  |Weekday |What is offered |Hours
  |Monday |Appointments made ahead, and a walk-in hour at the end of the day. |8
  |Thursday |Walk-in only, with a nurse at the desk from opening. |6
  |===
  ```

  Add an IKE Document card from the journal's *+* menu, choose *More › Open file…* and open `clinic-hours.adoc`. Leave the view on *Reading*, the card wide enough that the table is a grid (about 700 px).
- Take: the IKE Document card's body, from the caption to the last row (the rows carry style class `.doc-table-row`).
- Caption: A table in the Reading view, under its numbered caption.
- Alt text: An IKE Document card in the Reading view showing "Table 1. Clinic hours by weekday" above a three-column table with the header row Weekday, What is offered, Hours on a tint, and two rows for Monday and Thursday.

### komet-document-tables-resize

- Set up: from a fresh starter-set knowledge base, add a Komet Assistant card from the journal's *+* menu and ask: "Make a table of the concepts directly under Path, with a column for each one's name, whether it is defined, and a short description." Wait for the reply. Point at the rule between the first and second columns until the pointer becomes a resize pointer, and drag it to the right a little.
- Take: the table in the reply, with the pointer on the rule (the table is a `GridPane` with style class `.md-table`, inside a scroll pane with `.doc-table-block`).
- Caption: Dragging the rule between two columns of a table in a reply.
- Alt text: A table in a Komet Assistant reply, with the pointer as a horizontal resize arrow on the rule between its first and second columns.

### komet-document-tables-copy

- Set up: the same reply as for `komet-document-tables-resize`. Right-click anywhere in the table.
- Take: the table with its right-click menu open, showing *Copy table*.
- Caption: The right-click menu of a table in a reply.
- Alt text: A table in a Komet Assistant reply with a small menu open over it whose one item is Copy table.
