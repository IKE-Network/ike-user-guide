#!/bin/sh
# Lay out a help book as Komet reads one: META-INF/komet-help/<book id>/.
#
#   scripts/pack-help-book.sh <topics folder> <pack folder> <nav.adoc>
#
# The topics folder is one package of the topic library, such as
# network.ike.guides/komet; its name is the prefix of its topic ids
# (komet-trash, dashboard-notices). Each topic is copied under its topic id,
# <package>-<file name>, which is what a cross reference names
# (xref:komet-trash[]). Figure paths, written against the AsciiDoc union
# ({adoc}/network.ike.guides/<package>/images/...), are made relative to the
# book (images/...), and the figures are copied beside the topics. The
# contents file, nav.adoc, goes at the top of the book.
#
# Run by exec-maven-plugin in each book's prepare-package phase.
set -eu

topics=$1
pack=$2
nav=$3
package=$(basename "$topics")

rm -rf "$pack"
mkdir -p "$pack"

for topic in "$topics"/*.adoc; do
    name=$(basename "$topic")
    sed "s|{adoc}/network\.ike\.guides/$package/images/|images/|g" "$topic" > "$pack/$package-$name"
done

# A figure still written against the union would name a file outside the book, and Komet would show
# the topic without it: stop rather than pack a book that has lost its figures.
if grep -n 'image::\{0,1\}{adoc}' "$pack"/*.adoc; then
    echo "pack-help-book: the figures above are not under $topics/images" >&2
    exit 1
fi

if [ -d "$topics/images" ]; then
    mkdir -p "$pack/images"
    for figure in "$topics"/images/*.png "$topics"/images/*.svg; do
        [ -e "$figure" ] && cp "$figure" "$pack/images/"
    done
fi

cp "$nav" "$pack/nav.adoc"
