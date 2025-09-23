unit armor;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 ddplus;

procedure armorer;

implementation
 var
  exitBuyArm: boolean;

procedure drawHeader;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');
 end;

procedure drawChoice(rowNum: integer);
 begin
  sgoto_xy(9,rowNum);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
 end;

procedure clearBottom;
 begin
  set_color(0,0);
  sgoto_xy(9,19);
  swrite('                                                                  ');
  sgoto_xy(9,20);
  swrite('                                                                  ');
  sgoto_xy(9,21);
  swrite('                                                                  ');
 end;

procedure clearBigBottom;
 begin
  set_color(0,0);
  sgoto_xy(9,18);
  swrite('                                                                  ');
  sgoto_xy(9,19);
  swrite('                                                                  ');
  sgoto_xy(9,20);
  swrite('                                                                  ');
  sgoto_xy(9,21);
  swrite('                                                                  ');
 end;

procedure drawArmorer;
 begin
  { grand hall: amrory: armor }
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Grand Hall');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Armory');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Armor');

  sgoto_xy(9,7);
  set_color(15,0);
  swrite('The armorer that works here is an excellent Judge. He''s the one');
  sgoto_xy(9,8);
  swrite('that assembles all the armor for Mega City One, and decides who');
  sgoto_xy(9,9);
  swrite('is ready for the equipment.');

  { buy armor }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('B');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('uy Armor');

  { Sell armor }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('S');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('ell Armor');

  { view character }
  sgoto_xy(10,13);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('iew Character');

  { return to armory }
  sgoto_xy(10,14);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eturn To Armory');

  { your choice }
  sgoto_xy(9,16);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');

 end;

procedure drawArmor;
 begin
  { grand hall: amrory: armor }
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Grand Hall');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Armory');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Armor');

  { body suit }
  sgoto_xy(10,7);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('1');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Body Suit ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorBodySuit));

  { shell jacket }
  sgoto_xy(10,8);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('2');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Shell Jacket  ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorShellJacket));

  { combat gear }
  sgoto_xy(10,9);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('3');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Combat Gear ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorCombatGear));

  { protective suit }
  sgoto_xy(10,10);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('4');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Protective Suit ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorProtectiveSuit));

  { riot suit }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('5');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Riot Suit ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorRiotSuit));

  { rad suit }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('6');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Rad Suit  ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorRadSuit));

  { chameleon suit }
  sgoto_xy(10,13);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('7');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Chameleon Suit  ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorChameleonSuit));

  { combet suit }
  sgoto_xy(10,14);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('8');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Combat Suit ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorCombatSuit));

  { battle suit }
  sgoto_xy(10,15);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('9');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Battle Suit ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorBattleSuit));

  { holocaust suit }
  sgoto_xy(10,16);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('0');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Holocaust Suit  ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(armorHolocaustSuit));

 end;

procedure purchaseArmor(item:integer);
 var
  Ch: char;
  tempPos: integer;
  tempPrice: integer;
  tempString: string;
  exitChoice: boolean;
 begin
  if CP.level<item then
   begin
    { not high enough level to equip }
    clearBigBottom;
    sgoto_xy(19,19);
    set_color(13,0);
    swrite('You are not high enough level to equip that.');
    drawPause(36,21);
    clearScreen;
    exitBuyArm:=true;
   end
  else
   begin
    if CP.armor=item then
     begin
      clearBigBottom;
      sgoto_xy(23,19);
      set_color(13,0);
      swrite('You already have that item equipped.');
      drawPause(36,21);
      clearScreen;
      exitBuyArm:=true;
     end
    else
     begin
      if CP.armor>0 then
       begin
        clearBigBottom;
        sgoto_xy(24,19);
        set_color(13,0);
        swrite('You need to sell your armor first.');
        drawPause(36,21);
        clearScreen;
        exitBuyArm:=true;
       end
      else
       begin
        tempPrice:= armorPrice(item);
        if CP.credits >= tempPrice then
         begin
          { purchase item }
          clearBigBottom;
          tempString:=('The '+displayArmor(item)+' costs '+costString(item)+' credits.');
          tempPos:= round(40-(length(tempString)/2));
          sgoto_xy(tempPos,19);
          set_color(9,0);
          swrite('The ');
          set_color(15,0);
          swrite(displayArmor(item));
          set_color(9,0);
          swrite(' costs ');
          set_color(10,0);
          swrite(costString(item));
          set_color(9,0);
          swrite(' credits.');

          sgoto_xy(25,21);
          set_color(1,0);
          swrite('[ ');
          set_color(9,0);
          swrite('Do you want to purchase it? ');
          set_color(1,0);
          swrite('] ');

          exitChoice:= false;
          while exitChoice=false do
           begin
            sread_char(Ch);
            case UpCase(Ch) of
             #27,'Y','N': exitChoice:= true;
            end; { end case }
           end;  { end while }

          if UpCase(Ch)='Y' then
           begin
            CP.credits:= CP.credits-armorPrice(item);
            CP.armor:= item;
            saveGame;
            clearBottom;
            sgoto_xy(9,18);
            set_color(13,0);
            swrite('Purchased.');
            drawPause(36,21);
            exitBuyArm:= true;
            clearScreen;
           end
          else
           begin
            clearBottom;
           end;
         end
        else
         begin
          { fail: not enough creds }
          clearBigBottom;
          sgoto_xy(9,19);
          set_color(13,0);
          swrite('You don''t have that many creds.');
          drawPause(36,21);
          clearBottom;
         end;
        end;
      end;
   end;
 end;

procedure buyArmor;
 var
  Ch: char;
  exitChoice: boolean;
 begin
  exitBuyArm:= false;
  drawArmor;
  while exitBuyArm=false do
   begin
    { park cursor }
    drawChoice(18);


    exitChoice:= false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case Ch of
       #27,'1','2','3','4','5','6','7','8','9','0': exitChoice:= true;
      end;
     end;

     case Ch of
      #27:
       begin
        clearScreen;
        exitBuyArm:= true;
       end;
      '1':
       begin
        clearBottom;
        purchaseArmor(armorBodySuit);
       end;
      '2':
       begin
        clearBottom;
        purchaseArmor(armorShellJacket);
       end;
      '3':
       begin
        clearBottom;
        purchaseArmor(armorCombatGear);
       end;
      '4':
       begin
        clearBottom;
        purchaseArmor(armorProtectiveSuit);
       end;
      '5':
       begin
        clearBottom;
        purchaseArmor(armorRiotSuit);
       end;
      '6':
       begin
        clearBottom;
        purchaseArmor(armorRadSuit);
       end;
      '7':
       begin
        clearBottom;
        purchaseArmor(armorChameleonSuit);
       end;
      '8':
       begin
        clearBottom;
        purchaseArmor(armorCombatSuit);
       end;
      '9':
       begin
        clearBottom;
        purchaseArmor(armorBattleSuit);
       end;
      '0':
       begin
        clearBottom;
        purchaseArmor(armorHolocaustSuit);
       end;
     end; { end case }

   end; { end while }
 end;

procedure sellArmor;
 begin
  if CP.armor=0 then
   begin
    sgoto_xy(9,18);
    set_color(13,0);
    swrite('You are not wearing any armor to sell.');
    drawPause(36,21);
    clearBigBottom;
   end
  else
   begin
    sgoto_xy(9,18);
    set_color(9,0);
    swrite('I will give you ');
    set_color(10,0);
    swrite(costHalfString(CP.armor));
    set_color(9,0);
    swrite(' credits for the ');
    set_color(11,0);
    swrite(displayArmor(CP.armor));
    set_color(9,0);
    swrite('.');

    sgoto_xy(37,20);
    set_color(1,0);
    swrite('[ ');
    set_color(11,0);
    swrite('Y');
    set_color(7,0);
    swrite('/');
    set_color(11,0);
    swrite('N ');
    set_color(1,0);
    swrite(']');

    if waitYesNo=true then
     begin
      CP.credits:= CP.credits+armorSalePrice(CP.armor);
      CP.armor:= 0;
      saveGame;
      clearBigBottom;
      sgoto_xy(9,18);
      set_color(13,0);
      swrite('Sold.');
      drawPause(36,21);
      clearBigBottom;
     end
    else
     begin
      clearBigBottom;
     end;

   end;
 end;

procedure armorer;
 var
  Ch: char;
  exitChoice: boolean;
  exitArmorer: boolean;
 begin
  exitArmorer:= false;
  drawArmorer;
  while exitArmorer=false do
   begin
    { park cursor }
    sgoto_xy(22,16);

    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'B','S','V','R': exitChoice:= true;
      end;
     end;

    case UpCase(Ch) of
     { buy weapon }
     'B':
      begin
       clearScreen;
       buyArmor;
       drawArmorer;
      end;
     { sell weapon }
     'S':
      begin
       sellArmor;
       drawArmorer;
      end;

     { view character }
     'V':
      begin
       drawStats;
       drawGHFrame;
       drawHeader;
       drawArmorer;
      end;
     #27,'R':
      begin
       exitArmorer:= true;
      end;

    end; { end case }
   end; { end while }
 end;

end.
