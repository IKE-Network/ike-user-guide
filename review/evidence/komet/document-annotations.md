# Evidence: komet-document-annotations (Annotating an IKE Document)

Paths are relative to `~/ike-dev`. `CARD` is
`ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/StampedDocumentCard.java`,
`SURF` is `.../document/DocumentSurfaceView.java`, `GRAPH` is `.../document/DocumentGraphView.java`,
`POP` is `.../document/ProvenancePopover.java`, `MAT` is `.../document/GitDocumentMaterializer.java`,
all in the same package folder. `LIB` is `stamp-adoc-explorer/core/src/main/java/design/knowledge/stamp/adoc`
(the annotation library Komet calls; not a sibling working set).

## Checked

1. Three kinds offered: comment (no stance), affirmation and refutation (judgments). `LIB/model/AnnotationKind.java:33-39` (`judgment` false for COMMENT, true for the other two); menu items `SURF:7497-7499`.
2. Each is recorded as the person's own empty commit in the document's repository. `CARD:6189-6202`; `LIB/git/AnnotationCommit.java:93-108,120-134` (`git commit --allow-empty` through the person's git).
3. Komet reads it back at once. `CARD:6201-6202` (materialize after the commit), status `CARD:6213-6214`.
4. Komet does not push it. `LIB/git/AnnotationCommit.java:120-134` (commit only; no push anywhere in the write path).
5. Selection must be within one file (the host or one included document). `CARD:6152-6156` ("The selection spans … files; an annotation names one file's lines. Select within the host or within one included document.").
6. Right-click menu items *Affirm…*, *Refute…*, *Comment…*. `SURF:7497-7499,7561`; Graph `GRAPH:976-986`.
7. *Affirm…* is recorded at once, with no text. `CARD:5713-5722` (file-backed); `CARD:5700-5703` (kept here).
8. *Comment…* in the Reading view opens a note in the right margin beside the selection, prompt _Your comment_. `CARD:5723-5730`; `SURF:6287-6296,6339` (note added to the first selected block's notes column).
9. Enter records, Shift-Enter starts a new line, Esc discards. `SURF:6320-6337`.
10. *Refute…* note asks _Why do you dispute these lines?_ and refuses empty with _A reason is needed_. `CARD:5728-5729` (required = kind is REFUTATION); `SURF:6328-6331`.
11. In the Source view, the Page layout and the Graph, a dialog asks instead, titled *Comment on Lines* / *Refute Lines*. `CARD:5723-5726` (not READING → `annotateSelection`); `CARD:6091-6092` (title = verb + " Lines"); verbs `LIB/model/AnnotationKind.java:33,39`.
12. The dialog shows the commit Komet will write (subject and trailers). `CARD:6103-6106`.
13. Buttons *Signed Commit* / *Unsigned Commit*. `CARD:6108-6110,6121`.
14. Status example _Comment recorded as commit 1a2b3c4 and read into the store._ `CARD:6213-6214`; display name "Comment" `CARD:5681-5683`.
15. Lines edited in Komet are left out until committed. `CARD:6160-6165` (refused when nothing committed is selected), `CARD:6097` (left out, said in the dialog); committed numbers only `CARD:6161`.
16. When the file as last committed differs from what Komet read, the status line says _… Materialize first._ `CARD:6025-6027` (thrown message shown on the status line `CARD:6182-6184`).
17. A later judgment by the same person replaces their earlier one; comments accumulate. `MAT:1674-1684` (judgments of the same author removed before the newer is added; comments are not judgments).
18. When a line's words change, annotations on its earlier words no longer stand. `MAT:1532-1563` (`inForce`: kept only when the text the annotator saw equals the current text, whitespace aside); used for every line `MAT:1292-1293`.
19. *Layer* toolbar menu and *Layers* right-click submenu list *Annotation marks*, *Comments*, *Review queue*. `CARD:421,1450-1463`; `SURF:397,7537-7553`.
20. Defaults: Annotation marks and Comments on, Review queue off. `CARD:1465-1466` (default true except TINTS, REVIEW_QUEUE, LEFT_OUT); `SURF:362`.
21. Source view mark per line: ✓ green affirmed, ✗ red refuted (refutation checked first), … otherwise when any annotation stands. `SURF:1779-1782,1840-1858`.
22. Reading view right-margin counts: `✗ n`, `✓` (all) or `✓ n/m`, `… n`. `SURF:5992-6006`.
23. Refuted line's text has a red wavy underline. `SURF:6493-6496`; `LineRunModel.java:732-734` (same package folder).
24. Graph view shows the mark on the line's row. `GRAPH:1402-1414`.
25. Comments layer: a note for each comment and each refutation with a reason, beside the first block its lines are in. `SURF:6161-6182` (`spoken`, `noteHomes`), `SURF:6226-6244`.
26. A note shows its STAMP's identicon and day, then the text; a refutation's text in red. `SURF:6248-6269`.
27. Pointing at a note shows _Comment by <name> · <day>_ (or _Refutation by …_). `SURF:6270-6272`; day format `SURF:233`.
28. Review queue underlines committed lines no one has affirmed; refuted lines stay in it. `SURF:6399-6402,6488-6491`; `LineRunModel.java:682-684`; Graph `GRAPH:1214-1215`.
29. Reading view margin count `◦ n` for lines still to review. `SURF:6007-6012`.
30. Hover shows each annotation with who, when and text, e.g. _✓ Affirmed by … on yyyy-MM-dd HH:mm_ (with _: text_ when there is one). `POP:49,96-98,128-147`; hover in the Reading/Source/Page areas `SURF:6930-6939`, in the Graph `GRAPH:1026`.
31. A committed line with none says _Not yet affirmed._ `POP:88-95`.
32. *Show history* with lines selected adds a tab with the same content per line. `.../document/HistoryDialog.java:242-256`.
33. *Retract…* on the right-click menu. `SURF:7500,7561`.
34. Several commits: choose one; header says a retraction withdraws every annotation its commit recorded. `CARD:5869-5892` (header `CARD:5887`); one commit goes straight to the confirmation `CARD:5881-5883`.
35. *Retract Annotation* dialog requires a reason; *Signed Commit* / *Unsigned Commit*. `CARD:5913-5935` (title `CARD:5914`, prompt "Why do you withdraw it? (required)" `CARD:5922`, buttons disabled while empty `CARD:5933-5935`).
36. The retraction is a commit of its own. `CARD:5894-5899,5949`; `LIB/model/AnnotationKind.java:41-48`.
37. After retraction the mark goes and the line is back in the review queue unless another affirmation stands. `SURF:1835-1848` (doc and `inForce` use); `MAT:1036-1039`; `SURF:6400-6402`.
38. A judgment the withdrawn one had replaced does not come back. `MAT:1677-1682`; dialog text `CARD:5918-5919`.
39. Hover still shows the withdrawn annotation, greyed, with who retracted it and when. `POP:96-98,103-111,141-145` (`annotations()` includes retracted ones, `MAT:1036-1039`).
40. The Graph view's menu has no *Retract…*. `GRAPH:976-1004` (items: affirm, refute, comment, bookmark, edit, edit sentence, history, copy id).
41. The Assistant can prepare an annotation or a retraction; the card opens the same dialog and nothing is written until the person chooses. `CARD:5794-5804,5971-5990`; `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/documenttools/StampTools.java:176-178,209,227,270`.
42. Dialogs say _Signing (-S) gives the annotation non-repudiation._ `CARD:6103-6104` (retraction dialog says "retraction" `CARD:5925-5926`).
43. "Shown to be yours": paraphrase of the Sign box tooltip. `.../document/PendingEditBar.java:104`.
44. *Sign annotations* check item at the foot of the right-click menu; a standing choice. `SURF:401,7557-7558,7564`; remembered `CARD:5733,5773-5776`.
45. It applies to every affirmation and to margin comments and refutations; the note's hint begins _signed ·_. `CARD:5720,5729-5730`; `SURF:6303`.
46. Same choice as the *Sign* box; status _Your commits and annotations are signed._ `CARD:446-448,5773-5779`; `PendingEditBar.java:74,103-108`.
47. Until chosen, it follows git's `commit.gpgsign`. `CARD:5742-5754,5781-5792`.
48. Dialog buttons choose for that one commit (the standing choice is not changed). `CARD:6117-6121` (no call to `setSignsAnnotations`).
49. Komet writes the commit with git on the computer, signed as the person's other commits are. `LIB/git/AnnotationCommit.java:32-35,93-97` (`git` command line, `-S` or `--no-gpg-sign`).
50. When git fails, nothing is recorded and the status line shows git's output. `CARD:6215-6217` (_<Kind> not written: <git output>_), `CARD:5964-5966` for a retraction.
51. Signed and unsigned annotations look alike. `MAT:1055-1056` (a stored annotation has no signature field); `POP:128-147` (row text has no signature part); `SURF:1840-1848,6249-6274` (mark and note have none); no use of `LIB/git/SignatureEvidence.java` anywhere under `ike-komet-wsr` (searched).

## Left out

- Evidence classes Direct / Proxy / Unsigned, computed from the signature (`dev-annotation-signing`): the library has a classifier (`LIB/git/SignatureEvidence.java`) but Komet never calls it, and nothing on screen shows a signature's class or verifies it. Not built in Komet.
- Release gate counting direct affirmations, attestation semantic, canonical byte form, key custody, what would reopen the deferral: plans and rationale; not built.
- Annotation pattern fields, review module, module coordinate, annotation kind hierarchy (Annotation kind, Judgment): internal.
- Annotating a concept, a description, a whole STAMP (change set), or replying to an annotation (`dev-stamp-annotation`): no control on the IKE Document card offers these. Not built in the card.
- An annotation naming another concept as its meaning (shown on hover as _◇ <concept name>_, `POP:132-133`): Komet's menus cannot make one; left out.
- Review queue limited to lines a drafting identity introduced (`dev-stamp-annotation`, `dev-stamp-affirmation`): the queue built is every committed line no one has affirmed (`SURF:6399-6402`). The drafting-identity version is not built.
- `Affirms` trailer, line-range hash, `ws:stamp-affirm` goal, IDE gutter, lint (`dev-stamp-affirmation`, deprecated): replaced or not built; trailers are internal.
- The two-card design (STAMP Provenance card and Stamped Document card), the Source view's checkbox column, a pinned popover form of Show history (`dev-stamped-document-surface`): superseded or not built; Show history's tab is described instead.
- Annotating one sentence in the Graph view's Elements mode (`CARD:6044-6071,6173-6180`): built; left out for length.
- *Choose a Repository* when no working tree is known, and copying the document into another folder from it (`CARD:7069-7106`): built; left out for length.
- Refusal while the repository has staged changes (`LIB/git/AnnotationCommit.java:124-126`): built; left out for length.
- _…; pull it, then retract._ when the annotation's commit is not in the repository (`CARD:5877-5879`): built; left out for length.
- The status line's count of affirmed lines (`DocumentFooter.java:53-55`): built; cut for length.
- Annotating and retracting in a document saved only in this knowledge base, or a shared one without its file (`CARD:5359-5445,5691-5712,5829-5841`): covered by `komet-stamped-document`; cross-referenced, not repeated.
- Committer marks on notes and popover rows (`SURF:6263-6264`, `POP:149-153`): covered by `komet-stamped-document` ("Who wrote a line").
- The assistant's `stamp_lines` reading tool: `komet-assistant` scope.
- Who may retract: the design says an annotator withdraws their own; the code does not restrict it, so the topic says neither.

## Not checked

1. That git exits with an error, writing no commit, when it cannot sign: git's own behaviour, not in Komet's code. Komet's part (no store update and git's output on the status line when git fails) is item 50 above.

## Figures

### komet-document-annotations-margin-note

- Set-up: Komet on a fresh starter-set knowledge base. Outside Komet, make a git repository whose `user.name` is _Ada Lovelace_ (a fictional address), with one AsciiDoc file of three short paragraphs about the starter set's own concepts, one sentence per line, committed. In an IKE Document card, *More › Open file…* that file. Reading view. Leave *Sign annotations* (right-click menu) off unless git on the machine can sign, in which case turn it on so the hint shows _signed ·_. Select the lines of the second paragraph, right-click, choose *Comment…*, and type _Say which version this applies to._ without pressing Enter.
- Take: the card's Reading view, cropped to the second block and its right margin with the note being written (composer style class `.stamped-document-note-composer`, text area `#stampedDocumentNoteText`).
- Caption: A comment written in the right margin of the Reading view.
- Alt text: A paragraph of an IKE Document with a note open in the right margin beside it, containing the words "Say which version this applies to." and the hint "Enter records, Esc discards".

### komet-document-annotations-marks

- Set-up: the same document. Select the first paragraph and choose *Affirm…*. Select one line of the second paragraph, choose *Refute…*, type _This step is out of order._ and press Enter. Select the third paragraph, choose *Comment…*, type _Check the wording._ and press Enter. In the toolbar's *Layer* menu turn *Review queue* on.
- Take: the Reading view showing the three blocks with their right margin: the green _✓_, the red _✗ 1_ with the wavy-underlined line, the grey _… 1_, the _◦_ counts, and the two notes (`.stamped-document-note`).
- Caption: An affirmed, a refuted and a commented block, with the review queue on.
- Alt text: Three paragraphs of a document. The first has a green check mark in the right margin. The second has a red cross and one line with a red wavy underline, and a red note giving the reason. The third has a grey ellipsis mark and a note with a comment. Lines not yet affirmed are underlined.

### komet-document-annotations-retract

- Set-up: the same state. Select a line of the first (affirmed) paragraph, right-click and choose *Retract…*. In the dialog, type _Affirmed too soon._ Do not choose a button.
- Take: the *Retract Annotation* dialog alone (`#stampedDocumentRetractionDialog`).
- Caption: Withdrawing an affirmation.
- Alt text: The Retract Annotation dialog, asking whether to withdraw the annotation recorded as a named commit, with the reason "Affirmed too soon." typed and the buttons Signed Commit, Unsigned Commit and Cancel.
