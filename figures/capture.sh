#!/bin/zsh
# Take the figures of "Using Komet" from the Komet that figures/launch.sh started.
#
#   figures/capture.sh <figure name> ...      one or more figures
#   figures/capture.sh all                    every figure, in order
#   figures/capture.sh list                   the figure names
#
# Each figure sets up its own state, starting from a new journal where it needs
# one, and writes <name>.png into the topic library's images folder (or into
# FIGURES_OUT). Komet's version and the knowledge base the figures came from
# are recorded in figures/README.adoc; take them again when either changes.
set -u

HERE=${0:A:h}
D=$HERE/drive.sh
OUT=${FIGURES_OUT:-$HERE/../topics/src/docs/asciidoc/network.ike.guides/komet/images}
WORK=${FIGURES_WORK:-${TMPDIR:-/tmp}/komet-figures-capture}
mkdir -p $OUT $WORK

# ── helpers ──────────────────────────────────────────────────────────────────

# The index of the newest window whose title matches, as `windows` lists it.
window() {
    $D windows | grep -E "^[0-9]+: $1" | tail -1 | cut -d: -f1
}

# Wait until a window whose description matches the pattern is listed; print its index.
await_window() {
    local pattern=$1 tries=${2:-20} w
    for i in {1..$tries}; do
        w=$($D windows | grep -E "^[0-9]+: .*$pattern" | tail -1 | cut -d: -f1)
        [[ -n $w ]] && { print $w; return 0 }
        sleep 1
    done
    print -u2 "No window matching $pattern"
    return 1
}

# Wait until a node's text appears in a window.
await_text() {
    local w=$1 text=$2 tries=${3:-20}
    for i in {1..$tries}; do
        $D dump $w 80 | grep -qF -- "$text" && return 0
        sleep 1
    done
    print -u2 "No \"$text\" in window $w"
    return 1
}

# Wait until a label (any Labeled control) containing the text is in a window.
await_label() {
    local w=$1 text=$2 tries=${3:-20}
    for i in {1..$tries}; do
        [[ $($D find $w "$text") != "(none)" ]] && return 0
        sleep 1
    done
    print -u2 "No label \"$text\" in window $w"
    return 1
}

# A new, empty journal; prints its window index.
new_journal() {
    local before=$($D windows | grep -c "Stage 'Journal")
    $D fire $(window "Stage 'Landing Page'") '#newProjectJournalButton' >/dev/null
    for i in {1..20}; do
        (( $($D windows | grep -c "Stage 'Journal") > before )) && break
        sleep 1
    done
    window "Stage 'Journal"
}

# The position of a window, as "x y".
position() {
    $D windows | grep -E "^$1: " | sed -E 's/.* at ([0-9-]+),([0-9-]+)$/\1 \2/'
}

# The newest popup window (ContextMenu, PopOver, a dialog's Stage...) whose listing matches.
popup() {
    await_window "$1" ${2:-5}
}

# A popup's position relative to its owner window, as "x y" for composite.swift.
offset() {
    local w=(${(s: :)$(position $1)}) p=(${(s: :)$(position $2)})
    print $(( p[1] - w[1] )) $(( p[2] - w[2] ))
}

# A crop, "x y w h", around a node of a window and a popup open over it, with a margin
# (12 pixels unless given).
around() {
    local w=$1 sel=$2 p=$3 m=${4:-12}
    local n=(${(s: :)$($D nodes $w $sel | head -1 | sed -E 's/.*minX:([0-9.-]+), minY:([0-9.-]+).*width:([0-9.]+), height:([0-9.]+).*/\1 \2 \3 \4/')})
    local o=(${(s: :)$(offset $w $p)})
    local s=(${(s: :)$($D windows | grep -E "^$p: " | sed -E 's/.* ([0-9]+)x([0-9]+) at .*/\1 \2/')})
    local -i x0 y0 x1 y1    # integer: the fractions of a node's bounds are dropped
    (( x0 = (n[1] < o[1] ? n[1] : o[1]) - m, y0 = (n[2] < o[2] ? n[2] : o[2]) - m ))
    (( x1 = (n[1] + n[3] > o[1] + s[1] ? n[1] + n[3] : o[1] + s[1]) + m ))
    (( y1 = (n[2] + n[4] > o[2] + s[2] ? n[2] + n[4] : o[2] + s[2]) + m ))
    print $x0 $y0 $(( x1 - x0 )) $(( y1 - y0 ))
}

# Snap a window with the popups open over it, cropped; popups in the order they opened.
#   snap_with <window> <out.png> <x> <y> <w> <h> [<popup> ...]
snap_with() {
    local w=$1 out=$2; shift 2
    local crop=($1 $2 $3 $4); shift 4
    $D snap $w $WORK/window.png >/dev/null
    local args=() i=0
    (( $# )) && sleep 1    # a popup is drawn a moment after its window opens
    for p in "$@"; do
        (( i++ ))
        $D snap $p $WORK/popup-$i.png >/dev/null
        args+=($WORK/popup-$i.png $(offset $w $p))
    done
    swift $HERE/composite.swift $WORK/window.png $out crop $crop $args
}

# The sample documents, in a git repository of their own whose author is fictional.
# Annotations are commits in it, so a run of `all` starts it again.
samples() {
    local s=$WORK/samples
    [[ -d $s/.git ]] && { print $s; return 0 }
    mkdir -p $s
    cp $HERE/samples/*.adoc $s/
    git -C $s init -q -b main
    git -C $s config user.name "Robin Example"
    git -C $s config user.email "robin@example.org"
    git -C $s config commit.gpgsign false
    git -C $s config tag.gpgsign false
    (cd $s && git add -- *.adoc && git commit -q -m "Sample documents for the help pictures")
    print $s
}

# A journal kept for later figures of the same run, named in a file of the work folder
# (a figure runs in a subshell, so a variable would not keep it). Prints its index if
# that window is still a journal.
kept_journal() {
    local f=$WORK/journal-$1 w
    [[ -f $f ]] || return 1
    w=$(<$f)
    $D windows | grep -qE "^$w: Stage 'Journal" && { print $w; return 0 }
    return 1
}

# Widen a new IKE Document card to 991 by 771. The card's edges are 12-pixel Line handles;
# other lines of the journal may come before them, so they are found by their shape: the
# right edge is the tall thin line furthest right, the bottom edge the wide flat line lowest
# down. Each is dragged by multiples of its 12 pixels.
widen_card() {
    local j=$1 lines right bottom
    lines=$($D nodes $j 'Line')
    right=$(print -r -- $lines | awk -F'minX:|, minY:|, width:|, height:|, depth' \
        '$4+0 < 13 && $5+0 > 300 && (i == "" || $2+0 > best) { best = $2+0; i = $1+0 } END { print i }')
    bottom=$(print -r -- $lines | awk -F'minX:|, minY:|, width:|, height:|, depth' \
        '$5+0 < 13 && $4+0 > 300 && (i == "" || $3+0 > best) { best = $3+0; i = $1+0 } END { print i }')
    [[ -n $right && -n $bottom ]] || { print -u2 "No card edges in window $j"; return 1 }
    $D drag $j "Line@$right" 0.5 0.3 25.5 0.3 >/dev/null; sleep 1
    $D drag $j "Line@$bottom" 0.5 0.5 0.5 -22.8 >/dev/null; sleep 1
}

# A journal with an IKE Document card, at the card's own width or widened ("wide": 991 by 771).
# Reuses the one made earlier for the same width; prints its window index.
doc_journal() {
    local width=${1:-default} j
    kept_journal doc-$width && return 0
    j=$(new_journal)
    $D menu $j '#addButton' 'IKE Document' >/dev/null
    await_text $j 'stampedDocumentReadingView' >/dev/null || return 1
    [[ $width == wide ]] && { widen_card $j || return 1 }
    print $j > $WORK/journal-doc-$width
    print $j
}

# Open a sample document on the journal's card and show it in the Reading view.
doc_open() {
    local j=$1 file=$(samples)/$2
    $D doc-open $file >/dev/null
    sleep 6
    $D fire $j '#stampedDocumentReadingView' >/dev/null
    sleep 3
}

# Open a sample document in the Page layout view, once the pages have settled.
doc_pages() {
    local j=$1
    doc_open $j $2
    $D fire $j '#stampedDocumentPageLayoutView' >/dev/null
    for i in {1..15}; do
        sleep 2
        $D find $j 'settling' | grep -q hidden && break
    done
}

# Right-click a block of the document; prints the context menu's window index.
block_menu() {
    local j=$1 block=$2
    $D context $j ".doc-prose-block@$block" >/dev/null
    popup ContextMenu
}

# Write an annotation on a block: Affirm…, Refute… or Comment…, with an optional note.
#   annotate <journal> <block> <selection i o i o> <kind> [note]
annotate() {
    local j=$1 block=$2 sel=$3 kind=$4 note=${5:-}
    $D rta-select $j ".doc-prose-block@$block" ${(s: :)sel} >/dev/null
    local m=$(block_menu $j $block) || return 1
    $D click $m "text=$kind" >/dev/null
    sleep 2
    if [[ -n $note ]]; then
        $D text $j '#stampedDocumentNoteText' "$note" >/dev/null
        $D key $j ENTER >/dev/null
    fi
    sleep 3
}

# Throw away a document's pending edits (a value tried in a chart becomes one when its panel closes).
doc_discard() {
    local j=$1
    $D fire $j '#stampedDocumentDiscard' >/dev/null
    popup 'Discard Edits' 5 >/dev/null || return 1
    $D dialog Discard >/dev/null
    sleep 3
}

# ── figures ──────────────────────────────────────────────────────────────────

fig_getting_started_landing() {
    $D snap $(window "Stage 'Landing Page'") $OUT/getting-started-landing.png
}

fig_getting_started_new_menu() {
    local j=$(new_journal)
    $D click $j '#addButton' >/dev/null
    local m=$(await_window "ContextMenu") || return 1
    $D snap $j $WORK/journal.png
    $D snap $m $WORK/menu.png
    local jp=(${(s: :)$(position $j)}) mp=(${(s: :)$(position $m)})
    $D key $m ESCAPE >/dev/null
    swift $HERE/composite.swift $WORK/journal.png $OUT/getting-started-new-menu.png crop 0 0 790 490 \
        $WORK/menu.png $(( mp[1] - jp[1] )) $(( mp[2] - jp[2] ))
}

# A concept set: the descendants of Status, which the starter set gives five.
concept_set_status() {
    local j=$(new_journal)
    $D menu $j '#addButton' 'Concept Set Specification' >/dev/null
    await_text $j 'Next: search for the concept of clause 1.' || return 1
    $D text $j '.concept-text-field@0' 'Status' >/dev/null
    local s=$(await_window "AutoCompletePopup") || return 1
    sleep 1
    $D click $s '.auto-suggest-node@0' >/dev/null
    await_text $j 'Next: add a clause' || return 1
    $D click $j '.ec-operator@0' >/dev/null
    sleep 1
    $D click $j 'text=Descendant of' >/dev/null
    await_text $j '5 members' || return 1
    print $j
}

fig_concept_sets_outline() {
    local j=$(concept_set_status) || return 1
    $D snap-node $j '.concept-set-specification-area^2' $OUT/concept-sets-outline.png
    $D fire $j '.ec-show-selection' >/dev/null
    sleep 2
    $D snap-node $j '.concept-set-specification-area^2' $OUT/concept-sets-members.png
}

# The Insert submenu of the title line's right-click menu. The submenu is longer than a screen
# 900 high leaves room for under Insert, where Komet moves it up to end at the screen's foot:
# take this figure on a taller screen (KOMET_FIGURES_GEOMETRY=1440x1080-32), where the submenu
# opens beside Insert. The picture reaches the submenu's right edge and its foot, shadow
# included, and never past the journal window.
fig_document_editing_insert_menu() {
    local j=$(doc_journal default) || return 1
    doc_open $j clinic-notes.adoc
    $D rta-select $j '.doc-prose-block@1' 0 0 0 0 >/dev/null
    local m=$(block_menu $j 0) || return 1
    $D hover $m 'text=Insert' >/dev/null
    sleep 1
    local s=$($D windows | grep -E "^[0-9]+: ContextMenu" | tail -1 | cut -d: -f1)
    local o=(${(s: :)$(offset $j $s)})
    local size=(${(s: :)$($D windows | grep -E "^$s: " | sed -E 's/.* ([0-9]+)x([0-9]+) at .*/\1 \2/')})
    local win=(${(s: :)$($D windows | grep -E "^$j: " | sed -E 's/.* ([0-9]+)x([0-9]+) at .*/\1 \2/')})
    local -i right=$(( o[1] + size[1] )) foot=$(( o[2] + size[2] ))
    (( right < 756 )) && right=756    # the card, 672 wide from 80, and its edge
    (( right > win[1] )) && right=$win[1]
    (( foot > win[2] )) && foot=$win[2]
    snap_with $j $OUT/document-editing-insert-menu.png 80 60 $(( right - 80 )) $(( foot - 60 )) $m $s
    $D key $s ESCAPE >/dev/null; $D key $m ESCAPE >/dev/null
}

# A paragraph inserted after the first one, open for editing; cancelled afterwards.
fig_document_editing_new_paragraph() {
    local j=$(doc_journal default) || return 1
    doc_open $j clinic-notes.adoc
    local m=$(block_menu $j 1) || return 1
    $D hover $m 'text=Insert' >/dev/null
    sleep 1
    local s=$($D windows | grep -E "^[0-9]+: ContextMenu" | tail -1 | cut -d: -f1)
    $D click $s 'text=Paragraph' >/dev/null
    sleep 3
    snap_with $j $OUT/document-editing-new-paragraph.png 80 62 668 310
    $D fire $j 'text=Cancel' >/dev/null
}

fig_document_tables_reading() {
    local j=$(doc_journal default) || return 1
    doc_open $j clinic-hours.adoc
    $D rta-select $j '.doc-prose-block@1' 0 0 0 0 >/dev/null
    snap_with $j $OUT/document-tables-reading.png 80 62 668 390
}

fig_benefit_risk_blocks() {
    local j=$(doc_journal default) || return 1
    doc_open $j knee-exercise.adoc
    sleep 3
    $D snap-node $j '.benefit-risk@0' $OUT/benefit-risk-blocks-value-tree.png
    $D snap-node $j '.benefit-risk@1' $OUT/benefit-risk-blocks-effects-table.png
    $D snap-node $j '.benefit-risk@2' $OUT/benefit-risk-blocks-forest-plot.png
}

# A comment being written in the margin; Esc throws it away.
fig_document_annotations_margin_note() {
    local j=$(doc_journal default) || return 1
    doc_open $j review-notes.adoc
    $D rta-select $j '.doc-prose-block@2' 0 0 1 20 >/dev/null
    local m=$(block_menu $j 2) || return 1
    $D click $m 'text=Comment…' >/dev/null
    sleep 2
    $D text $j '#stampedDocumentNoteText' 'Say which version this applies to.' >/dev/null
    sleep 1
    snap_with $j $OUT/document-annotations-margin-note.png 80 62 668 430
    $D key $j ESCAPE >/dev/null
}

# An affirmed, a refuted and a commented block, on the widened card (two marks on a
# block are cut to "…" on a card of the default width), then the Retract dialog.
fig_document_annotations_marks() {
    local j=$(doc_journal wide) || return 1
    doc_open $j review-notes.adoc
    annotate $j 1 '0 0 0 500' 'Affirm…'
    annotate $j 2 '0 64 0 100' 'Refute…' 'This step is out of order.'
    annotate $j 3 '0 0 0 500' 'Comment…' 'Check the wording.'
    $D rta-select $j '.doc-prose-block@3' 0 0 0 0 >/dev/null
    $D hover $j '.workspace' >/dev/null
    sleep 1
    snap_with $j $OUT/document-annotations-marks.png 84 66 960 352
    # Retract the affirmation, up to the dialog, then cancel it
    $D rta-select $j '.doc-prose-block@1' 0 0 0 30 >/dev/null
    local m=$(block_menu $j 1) || return 1
    $D click $m 'text=Retract…' >/dev/null
    local r=$(popup 'Retract Annotation' 10) || return 1
    $D text $r '.text-area' 'Affirmed too soon.' >/dev/null
    sleep 1
    $D snap $r $WORK/retract.png >/dev/null
    swift $HERE/composite.swift $WORK/retract.png $OUT/document-annotations-retract.png crop 11 11 1059 364
    $D fire $r 'text=Cancel' >/dev/null
}

# The break between pages 2 and 3, with page 3's running head.
fig_document_pages_page_layout() {
    local j=$(doc_journal wide) || return 1
    doc_pages $j going-home.adoc
    $D scroll $j '.scroll-pane@2' 0.73 >/dev/null
    sleep 2
    snap_with $j $OUT/document-pages-page-layout.png 84 66 960 744
}

fig_document_pages_title_page() {
    local j=$(doc_journal wide) || return 1
    doc_pages $j choosing.adoc
    $D scroll $j '.scroll-pane@2' 0 >/dev/null
    sleep 2
    snap_with $j $OUT/document-pages-title-page.png 84 66 960 744
    $D fire $j '#stampedDocumentReadingView' >/dev/null
}

# The decision tree, its tornado chart with Set a value open, and the decision point's peek.
fig_decision_blocks() {
    local j=$(doc_journal wide) || return 1
    doc_open $j test-before-treating.adoc
    sleep 2
    $D snap-node $j '.decision-tree' $OUT/decision-blocks-tree.png
    # The decision point as a complex concept: the tree's root, with the document at its top
    $D scroll $j '.scroll-pane@1' 0 >/dev/null
    sleep 2
    $D click $j '#complex-concept-chip .koncept-complex' >/dev/null
    local p=$(popup PopOver) || return 1
    sleep 2    # the peek is drawn a moment after its window opens
    local y=$(offset $j $p | cut -d' ' -f2)
    snap_with $j $OUT/decision-blocks-decision-point.png 84 $(( y - 67 )) 800 262 $p
    $D close $p >/dev/null
    sleep 1
    # Try a value for the chance the sore throat is bacterial (the fourth bar's name: a
    # bar's name is every fourth label after the axis, from the fifth). Closing the panel
    # makes it a pending edit, discarded after, so this comes last: a discard leaves
    # "An earlier edit can be restored" on the card.
    $D scroll $j '.scroll-pane@1' 1.0 >/dev/null
    sleep 2
    $D click $j '#tornado-chart .label@17' >/dev/null
    p=$(popup PopOver) || return 1
    await_label $p 'sore throat is bacterial' 3 || return 1
    $D slider $p '.slider' 0.3 >/dev/null
    sleep 3
    # The crop takes in the line under the chart that gives the tried value's answer
    local c=(${(s: :)$(around $j '#tornado-chart' $p 6)})
    snap_with $j $OUT/decision-blocks-tornado.png $c[1] $c[2] $c[3] $(( c[4] + 20 )) $p
    # Esc does not close a PopOver here; a close request does, and saves the value
    $D close $p >/dev/null
    await_label $j 'line edited' 30 || return 1
    doc_discard $j || return 1
}

# The calculator and a calculation with an input missing; a value tried; the tried
# value kept as an assumption (a click outside the panel keeps it).
fig_calculator_blocks() {
    local j=$(doc_journal wide) || return 1
    doc_open $j calculator-example.adoc
    $D rta-select $j '.doc-prose-block@0' 0 0 0 0 >/dev/null
    snap_with $j $OUT/calculator-blocks-cards.png 240 276 650 364
    $D click $j '#calculator-tornado .label@0' >/dev/null
    local p=$(popup PopOver) || return 1
    $D text $p '#measure-control-value' '0' >/dev/null
    $D key $p ENTER >/dev/null
    sleep 3
    snap_with $j $OUT/calculator-blocks-set-a-value.png 240 390 650 398 $p
    $D click $j '.calculator-method' >/dev/null
    sleep 3
    $D snap-node $j '.calculator-record' $OUT/calculator-blocks-what-if.png
}

# A concept found with Nextgen Search and opened with Populate concept.
concept_window() {
    kept_journal concept && return 0
    local j=$(new_journal)
    $D fire $j '#nextGenSearchToggleButton' >/dev/null
    sleep 2
    $D text $j '#searchField' 'Decision tree' >/dev/null
    $D fire $j '#searchField' >/dev/null
    await_label $j '5 matching descriptions' 30 || return 1
    $D context $j '#searchEntryContainer' >/dev/null
    local m=$(popup ContextMenu) || return 1
    $D click $m 'text=Populate concept' >/dev/null
    await_label $j 'Komet ID' || return 1
    sleep 2
    print $j > $WORK/journal-concept
    print $j
}

# Decision tree in the standard Concept window, beside the search that found it.
fig_getting_started_concept_window() {
    local j
    j=$(standard_concept 'Decision tree') || return 1
    $D fire $j '#nextGenSearchToggleButton' >/dev/null
    await_label $j 'matching description' 30 || return 1
    sleep 2                                               # the canvas moves aside for the tray
    local r=$($D nodes $j '#detailsOuterBorderPane' | sed -E 's/.*maxX:([0-9]+).*/\1/')
    snap_with $j $OUT/getting-started-concept-window.png 0 0 $(( r + 16 )) 760
}

# The concept window's identicon: the 44-pixel one (the search results' are 20).
identicon() {
    $D nodes $1 '#identiconImageView' | grep 'width:44' | head -1 | cut -d: -f1
}

# Discard every unpublished change, if there are any, from the open tray.
discard_all() {
    local j=$1
    $D fire $j 'text=Discard all' >/dev/null
    if popup 'Discard all changes' 5 >/dev/null 2>&1; then
        $D dialog OK >/dev/null
        sleep 3
    fi
}

# The identicon menu, then an inactivation in the Unpublished changes tray, discarded after.
fig_actions() {
    local j=$(concept_window) || return 1
    local i=$(identicon $j)
    $D context $j "#identiconImageView@$i" >/dev/null
    local m=$(popup ContextMenu) || return 1
    snap_with $j $OUT/actions-identicon-menu.png 440 56 700 420 $m
    $D key $m ESCAPE >/dev/null
    # other figures' documents leave local changes; clear them so the tray shows one
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    sleep 2
    discard_all $j
    i=$(identicon $j)    # the search results' identicons left with their tray
    $D context $j "#identiconImageView@$i" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Inactivate component' >/dev/null
    await_label $j 'Inactivated' || return 1
    snap_with $j $OUT/actions-unpublished-inactivated.png 56 40 1080 860
    discard_all $j
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
}

# ── The building blocks ──────────────────────────────────────────────────────

# A concept in the standard Concept window, in a new journal; prints the journal's index.
# A double-click opens that window, and the driver cannot double-click, so: open the
# concept's first search result in the classic window (Populate concept), inactivate it,
# open it from its row in the Unpublished changes tray (which opens the standard window),
# discard the inactivation, and close the classic window. Nothing is left changed.
#   standard_concept <search text> [<result number, from 0>]
standard_concept() {
    local j=$(new_journal) m i r n=${2:-0}
    $D fire $j '#nextGenSearchToggleButton' >/dev/null
    sleep 2
    $D text $j '#searchField' "$1" >/dev/null
    $D fire $j '#searchField' >/dev/null
    await_label $j 'matching description' 30 || return 1
    $D context $j "#searchEntryContainer@$n" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Populate concept' >/dev/null
    await_label $j 'Komet ID' || return 1
    sleep 2
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    sleep 2
    i=$(identicon $j)
    $D context $j "#identiconImageView@$i" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Inactivate component' >/dev/null
    await_label $j 'Inactivated' || return 1
    r=$($D nodes $j '.row-menu-button' | tail -1 | cut -d: -f1)
    $D click $j ".row-menu-button@$r" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Open' >/dev/null
    await_label $j 'not published yet' || return 1
    discard_all $j
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    $D fire $j '#closeConceptButton' >/dev/null
    sleep 2
    print $j
}

# The standard Concept window's picture, whatever part of it lies past the screen.
concept_snap() {
    $D snap-node $1 '#detailsOuterBorderPane' $2 >/dev/null
}

# Decision tree: its window, its STAMP and a description's fields.
fig_building_blocks_decision_tree() {
    local j=$(standard_concept 'Decision tree') || return 1
    concept_snap $j $OUT/concepts-concept-window.png
    swift $HERE/composite.swift $OUT/concepts-concept-window.png $OUT/stamps-concept-stamp.png crop 22 48 672 158
    $D click $j '.add-pencil-button' >/dev/null
    local m=$(popup SectionEditPopup) || return 1
    $D click $m 'text=Decision tree in Description Pattern' >/dev/null
    await_label $j 'Pattern Fields' || return 1
    concept_snap $j $OUT/concepts-description-fields.png
    $D fire $j "$(cancel_button $j)" >/dev/null
    sleep 2
}

# A concept's versions: the classic concept window's HISTORY, which lists them (the standard
# window's HISTORY tab shows nothing yet).
fig_stamps_history() {
    local j=$(concept_window) || return 1
    $D fire $j '#propertiesToggleButton' >/dev/null
    sleep 3
    $D fire $j '#historyButton' >/dev/null
    sleep 3
    $D snap-node $j '#detailsOuterBorderPane' $OUT/stamps-history.png >/dev/null
    $D fire $j '#propertiesToggleButton' >/dev/null
}

# English language's identifiers, at the top of its window: three UUIDs.
fig_concepts_identifiers() {
    local j=$(standard_concept 'English language') || return 1
    concept_snap $j $WORK/english.png
    swift $HERE/composite.swift $WORK/english.png $OUT/concepts-identifiers.png crop 22 48 672 158
}

# Author's two definitions, in its window's Axiom section. Three concepts are named Author:
# this one, the fifth result, is the model concept that is part of a STAMP.
fig_definitions_author() {
    local j=$(standard_concept 'Author' 4) || return 1
    $D snap-node $j '.pattern-titled-pane@1' $OUT/definitions-author.png >/dev/null
}

# Part of's definitions, with Role type's own definition open beneath its chip and kept open.
# The chips are in order: inferred Part of, Role type; stated Part of, Role type, Transitive Feature.
fig_definitions_part_of() {
    local j=$(standard_concept 'Part of') || return 1
    local b=(${(s: :)$($D nodes $j '.pattern-titled-pane' | sed -n 2p | sed -E 's/.*minX:([0-9.]+), minY:([0-9.]+),.*width:([0-9.]+),.*/\1 \2 \3/')})
    $D set-hover $j '.component-item@3' true >/dev/null
    local p=$(popup PopOver) || return 1
    $D fire $p '.ditree-peek-pin-button' >/dev/null
    $D set-hover $j '.component-item@3' false >/dev/null
    snap_with $j $OUT/definitions-part-of.png ${b[1]%.*} ${b[2]%.*} ${b[3]%.*} 440 $p
    $D fire $p '.ditree-peek-close-button' >/dev/null
}

# The Reasoner tray after a run on the starter set. Its run notification closes the tray,
# so the tray is opened again for the picture.
fig_definitions_reasoner_results() {
    local j=$(new_journal) m b
    $D fire $j '#reasonerToggleButton' >/dev/null
    await_label $j 'Reasoner Results' || return 1
    # the menu beside "Reasoner", at the tray's upper left
    b=$($D nodes $j '.menu-button' | awk '/^[0-9]+: MenuButton / && /minX:5[0-9]\./ && /minY:6[0-9]\./ {print $1; exit}' | tr -d :)
    $D click $j ".menu-button@$b" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Run reasoner' >/dev/null
    await_label $j 'Reasoner run complete' 300 || return 1
    for m in $($D windows | awk '/NotificationPopup/ {print $1}' | tr -d :); do
        $D fire $m '#closeProgressButton' >/dev/null
    done
    $D find $j 'Concept set size' | grep -q 'Concept set size' || $D fire $j '#reasonerToggleButton' >/dev/null
    await_label $j 'Inferred changes' || return 1
    snap_with $j $OUT/definitions-reasoner-results.png 56 40 520 268
}

# A semantic in the standard Semantic window, and its pattern in the standard Pattern window,
# with the pattern's instances listed. A double-click opens either, so: change a name of
# Decision tree in its Concept window's form, open the changed description from its row in
# the Unpublished changes tray (the standard Semantic window), discard the change, and open
# the pattern from the Semantic window's Pattern: link. Nothing is left changed.
fig_patterns_and_semantics_windows() {
    local j m t s
    j=$(standard_concept 'Decision tree') || return 1
    $D click $j '.add-pencil-button' >/dev/null
    m=$(popup SectionEditPopup) || return 1
    $D click $m 'text=Decision tree in Description Pattern' >/dev/null
    await_label $j 'Pattern Fields' || return 1
    t=$($D nodes $j '.text-field' | awk '/minX:9[0-9][0-9]\./ {print $1; exit}' | tr -d :)
    $D text $j ".text-field@$t" 'decision tree' >/dev/null
    $D fire $j 'text=Submit' >/dev/null
    sleep 3
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    await_label $j 'Unpublished changes' || return 1
    $D click $j '.group-caret-hit-area@0' >/dev/null      # the Decision tree row, nearest the foot
    sleep 2
    $D click $j '.row-menu-button@0' >/dev/null           # its description, beneath it
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Open' >/dev/null
    await_label $j 'Semantic Details' || return 1
    discard_all $j
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    sleep 2
    # the windows in order of opening: the Concept window, then the Semantic window
    $D snap-node $j '#detailsOuterBorderPane@1' $OUT/patterns-and-semantics-semantic-window.png >/dev/null
    s=$($D nodes $j '.hyperlink' | awk '/width:117\./ {print $1; exit}' | tr -d :)
    $D fire $j ".hyperlink@$s" >/dev/null                 # Pattern: Description Pattern
    await_label $j 'Pattern Definition' || return 1
    sleep 2
    $D fire $j '.properties-toggle-button@2' >/dev/null
    sleep 3
    $D click $j 'text=INSTANCES' >/dev/null
    sleep 5
    $D snap-node $j '#detailsOuterBorderPane@2' $OUT/patterns-and-semantics-pattern-window.png >/dev/null
}

# A Concept window whose own view reads the Sandbox path: its crosshair turns orange, and its
# View Options mark the PATH pane and offer to revert it. The window is reverted afterwards.
fig_views_changed_window() {
    local j p x
    j=$(standard_concept 'Decision tree') || return 1
    $D click $j '.coordinate@1' >/dev/null                 # the window's crosshair
    p=$(popup FilterOptionsPopup) || return 1
    $D click $p 'text=PATH' >/dev/null
    sleep 1
    $D click $p 'text=Sandbox path' >/dev/null
    $D fire $p 'text=APPLY' >/dev/null
    sleep 3
    x=$($D nodes $j '#detailsOuterBorderPane' | sed -E 's/.*minX:([0-9]+).*/\1/')
    snap_with $j $OUT/views-changed-window.png $(( x - 2 )) 40 $(( 950 + 326 - x )) 792 $p
    $D click $p '.revert-all-pane' >/dev/null
    $D fire $p 'text=APPLY' >/dev/null
    $D click $p '.icon.close' >/dev/null
}

# The older Navigator tray's menu, opened to Coordinates › Stamp filter.
fig_views_coordinates_menu() {
    local j m1 m2 m3 n
    j=$(new_journal)
    $D fire $j '#conceptNavigatorToggleButton' >/dev/null
    sleep 4
    n=$(( $($D nodes $j '#navigationMenuButton' | wc -l) - 1 ))   # the tray's, the last one
    $D click $j "#navigationMenuButton@$n" >/dev/null
    m1=$(popup ContextMenu) || return 1
    $D hover $m1 '#navigationCoordinateMenu' >/dev/null
    sleep 2                                               # each submenu is a new ContextMenu
    m2=$(popup ContextMenu) || return 1
    $D hover $m2 '.menu-item@1' >/dev/null                 # Stamp filter
    sleep 2
    m3=$(popup ContextMenu) || return 1
    snap_with $j $OUT/views-coordinates-menu.png 44 36 716 430 $m1 $m2 $m3
    for m in $m3 $m2 $m1; do $D key $m ESCAPE >/dev/null 2>&1; done
}

# The journal's View Options, with PATH open and the Sandbox path chosen but not applied.
fig_views_view_options() {
    local j p
    j=$(new_journal)
    $D click $j '#coordinatesMenuButton' >/dev/null
    p=$(popup FilterOptionsPopup) || return 1
    $D click $p 'text=PATH' >/dev/null
    sleep 1
    $D click $p 'text=Sandbox path' >/dev/null
    await_label $p 'pending change' || return 1
    $D snap $p $OUT/views-view-options.png >/dev/null
    $D click $p 'text=REVERT' >/dev/null
    $D click $p '.icon.close' >/dev/null
}

# The Nextgen Navigator searched for Directed tree, its row pointed at; then its other parents;
# then the navigator's View Options.
fig_navigation_tree() {
    local j t
    j=$(new_journal)
    $D fire $j '#navigatorToggleButton' >/dev/null
    sleep 3
    $D text $j '.text-field@1' 'Directed tree' >/dev/null      # the navigator's search field
    $D fire $j '.text-field@1' >/dev/null
    sleep 4
    $D set-hover $j '.search-result' true >/dev/null
    sleep 4
    snap_with $j $OUT/navigation-tree.png 56 40 370 520
    $D set-hover $j '.search-result' false >/dev/null
    # Directed tree's View alternate parents button: the tree buttons in scene order, hidden ones counted
    t=$($D dump $j 90 | awk '/concept-label "/ {match($0, /"[^"]*"/); lab = substr($0, RSTART, RLENGTH)}
        /StackPane .region.tree/ {if (lab == "\"Directed tree\"" && $0 !~ /hidden/) {print n; exit}; n++}')
    $D click $j ".region.tree@$t" >/dev/null
    sleep 3
    $D click $j '.lineage-label' >/dev/null
    sleep 3
    snap_with $j $OUT/navigation-alternate-parents.png 56 322 370 226
    # The navigator's View Options, with NAVIGATOR open and the stated hierarchy chosen. The choice
    # leaves APPLY and REVERT unavailable, so the inferred hierarchy is chosen again afterwards.
    local p
    $D click $j '.filter-region' >/dev/null
    sleep 2
    p=$(popup FilterOptionsPopup) || return 1
    $D click $p 'text=NAVIGATOR' >/dev/null
    sleep 1
    $D click $p 'text=Stated Navigation Pattern' >/dev/null
    sleep 2
    snap_with $j $OUT/navigation-view-options.png 0 0 756 480 $p
    $D click $p 'text=Inferred Navigation Pattern' >/dev/null
    $D click $p '.icon.close' >/dev/null
}

# The Patterns navigator narrowed to the semantics about Decision tree.
fig_patterns_and_semantics_navigator() {
    local j m
    j=$(new_journal)
    $D fire $j '#navigatorToggleButton' >/dev/null      # Patterns is a list of the Nextgen Navigator
    sleep 3
    $D fire $j '#patternsToggleButton' >/dev/null
    sleep 4
    $D text $j '.auto-complete-text-field' 'Decision tree' >/dev/null
    sleep 4
    m=$(popup AutoCompletePopup) || return 1              # the suggestions
    $D click $m '.auto-suggest-node' >/dev/null
    sleep 4
    snap_with $j $OUT/patterns-and-semantics-navigator.png 56 40 370 592
    $D windows | grep -q AutoCompletePopup && $D key $m ESCAPE >/dev/null 2>&1
}

# The Unpublished changes tray after Decision tree is inactivated, with its row's menu open.
fig_stamps_unpublished() {
    local j i m r
    j=$(concept_window) || return 1
    # open the tray, unless a figure before left it open
    $D texts $j 'Edits saved in windows' | grep -q 'shown=true' || $D fire $j '#unpublishedChangesToggleButton' >/dev/null
    sleep 2
    discard_all $j
    i=$(identicon $j)
    $D context $j "#identiconImageView@$i" >/dev/null
    m=$(popup ContextMenu) || return 1
    $D click $m 'text=Inactivate component' >/dev/null
    await_label $j 'Inactivated' || return 1
    r=$($D nodes $j '.row-menu-button' | head -1 | cut -d: -f1)   # the component's row, nearest the foot
    $D click $j ".row-menu-button@$r" >/dev/null
    m=$(popup ContextMenu) || return 1
    snap_with $j $OUT/stamps-unpublished.png 56 40 520 860 $m
    $D key $m ESCAPE >/dev/null 2>&1
    discard_all $j
    $D fire $j '#unpublishedChangesToggleButton' >/dev/null
}

# The Cancel button of a window's form, as a selector.
cancel_button() {
    local i=$($D nodes $1 '.button' | awk '/width:6[0-9]/ && /minY:8[0-9][0-9]/ {print $1; exit}' | tr -d :)
    print ".button@$i"
}

FIGURES=(
    getting_started_landing
    getting_started_new_menu
    concept_sets_outline
    document_editing_insert_menu
    document_editing_new_paragraph
    document_tables_reading
    benefit_risk_blocks
    document_annotations_margin_note
    document_annotations_marks
    document_pages_page_layout
    document_pages_title_page
    decision_blocks
    calculator_blocks
    getting_started_concept_window
    actions
    building_blocks_decision_tree
    concepts_identifiers
    patterns_and_semantics_navigator
    patterns_and_semantics_windows
    stamps_history
    stamps_unpublished
    views_view_options
    views_changed_window
    views_coordinates_menu
    definitions_author
    definitions_part_of
    navigation_tree
    definitions_reasoner_results
)

# ── main ─────────────────────────────────────────────────────────────────────

case ${1:-list} in
    list) print -l ${FIGURES//_/-} ;;
    all) rm -rf $WORK/samples $WORK/journal-*
         for f in $FIGURES; do print "== $f"; fig_$f; done ;;
    *) for f in "$@"; do print "== $f"; fig_${f//-/_}; done ;;
esac
