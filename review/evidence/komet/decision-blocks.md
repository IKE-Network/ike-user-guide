# Evidence: komet-decision-blocks (Decision tree blocks)

Checked against main: komet-claude-plugin 8570c6d, komet 97280b0d, komet-stamped-document-plugin a9fcf9c, ike-starter-set main.
Path prefixes used below:

- `P` = `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude`
- `R` = `ike-komet-wsr/komet-claude-plugin/src/main/resources/network/ike/komet/claude`
- `D` = `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document`
- `F` = `ike-komet-wsr/komet/framework/src/main/java/dev/ikm/komet/framework/controls`

## Checked

1. Squares are decisions, circles chances, triangles outcomes. `P/ui/DecisionTreeDiagram.java:76`, `P/ui/DecisionTreeDiagram.java:708-723`
2. Komet works out expected cost (expected at a chance, least at a decision) and marks the least-cost alternative chosen. `R/system-prompt-core.md:304-308`, `P/ui/DecisionTreeDiagram.java:641`, `P/ui/DecisionTreeDiagram.java:660`
3. The model is a `graphlet-model` block; `decision-tree` and `tornado` blocks name it with `model=`. `P/decision/GraphletModelText.java:55-99`, `P/ui/DecisionTreeBlockRenderer.java:216-235`
4. Asked for a decision tree, the assistant emits a model, a decision tree and a tornado block, and Komet draws them; with a paired document it inserts them there. `R/system-prompt-core.md:300-310`, `R/skills/decision-tree.md:12`; the skill is bundled: `P/instructions/AssistantSkills.java:53`
5. Counted out for a cohort: `cohort=` attribute. `P/decision/DecisionTreeText.java:131`, `R/skills/decision-tree.md:6`
6. Komet's findings go back in a turn headed "Komet", at most two rounds. `P/decision/DecisionTreeFeedback.java:55-58`, `P/ui/AssistantTurns.java:37`, `P/ClaudeCard.java:3068`, `P/ClaudeCard.java:3112`
7. Asking the assistant to write the decision up in a document: tool `create_document`, "Use it when the person asks for a decision written up and no document is paired". `P/documenttools/DocumentGraphTools.java:553-560`
8. **Document › Open beside…** pairs a document. `P/ClaudeCard.java:972-985`, `P/ClaudeCard.java:977`, `P/ClaudeCard.java:1014`
9. Insert submenu on the right-click menu lists the structured kinds, named with the kind's name capitalised: *Graphlet model*, *Decision tree*, *Tornado*. `D/DocumentSurfaceView.java:7596-7624`, `D/StructuredBlockKind.java:227-230`, `P/ui/DocumentBlockKinds.java:188`, `P/ui/DocumentBlockKinds.java:250`, `P/ui/DocumentBlockKinds.java:311`, `ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:236-238`
10. The new block goes after the block of a selected line of a paragraph or listing ("Select a line of a paragraph or listing; the new … goes after its block."). `D/StampedDocumentCard.java:6856-6858`
11. *Insert › Graphlet model* inserts a small model and opens it for editing. `P/ui/DocumentBlockKinds.java:275-292` (`Skeleton.listing(..., true)`)
12. *Insert › Decision tree* names the document's first model (cohort=100, not opened); with no model it inserts a tree of its own. *Insert › Tornado* names the model. `P/ui/DocumentBlockKinds.java:213-219`, `P/ui/DocumentBlockKinds.java:328-333`
13. Outline grammar: `word: head` is a part, `word = value` a value, indentation is the edge. `P/block/BlockLines.java:29-45`, `P/decision/DecisionTreeText.java:20-60`
14. Words: decision, alternative, chance, event, residual, outcome; first line decision (or chance). `P/decision/DecisionTreeText.java:1119-1121`, `P/decision/DecisionTreeText.java:499-512`, `P/decision/DecisionTreeText.java:640-660`
15. One residual per chance takes the share left; an event carries `p` unless residual. `P/decision/DecisionTree.java:224-249`, `P/ui/DecisionTreeDiagram.java:376-378`
16. Value words `p`, `money`, `health`, `count`, `parameter`; `from` reads a parameter; a cost line is an interval then its unit. `P/decision/DecisionTreeText.java:664-700`, `R/skills/decision-tree.md:70`; both models of the topic and of the picture sample read in Komet 26.1213.949 with no findings (2026-12-13)
17. `basis=estimated` is accepted (example). `P/decision/DecisionTreeText.java:1105-1115`
18. `k:Key[Name] @id=identity`; the label is the fully qualified name; identity is a knowledge base identifier or a local symbol. `P/decision/DecisionTreeText.java:995-1060`, `R/skills/decision-tree.md:83-84`, `P/decision/DecisionTreeWrites.java:258-260`
19. `health-price=`, default 100000. `P/decision/DecisionTreeText.java:103`, `P/decision/DecisionTreeText.java:123`
20. ⇒ is the expected cost per patient from that point on (legend). `P/ui/DecisionTreeBlockRenderer.java:644`
21. Chosen run heavy, rejected crossed. `P/ui/DecisionTreeBlockRenderer.java:646`, `P/ui/DecisionTreeDiagram.java:422-437`
22. Name and share above a branch, cohort count and costs beneath. `P/ui/DecisionTreeDiagram.java:73-87`, `P/ui/DecisionTreeDiagram.java:405-411`
23. "Hover a number for its working." `P/ui/DecisionTreeBlockRenderer.java:646`
24. Click a square or circle to fold or open ("Click to fold" / "Click to open what is folded here"). `P/ui/DecisionTreeDiagram.java:344`
25. Ledger title "Per N who take each alternative", columns money, health lost, counted units; chosen row bold. `P/decision/render/DecisionTreeFigures.java:762-768`, `P/decision/render/DecisionTreeFigures.java:776-812`, `P/ui/DecisionTreeBlockRenderer.java:587-618`
26. Sentences comparing the chosen alternative with the next best ("… it wins outright.", "spares …"). `D/DecisionFigureText.java:372-418`, `D/DecisionFigureText.java:386`
27. Legend beneath the tree. `P/ui/DecisionTreeBlockRenderer.java:633-653`
28. ⊢ beside a node shows its ANF statements; click to see and edit. `P/anf/editor/StatementSign.java:42`, `P/ui/StatementMarks.java:45-49`, `P/ui/DecisionTreeBlockRenderer.java:1049-1070`
29. Tornado sweeps one value at a time; axis "Net value of …: what the next best alternative would cost, less what it costs … Zero is break-even."; "flips at …". `P/ui/TornadoChart.java:175-179`, `P/ui/TornadoChart.java:353`, `P/decision/render/DecisionFigureTornado.java:108-109`
30. Click a value's name: control titled "Set a value" with a slider. `P/ui/TornadoChart.java:392`, `P/ui/MeasurePeek.java:71`, `P/ui/MeasureControl.java:119`
31. Trees follow when the slider rests a second; the value is saved when the control closes. `P/ui/MeasureControl.java:83`, `P/ui/MeasureControl.java:133`, `P/ui/TornadoChart.java:456-464`, `P/ui/TornadoChart.java:473-485`, `P/decision/GraphletModel.java:92-113`
32. Esc or a click outside closes a peek. `F/PeekPopover.java:69`
33. A bar click tries the value under the pointer. `P/ui/TornadoChart.java:402`, `P/ui/TornadoBlockRenderer.java:382-405`
34. A dotted-underlined number on the tree is clickable: "Click to try another value". `P/ui/MeasureChip.java:102-108`
35. Expand button (tooltip "Expand") at the block's corner opens the review; values saved with *Save in document*, *Reset values*. `ike-komet-wsr/komet/knowledge-layout/src/main/java/dev/ikm/komet/layout/expand/KlExpandable.java:223`, `P/ui/TornadoBlockRenderer.java:139`, `P/ui/GraphletModelBlockRenderer.java:166`, `P/ui/ModelReviewPane.java:111-112`
36. A name whose identifier the knowledge base contains is drawn as its concept chip; others are dashed with the tooltip "Not in the knowledge base: read as a concept local to this block". `P/ui/DecisionTreeBlockRenderer.java:817-838`, `P/ui/DecisionTreeBlockRenderer.java:1132-1143`, `P/ui/DecisionTreeBlockRenderer.java:1141`
37. The assistant grounds names in identifiers a tool returned. `R/skills/decision-tree.md:83-84`
38. Saving an edit of a model writes it into the knowledge base, uncommitted, with concepts it lacked; the status line shows the message. `P/decision/DecisionTreeWrites.java:150-260`, `P/decision/DecisionTreeWrites.java:223`, `D/StampedDocumentCard.java:6803`, `D/StampedDocumentCard.java:6836-6839`, `P/ui/DocumentBlockKinds.java:301-305`
39. Name already with a different tree: nothing written; give a more specific name. `P/decision/DecisionTreeWrites.java:258-260`
40. A `complex-concept` block with the same `@id` specifies the decision's concept (same identities). `P/ui/ComplexConceptBlockRenderer.java:156`, `P/ui/ProfileBlocks.java:236-247`, `R/skills/decision-tree.md:85`
41. The decision chip then shows ⊞, tooltip describing the concept, focus and prerequisites. `P/ui/DecisionTreeBlockRenderer.java:986-1010`, `F/KonceptStatus.java:91`, `P/complexconcept/ComplexConceptText.java:275-305`
42. Click ⊞ or right-click › *Edit complex concept* opens the concept in a peek. `P/ui/DecisionTreeBlockRenderer.java:1000`, `P/ui/DecisionTreeBlockRenderer.java:1101-1110`
43. Findings beneath the tree, each named by its node ("the event “…”: …"). `P/ui/DecisionTreeBlockRenderer.java:488-505`, `P/decision/DecisionTreeFeedback.java:317-338`
44. "Decision tree not read" / "Model not read". `P/ui/DecisionTreeBlockRenderer.java:959`, `P/ui/GraphletModelBlockRenderer.java:672`
45. *Edit block* on the right-click menu. `D/DocumentSurfaceView.java:402`

## Left out

- Block notation defined by patterns: dialects, value forms as knowledge, colours by role, a notation file (`dev/block-notation*.adoc`). Design; not on main in Komet.
- The valuation coordinate beyond health price (perspective, price year, discounting, horizon) as a reader-set control (`dev/decision-tree-blocks.adoc`). The starter set has these concepts, but no Komet control sets them.
- Decision records and binding a tree to a case; the sampling evaluator; static documentation builds of trees (`dev/decision-tree-blocks.adoc`). Not part of Komet's surface, or not built.
- The "Use this value" button (`dev/decision-point-knowledge.adoc`): superseded by values moving as you slide; not on main.
- Promoting a model to shared knowledge; ELM-derived inputs; profiles beyond the decision tree. Design.
- Left out of the topic although built, for length: the model block's own one-line view ("N values behind this decision", grouped values Costs, Health, Counts, Read by no branch, `P/ui/GraphletModelBlockRenderer.java:342-461`); the "healthy year at" field and the what-if bar with *Revert* and *Write back to the block* (`P/ui/DecisionTreeBlockRenderer.java:684`, `P/ui/DecisionTreeBlockRenderer.java:759-790`); `tree=` to fold another tree into an outcome; the outline form on a narrow card (`P/ui/DecisionTreeFit.java:22-31`); "Waiting for the model …" (`P/ui/DecisionTreeBlockRenderer.java:441`); the Save Changes dialog of the review (`P/ui/ModelReviewGrow.java:345-360`); printing (`P/ui/BlockPrint.java`, belongs to the pages topic).
- Walkthrough steps on ANF parameter statements (`anf:` parameters, `statement=`): only the ⊢ mark is mentioned; writing ANF statements belongs elsewhere.

## Not checked

1. That right-clicking a drawn block puts the selection in it so that *Edit block* acts on it (the document-editing topic says double-click also works). Not run.
2. That a decision tree block placed before its model in the document draws once the model is read (the topic tells readers to insert drawings after a paragraph of their choosing; the listener at `P/ui/ProfileBlocks.java:241` suggests it does).

## Figures

None needs the Assistant. All three are taken by `figures/capture.sh decision-blocks` from one IKE Document, the sample `figures/samples/test-before-treating.adoc`, opened from a git folder of samples on a fresh starter-set knowledge base, on a card widened to 991 by 771. Every name is local to the document, so no licensed terminology appears; the identifiers show as dashed chips.

The sample is a general clinical choice, written for this book: whether to test a sore throat before giving an antibiotic, to give one to everyone with a sore throat, or to give one to no one (the rule of 2026-12-13: decision support is shown in general terms, never as a regulatory decision). It replaces two earlier samples. Every number is invented, and the document says so; none of it is advice.

Komet 26.1213.949 reads it with no findings (2026-12-13). Expected cost per patient, by hand:

- test, treat the positives: 20 + 0.2 × (0.8 × (30 + 0.1 × 300) + 0.2 × 250) + 0.8 × 0.05 × (30 + 0.1 × 300) = 20 + 0.2 × 98 + 2.4 = $42;
- treat no one: 0.2 × 250 = $50;
- treat everyone: 30 + 0.1 × 300 = $60.

Komet shows $42, $50 and $60, chooses _test, treat the positives_, and says it costs $8 less than _treat no one_. Of 100 who take it: 94 well, 4 complication (1 in 25) and 2 well after a side effect (1 in 50). The counts read _1 tests_, _1 antibiotic courses_, _1 side effects_, _1 complications_ (a Komet finding: the unit is written in the plural for one).

```asciidoc
= Testing a sore throat before treating it

Whether to test a sore throat before giving an antibiotic, to give one to everyone with a sore throat, or to give one to no one.
Every number in this document is invented for the help pictures, and none of it is advice.

[complex-concept]
----
concept: k:SoreThroatDecision[Test before treating?] @id=st-decision
  expansion: focused k:SoreThroatTreatment[Treatment of a sore throat] @id=st-treatment
    prerequisite: k:SoreThroat[Sore throat] @id=st-sore-throat
      value = [1,1] k:Presence[presence] @id=st-presence
----

[graphlet-model, id=sore-throat-model]
----
decision: k:SoreThroatDecision[Test before treating?] @id=st-decision
  parameter = [0.2,0.2] k:BacterialChance[Chance the sore throat is bacterial] @id=st-bacterial-chance basis=estimated
  parameter = [0.8,0.8] k:TestSensitivity[Chance the test is positive when it is bacterial] @id=st-sensitivity basis=estimated
  parameter = [0.05,0.05] k:TestFalsePositive[Chance the test is positive when it is not] @id=st-false-positive basis=estimated
  parameter = [0.1,0.1] k:SideEffectChance[Chance of a side effect from the antibiotic] @id=st-side-effect-chance basis=estimated
  parameter = [20,20] k:TestCost[Cost of the test] @id=st-test-cost in k:Usd[US dollar] @id=st-usd basis=estimated
  parameter = [30,30] k:CourseCost[Cost of an antibiotic course] @id=st-course-cost in k:Usd[US dollar] @id=st-usd basis=estimated
  parameter = [300,300] k:SideEffectCost[Cost of a side effect] @id=st-side-effect-cost in k:Usd[US dollar] @id=st-usd basis=estimated
  parameter = [250,250] k:ComplicationCost[Cost of a complication left untreated] @id=st-complication-cost in k:Usd[US dollar] @id=st-usd basis=estimated
  alternative: k:TestAndTreat[test, treat the positives] @id=st-test-and-treat
    money = from k:TestCost[] @id=st-test-cost in k:Usd[US dollar] @id=st-usd
    count = [1,1] k:Test[tests] @id=st-test
    chance: k:ThroatCause[Cause] @id=st-cause-tested
      event: k:Bacterial[bacterial] @id=st-bacterial-tested
        p = from k:BacterialChance[] @id=st-bacterial-chance
        chance: k:TestResult[Test result] @id=st-result-bacterial
          event: k:Positive[positive] @id=st-true-positive
            p = from k:TestSensitivity[] @id=st-sensitivity
            money = from k:CourseCost[] @id=st-course-cost in k:Usd[US dollar] @id=st-usd
            count = [1,1] k:Course[antibiotic courses] @id=st-course
            chance: k:SideEffect[Side effect?] @id=st-side-effect-true-positive
              event: k:HadSideEffect[side effect] @id=st-had-side-effect-true-positive
                p = from k:SideEffectChance[] @id=st-side-effect-chance
                money = from k:SideEffectCost[] @id=st-side-effect-cost in k:Usd[US dollar] @id=st-usd
                count = [1,1] k:SideEffects[side effects] @id=st-side-effects
                outcome: k:WellAfterSideEffect[well after a side effect] @id=st-well-after-side-effect-true-positive
              residual: k:NoSideEffect[none] @id=st-no-side-effect-true-positive
                outcome: k:Well[well] @id=st-well-true-positive
          residual: k:Negative[negative] @id=st-false-negative
            money = from k:ComplicationCost[] @id=st-complication-cost in k:Usd[US dollar] @id=st-usd
            count = [1,1] k:Complications[complications] @id=st-complications
            outcome: k:Complication[complication] @id=st-complication-false-negative
      residual: k:NotBacterial[not bacterial] @id=st-not-bacterial-tested
        chance: k:TestResult[Test result] @id=st-result-not-bacterial
          event: k:Positive[positive] @id=st-false-positive-result
            p = from k:TestFalsePositive[] @id=st-false-positive
            money = from k:CourseCost[] @id=st-course-cost in k:Usd[US dollar] @id=st-usd
            count = [1,1] k:Course[antibiotic courses] @id=st-course
            chance: k:SideEffect[Side effect?] @id=st-side-effect-false-positive
              event: k:HadSideEffect[side effect] @id=st-had-side-effect-false-positive
                p = from k:SideEffectChance[] @id=st-side-effect-chance
                money = from k:SideEffectCost[] @id=st-side-effect-cost in k:Usd[US dollar] @id=st-usd
                count = [1,1] k:SideEffects[side effects] @id=st-side-effects
                outcome: k:WellAfterSideEffect[well after a side effect] @id=st-well-after-side-effect-false-positive
              residual: k:NoSideEffect[none] @id=st-no-side-effect-false-positive
                outcome: k:Well[well] @id=st-well-false-positive
          residual: k:Negative[negative] @id=st-true-negative
            outcome: k:Well[well] @id=st-well-true-negative
  alternative: k:TreatEveryone[treat everyone] @id=st-treat-everyone
    money = from k:CourseCost[] @id=st-course-cost in k:Usd[US dollar] @id=st-usd
    count = [1,1] k:Course[antibiotic courses] @id=st-course
    chance: k:SideEffect[Side effect?] @id=st-side-effect-everyone
      event: k:HadSideEffect[side effect] @id=st-had-side-effect-everyone
        p = from k:SideEffectChance[] @id=st-side-effect-chance
        money = from k:SideEffectCost[] @id=st-side-effect-cost in k:Usd[US dollar] @id=st-usd
        count = [1,1] k:SideEffects[side effects] @id=st-side-effects
        outcome: k:WellAfterSideEffect[well after a side effect] @id=st-well-after-side-effect-everyone
      residual: k:NoSideEffect[none] @id=st-no-side-effect-everyone
        outcome: k:Well[well] @id=st-well-everyone
  alternative: k:TreatNoOne[treat no one] @id=st-treat-no-one
    chance: k:ThroatCause[Cause] @id=st-cause-untreated
      event: k:Bacterial[bacterial] @id=st-bacterial-untreated
        p = from k:BacterialChance[] @id=st-bacterial-chance
        money = from k:ComplicationCost[] @id=st-complication-cost in k:Usd[US dollar] @id=st-usd
        count = [1,1] k:Complications[complications] @id=st-complications
        outcome: k:Complication[complication] @id=st-complication-untreated
      residual: k:NotBacterial[not bacterial] @id=st-not-bacterial-untreated
        outcome: k:Well[well] @id=st-well-untreated
----

[decision-tree, model=sore-throat-model, cohort=100]
----
----

[tornado, model=sore-throat-model]
----
----

// Space below the chart, so the Set a value panel of the help picture opens over blank page.
{nbsp}

{nbsp}

{nbsp}

== Reading the chart

Each bar moves one value across its range while the others stay at their base values.
A bar that crosses zero marks a value that would change the choice.
```

### komet-decision-blocks-tree

- State: the document above in the Reading view; the decision tree block as first drawn (_treat everyone_ and _treat no one_ are rejected, crossed and folded: _4 nodes folded_ each).
- Take: the decision tree block's column, `.decision-tree` (drawing, ledger `#decision-tree-ledger`, readouts `.decision-tree-readout`, legend `#decision-tree-legend`).
- Caption: A decision tree for 100 patients with a sore throat: testing and treating the positives is chosen, at an expected $42 a patient against $50 and $60.
- Alt text: as in the topic.

### komet-decision-blocks-decision-point

- State: the same document, scrolled to its top; in the decision tree block, click ⊞ on the decision's chip ("Test before treating?", `#complex-concept-chip .koncept-complex`). Taken before the tornado's tried value is discarded, since a discard leaves _An earlier edit can be restored_ on the card.
- Take: the chip with the panel titled "Complex concept" open beside it.
- Caption: The decision point as a complex concept, opened from the mark on its chip.
- Alt text: as in the topic: a kind of and focused on _Treatment of a sore throat_, its one given _Sore throat_, present.

### komet-decision-blocks-tornado

- State: the same document, scrolled to the end; click the name of the fourth bar, "Chance the sore throat is bacterial" (`#tornado-chart .label@17`; the script checks the panel's title), so **Set a value** opens; move the slider to 0.3. Closing the panel saves the tried value as a pending edit, which the script then discards.
- Take: `#tornado-chart` with the open `#measure-control` panel, cropped around both, and the line beneath the chart that gives the answer at the tried value (_At 30% the expected cost is $51, choosing "test, treat the positives"._).
- Caption: The tornado chart, with Set a value open on one of its values.
- Alt text: as in the topic.
- Note: every value is stated as a single number, so every bar is an assumed range, half to double, a share no higher than one. The base is $8. The choice flips at a test cost of $28, a complication cost of $200, a test sensitivity of 58.9%, and a bacterial chance of 14.8% (below it, treating no one costs less) and 38.9% (above it, treating everyone costs less). By hand, test and treat costs 23 + 95p against 250p for treating no one (equal at p = 0.148) and $60 for treating everyone (equal at p = 0.389).
