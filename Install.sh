#!/usr/bin/env bash

# tell them what to do
zenity --info \
       --title "Directory Selection" \
       --width 500 \
       --height 100 \
       --text "Please select your Peggle Nights installation path. The selected path should contain "main.pak"."
       
# select the directory and set it to pnightsdir
pnightsdir="$(zenity --file-selection --directory)"

# kill any old install
cd ~ 
rm -r ./.PeggleNouns
rm -r "./Desktop/Peggle Nouns"

# copy that!
cd ~
cp -r "$pnightsdir" ./.PeggleNouns
cd ./.PeggleNouns

# download stuff needed to deconstruct the pak
curl -LO https://github.com/LittleBigBug/QuickBMS/releases/download/0.12.0/quickbms_linux.zip
unzip quickbms_linux.zip
curl -LO https://github.com/ElAtiendeBoludos/7x7m-backup/raw/refs/heads/main/7x7m.bms

# rename pak
mv main.pak vanilla.pak

# deconstruct
chmod +rwx ./quickbms
yes | ./quickbms 7x7m.bms vanilla.pak

# by now we have deconstructed the peggle nights pak file. oh yeah!!

# download nouns
cd ~
git clone https://github.com/Snonc41/pegglenouns nounsfiles

# move files from nounsfiles to game
rsync -r nounsfiles/characters .PeggleNouns
rsync -r nounsfiles/fonts .PeggleNouns
rsync -r nounsfiles/images .PeggleNouns
rsync -r nounsfiles/levelpacks .PeggleNouns
rsync -r nounsfiles/levels .PeggleNouns
rsync -r nounsfiles/music .PeggleNouns
rsync -r nounsfiles/properties .PeggleNouns
rsync -r nounsfiles/sounds .PeggleNouns
rsync -r nounsfiles/trailer .PeggleNouns

# by now the game is modified and playable!

#rename and move
cd ~
mkdir ~/Desktop
mv .PeggleNouns "./Desktop"
cd ./Desktop
mv .PeggleNouns "Peggle Nouns"

#cleanup
cd ~
rm -f -r nounsfiles

# dummied and unfinished
# move to reasonable path and create .desktop launcher
# mv .PeggleNouns ~/.local/bin/PeggleNouns
