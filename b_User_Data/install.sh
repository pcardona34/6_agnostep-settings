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
### User Data
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS
LG=${LANG:0:2}

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

### Non standard folders localization
case "$LG" in
"fr")
	SAMPLE_FOLDER="Exemples"
	FAVORITE_FOLDER="Favoris";;
"en"|*)
	SAMPLE_FOLDER="Samples"
	FAVORITE_FOLDER="Favorites";;
esac

### Samples Data
STR="Sample Files"
subtitulo

if [ ! -d "$HOME/$SAMPLE_FOLDER" ];then
	mkdir -p "$HOME/$SAMPLE_FOLDER"
fi

pushd . >/dev/null
cd DATA/SAMPLES || exit 1
for SAMPLE in *
do
	printf "${SAMPLE}"
	if ! [ -e "$HOME/$SAMPLE_FOLDER/${SAMPLE}" ];then
		cp -r -u "${SAMPLE}" "$HOME/$SAMPLE_FOLDER"/
	fi
	green ": ok"
	printf "\n"
done
popd >/dev/null || exit 1
ok "Done"

####################################################
### Favorites Data
clear
STR="Favorites"
subtitulo

if [ ! -d "$HOME/$FAVORITE_FOLDER" ];then
	mkdir -p "$HOME/$FAVORITE_FOLDER"
fi

pushd . >/dev/null
cd DATA/FAVORITES || exit 1
for FAV in *.url
do
	printf "${FAV}"
	if ! [ -f "$HOME/$FAVORITE_FOLDER/${FAV}" ];then
		cp -u "${FAV}" "$HOME/$FAVORITE_FOLDER"/
	fi
	green ": ok"
	printf "\n"
done
popd >/dev/null || exit 1
ok "Done"


info "All was done for ${ITEM_NAME}."
sleep 2
stop
