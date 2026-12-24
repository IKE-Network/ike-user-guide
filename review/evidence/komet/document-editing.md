# Evidence: komet-document-editing (Editing an IKE Document)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-editing.adoc`,
as it stood on 2026-12-23 at 21:14.
Code read on `main` of `ike-komet-wsr` on 2026-12-23 (komet-stamped-document-plugin at `5de69b2`,
komet-claude-plugin at `e8c255d`, komet-text-knowledge-plugin, komet-desktop) and of `ike-desktop`
(the standard menus; Komet uses release 5, `ike-komet-wsr/komet-bom/pom.xml:92`, which has the same
`StandardMenus` as `main`). The code and its tests were read, not run.
Paths below are relative to `~/ike-dev`; `DSV` is
`ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentSurfaceView.java`,
`SDC` is `.../document/StampedDocumentCard.java` in the same folder, and `DBK` is
`ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ui/DocumentBlockKinds.java`.
A test is named by its file, which is in
`ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/`.
The page was corrected on 2026-12-23 from a first pass of this note, which found claims the code
did not bear out (a table, the Questionnaire entries, the keys in Page layout, what Enter and
Backspace do not do, the bar after a click). The items below are of the corrected page.

## Checked

The opening:

1. One right-click menu, the same in the Source, Reading and Page layout views: every non-bare
   `Area` is wired (`DSV:879-893`), including the Source ledger's areas (`DSV:2408`) and the page
   line areas (`DSV:6459`); the context-menu request shows the one `menu` (`DSV:7779-7806`,
   `DSV:7810-7835`).
2. In the Reading view the text itself is typed in: a block that is typed in has an editable area
   (`DSV:881-885`), given only to the Reading view's areas (`DSV:1092-1094`, `DSV:5764`) and typed
   in only while that view is shown (`DSV:1204`); `TypingInPlaceIT.java:158`.
3. Every change is a pending edit, which the bar at the foot offers to commit, save or discard:
   the bar's Save, Commit and Discard… (`.../document/PendingEditBar.java:75-78`, `:115-130`); it
   stands above the status line (`SDC:2439`); typed words are a pending edit
   (`TypingInPlaceIT.java:170`), and so is a heading made (`HeadingsInPlaceIT.java:181`).

Typing in the text:

4. What is typed in: a paragraph (`DSV:2927`); a heading that is its one line (`DSV:2900-2905`); a
   list item whose first line has a list marker and which is not a description list's
   (`DSV:3001-3012`, `MARKER` `DSV:276`); an admonition written as a paragraph, `NOTE:` and its
   words, with no block in it (`DSV:2937-2939`, `ADMONITION_LINE` `DSV:4883`). These are the only
   four calls of `typedAs`. The area takes the typing only when the block is edited where it is
   shown, is not read as of a past time, is drawn as one paragraph, and the Passages left out
   layer is off (`DSV:5763-5764`, `DSV:1204-1205`). `TypingInPlaceIT.java:158`, `:212-228`;
   `HeadingsInPlaceIT.java:217`. The document's title is not typed in: its branch calls no
   `typedAs` (`DSV:2828-2855`).
5. Words go in where the caret stands, and Backspace and Delete take words out: the control's
   insertions and removals go to the model's `Typing` (`.../document/LineRunModel.java:330-348`,
   `:1075-1097`), which the block's `Typist` answers (`DSV:1224-1247`) by writing the change in
   the block's source and reading it back (`.../document/ProseTyping.java:324-399`, `:430-472`,
   `:554-572`); `TypingInPlaceIT.java:159-189`.
6. No editor opens and the block has no Save of its own: the area itself is editable (`DSV:885`),
   and the words are saved with no word on the status line (`SDC:7229-7240`).
7. Saved about a second after the last key: `TYPING_REST` is 900 ms and its end saves
   (`DSV:1084-1088`); each change starts it again (`DSV:1262-1268`); `TypingInPlaceIT.java:163-165`.
8. Saved at once when the keyboard leaves the block, as a click in another block makes it
   (`DSV:1187-1196`, `DSV:1293-1308`); when the view is switched (`DSV:585-587`); on Save
   (`SDC:8171-8174`) and Commit (`SDC:6704-6707`), which wait for the typed words (`DSV:1581-1588`);
   when the card closes (`SDC:8236-8239`, `DSV:1595-1605`); when Komet quits
   (`.../document/DocumentFilesLifecycle.java:96-103`, `SDC:7257-7271`). `TypingInPlaceIT.java:303-320`
   (Save), `:345-366` (quit, close).
9. What is typed is words; a `*` or `_` stays that character: `ProseTyping.java:40-42`; the change
   is tried plain and then written to read as itself, each try read back (`ProseTyping.java:365-376`,
   `:671-725`); `ProseTypingTest.java:251-261`; `TypingInPlaceIT.java:198-208`.
10. To mark words, select them and choose a mark: the bar where a selection of words ends
    (`DSV:7765-7768`, `DSV:8348-8357`) and Format's marks (`DSV:8986-8991`). A mark is written in a
    paragraph, a list item or an admonition, not in a heading (`DSV:8234-8239`, `DSV:8741-8744`).
11. Words typed at the end of marked words take the same mark: the place right after what drew the
    character before is tried first (`ProseTyping.java:590-595`, `:649-651`);
    `ProseTypingTest.java:241-249`; `TypingInPlaceIT.java:196-204`.
12. Enter within a paragraph or an admonition parts it where the caret stands (`DSV:1166-1171`,
    `DSV:1421-1444`, `DSV:1463-1476`; `ProseTyping.java:480-523`); `ProseTypingTest.java:447-462`;
    `TypingInPlaceIT.java:372-383` (a paragraph). In an admonition the first part stays the
    admonition and the words after the caret become a plain paragraph: the second part is the
    words alone, without the label (`ProseTyping.java:500-519`; `DSV:4886-4896`); no test parts an
    admonition. Enter is not acted on with words selected (`DSV:1426-1428`), at the start of a
    block, or inside marked words (`DSV:1465-1468`), and the status line says so.
13. Enter at the end begins a new paragraph, which starts as _Text._, selected: `DSV:1454-1462`,
    `DSV:1476`, `DSV:1793-1804`; `.../document/DocumentInserts.java:53`;
    `TypingInPlaceIT.java:403-413`.
14. Enter in a list item begins no item, and the status line says _Enter does not begin a list item
    yet: a list item is added in the document's file and committed in git._ (`DSV:1433-1436`).
15. Backspace at the start of a paragraph joins it to the paragraph just before it; each keeps its
    lines, and only the blank line between them goes, so a space stands where they met
    (`DSV:1172-1177`, `DSV:1521-1527`); `TypingInPlaceIT.java:389-401`. Only two paragraphs of one
    file parted by one blank line are joined; otherwise the status line says _Backspace at the
    start joins a paragraph to the paragraph before it: this block is not joined to the one
    before._ (`DSV:1513-1519`).
16. Backspace or Delete in a block with no words left removes the block (`DSV:1172-1183`,
    `DSV:1392-1395`, `DSV:1498-1511`); `TypingInPlaceIT.java:416-429` presses Backspace; Delete is
    by the code alone.
17. A block is not left without words: when the keyboard leaves a block that was emptied its words
    come back, and nothing is saved (`DSV:1293-1303`); `TypingInPlaceIT.java:444-461`.
18. A listing or a block that Komet draws is changed with Edit block: neither is typed in (no
    `typedAs` in `DSV:2949-2969`), a listing and a literal are editable (`DSV:2958-2959`), and a
    drawn block is edited as its text (item 42). A table is not changed in the card: its rows and
    its caption are added not editable (`DSV:5116-5117`,
    `DSV:3029`), so Edit block is greyed out on them (`DSV:7812-7813`, `DSV:9128-9137`), as
    `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-tables.adoc:76-77`
    says.
19. A heading with an anchor or attributes written above it is changed with Edit block: such a
    heading is not its one line, so it is not typed in (`DSV:2900-2905`) and is edited as its
    source, those lines included (`DSV:2906-2908`, `DSV:2177-2195`, `DSV:908-910`).
20. A change Komet cannot write in the source is not made, and the status line says why: a `null`
    answer leaves the text as it is (`LineRunModel.java:327-329`) and the refusal is shown
    (`DSV:1255-1260`). The page's examples, a footnote's mark and an attribute's value, are the
    code's own (`ProseTyping.java:36-38`, which names a comment line too). The texts:
    _That cannot be typed here: the source reads it as markup at this place. Edit block opens the
    source._ (`ProseTyping.java:397`); _That text cannot be pasted here as words: the source reads
    part of it as markup. Edit block opens the source._ (`:414`); _Those
    characters cannot be taken out here: they are not words of this block's source, or a mark would
    be left half open. Edit block opens the source._ (`:469-470`); and, when typing cannot begin in
    the block at all, _This block's text is not typed in where it stands: Edit block opens its
    source._ (`DSV:1215-1218`). The places the code names are a footnote's mark, the value of an
    attribute and a comment line (`ProseTyping.java:36-38`); `ProseTypingTest.java:331-340` refuses
    a removal across a comment line. The page's example, inside a reference, is under Not checked.
21. The Source and Page layout views are not typed in: a ledger area has no typing (`DSV:881`), a
    page's blocks have none (`DSV:1092-1094`), and typing begins only in the Reading view
    (`DSV:1204`).

Headings:

22. A heading is made of a paragraph, and a paragraph of a heading, in Format, on the right-click
    menu (`DSV:8992-9003`, `DSV:9041-9043`); the same choices are in the bar that appears when
    words are selected (`DSV:7765-7768`, `DSV:8358-8364`, `DSV:8407-8431`). After a click with no
    words selected there is no bar (`DSV:658-660`, `DSV:8253-8259`).
23. The choices, in order: Paragraph, Section, Subsection, Level 3 heading, Level 4 heading,
    Level 5 heading (`.../document/HeadingChanges.java:85-92`, `DEEPEST` `:47`; `DSV:8995-9003`,
    `DSV:8414-8422`). The block acted on is the one the caret or the selected words are in, else
    the one the selection starts in (`DSV:8386-8400`).
24. With the caret in a paragraph the whole paragraph becomes the heading, its lines one line
    (`DSV:8577-8579`; `HeadingChanges.java:114-116`, `:156-159`); with words selected, those words
    become the heading and the words before and after stay paragraphs (`DSV:8567-8579`;
    `HeadingChanges.java:160-186`, `:190-208`). `HeadingChangesTest.java:55-79`;
    `HeadingsInPlaceIT.java:156-184`, `:193-210`. A paragraph inside a list, a table or an example,
    or one with a title of its own, is not made a heading (`HeadingChanges.java:144-152`).
25. The choice shows what the block is now: the menu's item is selected (`DSV:7817-7823`), and the
    bar's button reads the block's kind with its item selected (`DSV:8409`, `DSV:8419`).
26. Paragraph makes a heading words again (`DSV:8556`; `HeadingChanges.java:238-249`);
    `HeadingsInPlaceIT.java:243-250`.
27. A heading contains everything after it, up to the next heading of its level or a higher one;
    a paragraph made a section contains the blocks after it: the file's text is rewritten and read
    again (`DSV:8523-8529`, `DSV:8581-8584`, `DSV:8649-8674`); `HeadingsInPlaceIT.java:176-184`.
28. Numbered headings take their new numbers at once: the numbers are computed anew at each
    showing of the document (`DSV:2001`), a change of numbering has every block drawn again
    (`DSV:1881`, `DSV:2004-2011`), and a heading is drawn with its number (`DSV:2898-2899`). No
    test asserts the numbers after a heading command.
29. Raise level and Lower level: Format's items with their keys (`DSV:453-454`, `DSV:9004-9010`)
    and the bar's, for a heading (`DSV:8423-8429`). The keys are Control-Command-Left and -Right on
    a Mac, Alt-Shift-Left and -Right elsewhere (`DSV:8376-8384`), heard on the surface that shows
    the Reading and Source views, not while a block is open (`DSV:546-562`);
    `HeadingsInPlaceIT.java:224-231`, `:286-297`.
30. Both move the heading together with its subsections (`DSV:8593-8613`;
    `HeadingChanges.java:281-302`; `HeadingChangesTest.java:106-116`); a level chosen in Format
    changes that one heading alone (`DSV:8550-8556`; `HeadingChanges.java:259-270`).
31. A change that would skip a level is not made, and the status line names the heading that would
    be out of place by its words, as in _“Opening words.” would be a subsection straight under the
    document's title, with no section above it: a heading stands one level below the heading it is
    under._, or _“Finer” would be a level 3 heading under “Detail”, which is a section: …_, with
    _Raise level and Lower level move a heading together with its subsections._ added when one
    heading alone was given a level (`HeadingChanges.java:399-420`, shown by `DSV:8650-8652`);
    `HeadingChangesTest.java:92-104`; `HeadingsInPlaceIT.java:164-170`, `:237`. Only a skip the
    change itself makes is refused (`HeadingChanges.java:409-411`). A section is not raised, as in
    _A section is the highest heading under the document's title, so “Method” is not raised._
    (`HeadingChanges.java:293-295`; `HeadingChangesTest.java:117`).
32. The document's title stays its title: no block command acts on it (`DSV:8399`), and Format's
    choices are greyed out there (`DSV:7817-7825`).
33. Insert › Section, the Insert menu's first entry (`DSV:9078`), begins a heading after the block
    the selection is in, after the whole list or table when it is in one, at the level of the
    section that block is in (`DSV:8615-8643`; `HeadingChanges.java:306-331`, `:346-372`); its word
    is _Heading_ (`HeadingChanges.java:50`), selected (`DSV:8669`); the status line then says
    _Type the heading's words over the selection. Lower level makes it a subsection._
    (`DSV:8641-8642`). `HeadingChangesTest.java:126-139`; `HeadingsInPlaceIT.java:253-276`. In a
    document of its title alone the heading goes after the title (`DSV:8634-8636`).
34. A heading is typed in as a paragraph is, after its number (`DSV:2904`);
    `HeadingsInPlaceIT.java:213-221`. Enter at its end begins a paragraph under it
    (`HeadingsInPlaceIT.java:278-283`; item 13).
35. Each heading change is an edit like any other, which Undo takes back: written by `rewriteFile`
    as the person's pending edit (`SDC:1853-1888`); `HeadingsInPlaceIT.java:181-189`.

The right-click menu:

36. The menu's groups and order: Affirm…, Refute…, Comment…, Retract…, Bookmark… | Undo, Redo |
    Edit block, Delete block… | Insert, Format | Fold, Layers | the four views | Show history,
    Print to PDF…, Sign annotations (`DSV:9041-9045`; labels `DSV:437-449`, `DSV:8950-8959`,
    `DSV:9035-9036`).
37. The view items read Reading, Source, Page layout, Graph, the current one checked, and choosing
    one switches the card: `View` order `DSV:273`, `LinkedHashMap` `DSV:457`, items and action
    `DSV:8968-8981`, check set on show `DSV:7833`.
38. Edit block and Delete block… are greyed out when the selection is in no editable block or
    while an edit is open (`DSV:7812-7814`).
39. Edit block opens the block's source in the Reading view, switching from Source or Page layout
    (`DSV:9140-9159`).
40. For a block that is typed in, Edit block opens its source, with what the text does not show:
    the words typed are saved first and the typing ends (`DSV:9180-9193`), then the editor is given
    the block's stored lines (`DSV:9209-9217`).
41. One block is open at a time: while one is open, Edit block is greyed out (`DSV:7812-7813`), and
    a heading command or a replacement says _Finish the edit in progress first: Save or Cancel it._
    (`DSV:8435-8437`, `DSV:3735-3737`); a mark's key says the same (`DSV:8722-8724`). The text is
    in Edit block's own code too (`DSV:9150-9153`), which no path was found to reach while a block
    is open: a double-click on a drawing does nothing then (`DSV:9517`), and switching to the Graph
    view cancels the open edit first (`SDC:1467`, `DSV:582-584`).
42. A drawn (structured) block is edited as its text: every kind of komet-claude-plugin returns no
    editor of its own (`DBK:151-154`, `final`), nor does the match table
    (`ike-komet-wsr/komet-text-knowledge-plugin/src/main/java/network/ike/komet/text/ui/MatchesBlockKind.java:226-229`)
    or the diagram (`.../document/diagram/DiagramBlockKind.java:56-59`), so `startEdit` edits the
    source (`DSV:9194-9202`); a double-click on the drawing opens it (`DSV:9516-9521`).
43. In an open block the bar of marks stands above Save and Cancel (`DSV:9241-9262`); a right-click
    in the editor shows the marks and _Cancel edit_ (`DSV:7780-7787`, `DSV:8986-8991`,
    `DSV:9011-9014`).
44. Typing `*`, `_`, backtick or `#` over a selection in the editor marks it (`DSV:9228-9240`;
    `.../document/InlineMarks.java:90-96`).
45. Lines left as they were keep their identity and STAMP: the edit diffs old and new lines and a
    KEEP step keeps the old line (`.../document/DocumentEditor.java:1199`, `:1235`, and `:1291` for
    a document stored as vertices).

Adding a block:

46. Insert adds after the block the selection starts in; in a document of its title alone, after
    the title (`SDC:7369-7385`; `DSV:9117-9120`; `.../document/AddDocumentBlock.java:102-104`).
47. The status line reads _Pending:_ and the action's message, as in _a paragraph of 1 line added;
    uncommitted until you commit the document in git._ (`SDC:7521`; `AddDocumentBlock.java:128-136`;
    `DocumentEditor.java:1578-1581`).
48. Most new blocks open for editing at once (`SDC:7384`, `SDC:7442-7456`, `DSV:9162-9173`); a
    paragraph starts as _Text._ (`DocumentInserts.java:53`, `:67`).
49. Cancel leaves the inserted block: the block is added before the editor opens
    (`SDC:7382-7384`) and Cancel only closes the editor (`DSV:9436-9459`).
50. After a paragraph, Enter at its end adds the next paragraph without the menu: item 13.
51. Insert's entries: Section first (`DSV:9078`; item 33); Paragraph, Listing (between `----`),
    Literal (between `....`) (`DocumentInserts.java:65-71`; `DSV:9079-9081`); the Admonition
    submenu's Note, Tip, Important, Warning, Caution, each `LABEL: Text.`
    (`DocumentInserts.java:56`, `:78-85`; `DSV:9082-9087`); Include Document… (`DSV:9088-9091`).
52. Komet's own blocks below a separator (`DSV:9092-9100`), named by `menuName()`, the kind's name
    with a capital (`.../document/StructuredBlockKind.java:292-295`), in the order provided
    (`ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:239-256`;
    `.../document/StructuredBlocks.java:74-84`, `:121-129`): decision tree, graphlet model,
    tornado, complex concept, ANF statement, questionnaire, questionnaire answers, calculator,
    calculation, value tree, effects table, forest plot, koncept tree, koncept definition
    (`DBK:188`, `250`, `311`, `339`, `390`, `511`, `580`, `654`, `684`, `756`, `776`, `790`, `842`,
    `868`). *Questionnaire* and *Questionnaire answers* stand between *ANF statement* and
    *Calculator* (`DBK:511`, `:545-557`; `DBK:580`, `:619-624`; on `main` since komet-claude-plugin
    `6ae1545` of 2026-12-17 and `f60ef80` of 2026-12-20). The device record, the findings and the
    findings lookup, the match table and the diagram offer no skeleton, so they are not listed
    (`DBK:723-739`, `DBK:800`, `816`, `832`; default `StructuredBlockKind.java:306-308`).
53. Each starts as an example skeleton opened for editing (`DBK:212-219`, `277-292`, `329-333`,
    `361-364`, `482-489`, `545-557`, `619-624`, `658-666`, `688-695`, `735-739`, `859-862`,
    `877-885`); a decision tree or tornado in a document with a model names the model and does not
    open (`DBK:214-217`, `DBK:331-332`).
54. The menu adds no list, table or image: only the entries above are built (`DSV:9076-9101`).

Deleting a block:

55. Delete block…: a confirmation titled Delete Block, _Delete this paragraph of 3 lines?_ and
    _It leaves the document as your pending edit: Commit records the removal in git, Discard…
    brings it back._, OK to proceed (`SDC:7465-7487`).
56. Emptying a block in its editor refuses with _A block keeps at least one line; removing a block
    is not an edit of its text._ (`DocumentEditor.java:1194-1197`), shown after _Edit not saved:_
    (`SDC:7334`). Where the text is typed in, Backspace or Delete in an emptied block removes it:
    item 16.

Editing a sentence in the Graph view:

57. The Graph view's own menu, with Edit block and Edit sentence… among its items
    (`.../document/DocumentGraphView.java:227-230`, `:976-1005`); its Edit block and a double-click
    on a block's row open the block in the Reading view (`DocumentGraphView.java:159-160`, `:988`,
    `:1090-1098`; `SDC:3561-3563`).
58. Elements mode shows stored sentences as rows while _Sentences in Elements mode_, in the
    toolbar's Layer menu, is checked (`DocumentGraphView.java:286-303`, `:339`; `SDC:185`,
    `SDC:379`, `SDC:446`, `SDC:1540-1550`); Edit sentence… applies to a stored sentence's row
    (`DocumentGraphView.java:257`, `:943-951`).
59. Edit sentence… opens a dialog for the new words, saved on OK (`SDC:7525-7533`); only the lines
    it changes are rewritten (dialog header `SDC:7529-7530`; `DocumentEditor.java:183-190`
    recomposes and edits the block through the line diff of item 45).
60. A sentence keeps some text; removing one is an edit of its block (`DocumentEditor.java:143-145`).

Taking a change back:

61. Undo and Redo are on the right-click menu (`DSV:8954-8959`, `DSV:9041`) and act through the
    card (`SDC:1756-1766`), after any words just typed are saved (`DSV:1581-1588`).
62. The keys: the platform's shortcut key with Z, and with Shift for Redo, which is Command on a
    Mac and Control elsewhere (`DSV:546-565`, `DSV:8956-8959`). They are heard on the surface that
    shows the Reading and Source views, and not while a block is open or the keyboard is in a text
    field (`DSV:549-557`). `TypingInPlaceIT.java:248-249`, `:522-530`. Page layout is under Not
    checked.
63. Undo steps back one saved edit at a time: each reading of the document after an edit keeps
    what the edit changed in each file (`SDC:1692-1754`, called at `SDC:3282`). So a step is the
    words saved after a rest (item 7), a paragraph begun or joined and an empty block removed
    (`SDC:1853-1888`), a block edited, inserted or deleted (`SDC:7297-7360`, `SDC:7498-7523`), a
    mark (`DSV:8812`), a replacement (`DSV:3810`), and the line breaks Save made while the edit
    stays pending (`SDC:8188-8197`, `SDC:8217-8220`). `TypingInPlaceIT.java:230-279`, `:431-441`.
    No test takes back a mark, a replacement or Save's line breaks.
64. It reaches back to when the document was opened, or to the last time nothing was pending, as
    after a commit or a discard, through as many as
    200 edits: `UNDO_LIMIT` (`SDC:1703`, `SDC:1747-1749`); the history is emptied at a reading that
    is not of the same document again, or that finds nothing pending (`SDC:1723-1725`); the status
    line says _Nothing to undo: no edit has been made since the document was opened, committed or
    discarded._ and _Nothing to redo: no edit has been taken back._ (`SDC:1779-1782`). A Save that
    settles the edit, of a document with no git history, empties it too (`SDC:1719`, `SDC:1723`;
    `DocumentEditor.java:1578-1581`).
65. When the first edit is taken back and nothing was pending before it, nothing is pending again
    (the page no longer says the bar goes, which it does only then): an edit taken back to
    the committed text is cancelled and its file put back (`SDC:1812-1818`;
    `DocumentEditor.java:1673-1685`); the bar shows only while an edit is pending or one can be
    restored (`PendingEditBar.java:145-168`). `TypingInPlaceIT.java:256-258`, `:322-330`;
    `HeadingsInPlaceIT.java:186-189`. This is so when nothing was pending as the document was
    opened: an edit already pending then is not in the history (`SDC:1723-1725`) and stays pending.
66. An edit made after an Undo leaves nothing to redo (`SDC:1744-1746`);
    `TypingInPlaceIT.java:281-299`.
67. Cancel or Esc closes the editor without saving; with changes, the first Esc says _Esc again
    discards your changes; Save keeps them._ and a second discards (`DSV:9243`, `DSV:9263`,
    `DSV:9282`, `DSV:9295-9325`).
68. Discard… and Restore as pending in the bar (`PendingEditBar.java:77-78`, `:125`, `:130`;
    `SDC:8037-8055`, `SDC:7893`).
69. The menu bar's Edit menu: Undo, Redo, Cut, Copy, Paste, Select All, each acting on the focused
    `TextInputControl` (`ike-desktop/src/main/java/network/ike/desktop/StandardMenus.java:392-405`,
    `:413-420`, `:426-433`, `:443-449`), present when a knowledge base is open
    (`ike-komet-wsr/komet-desktop/src/main/java/dev/ikm/komet/desktop/AppMenu.java:192-193`,
    `:209-228`). The find field and the commit message are `TextField`s (`SDC:1893`;
    `PendingEditBar.java:73`). The document's text is a `RichTextArea` (`DSV:879`), not a
    `TextInputControl`, so the Edit menu's Undo and Redo do not act on it; they have no keys of
    their own (`StandardMenus.java:426-433`).

When a change is refused:

70. While another author's edit is pending, an edit is refused, naming the author: _An edit of this
    document by_, the author's name, _is pending; it is committed in git or discarded before anyone
    else edits the document._ (`.../document/EditDocumentBlock.java:103-107`; `AddDocumentBlock.java:110-114`;
    `.../document/DeleteDocumentBlock.java:97-101`; `.../document/EditDocumentSentence.java:98-102`;
    `.../document/WorkingTreeEdit.java:357-360`; `DocumentEditor.java:1540-1544`, `:1584-1586`).
71. A refused or failed save leaves the editor open with _Edit not saved:_ and the reason
    (`SDC:7324`, `SDC:7334`; the editor closes only on success, `SDC:7343-7345`).
72. Typed words that are refused stay in the text, with the reason after _The words typed were not
    saved:_, and are sent again with the next change to the block: `DSV:1634-1641` marks the
    typing failed and says so, a failed typing is not sent (`DSV:1273-1275`), and a change clears
    the mark and starts the rest again (`DSV:1262-1268`). No test refuses a save of typed words.

## Left out

- `dev-document-edit-menu`: a menu built once from a verb list in six families, with a Record
  family offering Export HTML — not built: the menu is hand-built and there is no HTML export.
- Insert's planned Heading — built on 2026-12-23 as *Section*, and not as the design had it: the
  heading is at the level of the section the block is in, not one level below
  (`HeadingChanges.java:306-309`), and it is typed in where it stands with its word selected, not
  opened in the editor. The topic describes what is built.
- Insert's planned Bulleted list, Numbered list, Table (with a rows-and-columns dialog), Image
  (file chooser copying into the repository), Example, Sidebar, Quote, and an Include chooser over
  the library — not built. Include Document… by ID is built and is the card topic's subject.
- Mark up family: Toggle Title, Toggle Superscript, Toggle Subscript, Create Link dialog, Create
  Table, Paste Image, Command Shift V — not built. The seven marks that are built, their keys,
  and the Format menu's marks belong to `komet-stamped-document`.
- Typing words where prose stands, with undo — built on 2026-12-23 and now the topic's first
  subject. What the design kept the open editor for, a list's structure, a block's attributes and
  its fences, is still Edit block's; a table's structure is not edited in the card at all.
- Typing that the topic does not spell out: a description list's item and a bibliography entry are
  not typed in (`DSV:3002-3012`), nor a block that a tagged region cuts, any block while the
  Passages left out layer is on, or a document read as of a past time (`DSV:5763-5764`); pasted
  text goes in as words (`ProseTyping.java:401-421`); one space stands between two words and a
  space at the text's end is kept until a word follows (`ProseTyping.java:44-48`).
- The status texts of the heading commands and of Undo and Redo when they succeed (`DSV:8581-8583`,
  `DSV:8612`, `SDC:1801`, `SDC:1839`) — not quoted: the change itself shows.
- Undo taking back an edit the Assistant or a drawn block's control made (`SDC:1694-1698`) — the
  topic speaks of the reader's own edits.
- Editing in Page layout with the page held still, and editing in place in the Source ledger with
  the header as a block — not built: Edit block switches to Reading (`DSV:9154-9157`).
- Move block up / Move block down and a Move document block action — not built.
- Kinds opening in their own editors (the tree's editor, the statement editor, the complex concept
  editor) — not built: every kind is edited as its text.
- Koncept tree inserted at a concept picked in a search — not built; its skeleton names a fixed
  example concept from licensed terminology, so the topic does not describe its content.
- The verbs as Komet actions shared with the assistant and the test harness; menu item ids —
  internal.
- `dev-stamped-document-surface`: the older context menu, toolbar and Close/switch-while-pending
  rules — superseded or out of scope.
- `dev-document-surface-pages`: figure and document areas inserted into named-region spans, flow
  and fit embedding — internal layout or the pages topic's subject; table rows and cells as
  blocks — `komet-document-tables`; provenance across a reflow — `komet-document-pages`;
  annotations on changed lines going stale — `komet-document-annotations`.
- Keyboard undo inside an open block's editor: the document's Undo keys are not acted on while a
  block is open (`DSV:549`), and what the editor's own control then does is JavaFX's
  `RichTextArea` behaviour, which no code under `~/ike-dev` shows, so the topic says nothing of it.
- The design's wish that the application's Edit menu carry the document verbs — not built: the
  Edit menu is the standard text commands only.

## Not checked

- Nothing was run: no build, no test and no Komet. Every item above is from reading the code and
  the tests named.
- The Undo, Redo and level keys in the Page layout view, which the page now leaves out (it says the
  keys act in the Reading and Source views): they are heard by a filter on the
  document surface (`DSV:546`), which the pages are shown over and which is hidden meanwhile
  (`SDC:3442-3451`, `SDC:4178-4180`), so by the code they are not heard there; the right-click
  menu's items are. Not seen in a running Komet.
- The OK button of the Delete Block confirmation and of the Edit sentence dialog: the code uses
  JavaFX's `Alert` (`ButtonType.OK`, `SDC:7483`) and `TextInputDialog` (`SDC:7527`), whose button
  labels come from JavaFX, not from code under `~/ike-dev`.

## Figures

1. `komet-document-editing-insert-menu`
   - Set up: on a fresh starter-set knowledge base, open an IKE Document card, choose
     *More › New Document*, and give the title `Clinic notes`. Right-click in the card, choose
     *Insert › Paragraph*, type `The visit is recorded below.` and choose *Save*. In the Reading
     view, click in that paragraph, right-click it, and point at *Insert* so its submenu opens.
   - Take: the context menu with its Insert submenu open (`#stampedDocumentContextMenu`,
     `#stampedDocumentInsertMenu`), with the paragraph beside it.
   - Taken again 2026-12-24 by `figures/capture.sh` from a Komet built from `main` of the Komet
     working set at document plugin commit `5de69b2` of 2026-12-23 (three commits past checkpoint
     `main-20261224-032405`), on the starter set's knowledge base, in a window 1440 by 1080. The
     picture of 2026-12-13 showed neither the Insert menu's first entry, *Section* (`DSV:9078`),
     nor the menu's Undo, Redo group (`DSV:9041`), nor the Insert entries *Questionnaire* and
     *Questionnaire answers* (`DBK:511`, `:580`); this one shows all of them.
   - Seen in the picture: the menu's groups and the Insert menu's entries in the order the page
     gives them, *Format* dimmed, and *Admonition* with a submenu of its own.
   - Caption: The Insert menu, on a block's right-click menu.
   - Alt text: A document's right-click menu in the Reading view with Insert open, listing
     Section, Paragraph, Listing, Literal, Admonition and Include Document…, then, below a line,
     Komet's own blocks from Decision tree to Koncept definition.
2. `komet-document-editing-new-paragraph`
   - Set up: as above, then right-click the paragraph and choose *Insert › Paragraph*, so the new
     paragraph opens for editing with _Text._ in it beneath the first one.
   - Take: the open block with its editor and the controls beneath it (`#stampedDocumentBlockEditor`
     and `#stampedDocumentEditButtons`), with the paragraph above it in the frame.
   - Taken 2026-12-13; what it shows is unchanged on `main` (`DSV:9209-9262`).
   - Caption: A new paragraph, open for editing.
   - Alt text: A paragraph open for editing beneath the first one, showing the word Text., a row
     of mark buttons, B, I, U, S, backtick, # and Link, and Save and Cancel with the note that
     saved edits stay uncommitted until the document is committed in git.

## Checked for the changed passages of komet-stamped-document

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/stamped-document.adoc`,
the two passages changed on 2026-12-23: from _To change the words themselves_ to _has the steps._,
and _words you type about a second after you stop_. The rest of that topic was not read
for this note.

1. To change the words themselves, click in a paragraph, a heading, a list item or an admonition
   in the Reading view and type: items 2, 4 and 5 above, with item 4's limits: a heading that is
   its one line, and not the document's title.
2. Edit block for another block: the right-click menu's item opens the block's source in the
   Reading view (`DSV:444`, `DSV:9140-9159`). The passage says another block the card edits, such
   as a listing: a table has no Edit block (`DSV:5116-5117`, `DSV:3029`, `DSV:7812-7813`;
   `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-tables.adoc:76-77`),
   and of the verbatim blocks only a listing and a literal are editable (`DSV:2958-2959`).
3. A heading opens with the lines that belong to it, a section's anchor and attribute lines with
   its heading, and the document's title with its header, the author line and the attribute
   entries: `DSV:2177-2195`, `DSV:2847-2851`, `DSV:2906-2908`, `DSV:908-910`;
   `.../document/DocumentEditor.java:993-1027`.
4. A paragraph is made a heading, and a heading given another level, under Format
   (`DSV:8992-9003`, `DSV:8523-8585`). The bar has the same choice where a selection of words ends,
   not after a click (`DSV:7765-7768`, `DSV:658-660`), and with words selected in a paragraph it is
   those words, not the paragraph, that become the heading (`DSV:8567-8579`).
5. The choices are Paragraph, Section, Subsection, then Level 3 heading, Level 4 heading and
   Level 5 heading (`.../document/HeadingChanges.java:85-92`).
6. Raise level and Lower level move a heading together with its subsections (`DSV:8593-8613`;
   `HeadingChanges.java:281-302`); `HeadingChangesTest.java:106-116`.
7. A mark or an edit is kept in the knowledge base at once (`DSV:8812`; `SDC:7297-7360`), and words
   typed about a second after the last key (`DSV:1084-1088`); each is pending until it is
   committed, or saved where the document has no git history
   (`DocumentEditor.java:1578-1581`).
