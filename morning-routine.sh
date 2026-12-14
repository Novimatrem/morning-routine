# morning-routine.sh
tput civis
clear


item9="WARNING: DO NOT INTERACT WITH YOUR MOTHER PRIOR TO 12:30 FOR ANY REASON, INCLUDING ASKING FOR HELP OF ANY KIND, OR SHE WILL USE THE OPPORTUNITY TO ATTACK YOU AND MAKE THINGS WORSE THAN IF YOU JUST DID THEM YOURSELF. EVEN INTERACTING WITH HER TO ASK THE QUESTION OF IF WE SHOULD WAIT UNTIL 12:30 OR NOT HAS CAUSED ISSUE IN THE PAST, WHERE SHE AGREES TO DO THINGS EARLIER AND THEN ATTACKS REGARDLESS, DESPITE BEING GIVEN  THE OPTION TO WAIT. STAY SAFE, YOU ARE LOVED. ADDITIONALLY. WARNING 2: ONLY START THIS MORNING ROUTINE FOLLOWING THE ALARM CLOCK AT 8 AM, IF YOU DO IT ANY LATER THAN DIRECTLY AFTER THE ALARM CLOCK YOU ARE EXTREMELY LIKELY TO BE UNABLE TO FINISH IT ON TIME AND THIS WILL CAUSE PROBLEMS. EVEN IF YOU ARE TOLD BY YOUR MOTHER THAT THIS WILL BE SAFE, SHE IS LYING AND IT WILL NOT BE. DO YOUR ROUTINE FOLLOWING THE ALARM CLOCK AT 8 AM OR NOT AT ALL. IF IT IS BEYOND 8 AM, AND YOU DID NOT JUST HEAR THE ALARM, DO NOT DO THE MORNING ROUTINE. Use the bathroom, plus clean glasses while in there"
item8="Shave, and I mean the best you can, shave hard, shave well, shave clean. + also shave hands & wrists. Then baby wipe top of forehead/start of hair seam clean, then dry with toilet paper. Then clean inside of your ears with baby wipes. Then drink 1 weight gain shake, if you have any."
item7="If it is a SUNDAY, TUESDAY, or THURSDAY then Shower (towels are on radiator), use all, inc. anti-dandruff. IF IT IS NOT, go stand in the bathroom and baby wipe your areas that commonly get sore to try to prevent that, basically your 4 pits."
item6="Brush teeth (purple toothbrush). After doing that, carefully inspect the forehead/start of hair seam area, and slightly above it in the mirror and see if you need to use any of your anti-dandruff hairbrushes to remove the buildup, perhaps consider applying Eurax Cream with Crotamiton, Cetaphil Moisturizing Cream, and Veloskin Soothing Gel, if needed, to address the area."
item5="Dress, in a way where you look good in the mirror. Nothing gaudy or inappropriate like pyjamas. ENSURE THAT YOU WEAR A BRA AND BREAST FORMS. Extra: Perhaps, in addition to your cat paw socks (feet), you could wear cat paw socks on your hands, and/or, wear cat paw gloves."
item4="Spray. IF YOU DID NOT WAKE UP WITH YOUR ALARM CLOCK AT 8 AM, THIS IS THE LAST STEP OF YOUR ROUTINE. STOP HERE IF YOU WOKE UP ANY TIME AFTER THE ALARM CLOCK AT A TIME BEYOND 8."
item3="As quickly as possible, Eat. Then Drink. Then take a Vitamin D. Then go upstairs after you've done that. Drink a lot of water always, 4 litres a day at least. Only water counts as water."
item2="Go upstairs as quickly as possible to avoid abuse, then apply Eurax Cream with Crotamiton, Cetaphil Moisturizing Cream, and Veloskin Soothing Gel, if needed, then, continuing to be upstairs and clean both your rooms, fully. Then, if you still feel tired, and only if you feel tired, have a coffee. WARNING: DO NOT CHECK IF THERE IS FOOD ON YOUR MOUTH OR APPLY THE CREAMS TO YOUR FACE IN THE DOWNSTAIRS MIRRORS, THEY WILL BE OBSTRUCTED REGARDLESS OF PROMISES TO KEEP THEM CLEAR, AND REMOVING THE OBSTRUCTION IS USUALLY CLEARING VERY HEAVY ITEMS OR ITEMS SO LOW ON THE FLOOR THEY ARE UNRESOLVABLE WITH YOUR PHYSICAL LIMITATIONS. GO UPSTAIRS TO ENSURE YOUR MOUTH IS CLEAN, AND TO APPLY CREAMS TO YOUR FACE, INSTEAD OF USING THE MIRRORS THAT ARE RIGHT NEXT TO YOU."
item1="(wait until mother around to help, usually 12:30) Have your mother dry and then brush your hair. Then, apply additional Eurax Cream with Crotamiton, Cetaphil Moisturizing Cream, and Veloskin Soothing Gel, if needed. WARNING: DO NOT CHECK IF THERE IS FOOD ON YOUR MOUTH OR APPLY THE CREAMS TO YOUR FACE IN THE DOWNSTAIRS MIRRORS, THEY WILL BE OBSTRUCTED REGARDLESS OF PROMISES TO KEEP THEM CLEAR, AND REMOVING THE OBSTRUCTION IS USUALLY CLEARING VERY HEAVY ITEMS OR ITEMS SO LOW ON THE FLOOR THEY ARE UNRESOLVABLE WITH YOUR PHYSICAL LIMITATIONS. GO UPSTAIRS TO ENSURE YOUR MOUTH IS CLEAN, AND TO APPLY CREAMS TO YOUR FACE, INSTEAD OF USING THE MIRRORS THAT ARE RIGHT NEXT TO YOU."









counternum=1

currentdisplayed="$(echo $item1 && echo $item2 && echo $item3 && echo $item4 && echo $item5 && echo $item6 && echo $item7 && echo $item8 && echo $item9)"



echo "$currentdisplayed" | tail -n $counternum | head -n 1
while :
do

echo $counternum



  read -s -n 1 key
  case "$key" in
    w)
    clear
	echo "$currentdisplayed" | tail -n $counternum | head -n 1
	;;
    s)
	clear
	echo "$currentdisplayed" | tail -n $counternum | head -n 1 && counternum="$(($counternum + 1))"

if [ "$counternum" -ge "9" ]; then
counternum="9"
fi	;;
    a)
	clear
	echo "$currentdisplayed" | tail -n $counternum | head -n 1
	;;
	d)
	clear
	echo "$currentdisplayed" | tail -n $counternum | head -n 1
	;;
	j)
	clear
	echo "$currentdisplayed" | tail -n $counternum | head -n 1
	;;
  esac
  # the below sleep value must be exactly 0.05s
  sleep 0.05s # length of input buffer is needed so holding keys works
  # but so the input lag isn't absolutely abysmal
  tput civis
  clear && echo "$currentdisplayed" | tail -n $counternum | head -n 1
done
