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
### Desktop State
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

DEFS=$(gnustep-config --variable=GNUSTEP_USER_DEFAULTS_DIR)
MYDEFS="$HOME/${DEFS}"
MYLIB=$(gnustep-config --variable=GNUSTEP_USER_LIBRARY)

###########################################
### Default Desktop state
STR="Default Desktop State"
subtitulo

if [ ! -d "${MYLIB}/WindowMaker/CachedPixmaps" ];then
        mkdir -p "${MYLIB}/WindowMaker/CachedPixmaps"
fi

if [ ! -d "${MYDEFS}" ];then
    mkdir -p "$HOME/GNUstep/Defaults"
fi

if [ -f "${SCRIPTS}/env_modern.sh" ];then
    pushd . >/dev/null
    cd MODERNSET || exit 1
    cat org.gnustep.GWorkspace.TEMPLATE | sed s/patrick/${USER}/g > org.gnustep.GWorkspace.plist
    echo "GWorkspace Template was updated."
    for PLIST in DockWM NSGlobalDomain org.gnustep.GWorkspace
    do
    	if [ -f "${PLIST}.plist" ];then
    		if [ -f "${MYDEFS}/${PLIST}.plist" ];then
    			printf "Backup of ${PLIST}.plist: "
    		    timestamp=$(date +'%Y-%m-%d_%H-%M-%S');
    			cp "${MYDEFS}/${PLIST}.plist" "${HOME}/${PLIST}_${timestamp}.plist.BACKUP"
    			green "done"
    			printf ".\n"
    		fi
    		cp --verbose --force "${PLIST}.plist" "${MYDEFS}"/
    	fi
    done
    rm -f org.gnustep.GWorkspace.plist
    popd >/dev/null || exit 1
else
    pushd . >/dev/null
    cd MINSET || exit 1
    for STATE in WMState WMWindowAttributes
     do
        if [ -f "$STATE" ];then
            if [ -f "$HOME/GNUstep/Defaults/${STATE}" ];then
            	timestamp=$(date +'%Y-%m-%d_%H-%M-%S');
            	printf "Backup of ${STATE}: "
            	cp "$HOME/GNUstep/Defaults/${STATE}" "$HOME/${STATE}_${timestamp}.BACKUP"
            	green "done"
            	printf ".\n"
            fi
            cp --verbose "$STATE" "$HOME/GNUstep/Defaults"/
        fi
    done
    popd
fi

if [ ! -f "${SCRIPTS}/env_modern.sh" ];then
    STR="Cached Pixmaps"
    subtitulo
    pushd . >/dev/null
    cd MINSET/CachedPixmaps || exit 1
    cp --verbose *.xpm "${MYLIB}/WindowMaker/CachedPixmaps"/
    ok "Done"
    popd >/dev/null || exit 1
fi


info "All was done for ${ITEM_NAME}."

