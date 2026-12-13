# Evidence: komet-document-pages (An IKE Document on pages)

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/document-pages.adoc`.
Code read on `ike-komet-wsr` main (komet-stamped-document-plugin at a9fcf9c, 2026-12-12).
All paths below are relative to `~/ike-dev`; `SDP` stands for
`ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document`.

## Checked

1. The toolbar view is named *Page layout* and shows the document on pages as Print to PDF makes them through Typst. `SDP/StampedDocumentCard.java:317`, `SDP/StampedDocumentCard.java:323`
2. Print to PDF and the Page layout both follow Typst, and Print to PDF prints the document with the documents it includes. `SDP/StampedDocumentCard.java:1530` (tooltip), `SDP/StampedDocumentCard.java:3105-3119` (the model is the host with each included child), `SDP/StampedDocumentCard.java:3989-4013` (the Page layout's second pass compiles the same model with Typst)
3. Choosing *Page layout* shows the pages, one under another, in one scroll. `SDP/StampedDocumentCard.java:1406-1416`, `SDP/StampedDocumentCard.java:3132-3134`, `SDP/PageStackView.java:44-58`, `SDP/PageStackView.java:273-276`
4. The pages appear at once with Komet's (JavaFX's) own line breaks, then settle on Typst's when Typst answers. `SDP/StampedDocumentCard.java:3878-3911`, `SDP/StampedDocumentCard.java:4019-4050`
5. While Typst works the footer shows _settling…_; until the pages settle the page count ends with _estimated_. `SDP/StampedDocumentCard.java:419`, `SDP/StampedDocumentCard.java:2160-2164`, `SDP/StampedDocumentCard.java:3997`, `SDP/StampedDocumentCard.java:4088`
6. If Typst cannot lay the pages out, they keep Komet's layout and the status line says why (_The pages keep JavaFX's layout: …_). `SDP/StampedDocumentCard.java:4024-4034`, `SDP/print/TypstOracle.java:159-160`
7. The footer names the page being read, as _Page 3 of 12_. `SDP/DocumentFooter.java:81-85`, `SDP/StampedDocumentCard.java:4081-4089`, `SDP/PageStackView.java:553-556`
8. With the *Stamps* layer on, each block's STAMPs stand in the page's right margin. `SDP/StampedDocumentCard.java:1456`, `SDP/DocumentSurfaceView.java:5844-5858`, `SDP/DocumentSurfaceView.java:5908-5936`, `SDP/PageStackView.java:593-604`
9. The PDF prints no STAMPs: the Typst writer writes no STAMP, identicon or commit. `SDP/print/TypstWriter.java` (no such output; only the comment at 561 names the surface)
10. In a journal of its own the toolbar adds *One page* and *Two pages*; *Two pages* stands the pages two to a row as a book lies open. `SDP/StampedDocumentCard.java:372-392`, `SDP/StampedDocumentCard.java:3905-3906`, `SDP/StampedDocumentCard.java:4350-4353`, `SDP/PageStackView.java:55-58`
11. Running head: the title at the left, the section the page begins in at the right, over a rule. `SDP/PageStackView.java:626-657`, `SDP/DocumentSurfaceView.java:5860-5868`, `SDP/print/TypstWriter.java:52-56`, `SDP/print/TypstWriter.java:582-604`
12. A page on which the title, a list or a top-level section begins has no running head. `SDP/print/RunningHeads.java:25-31`, `SDP/print/RunningHeads.java:76-89`, `SDP/DocumentSurfaceView.java:2030`, `SDP/DocumentSurfaceView.java:2358`, `SDP/DocumentSurfaceView.java:5266-5267`, `SDP/print/TypstWriter.java:430-438`
13. The page number is centered in the footer unless the settings put it elsewhere. `SDP/surface/print/settings/PrintSettings.java:63-69`, `SDP/PageStackView.java:665-672`, `SDP/print/TypstWriter.java:607-609`
14. A number set in the header drops to the foot of a page with no running head. `SDP/PageStackView.java:618-621`, `SDP/PageStackView.java:665-668`, `SDP/print/TypstWriter.java:610-612`
15. The card keeps one set of page settings, which the Page layout and the PDF both read. `SDP/StampedDocumentCard.java:2106-2115` (one area on the card's own preferences node), `SDP/surface/DocumentSurfaceArea.java:62-64`, `SDP/surface/DocumentSurfaceArea.java:128-143`, `SDP/StampedDocumentCard.java:3881`, `SDP/StampedDocumentCard.java:4546`
16. The settings are reached from the Reading or Source view: there the document area is shown, and in the Page layout and Graph it is hidden under the view. `SDP/StampedDocumentCard.java:3128-3155`, `SDP/StampedDocumentCard.java:3163-3173`
17. The document carries an *Expand* button in its lower right corner, revealed as the pointer nears it, drawn as four corner brackets. `SDP/surface/DocumentSurfaceArea.java:95-96`, `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/KlExpandable.java:215-247` (tooltip _Expand_ at 223), `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/KlExpandable.java:621-646`, `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/ExpansionCorner.java:43` (default corner bottom right); the card is a rung to expand into, `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout_engine/host/AbstractHostCard.java:193`; the card names this route, `SDP/StampedDocumentCard.java:4498-4507`
18. The expanded view has a bar at the top with *Close* and *Preferences*; *Preferences* shows the settings form at the right; *Close* collapses the view. `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/KlExpandable.java:280-302`
19. The form has one choice per setting, captioned *Page size*, *Orientation*, *Margins*, *Theme*, *Running head*, *Page numbers*. `SDP/surface/print/settings/PrintSettings.java:50-57`, `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/settings/ConceptSettingsForm.java:138-149`, `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/settings/ConceptSettingsForm.java:240-243`, `ike-komet-wsr/tinkar-core/common/src/main/java/dev/ikm/tinkar/common/bind/ClassConceptBinding.java:339-354`; a change is saved at once, `SDP/surface/DocumentSurfaceArea.java:170-175`
20. Page size: Letter, A4 or Legal; Letter by default. `SDP/surface/print/settings/PageSize.java:33-44`, `SDP/surface/print/settings/PrintSettings.java:63-65`, `SDP/print/TypstPdf.java:90-94`
21. Orientation: portrait or landscape. `SDP/surface/print/settings/PageOrientation.java:32-38`, `SDP/print/TypstPdf.java:103`
22. Margins: half an inch, an inch or an inch and a half on every edge; an inch by default. `SDP/surface/print/settings/MarginPreset.java:34-45`, `SDP/surface/print/settings/PrintSettings.java:66`
23. Theme: the manuscript theme, serif at 12 points, by default; the default theme, sans-serif at 11 points. `SDP/surface/print/settings/DocumentTheme.java:36-42`, `SDP/surface/print/settings/PrintSettings.java:67`, `SDP/print/TypstPdf.java:41-43`, `SDP/print/TypstPdf.java:104`, `SDP/DocumentSurfaceView.java:303-309`
24. Running head: shown or hidden. `SDP/surface/print/settings/FurnitureVisibility.java:33-39`, `SDP/PageStackView.java:620`, `SDP/print/TypstWriter.java:570-605`
25. Page numbers: none, header right, footer centered, footer right. `SDP/surface/print/settings/PageNumberPlacement.java:32-48`, `SDP/print/TypstPdf.java:97-102`
26. Front matter is an abstract with a block after it, or a list the header asks for (`:toc:`, `:list-of-figures:`, `:list-of-tables:`) that has entries. `SDP/print/DocumentModel.java:123-140`, `SDP/print/StoredDocumentModel.java:624-653`, `SDP/Captions.java:262-283` (a list with no entries is left out), `SDP/DocumentSurfaceView.java:5213-5219`
27. Without front matter the title stands at the top of page 1 with the text beneath, and pages are numbered from 1. `SDP/print/Folios.java:41-42`, `SDP/print/TypstWriter.java:557-559`; tests `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageAbstractIT.java:310`, `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageListsIT.java:322`
28. With front matter the title has a page of its own, counted as i and showing no number. `SDP/print/DocumentModel.java:147-150`, `SDP/print/Folios.java:25-30`, `SDP/print/Folios.java:105-115`, `SDP/print/TypstWriter.java:398-409`, `SDP/print/TypstWriter.java:496-507`
29. Each list starts a new page, headed _Contents_, _Figures_ or _Tables_, each entry ending with its page number. `SDP/print/DocumentModel.java:419-445`, `SDP/print/TypstWriter.java:401-404`, `SDP/print/TypstWriter.java:514-536`, `SDP/DocumentSurfaceView.java:2349-2378`, `SDP/DocumentSurfaceView.java:5213-5216`
30. Clicking an entry in the Page layout goes to its page; in the PDF the entry is a link. `SDP/DocumentSurfaceView.java:5782-5790`, `SDP/DocumentSurfaceView.java:2411-2424`, `SDP/StampedDocumentCard.java:4419-4424`, `SDP/print/TypstWriter.java:305-307`, `SDP/print/TypstWriter.java:335-336`
31. The pages after the title page are numbered ii, iii and onward, and the text starts on a new page, page 1. `SDP/print/Folios.java:97-107`, `SDP/print/TypstWriter.java:398-409`, `SDP/print/TypstWriter.java:468-476`, `SDP/print/TypstWriter.java:496-507`
32. With front matter the footer reads _Page iii, 3 of 196_ or _Title page, 1 of 196_. `SDP/DocumentFooter.java:68-88`
33. Beneath the title stand the author and date the header names, from `:author:`/`:authors:`, `:revdate:`, or the author and revision lines under the title. `SDP/print/StoredDocumentModel.java:382-441`, `SDP/print/StoredDocumentModel.java:515-528`, `SDP/print/TypstWriter.java:370-378`, `SDP/DocumentSurfaceView.java:2310-2330`; test `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageListsIT.java:359`
34. A header with an author and no date is given the day its text was last committed. `SDP/print/StoredDocumentModel.java:501-528`, `SDP/print/StoredDocumentModel.java:535-547`
35. An abstract is a paragraph or open block with the `abstract` style before the first section. `SDP/print/StoredDocumentModel.java:549-593`
36. The abstract is printed beneath the title, author and date, with no label. `SDP/print/TypstWriter.java:68-71`, `SDP/print/TypstWriter.java:387-394`, `SDP/print/TypstWriter.java:652-679` (the title helper prints no label), `SDP/print/TypstWriter.java:720`, `SDP/DocumentSurfaceView.java:2228-2245`; test `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageAbstractIT.java:138`
37. What the title page has no room for runs on to the next pages, before the lists. `SDP/print/DocumentModel.java:393-399`; tests `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageAbstractIT.java:195`, `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/PageAbstractIT.java:264`
38. *More › Go to page…* shows the Page layout and asks for a page in a dialog titled _Go to page_, whose header names the pages, such as _Page i to xiii, then 1 to 183_. `SDP/StampedDocumentCard.java:1545`, `SDP/StampedDocumentCard.java:4355-4372`, `SDP/DocumentFooter.java:112-129`
39. The number is typed as the page prints it, arabic for the text and roman for the front matter; the dialog has *OK*. `SDP/StampedDocumentCard.java:4374-4394`, `SDP/print/Folios.java:117-147`; JavaFX `TextInputDialog` gives OK and Cancel.
40. A number with no page gives _Not a page of this document_ on the status line. `SDP/StampedDocumentCard.java:4387-4391`
41. *More › Print to PDF…* opens a save dialog titled _Save the document as a PDF_, offering the document's name with `.pdf`. `SDP/StampedDocumentCard.java:1530`, `SDP/StampedDocumentCard.java:4509-4527`, `SDP/print/TypstPdf.java:180-192`
42. On success the status line says _Saved_ and the path, and the PDF opens in the system's PDF reader. `SDP/StampedDocumentCard.java:4566-4567`, `SDP/StampedDocumentCard.java:4571-4581`
43. On a Typst fault the status line gives Typst's words after _typst compile failed:_; nothing is copied to the target, so an earlier PDF there stays. `SDP/print/TypstCompiler.java:56-63`, `SDP/print/TypstPdf.java:65-68`, `SDP/print/TypstPdf.java:133-151`, `SDP/StampedDocumentCard.java:4561-4564`
44. Komet looks for Typst on its path, where the login shell finds it, and in the usual install folders. `SDP/print/TypstCompiler.java:30-35`, `SDP/print/TypstCompiler.java:40-42`, `SDP/print/TypstCompiler.java:75-93`
45. Without Typst the status line says _typst is not installed where this process, your login shell or the usual folders can find it; brew install typst, then try again._ `SDP/print/TypstCompiler.java:185-189`, `SDP/StampedDocumentCard.java:4561-4562`
46. A conversation in the Komet Assistant has pages of its own. `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/assistant.adoc:133-135`; `SDP/surface/DocumentSurfaceArea.java:152-155`

## Left out

- **The layout oracle, the fidelity harness, golden layouts, per-rule scores and the layout policy layer** (design sections "The layout oracle", "The layout fidelity harness", "The layout policy layer"): internal. The topic says only that the pages settle on Typst's breaks.
- **`FolioScheme` (chapter-local folios), `BindingGutter`, `SectionStart`, `AsOfLine` and `FOOTER_OUTSIDE`** (design "Which settings are shared concepts"): not built on main; `PrintSettings` has six fields (`SDP/surface/print/settings/PrintSettings.java:50-57`).
- **Title on the verso, section on the recto** (design "What the running head and footer say"): not built; every page carries title and section together.
- **The as-of line (commit and date in the footer)**: not built.
- **Typst bundled in Komet's image, the embedded compiler, an exact-preview mode**: not built; Komet runs the person's installed `typst` (`SDP/print/TypstCompiler.java:30-35`).
- **Marginalia printed in the PDF's outside margin** (design decision "Marginalia in print"): not built; the PDF prints no STAMPs.
- **Keep and break rules, widows and orphans, figure scaling**: partly in the Typst writer, but internal detail of typesetting; left out.
- **The document as an area, insertion of areas, the expansion ladder** (design "The document in knowledge-layout terms"): internal or plan. Only the *Expand* button and its *Preferences* are described, as the way to the page settings.
- **Fonts (Noto families)**: internal.
- **Repeating the abstract in the body with a tagged include** (front-matter design "Repeating the abstract at the start of the body"): built (`SDP/IncludeTags.java:30-35`; test `ike-komet-wsr/komet-stamped-document-plugin/src/test/java/network/ike/komet/document/RegionShownTwiceIT.java:80-87`, `:357`, `:433`), cut for length. A candidate for the editing or Reading-view topic.
- **Title-page spacing attributes** `:title-page-authors-margin-top:`, `:title-page-revision-margin-top:`, `:title-page-abstract-margin-top:` (`SDP/surface/print/settings/TitleSpacing.java:47-52`, honoured at `SDP/DocumentSurfaceView.java:5196-5200` and `SDP/print/TypstWriter.java:379-392`): built, cut for length.
- **`:toclevels:`** (two levels by default, `SDP/print/StoredDocumentModel.java:629-645`): built, cut for length.
- **A running-head title cut short with an ellipsis** (`SDP/print/RunningHeads.java:47-67`): built, cut for length.
- **An ISO header date printed with the month spelled out** (`SDP/print/StoredDocumentModel.java:379-380`, `:521-522`): built, cut for length.
- **The two-pages footer text** (_Pages 2–3 of 12_, `SDP/DocumentFooter.java:90-110`): built, cut for length.
- **Zoom** (*More › Zoom*, Command-plus, Command-minus, Command-0, pinch; `SDP/StampedDocumentCard.java:1713-1759`, `:2218-2248`): built and applies to the pages; cut for length. It is not in The IKE Document card topic either, and belongs there.
- **The expanded view's own *Print…* button and its _Page N of M_ label** (`SDP/surface/print/PagedPreviewView.java:74-91`, `SDP/surface/print/DocumentPrinter.java:45-75`): built; prints through the system print dialog from Komet's JavaFX engine, not Typst. Cut for length; the reader meets the button while setting the page settings, so the editor may want one line on it.
- **Editing on a page, marks on a page**: topic `komet-document-editing`.
- **Tables on pages (repeated header rows, continued captions, column widths)**: topic `komet-document-tables`.
- **The Reading view's drawing of the abstract and lists beneath the header**: Reading view, outside this topic.
- **The documentation build's (Prince) placement of the abstract** (front-matter step 4): not Komet.
- **Design rationale, decisions, dates, quotations**: excluded by the brief.

## Not checked

- **What the settings form shows for each choice.** The form labels a choice with `regularNames().getAny()` (`ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/settings/ConceptSettingsForm.java:157-171`), which reads the `RegularNames` container annotation from the enum constant (`ike-komet-wsr/tinkar-core/common/src/main/java/dev/ikm/tinkar/common/bind/ClassConceptBinding.java:213-241`, `:281-287`). Each constant carries a single `@RegularName`, which Java stores as that annotation and not in its `@Repeatable` container (`ike-komet-wsr/tinkar-core/common/src/main/java/dev/ikm/tinkar/common/bind/annotations/names/RegularName.java:37`), so the lookup may find none and fall back to `camelCaseToWords` of the constant's name, which would show "LETTER" as `l e t t e r`. The topic therefore describes the choices in plain words and quotes none of them. Worth a look in a running Komet, and likely a bug (`getAnnotationsByType` at `ClassConceptBinding.java:299-305` handles both forms).
- **Where the *Expand* button falls on the IKE Document card.** The code places it at the area's lower right corner, kept clear of scroll bars; the card's footer is set into the same surface (`SDP/StampedDocumentCard.java:2178`), so the button may stand over the footer's right end. Not seen in a running Komet.

## Figures

### komet-document-pages-page-layout

- **Set up:** From a fresh starter-set knowledge base, commit in a scratch git repository the file `figures/samples/going-home.adoc` (_Planning a patient's discharge home_, author line `Robin Example`, three level-1 sections of plain paragraphs, about three pages long, no `:toc:`; it replaced an earlier note on a different subject, 2026-12-13). `figures/capture.sh document-pages-page-layout` does all of this. Open it with *More › Open file…* on an IKE Document card of modest size. Choose *Page layout*, wait until _settling…_ leaves the footer, and scroll so the top of page 2 is in view.
- **Take:** the whole card. Controls: the segment `#stampedDocumentPageLayoutView`, the pages `#stampedDocumentPageStack` (sheets `#stampedDocumentPage2`, running head `.stamped-page-running-head`, `.stamped-page-running-section`, number `.stamped-page-folio`), the footer `#stampedDocumentFooter` with `#stampedDocumentPageIndicator`.
- **Caption:** The Page layout view: each page with its running head and page number, and the footer naming the page you are reading.
- **Alt text:** An IKE Document card in the Page layout view, showing white pages one under another; the top of page 3 carries the document's title, Planning a patient's discharge home, at the left and the section, After the patient is home, at the right over a thin rule, the foot carries a centered page number, and the card's footer reads Page 2 of, and the page count.

### komet-document-pages-preferences

- **Set up:** The same document and card. Choose *Reading*, move the pointer to the document's lower right corner and choose *Expand* (`.kl-expand-icon`). In the bar at the top choose *Preferences*. Before taking the picture, check what the choice lists show (see Not checked).
- **Take:** the expanded view with its bar and the settings form at the right: `.kl-expanded-content`, the form `.kl-settings-form`.
- **Caption:** The page settings, under Preferences in the expanded view: page size, orientation, margins, theme, running head and page numbers.
- **Alt text:** The document expanded over the card, with a bar at the top holding Close and Preferences, and at the right a form of six lists captioned Page size, Orientation, Margins, Theme, Running head and Page numbers.

### komet-document-pages-title-page

- **Set up:** Commit a second file, `front.adoc`, whose header is `= Choosing What to Ask For`, `Ada Lovelace`, `:revdate: 2026-12-01`, `:toc:`, followed by an `[abstract]` open block of two sentences and then three level-1 sections with a paragraph each. Open it, choose *Page layout*, wait for the pages to settle, and scroll to the top.
- **Take:** the whole card, with the title page (`#stampedDocumentPage1`) and the top of the contents page in view, and the footer (`#stampedDocumentPageIndicator`).
- **Caption:** A title page with its abstract, which prints no page number; the contents follow on page ii.
- **Alt text:** The first page of a document in the Page layout view: the title centered in large bold type, the author and the date beneath it, and a short abstract below them; the card's footer reads Title page, 1 of, and the page count.
