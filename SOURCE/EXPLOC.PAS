unit exploc;

interface

uses
 vars,
 commfun,
 errolog,
 ctyvent,
 cmbtrtn,
 drwscrn,
 hospitl,
 ddplus;

procedure exploreLoc;

implementation

procedure displayDescription;
 var
  F: text;
  s: string;
  tempLoc: integer;

 begin
  assign(F,'./DATA/CITY.DAT');
  reset(F);

  tempLoc:= CP.sectorLoc;
  if tempLoc>1 then
   begin
    while tempLoc>1 do
     begin
      readln(F,s); { skip loc name }
      readln(F,s); { skip loc line 1 }
      readln(F,s); { skip loc line 2 }
      readln(F,s); { skip loc line 3 }
      dec(tempLoc);
     end;
   end;
   clearHighText;
   readln(F,s); { skip loc name }
   readln(F,s); { line 1 }
   sgoto_xy(10,6);
   set_color(GV.colorText,0);
   swrite(s);
   readln(F,s); { line 2 }
   sgoto_xy(10,7);
   set_color(GV.colorText,0);
   swrite(s);
   readln(F,s);  { line 3 }
   sgoto_xy(10,8);
   set_color(GV.colorText,0);
   swrite(s);

   close(F);
 end;

procedure displayOptions;
 var
  lineLoc: integer;
  outputString: string;
 begin
  lineLoc:=12;
  { Look For Criminals }
  sgoto_xy(10,lineLoc);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('L');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ook For Criminals ');
  set_color(7,0);
  swrite('(');
  set_color(15,0);
  swrite('Turns Today');
  set_color(7,0);
  swrite(': ');
  Str(CP.turns,outputString);
  set_color(9,0);
  swrite(outputString);
  set_color(7,0);
  swrite(')');
  { Hospital }
  sgoto_xy(10,lineLoc+1);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('H');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ospital');
  { View Character }
  sgoto_xy(10,lineLoc+2);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('iew Character');
  { Return To City }
  sgoto_xy(10,lineLoc+3);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('eturn To City');
  { Your Choice }
  sgoto_xy(10,lineLoc+5);
  set_color(7,0);
  swrite('Your choice ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('L');
  set_color(1,0);
  swrite(']');
  set_color(7,0);
  swrite(':');
 end;

procedure displayCharacter;
 var
  outputString: string;
 begin
  sgoto_xy(10,10);
  set_color(15,0);
  swrite(CP.name);
  set_color(1,0);
  swrite(' [');
  str(CP.hitpoints,outputString);
  set_color(9,0);
  swrite(outputString);
  set_color(1,0);
  swrite(' of ');
  str(CP.maxhp,outputString);
  set_color(9,0);
  swrite(outputString);
  set_color(1,0);
  swrite(']  ');
  set_color(15,0);
  swrite('|  ');
  set_color(7,0);
  swrite('Burst Attack');
  set_color(7,0);
  swrite(': ');
  str(CP.spattack,outputString);
  set_color(9,0);
  swrite(outputString);
 end;

procedure displayStreetDescrpt;
 var
  F: text;
  s: string;
  pos: integer;
  last: integer;
  pIndex: integer;
  tempStation: integer;
  outputString: string;
 begin
  { Display Header }
  { Display Location }
  sgoto_xy(10,4);
  set_color(9,0);
  swrite('Location');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  swrite(displayLocation(CP.sectorLoc));

  { Displaye Sector }
  sgoto_xy(39,4);
  set_color(9,0);
  swrite('Sector');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  swrite(displaySector(CP.sectorLoc));

  { Display Code }
  sgoto_xy(52,4);
  set_color(9,0);
  swrite('Code');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  swrite(displayCode(CP.sectorLoc));

  if GV.checkLevel=true then
   begin
    if testLevel=0 then
     begin
      GV.checkLevel:= false;
      { clear out the lines from before }
      clearHighText;
      set_color(15,0);
      sgoto_xy(10,6);
      Str(CP.exp,outputString);
      swrite('You have ');
      set_color(14,0);
      swrite(outputString);
      set_color(15,0);
      swrite(' experience and are ready for your next rank.');
      sgoto_xy(10,7);
      set_color(15,0);
      swrite('Visit the ');
      set_color(11,0);
      swrite('Academy of Law');
      set_color(15,0);
      swrite(' and go to the ');
      set_color(11,0);
      swrite('Judge''s Review');
      set_color(15,0);
      swrite('.');
      sgoto_xy(10,20);
      swrite('                                                                 ');
      { draw pause }
      drawPause(10,20);
      clearBottomText;
     end;
   end;
 end;

procedure drawHeader;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite(' MEGA CITY ONE ');
  sgoto_xy(8,5);
  drawLine(7,15,32);
 end;

procedure exploreLoc;
 var
  Ch: char;
  exitChoice: boolean;
  testEvent: integer;
  tempLoc: integer;
 begin
  { randomize; }
  { put in EXPCITY.PAS instead }
  { right before determining where to go in the city }
  GV.exitExplore:= false;
  while GV.exitExplore=false do
   begin
    drawHeader;
    displayStreetDescrpt;
    clearHighText;
    displayCharacter;
    displayOptions;
    displayDescription;
    { clears out debug line at the bottom }
    sgoto_xy(7,23);
    swrite('                                                                        ');
    { park cursor }
    sgoto_xy(27,17);
    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #13,#27,'L','H','V','R': exitChoice:= true;
       'E':
        begin
         if GV.debug=true then exitChoice:= true;
        end;
      end;
     end;

    case UpCase(Ch) of
     #13,'L':
      begin
       if checkTurns=true then
        begin
         testEvent:= random(20)+1;
         testEvent:= random(20)+1;
         testEvent:= random(20)+1;
         { testEvent>=17 }
         if testEvent>=17 then
          begin
           clearScreenFull;
           cityEvent;
           clearScreenFull;
          end
         else
          begin
           dec(CP.turns);
           findCriminal;
           cityFight(fightNormal);
           clearScreenFull;
          end;
        end
       else
        begin
         GV.exitExplore:= true;
         { drawMegaCityOne; }
        end;
      end;
     'H':
      begin
       hospitalHeals(false);
       clearScreen;
      end;
     'V':
      begin
       drawStats;
       drawFrame;
      end;
     #27,'R':
      begin
       GV.exitExplore:= true;
       { drawMegaCityOne; }
      end;
     'E':
       begin
        tempLoc:=20;
        sgoto_xy(10,tempLoc);
        CP.exp:=CP.exp+10000;
        swrite('Experience Added!');
        drawPause(36,20);
       end;
    end; { end case }

   end; { end while GV.exitExplore }
 end;

end.
