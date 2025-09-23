unit grndhll;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 mntcrtn,
 armory,
 wanted,
 ddplus;

procedure enterGrandHall;

implementation

type
 BlackList = record
              name: string[30];
             end;


 TempScore = record
              name: string[30];
              perpsKilled: string[7];
              bossesKilled: string[6];
             end;

var
 exitGrandHall: boolean;

procedure drawLongWalk;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');

  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Grand Hall');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('The Long Walk');

  sgoto_xy(9,6);
  set_color(15,0);
  swrite('Judge '+GV.chiefJudge);
  set_color(9,0);
  swrite(' was the last ');
  set_color(11,0);
  swrite('Senior Judge');
  set_color(9,0);
  swrite(' to take the walk.');
  sgoto_xy(9,8);
  swrite('Do you take the law to the lawless?');
 end;

procedure drawGrandHall;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');

  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Grand Hall');

  sgoto_xy(9,7);
  set_color(15,0);
  swrite('Inside the Grand Hall, Judges are cared for by admins who file');
  sgoto_xy(9,8);
  swrite('paperwork and run around orders. The Chief Judge works in the');
  sgoto_xy(9,9);
  swrite('back of the complex and is too busy to see anyone.');

  { armory }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('rmory');

  { the long walk }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('T');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('he Long Walk');

  { wanted list }
  sgoto_xy(10,13);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('W');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('anted List');

  { view character }
  sgoto_xy(10,14);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('iew Character');

  { return to city }
  sgoto_xy(10,15);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eturn to City');

  { your choice }
  sgoto_xy(9,17);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
 end;

procedure drawFrame;
 begin
  sclrscr;
  displayfile('./ANS/GHFRAME.ANS');
 end;

procedure clearBigBottom;
 begin
  set_color(0,0);
  sgoto_xy(9,12);
  swrite('                                                                  ');
  sgoto_xy(9,14);
  swrite('                                                                  ');
  sgoto_xy(9,16);
  swrite('                                                                  ');
  sgoto_xy(9,18);
  swrite('                                                                  ');
 end;

function confirmDelete:boolean;
 var
  F: text;
  s: string;
  i: integer;
  pos: integer;
  last: integer;
  pIndex: integer;
  tempReturn: boolean;
  testName: boolean;
  exitLoad: boolean;
  inputChar: string;
  BL:array[1..50] of BlackList;
  TS:array[1..15] of TempScore;
 begin
  tempReturn:= false;
  clearBigBottom;
  sgoto_xy(9,12);
  set_color(15,0);
  swrite('Type your name to confirm delete');
  set_color(7,0);
  swrite(': ');
  set_color(12,0);
  sread(inputChar);

  testName:= checkName(inputChar);
  if testName=false then
   begin
    if testLevel < 0 then
     begin
      sclrscr;
      displayfile('./ANS/LWALK.ANS');
      drawPause(36,21);
      GV.chiefJudge:= CP.name;
      saveJudge;

      { appends the players name to the blacklist }
      assign(F,'./DATA/RSVNM.DAT');
      append(F);
      pIndex:= 1;
      writeln(F,CP.name);
      close(F);

      { writes out the players name to the high score }
      assign(F,'./DATA/HS.DAT');
      reset(F);

      TS[1].name:= CP.name;
      str(CP.perpsKilled,TS[1].perpsKilled);
      str(CP.bossesKilled,TS[1].bossesKilled);

      exitLoad:= false;
      pIndex:= 2;
      while not EOF(F) do
       begin
        readln(F,s);
        if s <> '' then
         begin
          last:= 0;
          pos:= last+1;
          while (pos<=length(s)) and (s[pos]<>',') do
           inc(pos);
          TS[pIndex].name:= copy(s,last+1,(pos-last-1));

          last:= pos;
          pos:= last+1;
          while (pos<=length(s)) and (s[pos]<>',') do
           inc(pos);
          TS[pIndex].perpsKilled:= copy(s,last+1,(pos-last-1));

          last:= pos;
          pos:= last+1;
          while (pos<=length(s)) and (s[pos]<>',') do
           inc(pos);
          TS[pIndex].bossesKilled:= copy(s,last+1,(pos-last-1));
         end; { end if }

        inc(pIndex);
       end; { end while }
      close(F);
      { if pIndex=2 need to write at least 1 person out }
      { since nothing was read in }
      { if pIndex=2 then inc(pIndex); }
      { lock in max number of entries: 14 }
      if pIndex>15 then pIndex:= 15;
      { write player to High Score }
      rewrite(F);
      for i:= 1 to pIndex-1 do
       begin
        writeln(F,TS[i].name+','
        +TS[i].perpsKilled+','
        +TS[i].bossesKilled+',999');
       end;
      close(F);
      { clear LWALK.ANS screen text }
      sgoto_xy(9,15);
      swrite('                                                                 ');
      sgoto_xy(9,16);
      swrite('                                                                 ');
      sgoto_xy(9,17);
      swrite('                                                                 ');
      sgoto_xy(9,18);
      swrite('                                                                 ');
      sgoto_xy(9,19);
      swrite('                                                                 ');
      sgoto_xy(9,20);
      swrite('                                                                 ');
      sgoto_xy(9,21);
      swrite('                                                                 ');
     end;
    { Delete Character }
    TP[charLoc].totaldays:='REMOVE';
    GV.saveCurrentGame:=false;
    forceMaintenance;
    sgoto_xy(9,18);
    set_color(12,0);
    swrite('Character Deleted.                                       ');
    sgoto_xy(9,19);
    set_color(15,0);
    swrite('Please log back into the game to start a new character.');
    { Stops saving of the character on logout }
    GV.saveCurrentGame:= false;
    GV.printExit:= false;
    GV.mainLoop:= false;
    GV.appExit:= true;
    exitGrandHall:= true;
    tempReturn:= true;
    drawPause(9,21);
   end;
  confirmDelete:= tempReturn;
 end;

function decommission:boolean;
 var
  Ch: char;
  tempReturn: boolean;
  decomExit: boolean;
  exitChoice: boolean;
 begin
  tempReturn:=false;
  clearScreen;
  drawLongWalk;
  sgoto_xy(9,10);
  set_color(12,0);
  swrite('*** You are about to delete your character ***');
  sgoto_xy(9,12);
  set_color(15,0);
  swrite('Are you sure? ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('Y');
  set_color(1,0);
  swrite('/');
  set_color(9,0);
  swrite('N');
  set_color(1,0);
  swrite(']');
  sgoto_xy(29,12);
  decomExit:=false;
  while decomExit=false do
   begin
    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       'Y','N': exitChoice:=true;
      end;
     end;

    case UpCase(Ch) of
     'Y':
      begin
       if confirmDelete=true then tempReturn:= true;
       decomExit:= true;
      end;
     'N':
      begin
       exitChoice:= true;
       decomExit:= true;
      end;
    end;
   end;
  decommission:= tempReturn;
 end;

procedure enterGrandHall;
 var
  Ch: char;
  exitChoice: boolean;
 begin
  exitGrandHall:= false;
  drawFrame;
  drawGrandHall;
  while exitGrandHall=false do
   begin

    { park cursor }
    sgoto_xy(22,17);

    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'A','T','V','W','R': exitChoice:= true;
      end;
     end;

    case UpCase(Ch) of
     'A':
      begin
       clearScreen;
       enterArmory;
       clearScreen;
       drawGrandHall;
      end;
     'T':
      begin
       if decommission=true then
        begin
         CP.deathType:= deathLongWalk;
         exitGrandHall:= true;
        end
       else
        begin
         clearBigBottom;
         sgoto_xy(9,10);
         set_color(13,0);
         swrite('Long Walk Canceled.                                       ');
         drawPause(36,21);
         drawFrame;
         drawGrandHall;
        end;
      end;
     'V':
      begin
       drawStats;
       drawFrame;
       drawGrandHall;
      end;
     'W':
      begin
       wantedCriminals;
       drawFrame;
       drawGrandHall;
      end;
     #27,'R':
      begin
       exitGrandHall:= true;
      end;
    end; { end case }

   end; { end while }
 end;

end.
