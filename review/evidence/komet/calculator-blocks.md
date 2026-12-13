# Evidence for `komet-calculator-blocks`

Topic: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/calculator-blocks.adoc`.
Code read on main: `ike-komet-wsr` (komet-claude-plugin at 8570c6d, 2026-12-12) and `ike-starter-set`.
No sibling working set was read. Komet was not run.

Paths below are relative to `~/ike-dev`. Shorthand used below:

- `CP` = `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude`
- `CPR` = `ike-komet-wsr/komet-claude-plugin/src/main/resources/network/ike/komet/claude`
- `CPT` = `ike-komet-wsr/komet-claude-plugin/src/test/java/network/ike/komet/claude`
- `SD` = `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document`

## Checked

1. A calculator is two blocks: `calculator` (the method) and `calculate` (the values for one use). `CP/calculator/CalculatorText.java:85-86`, `CP/calculator/CalculationText.java:61-62`, `CP/ui/CalculatorBlockRenderer.java:74-86`, `CP/ui/CalculatorBlockRenderer.java:137-145`.
2. The `calculator` block contains inputs, coefficients and bands a guideline lays over the result. `CP/calculator/CalculatorText.java:389-406` (input, stratum, band, output, term, formula), `ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/CalculatorSet.java:95-102`, `:153-157`.
3. Komet does the arithmetic; the result is a range when an input is a range; which input moves it most is shown. `CP/calculator/Evaluation.java:44-53`, `:371-420`; `CP/calculator/CalculatorSensitivity.java:26-34`, `:88`; `CP/ui/CalculatorBlockRenderer.java:597-614`.
4. The blocks are drawn in the assistant's replies and in an IKE Document's Reading view, by the same renderer as the decision blocks. `ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:235-250`; `CP/ui/DocumentBlockKinds.java:36-48`, `:492-549`; `SD/surface/MarkdownRichText.java:252-263`; `CP/ClaudeCard.java:2343-2346`.
5. The assistant has a bundled skill named *Calculator* that has it answer with the two blocks and leaves the number to Komet. `CPR/skills/calculator.md:2-6`, `:66`; `CP/instructions/AssistantSkills.java:44-57`; `CPR/system-prompt-core.md:313-319`.
6. Komet draws the blocks in place of their text. `CP/ui/CalculatorBlockRenderer.java:122-135`; `SD/surface/MarkdownRichText.java:255-263`.
7. The right-click menu of the Reading view has *Insert*, with entries *Calculator* and *Calculation*. `SD/DocumentSurfaceView.java:406`, `:7561`, `:7595-7618`; `SD/StructuredBlockKind.java:227-230` (menu name capitalized from the kind's name); `CP/ui/DocumentBlockKinds.java:494-495`, `:524-525`.
8. Each inserted block comes in after the selected block, as a skeleton opened for editing, a pending edit until saved or committed. `SD/DocumentInserts.java:24-30`, `:94-100`; `CP/ui/DocumentBlockKinds.java:498-507`, `:528-536` (`true` = opens for editing); `SD/AddDocumentBlock.java:136`.
9. A calculation finds its calculator only among the blocks of the same document, or of the same conversation's transcript. `CP/ui/ProfileBlocks.java:44-52`, `:213-219`, `:597-600`; `CP/ui/CalculatorBlockRenderer.java:343-358`; one block context per transcript: `CP/ClaudeCard.java:2343-2346`, `SD/surface/BlockFactory.java:91-92`, `SD/surface/MarkdownRichText.java:248-253`.
10. Until it finds one, the card says "No calculator block in this document defines …; the calculation waits for one." `CP/ui/CalculatorBlockRenderer.java:354-355`; it is drawn again when the calculator arrives: `:279-315`.
11. A concept is written `k:Key[label] @id=<identity>`. `CP/calculator/CalculatorText.java:751-759`; `CP/calculator/CalculationText.java:293-306`; `CPR/skills/calculator.md:62`.
12. An identity the knowledge base lacks names a concept local to the document, drawn as a dashed chip. Only UUIDs and SCTIDs resolve against the store: `CP/decision/ViewIdentities.java:51-65`; anything else is local: `CP/calculator/CalculatorText.java:765-781`, `CP/block/BlockIdentities.java:86-99`; one numbering per document: `CP/ui/ProfileBlocks.java:168-177`; dashed chip: `CP/ui/CalculatorBlockRenderer.java:755-762`, `:813-822`.
13. The example in the topic is grammatical and complete. Its form follows the hand-written test block `CPT/calculator/CalculatorTextTest.java:137-170` (store-free identities, one stratum with no condition, `CoxSurvival`) and the record test `:191-204`. Each line checked against the reader: root `CP/calculator/CalculatorText.java:334-349`; `output` `:409-436`; `input` with `in`, `domain`, `required`, `when-missing=`, `missing =` `:438-515`; `term` with `from NaturalLogarithm of` and with `from` an input alone `:517-533`, `:677-715`, `:719-735`; `stratum` and `coefficient` `:549-594` (basis and source optional); `formula` `:535-547`; `band` with `when [lo,hi)` `:596-612`. A stratum with no `when =` line always applies: `CP/calculator/Evaluation.java:338-357`. Its checks pass: `CP/calculator/Calculator.java:180-276`. Calculation lines: `CP/calculator/CalculationText.java:156-205`, `:248-275`.
14. `output =`: the result `in` its unit; `scale=100` shows a share as a percentage. `CP/calculator/CalculatorText.java:409-436`; `CP/calculator/Evaluation.java:190-198`; `CP/ui/CalculatorBlockRenderer.java:560-564`.
15. `input:`: `in` its unit, `domain`, `values=` concepts by identity separated by semicolons, `when-missing=plausible` or `assumed`, `missing =` beneath. `CP/calculator/CalculatorText.java:438-515` (`values` split on `;` at `:454-460`); words accepted: `CP/calculator/CalculatorTerms.java:146-157`.
16. Without a `plausible` or `assumed` policy, a missing input leaves the result not determinable. `CP/calculator/Evaluation.java:300-326`, `:167-175`, `:182-184`; `CPT/calculator/PooledCohortTest.java:240`.
17. `term =` is derived `from NaturalLogarithm`, `Product` or `Complement` `of` inputs and terms, or `from` one input. `CP/calculator/CalculatorTerms.java:111-114`, `:131-144`; `CP/calculator/Evaluation.java:500-545`; `CP/calculator/Calculator.java` (`checkDerivation`, after `checkInput`).
18. `stratum:` is chosen by `when =` lines (input, then concept) and carries `coefficient =` lines for terms and constants. `CP/calculator/CalculatorText.java:549-594`; `CP/calculator/Evaluation.java:330-367`, `:430-444`.
19. `formula = from CoxSurvival of` the baseline survival, then the mean, is the one formula Komet computes. `CP/calculator/CalculatorTerms.java:116-119`; `CP/calculator/Evaluation.java:446-473`.
20. `band:` is a range of the result a guideline names. `CP/calculator/CalculatorText.java:596-612`; `CP/calculator/Evaluation.java:199-204`; `CalculatorSet.java:153-157` (starter set).
21. The `calculate` block names the calculator and each input by identity. `CP/calculator/CalculationText.java:165-191`; `CP/calculator/Calculation.java:80-97`.
22. A `bind =` line has a value or range with its unit, a concept, `missing`, `clarify` with a quoted question, or `anf:` and a statement. `CP/calculator/CalculationText.java:207-286`.
23. The statement is the `id` an `anf` block of the same document gives itself, or the identity of a statement the knowledge base contains. `CP/ui/AnfBlockRenderer.java:92-94`, `:177-187`, `:241-243`; `CP/ui/ProfileBlocks.java:222-229`, `:566`; `CP/ui/DocumentStatements.java:49-53`; `CP/calculator/StoreStatements.java:44-52`, `:76-92`.
24. Komet reads the statement's result, or its topic for an input that takes a concept. `CP/ui/DocumentStatements.java:55-68`; `CP/calculator/StoreStatements.java:53-73`.
25. An `assume =` line gives a value in place of what binds, and never changes the statement. `CP/calculator/Evaluation.java:209-215`; `CP/calculator/CalculationEdits.java:24-29`, `:44-86`; `CPT/calculator/PooledCohortTest.java:262`.
26. The *Calculator* card lists each input and what happens when it is missing. `CP/ui/CalculatorBlockRenderer.java:201-252` (header "Calculator", counts, then one row per input: what it takes, "required"/"optional", "when missing: …").
27. The *Calculation* card has a row per input: name, what binds, the value read, a status. `CP/ui/CalculatorBlockRenderer.java:400-450`, `:456-494`.
28. Status words _observed_, _stated_, _assumed_, _plausible range_, _not determined_, _not admitted_, _outside the domain_. `CP/ui/CalculatorBlockRenderer.java:496-515`; their causes: `CP/calculator/Evaluation.java:209-326`.
29. _not admitted_ is a unit the input has no conversion from, or a concept it does not take. `CP/calculator/Evaluation.java:249-259`, `:272-283`.
30. _outside the domain_ is still computed. `CP/calculator/Evaluation.java:284-293` (bounds kept); `CPT/calculator/PooledCohortTest.java:276`.
31. Beneath the rows: the result, its band, and _if recorded now_ with _performed_ or _in progress, interim result_ (interim when a value was assumed or swept; a value written in the block is not interim). `CP/ui/CalculatorBlockRenderer.java:517-558`; `CP/calculator/Evaluation.java:150-157`, `:65-68`.
32. A range input makes a range result, computed at every corner of the inputs' ranges. `CP/calculator/Evaluation.java:371-420`; `CPT/calculator/PooledCohortTest.java:223`.
33. Hovering over the result shows where its width comes from. `CP/ui/CalculatorBlockRenderer.java:533-535`, `:571-594`.
34. What Komet could not read or compute is listed beneath. `CP/ui/CalculatorBlockRenderer.java:335-341`, `:365-368`, `:253-255`, `:791-797`.
35. _What moves the result, one input at a time_ has a bar for each numeric input, widest first. `CP/ui/CalculatorBlockRenderer.java:597-614`; `CP/calculator/CalculatorSensitivity.java:66-89`.
36. A solid bar is the input's own range; a hollow bar is a swing Komet chose for a single value. `CP/calculator/CalculatorSensitivity.java:71-73`, `:124-150`; `CP/ui/CalculatorTornado.java:111-117`, `:182-183`.
37. The hairline is the result with every input at the middle of its range. `CP/calculator/CalculatorSensitivity.java:106-122`; `CP/ui/CalculatorTornado.java:118-133`, `:166-167`.
38. Clicking an input's name in the chart opens *Set a value* beneath it. `CP/ui/CalculatorTornado.java:145-146`, `:220-248`; `CP/ui/MeasurePeek.java:57-79` (popover title "Set a value").
39. Dragging the slider, or typing a value and pressing Return, shows the result at that value and marks what changed. `CP/ui/MeasureControl.java:147-171`, `:214-246`; `CP/ui/CalculatorTornado.java:235-239`; `CP/ui/CalculatorBlockRenderer.java:670-702`, `:439-444`, `:529-533`.
40. Esc or a click outside closes it; a moved value becomes an `assume =` line and _What-if: one assumption_ appears. `CP/ui/MeasurePeek.java:23-27`, `:73-79`; `CP/ui/CalculatorTornado.java:250-263`; `CP/ui/MeasureControl.java:196-206`; `CP/ui/CalculatorBlockRenderer.java:704-720`, `:370-372`, `:616-625`; `CP/calculator/CalculationEdits.java:44-86`.
41. *Revert* drops the assumptions; *Write back to the block* puts them in the block's text: a pending edit in a document, the reply in a conversation. `CP/ui/CalculatorBlockRenderer.java:626-640`; document: `CP/ui/DocumentBlockKinds.java:139-142`, `SD/DocumentSurfaceView.java:7997-8002`; conversation: `CP/ClaudeCard.java:4420-4455`.
42. Where the block cannot be edited, the bar has no *Write back to the block* and reads "What-if: one assumption; the block is unchanged". `CP/ui/CalculatorBlockRenderer.java:622-623`, `:634-640`; a document block is editable in the Reading view when its source lines are found: `SD/DocumentSurfaceView.java:1285-1300`, `:1948`, `:4593-4597`, `:7999-8002`.
43. A `graphlet-model` block of the same document or conversation reads the result with `p = from k:…[] @id=<calculator>` and nothing after it. `CP/decision/ExternalQuantities.java:19-28`; `CP/decision/DecisionTreeText.java:516-525`; `CPR/skills/calculator.md:58`; published under the calculator's concept and its output's topic: `CP/ui/CalculatorBlockRenderer.java:376-389`.
44. The tree takes it as a share from 0 to 1, range and all, and is drawn again when the result changes. `CP/calculator/Evaluation.java:127-130`; `CP/ui/CalculatorBlockRenderer.java:376-383`; `CP/ui/ProfileBlocks.java:603-633`; `CP/ui/GraphletModelBlockRenderer.java:218`, `CP/ui/DecisionTreeBlockRenderer.java:348`, `CP/ui/TornadoBlockRenderer.java:181`.
45. In a document, *Edit block* opens the block as its text. `SD/DocumentSurfaceView.java:402`, `:8108-8114` (no structured editor: edited as text); `CP/ui/DocumentBlockKinds.java:46-48`, `:151-154`.
46. Editing an `anf` block of the document draws the calculation that binds to it again. `CP/ui/ProfileBlocks.java:222-229`; `CP/ui/CalculatorBlockRenderer.java:279-315`; `CP/ui/AnfBlockRenderer.java:82-84`.
47. On a page (Page layout and print), each block is a table of its lines, without the result or the chart. `CP/ui/DocumentBlockKinds.java:516-519`, `:545-548`; `CP/ui/BlockPrint.java:183-195`; `SD/DocumentSurfaceView.java:3767-3774`, `:3794-3806`.

## Left out

- **That the result is computed each time the card is drawn and stored nowhere**: true (`CP/calculator/Evaluation.java:44-47`; neither kind overrides `write`, `CP/ui/DocumentBlockKinds.java:492-549`, `SD/StructuredBlockKind.java:163-179`), cut for length.
- **Which bar to ask about first**: the design and the skill read the widest solid bar as the missing fact worth asking for (`CPR/skills/calculator.md:6`); cut as advice rather than behaviour.
- **Recording the result as an ANF determination** (*Record determination*, `supported-by` associations, `amends`): not built. The card shows only the disposition a recording would carry (`CP/ui/CalculatorBlockRenderer.java:549-556`); no control records anything. The design topic's own "Landed" section says the same.
- **Binding by dropping a statement chip on a rail row**: not built; the rail has no drop handler (`CP/ui/CalculatorBlockRenderer.java:425-515`).
- **`by latest`, recency windows and the input's `topic=` constraint**: read and written back (`CP/calculator/CalculationText.java:121`, `:220-226`; `CP/calculator/CalculatorText.java:453`, `:490-498`), but nothing resolves a statement by policy, applies a recency window, or checks a bound statement's topic against the constraint. Not described, since they have no effect.
- **The view coordinate's time position choosing which statements bind**: statements are read with `view.latest` (`CP/calculator/StoreStatements.java:77-80`), but the topic makes no claim about reading a document as of an earlier date; not verified end to end.
- **`Logistic`, ELM and runtime rule formulas**: not built; `CoxSurvival` is the only formula kind (`CP/calculator/CalculatorTerms.java:116-119`).
- **`conversion =`** (a factor from another unit): built (`CP/calculator/CalculatorText.java:481-489`, `CP/calculator/Evaluation.java:272-283`), left out of the topic for length; the _not admitted_ status covers its absence.
- **`clarify` details, `source=`, `basis=cited`, `recency =`, `required`**: written by the skill and read by Komet, left out for length; `required` changes only what the card shows (the evaluator treats every missing input alike, `CP/calculator/Evaluation.java:300-326`).
- **Clicking along a tornado row to assume the value there, and resting on a bar to light its input's row**: built (`CP/ui/CalculatorTornado.java:143-155`), cut for length.
- **The tree's tornado showing the calculator's inputs as rows of its own**: not built as described; the tree receives the result as one parameter (`CP/decision/DecisionTreeText.java:516-525`).
- **"Choice left open" when the risk interval straddles the break-even**: decision-tree behaviour; topic `komet-decision-blocks`.
- **Komet sending calculator findings back to the assistant for correction**: not built. The reply feedback covers decision trees, complex concepts and ANF blocks only (`CP/documenttools/DocumentFindings.java:58-64`; `CP/ClaudeCard.java:3165-3180`), though the skill text speaks of findings sent back (`CPR/skills/calculator.md:66`). The topic tells the reader to ask instead.
- **The documentation build's static `calculator`/`calculate` processors and a Typst writer for calculator figures**: outside Komet (Koncept AsciiDoc extension) or not built; Komet prints the blocks as tables of lines.
- **The calculator as knowledge in the Kompendium, the Calculator pattern, PREVENT, race strata**: the starter set has the pattern and terms (`CalculatorSet.java`), but nothing writes a calculator into the store (`dev/block-notation-today.adoc:46`); the Pooled Cohort calculator is content, not built into Komet. Design rationale and decisions omitted.
- **The worked Pooled Cohort example and its clinical note**: left out; it uses licensed codes in the design topic, and the topic's example is a made-up equation with local concepts.
- **`dev/decision-blocks-walkthrough.adoc`**: has no calculator step; only its scope note names the calculator design.
- **Block notation from patterns (`dev/block-notation*.adoc`)**: a proposal; today the calculator's words are in code (`CalculatorText`, `dev/block-notation-today.adoc:84-99`). Nothing of it is built for calculators beyond what the topic describes.

## Not checked

- That the assistant in fact answers with the two blocks when asked, and corrects them when asked: this is a model's behaviour. The instructions exist (`CPR/skills/calculator.md`, `CPR/system-prompt-core.md:313-319`); the replies were not observed.
- The example's drawn values were computed by hand from the evaluator's formula (`CP/calculator/Evaluation.java:446-470`), not seen in a running Komet: result 3.83–7.56 %, band low, interim; hairline 5.39 %; chart rows "Current smoker" 3.83–7.56 % (solid) and "Age" 4.86–5.91 % (hollow).

## Figures

None of the three figures needs the assistant: each is set up from a document that contains the blocks, opened from a file.

**Set-up common to all three.**
Start Komet on a fresh starter-set knowledge base, at a window of about 1280 by 800.
Save this file as `calculator-example.adoc` in a new, empty folder (with or without git):

```asciidoc
= An example calculator

The blocks below compute an illustrative ten-year risk.
Their numbers are made up.

[calculator]
----
calculator: k:ExampleRisk[An example ten-year risk] @id=example-risk
  output = k:Risk[Ten-year risk] @id=risk in k:Share[share over ten years] @id=share domain [0,100] scale=100
  input: k:Age[Age] @id=age in k:Year[year] @id=year domain [40,79] required
  input: k:Smoker[Current smoker] @id=smoker in k:Presence[presence] @id=presence domain [0,1] when-missing=plausible
    missing = [0,1]
  term = k:LnAge[ln age] @id=ln-age from NaturalLogarithm of k:Age[] @id=age
  term = k:SmokerTerm[smoker] @id=smoker-term from k:Smoker[] @id=smoker
  stratum: k:Everyone[everyone] @id=everyone
    coefficient = [1,1] k:LnAge[] @id=ln-age
    coefficient = [0.7,0.7] k:SmokerTerm[] @id=smoker-term
    coefficient = [0.9,0.9] k:S0[baseline survival] @id=s0
    coefficient = [5,5] k:Mean[mean of the terms] @id=mean
  formula = from CoxSurvival of k:S0[] @id=s0 k:Mean[] @id=mean
  band: k:Low[low] @id=low when [0,10)
  band: k:High[high] @id=high when [10,100]
----

[calculate]
----
calculate: k:ExampleRisk[An example ten-year risk] @id=example-risk
  bind = k:Age[Age] @id=age [55,55] k:Year[year] @id=year
  bind = k:Smoker[Current smoker] @id=smoker missing
----
```

Open an IKE Document card in a journal, choose *More › Open file…*, and choose the file.
Choose the _Reading_ view, and widen the card until the calculation's four columns stand side by side.

### 1. `calculator-blocks-cards`

- **State:** as set up; nothing clicked.
- **Take:** the IKE Document card's Reading view, cropped to the two cards: `.calculator-method` (the Calculator card) and `.calculator-record` (the Calculation card, chart included).
- **Expect:** Calculator card: "2 inputs · 1 stratum · 2 bands"; Age "in year · valid [40, 79]", "required"; Current smoker "in presence · valid [0, 1]", "optional · when missing: plausible [0, 1]". It may also list, beneath, the identities read as local concepts. Calculation card: Age "stated in the block", "55 year", _stated_; Current smoker dashed "no statement", "swept over [0, 1] presence", _plausible range_; `#calculator-result` "3.83–7.56 %", `#calculator-band` "low", `#calculator-disposition` "in progress, interim result"; the chart with a solid bar for Current smoker and a hollow one for Age.
- **Caption:** The example calculator, and a calculation of it with the smoker input missing.
- **Alt text:** Two cards in a document. The Calculator card lists its two inputs, Age and Current smoker, and says the smoker input is swept from 0 to 1 when missing. The Calculation card shows Age stated as 55 years and Current smoker with no statement, swept from 0 to 1. The result is 3.83 to 7.56 per cent, in the low band, and would be recorded as in progress, interim result. Beneath, a chart shows a solid bar for Current smoker and a shorter hollow bar for Age.

### 2. `calculator-blocks-set-a-value`

- **State:** in the chart under the Calculation card (`#calculator-tornado`), click the name "Current smoker". In *Set a value* (`#measure-control`), select the text of the value field (`#measure-control-value`), type `0` and press Return. Do not close the popover.
- **Take:** the whole window, so the popover (a separate window) and the card both show; or a region covering `.calculator-record` and `#measure-control`.
- **Expect:** the popover titled "Set a value", "Current smoker", "the block's stated interval", from 0 to 1, slider at the left end, value 0. On the card, the result "3.83 %" in the highlight colour (its tooltip says "was 3.83–7.56 %"), the smoker row's value "0 presence" highlighted and its status _assumed_.
- **Caption:** Trying a value: with the smoker input set to 0, the card shows the result before anything is written.
- **Alt text:** A popover named Set a value under the chart, for Current smoker, with a slider from 0 to 1 and the value 0. Above it the Calculation card shows the result 3.83 per cent in a highlight colour and the smoker row marked assumed.

### 3. `calculator-blocks-what-if`

- **State:** continue from figure 2 and press Esc.
- **Take:** the Calculation card, `.calculator-record`, with the bar at its foot.
- **Expect:** Current smoker "assumed in the block", "0 presence", _assumed_; result "3.83 %", band "low", "in progress, interim result"; at the foot "What-if: one assumption", *Revert* and *Write back to the block*. Do not choose either.
- **Caption:** The tried value is now an assumption; Revert drops it and Write back to the block puts it in the block's text.
- **Alt text:** The Calculation card after the popover closed. Current smoker is assumed in the block at 0, the result is 3.83 per cent in the low band, interim. A bar at the foot reads What-if: one assumption, with a Revert link and a Write back to the block button.
