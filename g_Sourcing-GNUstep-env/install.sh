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
### GNUstep Env Sourcing
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

### Include local functions
for MISC in functions_test_env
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

######################################################
### Set default profile sourcing GNUstep.sh
STR="Home Bash profile"
subtitulo

if [ -f "$HOME/.bash_profile" ];then
	printf "Backup of bash_profile: "
    		    timestamp=$(date +'%Y-%m-%d_%H-%M-%S');
    			cp "$HOME/.bash_profile" "${HOME}/_bash_profile_${timestamp}.BACKUP"
    			green "done"
    			printf ".\n"
    		fi
	rm $HOME/.bash_profile
fi

if [ -f "${SCRIPTS}/env_modern.sh" ];then
    if [ -f MODERNSET/_bash_profile ];then
        cp --verbose MODERNSET/_bash_profile "$HOME/.bash_profile"
    else
        alert "MODERNSET Bash profile template was not found."
        exit 1
    fi
else
    if [ -f MINSET/_profile ];then
	    cp --verbose MINSET/_profile "$HOME/.bash_profile"
    else
        alert "MINSET Bash profile template was not found."
        exit 1
    fi
fi


info "All was done for ${ITEM_NAME}."

