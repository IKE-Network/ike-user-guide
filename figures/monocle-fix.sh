#!/bin/zsh
# Compile the one Monocle class that JavaFX 27 needs changed, into <work>/monocle-fix.
#
#   figures/monocle-fix.sh <work folder>
#
# The Monocle headless platform (openjfx-monocle 21.0.2-jpms) predates three
# abstract methods of JavaFX 27's com.sun.glass.ui.Application:
# _supportsExtendedWindows(), _showDocument(String) and the two-argument
# _getKeyCodeForChar(char, int). Komet calls the first when it opens a journal
# window, so without this class a journal fails to open with AbstractMethodError.
# launch.sh puts the folder ahead of the Monocle jar on the patch of
# javafx.graphics. It is compiled with the released Komet's own javac.
set -eu
WORK=${1:?usage: monocle-fix.sh <work folder>}
I=$WORK/komet
M=${MONOCLE_DIR:-$HOME/.m2/repository/one/jpro/platform/jpms/openjfx-monocle/21.0.2-jpms}
F=com/sun/glass/ui/monocle/MonocleApplication.java

[[ -f $WORK/monocle-fix/com/sun/glass/ui/monocle/MonocleApplication.class ]] && exit 0
rm -rf $WORK/monosrc $WORK/monoclasses
mkdir -p $WORK/monosrc $WORK/monoclasses $WORK/monocle-fix
(cd $WORK/monoclasses && unzip -o -q $M/openjfx-monocle-21.0.2-jpms.jar -x 'module-info.class' 'META-INF/*')
(cd $WORK/monosrc && unzip -o -q $M/openjfx-monocle-21.0.2-jpms-sources.jar $F)

perl -0pi -e 's/protected int _getKeyCodeForChar\(char c\) \{/protected int _getKeyCodeForChar(char c, int hint) {/' $WORK/monosrc/$F
perl -0pi -e 's/\}\s*\z/
    \@Override
    protected boolean _supportsExtendedWindows() {
        return false;
    }

    \@Override
    protected void _showDocument(String uri) {
    }
}
/' $WORK/monosrc/$F

$I/bin/javac --patch-module javafx.graphics=$WORK/monoclasses:$WORK/monosrc \
    -d $WORK/monocle-fix $WORK/monosrc/$F
print "Compiled $WORK/monocle-fix"
