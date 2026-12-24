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
### User Folders
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS
LG=${LANG:0:2}

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

### Include local functions
for MISC in functions_test_env functions_misc_folders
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

### Non standard folders localization
case "$LG" in
"fr")
	SAMPLE_FOLDER="Exemples"
	FAVORITE_FOLDER="Favoris"
	# Some folders are auto-translated by GNUstep, others none: 
	# we only care about the others;
	FOLDERS="Livres Desktop Documents Downloads Favoris GNUstep Images \
	Mailboxes Music Exemples SOURCES Videos";;
"en"|*)
	SAMPLE_FOLDER="Samples"
	FAVORITE_FOLDER="Favorites"
	FOLDERS="Books Desktop Documents Downloads Favorites GNUstep Images \
	Mailboxes Music Samples SOURCES Videos";;
esac

### Bookshelf on RPI's
if is_hw_rpi;then
	FOLDERS="$FOLDERS Bookshelf"
fi

for FOLD in ${FOLDERS}
do
if [ ! -d "$HOME/$FOLD" ];then
    mkdir -p "$HOME/$FOLD"
fi
done

### We manage the case of existing folders in English or in French
l18n_folder
sleep 2

###################################################
### Screenshots folder
### Only for wmaker
###################################################
clear
STR="Screenshots subdirectory link for wmaker built-in"
subtitulo

pushd . >/dev/null
cd $HOME/Images || exit 1
SHOTS="$HOME/GNUstep/Library/WindowMaker/Screenshots"

if [ ! -d "$SHOTS" ];then
	mkdir -p "$SHOTS"
fi

if [ ! -h Screenshots ];then
	ln -s "$SHOTS"
fi
popd . >/dev/null || exit 1

ok "Done"
sleep 1

info "All was done for ${ITEM_NAME}."
sleep 2
stop
