unit armory;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 weapons,
 armor,
 ddplus;

procedure enterArmory;

implementation

procedure drawHeader;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');
 end;

procedure clearNDraw;
 begin
  set_color(0,0);
  sgoto_xy(9,19);
  swrite('                                                                  ');
  sgoto_xy(9,20);
  swrite('                                                                  ');
  sgoto_xy(9,21);
  swrite('                                                                  ');
  sgoto_xy(9,19);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
  { park cursor }
  sgoto_xy(22,19)
 end;

procedure purchaseMedPac;
 begin
  if CP.credits>=medpacCost then
   begin
    { have credits }
    CP.credits:=CP.credits-medpacCost;
    inc(CP.medpack);
   end
  else
   begin
    { don't have the credits }
    sgoto_xy(9,19);
    set_color(13,0);
    swrite('You don''t have enough credits to buy that.');
    drawPause(36,21);
    clearNDraw;
   end;
 end;

procedure purchaseAmmo;
 begin
  if CP.credits>=ammoCost then
   begin
    { have credits }
    CP.credits:=CP.credits-ammoCost;
    inc(CP.clips);
   end
  else
   begin
    { don't have the credits }
    sgoto_xy(9,19);
    set_color(13,0);
    swrite('You don''t have enough credits to buy that.');
    drawPause(36,21);
    clearNDraw;
   end;
 end;

procedure drawEquStats;
 var
  outputString: string;
 begin
  { ammoRefill = 10; }

  { ammo price }
  sgoto_xy(23,13);
  set_color(9,0);
  swrite('Price');
  set_color(7,0);
  swrite(':');
  set_color(1,0);
  swrite('[');
  str(ammoCost,outputString);
  set_color(15,0);
  swrite(outputString);
  set_color(1,0);
  swrite(']');

  { med-pac price }
  sgoto_xy(23,14);
  set_color(9,0);
  swrite('Price');
  set_color(7,0);
  swrite(':');
  set_color(1,0);
  swrite('[');
  str(medpacCost,outputString);
  set_color(15,0);
  swrite(outputString);
  set_color(1,0);
  swrite(']');

  { clips }
  sgoto_xy(38,13);
  set_color(9,0);
  swrite('Clips');
  set_color(7,0);
  swrite(': ');
  str(CP.clips,outputString);
  set_color(11,0);
  swrite(outputString);

  { med-pac }
  sgoto_xy(38,14);
  set_color(9,0);
  swrite('Packs');
  set_color(7,0);
  swrite(': ');
  str(CP.medpack,outputString);
  set_color(11,0);
  swrite(outputString);

  { credits }
  sgoto_xy(52,13);
  set_color(9,0);
  swrite('Credits');
  set_color(7,0);
  swrite(': ');
  str(CP.credits,outputString);
  set_color(10,0);
  swrite(outputString+'    ');

 end;

procedure drawEquipment;
 begin
  { grand hall: amrory: equipment }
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
  swrite('Equipment');

  sgoto_xy(9,7);
  set_color(15,0);
  swrite('The standard equipment all Judges go through are clips of');
  sgoto_xy(9,8);
  swrite('ammo and a lot of med-pacs. Since the armory goes through');
  sgoto_xy(9,9);
  swrite('such a high volume, they try to keep the price steady.');

  { purchase }
  set_color(9,0);
  sgoto_xy(10,11);
  swrite('Purchase');
  set_color(7,0);
  swrite(':');
  sgoto_xy(10,12);
  swrite('---------');
  { ammo }
  sgoto_xy(10,13);
  swrite('- ');
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('mmo');
  { med-pac }
  set_color(7,0);
  sgoto_xy(10,14);
  swrite('- ');
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('M');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('ed-Pac');
  { view character }
  sgoto_xy(10,16);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('iew Character');
  { return to hall }
  sgoto_xy(10,17);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eturn To Armory');
  { your choice }
  sgoto_xy(9,19);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');

 end;

procedure enterEquipment;
 var
  Ch: char;
  exitChoice: boolean;
  exitEquipment: boolean;
 begin
  exitEquipment:= false;
  drawEquipment;
  while exitEquipment=false do
   begin
    drawEquStats;
    { park cursor }
    sgoto_xy(22,19);

    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'A','M','V','R': exitChoice:= true;
      end;
     end;

    case UpCase(Ch) of
     { buy ammo }
     'A':
      begin
       purchaseAmmo;
      end;
     { buy med-pac }
     'M':
      begin
       purchaseMedPac;
      end;
     { view character }
     'V':
      begin
       drawStats;
       drawFrame;
       drawEquipment;
      end;
     #27,'R':
      begin
       exitEquipment:= true;
      end;
    end; { end case }

   end; { end while }
 end;

procedure drawArmory;
 begin
  { grand hall: amrory }
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Grand Hall');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Armory');

  set_color(15,0);
  sgoto_xy(9,7);
  swrite('Judges come down here to stock up on equipment - everyone');
  sgoto_xy(9,8);
  swrite('from a common Street Judge to a Senior Judge. With equipment');
  sgoto_xy(9,9);
  swrite('scarce in Mega City One, the price increases over time.');

  { purchase }
  set_color(9,0);
  sgoto_xy(10,11);
  swrite('Purchase');
  set_color(7,0);
  swrite(':');
  sgoto_xy(10,12);
  swrite('---------');
  { armor }
  sgoto_xy(10,13);
  swrite('- ');
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('rmor');
  { weapons }
  sgoto_xy(10,14);
  set_color(7,0);
  swrite('- ');
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('W');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eapons');
  { equipment }
  sgoto_xy(10,15);
  set_color(7,0);
  swrite('- ');
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('E');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('quipment');
  { view character }
  sgoto_xy(10,16);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('iew Character');
  { return to hall }
  sgoto_xy(10,17);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eturn To Hall');
  { your choice }
  sgoto_xy(9,19);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
 end;

procedure enterArmory;
 var
  Ch: char;
  exitChoice: boolean;
  exitArmory: boolean;
 begin
  exitArmory:= false;
  drawArmory;
  while exitArmory=false do
   begin
    { park cursor }
    sgoto_xy(22,19);

    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'A','W','E','V','R': exitChoice:= true;
      end;
     end;

    case UpCase(Ch) of
     { armor }
     'A':
      begin
       clearScreen;
       armorer;
       clearScreen;
       drawArmory;
      end;
     { weapon }
     'W':
      begin
       clearScreen;
       weaponry;
       clearScreen;
       drawArmory;
      end;
     { equpiment }
     'E':
      begin
       clearScreen;
       enterEquipment;
       clearScreen;
       drawArmory;
      end;
     { view character }
     'V':
      begin
       drawStats;
       drawGHFrame;
       drawHeader;
       drawArmory;
      end;
     #27,'R':
      begin
       exitArmory:= true;
      end;
    end; { end case }

   end; { end while }
 end;

end.
