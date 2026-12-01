#!/bin/bash -v
#
# package up artwork for sending for manufacture
#
# This version tweaked for DUNE MIB v3b , v236
#
# N.B. On Windows works with Gitbash but not MobaXterm
#
# David Cussans, December 2026

echo Board name $1
#
DIRNAME=$1-manufacturing-artwork-`date --iso`
#Use four sets of .. if have design_files directory, only three if not
PREFIX="../../../../.."
#PREFIX=../../../.. 
ARTWORKDIR=${PREFIX}/Manufacturing/artwork
SCHEMATICSDIR=${PREFIX}/Schematics
SUBDIR=$ARTWORKDIR/$DIRNAME
ZIPFILE=$DIRNAME.zip
echo Making subdirectory $SUBDIR
#
mkdir $SUBDIR
#
echo Copying files to directory
echo NB Make sure that the README file is correct.
#
# copy the artwork and drill files
cp  mib_rev3b_v236*.art $SUBDIR
cp *.ger $SUBDIR
cp *.drl $SUBDIR
cp *.rou $SUBDIR
cp nc_tools_auto.txt $SUBDIR
cp nc_param.txt $SUBDIR
cp ncroutebits_auto.txt $SUBDIR
cp art_param.txt $SUBDIR
#
# copy any ODB++ file
# cp *.tgz $SUBDIR
#
# copy any IPC2581 file
cp mib_rev3b_v236_ipc2581.xml $SUBDIR
#
cp README $SUBDIR
#
# Copy the placement information
cp placement_symbol_origin_236.txt $SUBDIR
#
# Copy the schematics
cp ${SCHEMATICSDIR}/dune_mib_v3b_1dec26.pdf $SUBDIR
#
# Copy the bill of materials
#cp ../bom/*.xls $SUBDIR
#cp ../bom/*.xlsx $SUBDIR
cp ../bom/mib_v3b_v236.xlsx $SUBDIR
#
echo Making zipfile $ZIPFILE
#
pushd $ARTWORKDIR
zip -v -r $ZIPFILE $DIRNAME -x \*.svn\*
popd
