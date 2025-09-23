unit weapons;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 ddplus;

procedure weaponry;

implementation
 var
  exitBuyWeap: boolean;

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

procedure drawWeaponry;
 begin
  { grand hall: amrory: weapon }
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
  swrite('Weapons');

  sgoto_xy(9,7);
  set_color(15,0);
  swrite('The Judge who works here is a ballistics expert specializing');
  sgoto_xy(9,8);
  swrite('in handguns like the Lawgiver. He has the latest selection if');
  sgoto_xy(9,9);
  swrite('you''re ready to equip them.');

  { buy weapon }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('B');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('uy Weapon');

  { sell weapon }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('S');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('ell Weapon');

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

procedure drawWeapons;
 begin
  { grand hall: amrory: weapon }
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
  swrite('Weapons');

  { lawgiver mk i }
  sgoto_xy(10,7);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('1');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Lawgiver Mk I ');
  set_color(7,0);
  swrite('- - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponLawgiverMkI));

  { widow maker }
  sgoto_xy(10,8);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('2');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Widow Maker ');
  swrite('- - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponWidowMaker));

  { magon pulser }
  sgoto_xy(10,9);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('3');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Magon Pulser  ');
  swrite('- - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponMagonPulser));

  { lawgiver mk ii }
  sgoto_xy(10,10);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('4');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Lawgiver Mk II  ');
  swrite('- - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponLawgiverMkII));

  { hand cannon }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('5');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Hand Cannon ');
  swrite('- - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponHandCannon));

  { pacifier }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('6');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Pacifier  ');
  swrite('- - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponPacifier));

  { lawrod }
  sgoto_xy(10,13);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('7');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Lawrod  ');
  swrite('- - - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponLawrod));

  { wall gun }
  sgoto_xy(10,14);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('8');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Wall Gun  ');
  swrite('- - - - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponWallGun));

  { shot blaster }
  sgoto_xy(10,15);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('9');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Shot Blaster  ');
  swrite('- - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponShotBlaster));

  { plasma rifle }
  sgoto_xy(10,16);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('0');
  set_color(1,0);
  swrite('] ');
  set_color(15,0);
  swrite('Plasma Rifle  ');
  swrite('- - - - - - - - - - - - - - - - -  ');
  set_color(11,0);
  swrite(costString(weaponPlasmaRifle));

  sgoto_xy(9,18);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');

 end;

procedure purchaseWeapons(item:integer);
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
    exitBuyWeap:=true;
   end
  else
   begin
  if CP.weapon=item then
   begin
    clearBigBottom;
    sgoto_xy(23,19);
    set_color(13,0);
    swrite('You already have that item equipped.');
    drawPause(36,21);
    clearScreen;
    exitBuyWeap:=true;
   end
  else
   begin
  if CP.weapon>0 then
   begin
    clearBigBottom;
    sgoto_xy(24,19);
    set_color(13,0);
    swrite('You need to sell your weapon first.');
    drawPause(36,21);
    clearScreen;
    exitBuyWeap:=true;
   end
  else
   begin
    if CP.level=item then
      tempPrice:= weaponPrice(item);
      if CP.credits >= tempPrice then
       begin
        { purchase item }
        clearBigBottom;
        tempString:=('The '+displayWeapon(item)+' costs '+costString(item)+' credits.');
        tempPos:= round(40-(length(tempString)/2));
        sgoto_xy(tempPos,19);
        set_color(9,0);
        swrite('The ');
        set_color(15,0);
        swrite(displayWeapon(item));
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
          CP.credits:= CP.credits-weaponPrice(item);
          CP.weapon:= item;
          saveGame;
          clearBottom;
          sgoto_xy(9,18);
          set_color(13,0);
          swrite('Purchased.');
          drawPause(36,21);
          exitBuyWeap:= true;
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

procedure buyWeapons;
 var
  Ch: char;
  exitChoice: boolean;
 begin
  exitBuyWeap:= false;
  drawWeapons;
  while exitBuyWeap=false do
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
        exitBuyWeap:= true;
       end;
      '1':
       begin
        clearBottom;
        purchaseWeapons(weaponLawgiverMkI);
       end;
      '2':
       begin
        clearBottom;
        purchaseWeapons(weaponWidowMaker);
       end;
      '3':
       begin
        clearBottom;
        purchaseWeapons(weaponMagonPulser);
       end;
      '4':
       begin
        clearBottom;
        purchaseWeapons(weaponLawgiverMkII);
       end;
      '5':
       begin
        clearBottom;
        purchaseWeapons(weaponHandCannon);
       end;
      '6':
       begin
        clearBottom;
        purchaseWeapons(weaponPacifier);
       end;
      '7':
       begin
        clearBottom;
        purchaseWeapons(weaponLawrod);
       end;
      '8':
       begin
        clearBottom;
        purchaseWeapons(weaponWallGun);
       end;
      '9':
       begin
        clearBottom;
        purchaseWeapons(weaponShotBlaster);
       end;
      '0':
       begin
        clearBottom;
        purchaseWeapons(weaponPlasmaRifle);
       end;
     end; { end case }

   end; { end while }
 end;

procedure sellWeapons;
 begin
  if CP.weapon=0 then
   begin
    sgoto_xy(9,18);
    set_color(13,0);
    swrite('You are not holding a weapon to sell.');
    drawPause(36,21);
    clearBigBottom;
   end
  else
   begin
    sgoto_xy(9,18);
    set_color(9,0);
    swrite('I will give you ');
    set_color(10,0);
    swrite(costHalfString(CP.weapon));
    set_color(9,0);
    swrite(' credits for the ');
    set_color(11,0);
    swrite(displayWeapon(CP.weapon));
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
      CP.credits:= CP.credits+weaponSalePrice(CP.weapon);
      CP.weapon:= 0;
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

procedure weaponry;
 var
  Ch: char;
  exitChoice: boolean;
  exitWeaponry: boolean;
 begin
  exitWeaponry:= false;
  drawWeaponry;
  while exitWeaponry=false do
   begin
    { park cursor }
    sgoto_xy(22,16);
    exitChoice:= false;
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
       buyWeapons;
       drawWeaponry;
      end;
     { sell weapon }
     'S':
      begin
       sellWeapons;
       drawWeaponry;
      end;

     { view character }
     'V':
      begin
       drawStats;
       drawGHFrame;
       drawHeader;
       drawWeaponry;
      end;
     #27,'R':
      begin
       exitWeaponry:= true;
      end;

    end; { end case }
   end; { end while }
end;

end.
