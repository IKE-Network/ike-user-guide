#!/bin/zsh
# Send one command to Komet's built-in UI driver and print its reply.
# The commands are listed in figures/README.adoc.
printf '%s\n' "$*" | nc -w 90 127.0.0.1 ${KOMET_DRIVER_PORT:-48741} | sed '/^<<END>>$/,$d'
