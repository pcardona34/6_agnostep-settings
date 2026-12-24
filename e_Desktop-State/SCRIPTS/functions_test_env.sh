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
### testing GNUstep ENV
################################

function test_gnustep_vars
{
	if ! which -s gnustep-config ;then
		alert "Your GNUstep System seems not correctly set. Aborting!"
		info "You should log out and back in to update your environment. \
		When it will be done, try again the 'Settings' stage."
		MSG="Seconds before logout: "
	    DELAY=6
		timer
		exec "${SCRIPTS}/lo.sh"
		exit 1
	else
		ok "GNUstep env is already set."
	fi
}
