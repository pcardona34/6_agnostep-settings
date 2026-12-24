#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Save Release Info
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS
DOCS=../../../Documentation

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

if [ ! -d ${DOCS} ];then
    echo -e "Bad path: Documentation folder was not found.\n"
    exit 1
fi

##########################################
### Info release
STR="Saving Release Info"
subtitulo

RELEASE=$(grep -e "Release:" "${DOCS}/RELEASE.md" | awk '{print $3}')
STATUS=$(grep -e "Status" "${DOCS}/RELEASE.md" | awk '{print $3}')

if [ ! -d "$HOME/.local/etc" ];then
	mkdir -p "$HOME/.local/etc"
fi

cat > $HOME/.local/etc/agnostep-release-info.txt << ENDOF
DESKTOP=AGNoStep
REL="$RELEASE"
STATUS="$STATUS"
ENDOF

ok "All was done for ${ITEM_NAME}"

