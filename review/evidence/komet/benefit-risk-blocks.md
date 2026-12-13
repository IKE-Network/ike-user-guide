# Evidence for komet-benefit-risk-blocks

Topic file: `ike-user-guide/topics/src/docs/asciidoc/network.ike.guides/komet/benefit-risk-blocks.adoc`.
Checked against main of `ike-komet-wsr/komet-claude-plugin` (8570c6d), `ike-komet-wsr/komet-stamped-document-plugin`
and `ike-starter-set` (b14dca9), all clean on `main` on 2026-12-13.

What is built: the `[value-tree]`, `[effects-table]` and `[forest-plot]` blocks, drawn in the Reading view
and printed on pages, edited only as text, writing nothing to the store. Not built: weighing, sampling,
decision methods and their records (patterns only, in the starter set), and an assistant skill for any of it.

## Checked

1. Value tree, effects table and forest plot are block kinds Komet registers and draws.
   `ike-komet-wsr/komet-claude-plugin/src/main/java/module-info.java:243-245`;
   `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ui/DocumentBlockKinds.java:582-621`.
2. Komet computes each effect and which alternative it favors; the table states no effect.
   `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/benefitrisk/EffectsReading.java:145-170`;
   `.../benefitrisk/EffectsTable.java:27-35`.
3. The blocks are drawn in the Reading view, the drawing taking the place of the block's text.
   `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/DocumentSurfaceView.java:8005-8027`;
   `.../komet/claude/ui/DocumentBlockKinds.java:131-149`.
4. Komet writes nothing of them into the knowledge base: the benefit-risk kinds do not override `write`, whose default writes nothing.
   `.../komet/claude/ui/DocumentBlockKinds.java:551-580`;
   `ike-komet-wsr/komet-stamped-document-plugin/src/main/java/network/ike/komet/document/StructuredBlockKind.java:163-179`;
   `.../komet/claude/ui/BenefitRiskBlockRenderer.java:66-71` ("nothing is written to the store").
5. They are written as indented lines, the grammar the property-graph blocks share (decision trees, calculators).
   `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/block/BlockLines.java:28-42,118-155`.
6. Right-click in the Reading view, *Insert › Value tree*; the new block goes after the selected block (after the title in a new, empty document).
   `.../document/DocumentSurfaceView.java:7561` (Insert on the right-click menu), `:7594-7618` (one entry per kind with a skeleton), `:7620-7625`;
   `.../document/StructuredBlockKind.java:222-230` (menu name: the kind's name with a capital: "Value tree", "Effects table", "Forest plot");
   `.../document/StampedDocumentCard.java:6850-6866`; `.../document/DocumentInserts.java:25-31,94-101`.
7. The inserted tree has a goal, two domains and a criterion in each, and opens for editing.
   `.../komet/claude/ui/DocumentBlockKinds.java:564-568,586-592`.
8. *Save* and *Cancel* under a block in edit; *Cancel* leaves an inserted block and shows its drawing again.
   `.../document/DocumentSurfaceView.java:7745-7769`, `:7940-7969`; the block is added before the editor opens, `.../document/StampedDocumentCard.java:6863-6865`.
9. The new table names the new tree (`tree=new-value-tree`, the tree's `id=new-value-tree`) and the new plot names the table (`table=new-effects`).
   `.../komet/claude/ui/DocumentBlockKinds.java:586,606,619`.
10. Right-click beside a block (its margins) gives the same menu; double-click opens a block for editing; *Edit block* is on the menu; a kind with no editor of its own is edited as its text.
    `.../document/DocumentSurfaceView.java:4777-4785`, `:6708-6727`, `:8020-8025`, `:402`, `:7699-7705`;
    `.../komet/claude/ui/DocumentBlockKinds.java:151-154`.
11. The `id=` of the attribute line identifies a tree or table; `tree=` and `table=` name them.
    `.../komet/claude/ui/BenefitRiskBlockRenderer.java:131-151,215-219`.
12. A line is a word and a colon, a concept token `k:Key[Name] @id=identifier`, then attributes.
    `.../claude/block/BlockLines.java:33-36,68-111`; `.../claude/block/Tokens.java:31,55`.
13. Words `goal`, `domain`, `criterion`, `gate`; attributes `polarity`, `better`, `pass`.
    `.../benefitrisk/ValueTree.java:110-132`.
14. `better=lower` means lower is better (any other value reads as higher).
    `.../benefitrisk/ValueTree.java:123`.
15. The tree is drawn left to right, each level a column, each part a concept chip.
    `.../komet/claude/ui/BenefitRiskBlockRenderer.java:335-344,621-664`.
16. _lower is better_, _higher is better_ under a criterion; _gate: must be <word>_ under a gate.
    `.../benefitrisk/ValueTree.java:58-64`; `.../ui/BenefitRiskBlockRenderer.java:656-662`.
17. Problems shown in orange beneath the tree: _A value tree has one goal at its root._, _<name> does not say which way is better._
    `.../benefitrisk/ValueTree.java:103-105,124-126`; `.../ui/BenefitRiskBlockRenderer.java:341-343,611-619` (`#b5541a`).
18. Table words `alternative`, `row`, `arm`; arm values `mean`/`sd`/`n`, `count`/`of`, `low`/`likely`/`high`, `result`; `source`.
    `.../benefitrisk/EffectsTable.java:96-111,118-145`.
19. An arm starts with the alternative's identifier; a row is matched to a leaf by the leaf's `@id`.
    `.../benefitrisk/EffectsTable.java:101,105,107`; `.../benefitrisk/EffectsReading.java:100-104`.
20. A positive effect favors the first alternative.
    `.../benefitrisk/EffectsTable.java:31`; `.../benefitrisk/EffectsReading.java:95,163-169`.
21. A row for every criterion and gate, in the tree's order, a leaf with no row included; the arms then read _No evidence_.
    `.../benefitrisk/ValueTree.java:66-75,87-92`; `.../benefitrisk/EffectsReading.java:100-108,196-206`.
22. Rows stand under their domain's name; gates under _Gates, not traded_.
    `.../ui/BenefitRiskBlockRenderer.java:364-383`.
23. Columns _Criterion_, the two alternatives, _Effect (95% CI)_, _Favors_.
    `.../ui/BenefitRiskBlockRenderer.java:357`.
24. Hedges' g from two measured samples; from two counts an odds ratio with its logarithm divided by 1.81, only when each count is more than none and less than all.
    `.../benefitrisk/EffectsReading.java:151-159`; `.../benefitrisk/EffectSize.java:44-66`.
25. The sign is turned where lower is better.
    `.../benefitrisk/EffectsReading.java:163`; `.../benefitrisk/EffectSize.java:68-71`.
26. _Favors_: the alternative when the interval leaves out zero, _Not separated_ when not, _Not determinable_ with nothing to compute from (an elicited range is neither a sample nor a count).
    `.../benefitrisk/EffectsReading.java:160-169`; `.../benefitrisk/EffectSize.java:73-76`.
27. A gate's row: _Both pass_, _Neither passes_, _<name> does not pass_.
    `.../benefitrisk/EffectsReading.java:172-185`.
28. Tooltips: _Computed by Komet: Hedges' g_ (or _odds ratio divided by 1.81_) on an effect, _Source: <source>_ on an arm.
    `.../ui/BenefitRiskBlockRenderer.java:388-390,408-412`; `.../benefitrisk/EffectsReading.java:154,158`.
29. The counting sentence, e.g. _2 favor Strength classes, 1 favor Water exercise, 1 not separated, 1 with nothing to compute from._ (Komet writes _1 favor_ for one row, as it writes _1 tests_ in a decision tree.)
    `.../benefitrisk/EffectsReading.java:209-216`; `.../ui/BenefitRiskBlockRenderer.java:402`;
    `ike-komet-wsr/komet-claude-plugin/src/test/java/network/ike/komet/claude/benefitrisk/EffectsReadingTest.java:97`.
30. Orange beneath the table: no evidence for a leaf, a value with no source, a row with no leaf.
    `.../benefitrisk/EffectsReading.java:105-119`; `.../ui/BenefitRiskBlockRenderer.java:404,611-619`.
31. Rows are not weighed: no weights, value functions or net value anywhere in the benefit-risk code.
    `.../benefitrisk/` (all eight classes) and `.../ui/BenefitRiskBlockRenderer.java` searched for weight, valuation, swing: no match.
32. A forest plot has no content of its own and reads the table its `table=` names.
    `.../komet/claude/ui/DocumentBlockKinds.java:616-620`; `.../ui/BenefitRiskBlockRenderer.java:215-219`.
33. One line per criterion, gates not drawn, grouped under the domain's polarity, capitalized (_Favorable_, _Unfavorable_).
    `.../benefitrisk/ForestFigure.java:84-95`.
34. Square at the effect, line across the interval; filled when separated, hollow when not.
    `.../benefitrisk/ForestFigure.java:137-143`; `.../ui/BenefitRiskBlockRenderer.java:432-433`.
35. The effect in words beside each line, or _Nothing to compute from_.
    `.../benefitrisk/ForestFigure.java:94,143-145`.
36. _← Favors <second>_ and _Favors <first> →_ beneath the axis.
    `.../benefitrisk/ForestFigure.java:98,164-168`.
37. A table or plot draws once the named block has been drawn (it publishes itself when drawn, and the others redraw on that).
    `.../ui/BenefitRiskBlockRenderer.java:119-129,291-307`; `ike-komet-wsr/komet-claude-plugin/src/main/java/network/ike/komet/claude/ui/ProfileBlocks.java:296-301`.
38. _Waiting for the value tree this table names._ and _Waiting for the effects table this plot names._
    `.../ui/BenefitRiskBlockRenderer.java:321-323,331-333`.
39. A table that does not name exactly two alternatives also waits.
    `.../benefitrisk/EffectsReading.java:92-94`; `.../ui/BenefitRiskBlockRenderer.java:147-151,321`.
40. In the Page layout and a PDF each block prints as a figure; one with no figure (still waiting) prints as its text.
    `.../ui/BenefitRiskBlockRenderer.java:222-234`; `.../komet/claude/ui/DocumentBlockKinds.java:576-579`;
    `.../document/StructuredBlockKind.java:77-85`.

## Left out

- **Weighing** (swing weights, value functions across a range, named valuations on the valuation coordinate,
  net value per coordinate, sweeping a weight in the tornado): not built on main.
- **Sampling** (acceptability analysis, probabilistic sensitivity, value of information, seeded sampler): not built.
- **Decision methods and records** (method and record chronologies, binding inputs through the chip rail,
  CQL criteria, outcomes met / not met / not determinable, overrides as versions): not built in Komet. The
  starter set declares the seven patterns and three outcomes
  (`ike-starter-set/ike-terms/src/main/java/network/ike/foundation/ike/terms/DecisionMethodSet.java:56-120`),
  but no block kind, renderer or writer on main reads or writes them.
- **Value tree and effects table patterns** (`BenefitRiskSet.java:59-178`, composed at `IkeSource.java:224-227`):
  in the starter set since 12-12, but Komet's blocks write nothing to them (internal; the topic says only that
  nothing is written). `dev-block-notation-gap` still says they have no pattern; that is out of date.
- **Arms as ANF statements**, effects stated as two statements, the point kept apart from the interval, kinds of
  range as methods: design; Komet's arms hold their numbers inline.
- **Checks** of pre-specification by stamp order, measurability, non-redundancy and completeness: not built.
  Built and described: coverage, provenance, a row with no leaf, a criterion with no direction.
- **A benefit-risk skill for the Assistant**: not built (no such skill in `komet-claude-plugin/src/main/resources/network/ike/komet/claude/skills/`).
- **The documentation build's processors** for these blocks: not built (no match in `ike-docs`); outside Komet.
- **Findings blocks**: `[device-record]`, `[findings]` and `[findings-lookup]`, an arm's `finding=`, and a forest
  plot's `findings=` are built, but Komet labels them on screen a mock of an extension that is only proposed
  (`BenefitRiskBlockRenderer.java:490-492`). *Insert* no longer offers them (KEC, 2026-12-13; sibling
  `ike-komet-wsr꞉insert-menu-mocks`, not landed); a document that has one still shows it. The book leaves
  them out.
- The legend lines beneath the table and plot (_Limits are 95% confidence intervals …_), the gate row's
  _Not determinable_ when an arm is missing, an arm `result=not-applicable` passing a gate, the parse problems
  (_line N: …_): left out for length.
- PrOACT-URL, the worked example's numbers beyond the one sentence, interval semantics, backward compatibility,
  build order, decisions to settle, notes for the implementer: rationale, plan or internals.

## Not checked

1. The titles given to four cross-references are guesses, as those topics are not yet in the book:
   `komet-decision-blocks` [Decision tree blocks], `komet-calculator-blocks` [Calculator blocks],
   `komet-document-editing` [Editing a document], `komet-document-pages` [Pages and printing].
2. That the table and plot are drawn again after an edit of the tree is saved: the listeners are there
   (`ProfileBlocks.java:296-301`), but whether a saved edit rebuilds the tree's view, and so publishes, was not traced
   through the surface. The topic no longer states it.

## Figures

The sample is a general clinical choice, written for this book: two exercise programmes for a person with
knee pain (rule of 2026-12-13: decision support is shown in general terms, with no device and no approval in
it). It replaces an earlier sample. Every number is invented and the document
says so. It keeps every feature the topic teaches: a gate, two domains, measured samples, a count arm
(falls) and a low/likely/high arm (muscle soreness).

The pictures are taken by `figures/capture.sh benefit-risk-blocks` from `figures/samples/knee-exercise.adoc`.
To set them up by hand, from a fresh starter-set knowledge base:

1. Open an IKE Document card, as topic `komet-opening-a-document` describes.
2. Either save the text below as `knee-exercise.adoc` in a folder that is a git repository and choose
   *More › Open file…*, or choose *More › New Document*, then right-click and choose *Insert › Value tree*,
   replace the editor's text with the value tree block below and choose *Save*; do the same with
   *Insert › Effects table* and *Insert › Forest plot*.
3. Choose the *Reading* view. No licensed terminology is used. The concepts are not in the knowledge base,
   so each chip shows its name with a question mark.

```asciidoc
= Two exercise programmes for knee pain

A comparison of two exercise programmes for a person with knee pain.
Every number here is invented for the help pictures, and none of it is advice.

[value-tree, id=knee-choice]
----
goal: k:KneeProgramme[Choice of exercise programme] @id=kp-goal
  gate: k:HeartSafe[Safe with the person's heart condition] @id=kp-heart pass=safe
  domain: k:KneeFavorable[Favorable effects] @id=kp-favorable polarity=favorable
    criterion: k:PainReduction[Reduction in pain] @id=kp-pain better=higher
    criterion: k:WalkingDistance[Walking distance] @id=kp-walking better=higher
  domain: k:KneeUnfavorable[Unfavorable effects] @id=kp-unfavorable polarity=unfavorable
    criterion: k:Falls[Falls] @id=kp-falls better=lower
    criterion: k:SessionsMissed[Sessions missed] @id=kp-missed better=lower
    criterion: k:MuscleSoreness[Muscle soreness] @id=kp-soreness better=lower
----

[effects-table, id=knee-effects, tree=knee-choice]
----
alternative: k:StrengthClasses[Strength classes] @id=strength-classes
alternative: k:WaterExercise[Water exercise] @id=water-exercise
row: k:HeartSafe[] @id=kp-heart
  arm: strength-classes result=safe source=heart-check
  arm: water-exercise result=safe source=heart-check
row: k:PainReduction[] @id=kp-pain
  arm: strength-classes mean=2.4 sd=1.1 n=30 source=group-1
  arm: water-exercise mean=1.6 sd=1.2 n=30 source=group-1
row: k:WalkingDistance[] @id=kp-walking
  arm: strength-classes mean=410 sd=60 n=30 source=group-1
  arm: water-exercise mean=420 sd=65 n=30 source=group-1
row: k:Falls[] @id=kp-falls
  arm: strength-classes count=10 of=40 source=class-register
  arm: water-exercise count=2 of=40 source=class-register
row: k:SessionsMissed[] @id=kp-missed
  arm: strength-classes mean=2.0 sd=1.2 n=30 source=class-register
  arm: water-exercise mean=3.4 sd=1.4 n=30 source=class-register
row: k:MuscleSoreness[] @id=kp-soreness
  arm: strength-classes low=2 likely=3 high=5 source=physio-panel
  arm: water-exercise mean=1.5 sd=1.0 n=30 source=group-1
----

[forest-plot, table=knee-effects]
----
----
```

Read in Komet 26.1213.949 on 2026-12-13, with no orange problems:

| Row | Strength classes | Water exercise | Effect (95% CI) | Favors |
|---|---|---|---|---|
| Safe with the person's heart condition | Safe | Safe | Not an effect | Both pass |
| Reduction in pain | 2.4 (SD 1.1, n=30) | 1.6 (SD 1.2, n=30) | +0.69 (+0.17, +1.21) | Strength classes |
| Walking distance | 410 (SD 60, n=30) | 420 (SD 65, n=30) | −0.16 (−0.66, +0.35) | Not separated |
| Falls | 10 of 40 | 2 of 40 | −1.02 (−1.90, −0.14) | Water exercise |
| Sessions missed | 2.0 (SD 1.2, n=30) | 3.4 (SD 1.4, n=30) | +1.06 (+0.52, +1.60) | Strength classes |
| Muscle soreness | range 2 to 5, most likely 3 | 1.5 (SD 1.0, n=30) | None | Not determinable |

Checked by hand: pain, g = (2.4 − 1.6) / 1.15 × (1 − 3/(4·58 − 1)) = 0.69; falls, odds 10/30 against 2/38,
ln(6.33) = 1.85, / 1.81 = 1.02, turned negative since fewer falls is better and Strength classes has more.
Beneath the table: _2 favor Strength classes, 1 favor Water exercise, 1 not separated, 1 with nothing to
compute from._

### komet-benefit-risk-blocks-value-tree

- State: the document above in the Reading view.
- Take: the value tree block's drawing, the `VBox` with style class `.benefit-risk` that holds the heading
  _Value tree_ and the diagram `#value-tree` (`BenefitRiskBlockRenderer.java:294,339-340,642`).
- Caption: A value tree: one gate and two domains of criteria.
- Alt text: as in the topic: the goal Choice of exercise programme, the gate Safe with the person's heart
  condition marked must be safe, the domain Favorable effects with Reduction in pain and Walking distance,
  each marked higher is better, and the domain Unfavorable effects with Falls, Sessions missed and Muscle
  soreness, each marked lower is better.

### komet-benefit-risk-blocks-effects-table

- State: as above.
- Take: the effects table block's `.benefit-risk` box: heading _Effects table, Strength classes against Water
  exercise_, the grid `#effects-table`, the counting sentence and the legend
  (`BenefitRiskBlockRenderer.java:348,400-403`).
- Caption: The effects table Komet works out from the evidence.
- Alt text: as in the topic, with the rows of the table above.

### komet-benefit-risk-blocks-forest-plot

- State: as above.
- Take: the forest plot block's `.benefit-risk` box: heading _Forest plot of the effects table_, the plot
  `#forest-plot` and its caption (`BenefitRiskBlockRenderer.java:428-433`).
- Caption: The forest plot of the same table.
- Alt text: as in the topic: filled squares for Reduction in pain and Sessions missed (right of zero, toward
  _Favors Strength classes_) and Falls (left, toward _Favors Water exercise_), a hollow square for Walking
  distance, and _Nothing to compute from_ for Muscle soreness.
