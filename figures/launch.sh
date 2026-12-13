#!/bin/zsh
# Start a Komet with no window on the screen, for taking this book's figures.
#
#   figures/launch.sh <work folder>
#
# It copies the released Komet named by KOMET_VERSION into the work folder,
# patches the Monocle headless platform into javafx.graphics so nothing is
# drawn on the screen, copies the starter set's knowledge base under ~/Solor
# (Komet opens a knowledge base only from there), and starts Komet with its
# built-in UI driver listening on KOMET_DRIVER_PORT. figures/drive.sh talks
# to that port; figures/capture.sh takes the pictures; figures/stop.sh quits
# Komet and removes the copy of the knowledge base.
#
# To picture a change not yet released, put its plugin jars into <work folder>/komet/plugins
# (a copy of the image, never the installed one) before running this, and pass any options it
# needs, such as --patch-module, in KOMET_FIGURES_JAVA_OPTS.
set -eu

KOMET_VERSION=${KOMET_VERSION:-26.1213.949}
PORT=${KOMET_DRIVER_PORT:-48741}
STORE_NAME=${KOMET_FIGURES_STORE:-help-figures}
# The screen Komet believes it has; a journal window fills it.
GEOMETRY=${KOMET_FIGURES_GEOMETRY:-1440x900-32}
WORK=${1:?usage: launch.sh <work folder>}

IMAGE_SRC=$HOME/Applications/IKE/Komet/komet-$KOMET_VERSION
KB_SRC=${KOMET_FIGURES_KB:-$HOME/ike-dev/ike-starter-set/ike-kb/target/kb}
MONOCLE=${MONOCLE_JAR:-$HOME/.m2/repository/one/jpro/platform/jpms/openjfx-monocle/21.0.2-jpms/openjfx-monocle-21.0.2-jpms.jar}
STORE=$HOME/Solor/$STORE_NAME

[[ -d $IMAGE_SRC ]] || { print -u2 "No released Komet at $IMAGE_SRC"; exit 1; }
[[ -f $KB_SRC/store-format.properties ]] || { print -u2 "No knowledge base at $KB_SRC"; exit 1; }
[[ -f $MONOCLE ]] || { print -u2 "No Monocle jar at $MONOCLE"; exit 1; }
if lsof -nP -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; then
    print -u2 "Port $PORT is in use: set KOMET_DRIVER_PORT to a free port"; exit 1
fi
if [[ -e $STORE && -z ${KOMET_FIGURES_REUSE:-} ]]; then
    print -u2 "$STORE exists: remove it, set KOMET_FIGURES_STORE, or set KOMET_FIGURES_REUSE=1"; exit 1
fi

mkdir -p $WORK/library
[[ -d $WORK/komet ]] || cp -cR $IMAGE_SRC $WORK/komet
cp $MONOCLE $WORK/monocle.jar
${0:A:h}/monocle-fix.sh $WORK
[[ -e $STORE ]] || cp -cR $KB_SRC $STORE

export KOMET_PASSWORD=Gretel
export KOMET_MAX_HEAP=8g
export KOMET_JAVA_OPTS="--patch-module javafx.graphics=$WORK/monocle-fix:$WORK/monocle.jar \
 -Dglass.platform=Monocle -Dmonocle.platform=Headless -Dprism.order=sw \
 -Dheadless.geometry=$GEOMETRY -Ddriver.port=$PORT \
 --add-opens=javafx.graphics/javafx.scene=dev.ikm.komet.desktop \
 -Dike.document.library=$WORK/library ${KOMET_FIGURES_JAVA_OPTS:-}"

nohup $WORK/komet/bin/launchKomet --kb=$STORE --user=Gretel --no-restore \
    > $WORK/komet.log 2>&1 &
print $! > $WORK/komet.pid
print "Komet $KOMET_VERSION starting on $STORE_NAME, driver port $PORT, log $WORK/komet.log"

# Wait for the driver and the Landing Page, at most three minutes.
for i in {1..90}; do
    if lsof -nP -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; then
        if KOMET_DRIVER_PORT=$PORT ${0:A:h}/drive.sh windows 2>/dev/null | grep -q 'Landing'; then
            print "Ready."
            exit 0
        fi
    fi
    sleep 2
done
print -u2 "Komet did not show its Landing Page; see $WORK/komet.log"
exit 1
