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
### French Keyboard
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS
LG=${LANG:0:2}

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

### Include local functions
for MISC in functions_test_env setting_kb
do
	if [ -f "SCRIPTS/${MISC}.sh" ] && [ -r "SCRIPTS/${MISC}.sh" ];then
		. "SCRIPTS/${MISC}.sh"
	else
		alert "A required script is missing: ${MISC}.sh"
		exit 1
	fi
done

### Testing ENV
test_gnustep_vars || exit 1

###############################################
### Keyboard
STR="Keyboard..."
titulo

### French User Keyb Layout?
pushd . >/dev/null
set_french_layout
popd >/dev/null || exit 1

info "All was done for ${ITEM_NAME}."
sleep 2
stop
