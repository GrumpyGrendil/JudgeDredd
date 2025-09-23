(* Star Law - Started 4/21/24 *)
(* Judge Dredd - Started 4/14/25 *)

(* Things To Do: *)
(* Other Places - Main Menu *)
(* Spare With Judge (PVP) - Academy of Law *)
(* Buy Implants - Hospital *)

program dredd;

uses
 vars,
 commfun,
 errolog,
 loadrtn,
 mntcrtn,
 drwscrn,
 ctrlrtn,
 ddplus;

var
 Ch: char;
 tempPlayer: boolean;
 outputString: string;
 exitChoice: boolean;
begin;
 GV.compileDate:= '9/21/25';
 GV.versionNum:= '1.0';
 GV.debug:= false;
 GV.drawDroids:= false;
 GV.drawMonsterManual:= false;
 GV.drawWanted:= false;
 GV.colorText:= 9;
 GV.colorSpeech:= 11;
 GV.colorTitle:= 5;
 { if player levels, lets them know 1 time before fighting }
 GV.checkLevel:= true;
 GV.titleColor:=11; { Cyan }
 GS.gameTitle:='JUDGE DREDD';
 GS.gamePrintTitle:= 'Judge Dredd';
 saveexitproc:= exitproc;
 exitproc:= @myexit1;

 charLoc:= 0;
 GV.saveCurrentGame:= true;
 randomize;

 initdoordriver('JUDGE.CTL');
 progname:='JUDGE DREDD';
 ansion:= true;
 drawTitleScreen;
 ansion:= false;

 checkMaintenance;
 (* load Total Players TP[].info *)
 loadTP;
 (* load Total Mobs TM[].info *)
 loadTM;
 (* load Total Wanted NPCs TW[].info *)
 loadTW;
 (* load Game Stats GS.info *)
 loadGS;
 (* load Exp Needed To Level *)
 loadLevels;
 (* load Combat Droids *)
 loadCD;


 if USER_LAST_NAME= '' then
  begin
   CP.handle:= USER_FIRST_NAME
  end
 else
  CP.handle:= USER_FIRST_NAME + '^' + USER_LAST_NAME;

 while GV.appExit=false do
  begin
   drawTitleChoice;
   exitChoice:= false;
   while exitChoice = false do
    begin
     sread_char(Ch);
     case UpCase(Ch) of
      'I','L','G','E','B': exitChoice:= true;
     end;
    end;

   if UpCase(Ch)='I' then
    begin
     set_color(9,0);
     swriteln('');
     drawInstructions;
     swriteln('');
     drawPause(0,0);
    end;
   { keypress L }
   if UpCase(Ch)='L' then drawList;
   { keypress G }
   if UpCase(Ch)='G' then drawGameStats;
   { keypress E }
   if UpCase(Ch)='E' then
    begin
     tempPlayer:=findCurrentPlayer;

     if tempPlayer=false then
      begin
        GV.appExit:= true;
      end
     else
      begin
       loginPlay;
       { saves game on exit }
       if GV.saveCurrentGame = true then saveGame;
       if GV.printExit=true then
        begin
         drawExit(CP.deathType);
        end;
       GV.appExit:= true;
      end;
    end;
   { keypress B }
   if UpCase(Ch)='B' then
    begin
     GV.appExit:= true;
    end;

  end;
end.
