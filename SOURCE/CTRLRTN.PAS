unit ctrlrtn;

interface

uses
 vars,
 commfun,
 errolog,
 crtenew,
 expcity,
 hospitl,
 grndhll,
 acdmylw,
 mmutual,
 cpomega,
 drwscrn,
 ddplus;

procedure playGame;
procedure loginPlay;

function findCurrentPlayer:boolean;

implementation

procedure loadCP;
var
 code: integer;
 longcode: integer;
begin
 CP.name:= TP[charLoc].name;
 Val(TP[charLoc].turns,CP.turns,code);
 Val(TP[charLoc].pbattle,CP.pbattle,code);
 Val(TP[charLoc].totaldays,CP.totaldays,longcode);
 { --- new shit --- }
 Val(TP[charLoc].daysInGame,CP.daysInGame,longcode);
 Val(TP[charLoc].dailyLogin,CP.dailyLogin,code);
 Val(TP[charLoc].perpsKilled,CP.perpsKilled,longcode);
 Val(TP[charLoc].bossesKilled,CP.bossesKilled,code);
 Val(TP[charLoc].deaths,CP.deaths,code);
 { --- new shit --- }
 Val(TP[charLoc].sex,CP.sex,code);
 Val(TP[charLoc].background,CP.background,code);
 Val(TP[charLoc].strength,CP.strength,code);
 Val(TP[charLoc].endurance,CP.endurance,code);
 Val(TP[charLoc].dexterity,CP.dexterity,code);
 Val(TP[charLoc].intelligence,CP.intelligence,code);
 Val(TP[charLoc].shield,CP.shield,code);
 Val(TP[charLoc].ammo,CP.ammo,code);
 Val(TP[charLoc].clips,CP.clips,code);
 Val(TP[charLoc].medpack,CP.medpack,code);
 Val(TP[charLoc].hitpoints,CP.hitpoints,code);
 Val(TP[charLoc].maxhp,CP.maxhp,code);
 Val(TP[charLoc].status,CP.status,longcode);
 Val(TP[charLoc].deathType,CP.deathType,code);
 Val(TP[charLoc].exp,CP.exp,longcode);
 Val(TP[charLoc].level,CP.level,code);
 Val(TP[charLoc].offenseBonus,CP.offenseBonus,code);
 Val(TP[charLoc].defenseBonus,CP.defenseBonus,code);
 Val(TP[charLoc].spattack,CP.spattack,code);
 Val(TP[charLoc].spmax,CP.spmax,code);
 Val(TP[charLoc].pvpwins,CP.pvpwins,longcode);
 Val(TP[charLoc].credits,CP.credits,longcode);
 Val(TP[charLoc].bankcreds,CP.bankcreds,longcode);
 Val(TP[charLoc].weapon,CP.weapon,code);
 Val(TP[charLoc].armor,CP.armor,code);
 Val(TP[charLoc].sleepLoc,CP.sleepLoc,code);
 Val(TP[charLoc].sectorLoc,CP.sectorLoc,code);
 { --- new shit --- }
 Val(TP[charLoc].wantedOne,CP.wantedOne,code);
 Val(TP[charLoc].wantedTwo,CP.wantedTwo,code);
 Val(TP[charLoc].wantedThree,CP.wantedThree,code);
 Val(TP[charLoc].wantedFour,CP.wantedFour,code);

end;

function findCurrentPlayer:boolean;
var
 i: integer;
 pFound: boolean;
 outputString: string;
begin
 pFound:= false;
 i:= 1;
 while i <= GV.gIndex do
 begin
  if CP.handle = TP[i].handle then
   begin
    pFound:= true;
    charLoc:= i;
   end;
  inc(i);
 end;

 if pFound=true then loadCP
 else pFound:=createNew;
 findCurrentPlayer:=pFound;
end;



procedure checkLogin;
 begin
  if CP.dailyLogin=notLoggedIn then
   begin
    CP.dailyLogin:= loggedInAlready;
    inc(CP.daysInGame);
   end;
 end;



procedure playGame;
var
 Ch: char;
 outputString: string;
 tempTest: boolean;
 tempLength: integer;
 choiceGame: boolean;
begin
 GV.printExit:= true;
 GV.mainLoop:= true;
 CP.sleepLoc:= locMegaCityOne;
 { Main Game Loop }

 drawMegaCityOne;
 while GV.mainLoop = true do
  begin
   choiceGame:= false;
   while choiceGame = false do
    begin
     sread_char(Ch);
     case UpCase(Ch) of
      'E','G','A','O','L','Q','M','C','V','H': choiceGame:= true;
     end;
    end;

   case UpCase(Ch) of
    { Explore City }
   'E':
     begin
      exploreMCOne;
      if CP.deathType=deathAlive then drawMegaCityOne;
     end;
    { Grand Hall of Justice }
    'G':
     begin
      CP.sectorLoc:= cityHallofJustice;
      enterGrandHall;
      if CP.deathType=deathAlive then drawMegaCityOne;
     end;
    { Academy of Law }
    'A':
     begin
      CP.sectorLoc:= cityAcademyofLaw;
      enterAcademyofLaw;
      if CP.deathType=deathAlive then drawMegaCityOne;
     end;
    { Hospital }
    'H':
     begin
      hospitalHeals(true);
      drawMegaCityOne;
     end;
    { Complex Omega }
    { false = player logged off in the complex }
    'C':
     begin
      if complexOmega=true then drawMegaCityOne;
     end;
    { Mega Mutaul - Bank }
    'M':
     begin
      megaMutual(locMegaCityOne);
      drawMegaCityOne;
     end;
    { Quit Game }
    'Q':
     begin
      CP.sectorLoc:= cityHallofJustice;
      CP.sleepLoc:= locMegaCityOne;
      GV.mainLoop:= false;
     end;
    { View Stats }
    'V':
     begin
      drawStats;
      drawMegaCityOne;
     end;
    { List Players }
    'L':
     begin
      drawList;
      drawMegaCityOne;
     end;
    { Other Places }
{   'O':
     begin
      enterBar;
      drawMegaCityOne;
     end;
}
   end;
  end;
end;

procedure loginPlay;
 var
  tempSector: integer;
  outputString: string;
 begin

  case CP.deathType of
   deathAlive, deathRezzed, deathAFK:
    begin
     { sets deathType from deathRezzed to deathAlive - also sets dailyLogIn & increments nightsSeen }
     if rezPlayer=false then
      begin
       { drawNews; }
       if CP.exp>0 then
        begin
         sclrscr;
         set_color(9,0);
         swriteln('');
         tempSector:= random(10)+1;
         swriteln('  Police reports are coming in with high criminal activity around');
         outputString:=displayLocation(tempSector);
         swrite('  ');
         { put a 'the' before these three locations }
         case tempSector of
          cityAggroDome, cityMegaMart:
           begin
            swrite('the ');
           end;
         end;
         swriteln(outputString+'.');
         swriteln('');
         swriteln('  ');
         swriteln('  You exit Complex Omega into the plaza just outside the Grand Hall.');
         swriteln('  Checking your sidearm, you''re ready to take on Mega-City One.');
         swriteln('');
         drawPause(0,0);
        end;
      end;
      checkLogin;
      drawStats;
      playGame;
    end;
   deathPVP:
    begin
     drawStats;
     sclrscr;
     swriteln('');
     set_color(7,0);
     swriteln('  You have been defeated in battle, trying to cut your teeth against');
     swriteln('  another Street Judge.');
     set_color(15,0);
     swriteln('');
     swriteln('  Come Back Tomorrow!');
     swriteln('');
     drawPause(0,0);
    end;
   deathHealingTanks:
    begin
     drawStats;
     sclrscr;
     swriteln('');
     set_color(GV.colorText,0);
     swriteln('  You have fallen in service of the Justice Department.');
     swriteln('  You now rest in a vat of blue liquid filled with nanites, slowly recovering.');
     set_color(15,0);
     swriteln('');
     swriteln('  Come Back Tomorrow!');
     swriteln('');
     drawPause(0,0);
    end;
   deathTraining:
    begin
     drawStats;
     sclrscr;
     swriteln('');
     set_color(13,0);
     swriteln('  You have fallen training for your next rank.');
     set_color(9,0);
     swriteln('  You now rest in a vat of blue liquid filled with nanites, slowly recovering.');
     set_color(15,0);
     swriteln('');
     swriteln('  Come Back Tomorrow!');
     swriteln('');
     drawPause(0,0);
    end;

  end;
 end;
end.
