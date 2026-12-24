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
### Help on Desktop Settings
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

MSG="Most of the stages are required, so you should run all at once with ALL.\n \
When all will be done, log out and log in back.\n \
Then run command: 'startx' to test the Desktop."

dialog --backtitle "Desktop Settings" --title "Help" \
--msgbox "${MSG}" 12 60
