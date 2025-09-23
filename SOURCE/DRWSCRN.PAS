unit drwscrn;

interface

uses
 vars,
 commfun,
 errolog,
 ddplus;

procedure drawTitleScreen;
procedure drawTitleChoice;
procedure drawGameStats;
procedure drawList;
procedure drawStats;
procedure drawExit(deathType:integer);
procedure drawInstructions;
procedure drawMegaCityOne;
function damageValue(tempRoll:integer):integer;
function mobDamageValue(passedRoll:integer):integer;
function rezPlayer:boolean;

implementation

procedure drawTitleScreen;
 var
  Ch: char;
  outputString: string;
 begin;
  sclrscr;
  displayfile('./ANS/JTITLE.ANS');
  sgoto_xy(63,20);
  Str(MemAvail,outputString);
  set_color(11,1);
  swrite(outputString);
  sread_char(Ch);
  set_color(8,0);
 end;

procedure drawTitleChoice;
 begin;
  sclrscr;
  displayfile('./ANS/TTLPG.ANS');
  drawTitle(GV.titleColor);
  { BBS Name }
  sgoto_xy(38,12);
  set_color(11,0);
  swrite(GS.BBSName);
  { Compile Date }
  sgoto_xy(36,4);
  swrite(GV.compileDate);
  { Version Number }
  sgoto_xy(53,4);
  swrite(GV.versionNum);

  sgoto_xy(28,16);
  set_color(7,0);
  swrite('What do you want to do:');
  sgoto_xy(52,16);
 end;

procedure drawGameStats;
var
 outputString: string;
 startedYear: string;
 startedMonth: string;
 startedDay: string;
begin
 sclrscr;
 displayfile('./ANS/FRAME.ANS');
 drawTitle(GV.titleColor);
 sgoto_xy(8,4);
 set_color(9,0);
 swriteln('Game Stats');
 sgoto_xy(9,5);
 drawLine(7,15,32);

 sgoto_xy(8,6);
 set_color(9,0);
 swrite(GS.gamePrintTitle);
 set_color(7,0);
 swrite(' was compiled on ');
 set_color(15,0);
 swrite(GV.compileDate);
 set_color(7,0);
 swriteln('.');

 sgoto_xy(8,7);
 set_color(7,0);
 swrite('You are playing version ');
 set_color(9,0);
 swrite(GV.versionNum);
 set_color(7,0);
 swriteln('.');

 sgoto_xy(8,9);
 swrite('This game is registered to the ');
 set_color(15,0);
 swrite(GS.BBSName);
 set_color(7,0);
 swrite('. Thank ');
 set_color(15,0);
 swrite(GS.sysOp);
 set_color(7,0);
 swriteln('.');

 sgoto_xy(8,11);
 swrite('The players are allowed ');
 set_color(15,0);
 swrite(GS.gameTurns);
 swrite(' turns');
 set_color(7,0);
 swrite(', you can spar ');
 set_color(15,0);
 swrite(GS.playerBattles);
 swrite(' times');
 set_color(7,0);
 swrite(' a day.');


 sgoto_xy(8,12);
 swrite('Characters are deleted after ');
 set_color(15,0);
 swrite(GS.inactivity);
 swrite(' days of inactivity');
 set_color(7,0);
 swrite('.');

 sgoto_xy(8,14);
 swrite('The current game has been running since ');
 set_color(15,0);
 startedYear:=copy(GS.dateStarted,0,2);
 startedMonth:=copy(GS.dateStarted,3,2);
 startedDay:=copy(GS.dateStarted,5,2);
 swrite(startedMonth+'/'+startedDay+'/'+startedYear);
 set_color(7,0);
 swrite('.');

 sgoto_xy(8,15);
 swrite('There ');
 if GV.gIndex = 1 then
  begin
   swrite ('is ');
   set_color(15,0);
   swrite ('1 active player');
  end
 else
  begin
   swrite ('are ');
   set_color(15,0);
   Str(GV.gIndex,outputString);
   swrite(outputString);
   swrite(' active players');
  end;
  set_color(7,0);
  swriteln(' in the game right now.');
  swriteln('');
 drawPause(8,17);
end;

procedure drawFrame;
 begin
  sclrscr;
  displayfile('./ANS/FRAME.ANS');
  drawTitle(GV.titleColor);
 end;

procedure drawList;
 var
  i: integer;
  code: integer;
  comPos: integer;
  valRank: integer;
  linePosY: integer;
  nameLength: integer;
  totalSpaces: integer;
  charRace: integer;
  charBackground: integer;
  outputString: string;
 begin
  drawFrame;
  nameLength:= length(GV.chiefJudge)+42;
  comPos:= round((80-nameLength)/2);
  sgoto_xy(comPos,3);
  set_color(9,0);
  swrite(' Judge ');
  set_color(11,0);
  swrite(GV.chiefJudge);
  set_color(9,0);
  swrite(' has taken the law to the lawless. ');

  sgoto_xy(9,4);
  drawLine(7,15,32);
  set_color(7,0);
  sgoto_xy(10,5);
  swrite('Name');
  sgoto_xy(40,5);
  swrite('Lvl');
  sgoto_xy(45,5);
  swrite('Exp');
  sgoto_xy(55,5);
  swrite('Rank');
  sgoto_xy(9,6);
  drawLine(7,15,32);
  i:= 1;
  linePosY:= 7;
  if GV.gIndex=0 then
   begin
    set_color(15,0);
    sgoto_xy(10,linePosY);
    swrite('There are no Street Judges at the moment!');
   end
  else
   begin
    while i<= GV.gIndex do
     begin
      set_color(9,0);
      { Draw Name }
      sgoto_xy(10,linePosY);
      swrite(TP[i].name);

      { draw Level }
      set_color(15,0);
      sgoto_xy(40,linePosY);
      swrite(TP[i].level);
      { draw exp }
      sgoto_xy(45,linePosY);
      swrite(TP[i].exp);
      { draw Rank }
      set_color(5,0);
      sgoto_xy(55,linePosY);
      Val(TP[i].level,valRank,code);
      swrite(displayRank(valRank));

      inc(i);
      inc(linePosY);

     end;
   end;
  drawPause(36,21);
 end;

procedure drawStats;
 var
  outputString: string;
 begin
  sclrscr;
  displayfile('./ANS/STATS.ANS');
  drawTitle(GV.titleColor);
  set_color(15,0);
  sgoto_xy(15,4);
  swrite('Judge '+CP.name);

  { race: always human }
  sgoto_xy(21,6);
  swrite('Human');

  { background }
  sgoto_xy(21,7);
  swrite(displayBackground(CP.background));

  { hitpoints }
  sgoto_xy(21,8);
  set_color(15,0);
  Str(CP.hitpoints,outputString);
  swrite(outputString);
  set_color(9,0);
  swrite(' of ');
  Str(CP.maxhp,outputString);
  set_color(15,0);
  swrite(outputString);

  { rank }
  sgoto_xy(15,9);
  set_color(15,0);
  swrite(displayRank(CP.level));

  { level }
  sgoto_xy(21,11);
  Str(CP.level,outputString);
  swrite(outputString);

  { experience }
  sgoto_xy(21,12);
  Str(CP.exp,outputString);
  swrite(outputString);

  { credits }
  sgoto_xy(21,13);
  set_color(10,0);
  Str(CP.credits,outputString);
  swrite(outputString);

  { bank }
  sgoto_xy(21,14);
  set_color(10,0);
  Str(CP.bankcreds,outputString);
  swrite(outputString);

  { turns }
  sgoto_xy(26,16);
  set_color(15,0);
  Str(CP.turns,outputString);
  swrite(outputString);

  { special attacks }
  sgoto_xy(26,17);
  set_color(15,0);
  Str(CP.spattack,outputString);
  swrite(outputString);

  { player fights }
  sgoto_xy(26,19);
  Str(CP.pbattle,outputString);
  swrite(outputString);

  { pvp wins }
  sgoto_xy(26,20);
  Str(CP.pvpwins,outputString);
  swrite(outputString);

  { sector }
  sgoto_xy(50,19);
  swrite(displaySector(CP.sectorLoc));

  { location }
  sgoto_xy(50,20);
  swrite(displayLocation(CP.sectorLoc));

  { dispatch code }
  sgoto_xy(50,21);
  swrite(displayCode(CP.sectorLoc));

  { weapon }
  sgoto_xy(48,4);
  swrite(displayWeapon(CP.weapon));

  { armor }
  sgoto_xy(48,5);
  swrite(displayArmor(CP.armor));

  { shield }
  sgoto_xy(48,6);
  swrite(displayShield(CP.shield));

  { ammo }
  sgoto_xy(50,15);
  Str(CP.ammo,outputString);
  swrite(outputString);

  { clips }
  sgoto_xy(50,16);
  Str(CP.clips,outputString);
  swrite(outputString);

  { strength }
  sgoto_xy(55,8);
  Str(CP.strength,outputString);
  swrite(outputString);

  { endurance }
  sgoto_xy(55,9);
  Str(CP.endurance,outputString);
  swrite(outputString);

  { dexterity }
  sgoto_xy(55,10);
  Str(CP.dexterity,outputString);
  swrite(outputString);

  { intelligence }
  sgoto_xy(55,11);
  Str(CP.intelligence,outputString);
  swrite(outputString);

  { offense bonus }
  sgoto_xy(71,8);
  Str(CP.offenseBonus,outputString);
  swrite(outputString);

  { defense bonus }
  sgoto_xy(71,9);
  Str(CP.defenseBonus,outputString);
  swrite(outputString);

  { med pack }
  sgoto_xy(71,15);
  Str(CP.medpack,outputString);
  swrite(outputString);

  { draw pause }
  drawPause(36,23);
 end;

procedure drawExit(deathType:integer);
 begin

  { if deathType=deathAlive then
   begin
    sclrscr;
    displayfile('./ANS/FRMTTL.ANS');
   end
  else
   clearTextScreen; }

  sclrscr;
  displayfile('./ANS/FRMTTL.ANS');
  drawTitle(GV.titleColor);
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Logging Off');
  set_color(7,0);
  swrite(':                                ');

  if CP.hitpoints>0 then
   begin
    if CP.sleepLoc=locComplexOmega then
     begin
      sgoto_xy(9,6);
      set_color(9,0);
      swrite('You crawl into bed. It''s good to have an apartment of your own.');
      sgoto_xy(9,7);
      swrite('You look over the wanted list. Some of these guys are tough, but');
      sgoto_xy(9,8);
      swrite('you know you''ll take them down. Walter shuts off the lights.');
      drawPause(9,10);
     end;

    if CP.sleepLoc=locMegaCityOne then
     begin
      sgoto_xy(9,6);
      set_color(9,0);
      swrite('You make your way back to Complex Omega before logging off.');
      sgoto_xy(9,7);
      swrite('Entering your apartment, Walter greets you. Taking off your');
      sgoto_xy(9,8);
      swrite('helmet, you give it to the service-bot.');
      drawPause(9,10);
     end;
   end
  else
   begin
    sgoto_xy(9,6);
    set_color(15,0);
    swrite('Hammered to bits?!?');
    sgoto_xy(9,8);
    set_color(9,0);
    if deathType=deathTraining then
     begin
      swrite('The drone sputters then dies as it shuts itself off.');
      sgoto_xy(9,9);
      swrite('The corporal says, ');
      set_color(7,0);
      swrite('"');
      set_color(11,0);
      swrite('Not again.');
      set_color(7,0);
      swrite('"');
      set_color(9,0);
      swrite(' He''ll be the one to clean it up.');
      sgoto_xy(9,10);
      swrite('He''ll also have to drag your body to the bacta tanks.');
      drawPause(9,12);
     end
    else
     begin
      swrite('At some point during the night, the Judges bring back what''s');
      sgoto_xy(9,9);
      swrite('left of your body to the bacta tanks. There, you can rest in');
      sgoto_xy(9,10);
      swrite('in blue liquid until morning.');
      drawPause(9,12);
     end;
   end;

 end;

procedure drawInstructions;
 var
  P: text;
  s: string;
  tempVal: integer;
  code: integer;
 begin
  sclrscr;
  drawSpace(24);
  set_color(11,0);
  swriteln('Instructions For Judge Dredd');
  drawLine(7,15,39);

  { load Instructions from INS.DAT }
  assign(P,'./DATA/INS.DAT');
  reset(P);
  while not EOF(P) do
  begin
   readln(P,s);
   if s=',' then
    begin
     drawPause(0,24);
    end
   else
    begin
     if s='*' then
      begin
       readln(P,s);
       Val(s,tempVal,code);
       set_color(tempVal,0);
      end
     else
      begin
       swriteln(s);
      end;
    end;
  end;
  close(P);
 end;

procedure loadStationNews;
 var
  F: text;
  s: string;
  pos: integer;
  last: integer;
  pIndex: integer;
  tempStory: integer;
  tempLoc: integer;
 begin
 assign(F,'./DATA/ALERTS.DAT');
 reset(F);

 tempLoc:=CP.sectorLoc;
 if tempLoc>1 then
  begin
   while tempLoc>1 do
    begin
     readln(F,s); { skip location name }
     readln(F,s); { skip news line 1 }
     readln(F,s); { skip news line 2 }
     readln(F,s); { skip news line 3 }
     readln(F,s); { skip news line 4 }
     readln(F,s); { skip news line 5 }
     readln(F,s); { skip news line 6 }
     dec(tempLoc);
    end;
  end;
  { read first line of station news }
  readln(F,s);  {  location name placeholder }
  { news report 1 }
  inc(GV.cityNewsStory);
  if GV.cityNewsStory>3 then GV.cityNewsStory:=1;
  tempStory:= GV.cityNewsStory;
  case tempStory of
   2:
    begin
     readln(F,s);
     readln(F,s);
    end;
   3:
    begin
     readln(F,s);
     readln(F,s);
     readln(F,s);
     readln(F,s);
    end;
  end;
  readln(F,s);
  CS.sectorAlert1:=s;
  readln(F,s);
  CS.sectorAlert2:=s;
  close(F);
 end;

procedure drawSectorNews;
 begin
  loadStationNews;
  set_color(15,0);
  sgoto_xy(28,4);
  swrite('                 ');
  sgoto_xy(53,4);
  swrite('             ');
  sgoto_xy(11,19);
  swrite('                                                             ');
  sgoto_xy(11,20);
  swrite('                                                             ');
  sgoto_xy(27,4);
  swrite(displaySector(CP.sectorLoc));
  sgoto_xy(50,4);
  swrite(displayLocation(CP.sectorLoc));
  sgoto_xy(11,19);
  swrite(CS.sectorAlert1);
  sgoto_xy(11,20);
  swrite(CS.sectorAlert2);
 end;

procedure drawMegaCityOne;
 begin;
  sclrscr;
  displayfile('./ANS/MCO.ANS');
  drawTitle(GV.titleColor);
  drawSectorNews;

  sgoto_xy(20,13);
  set_color(7,0);
  swrite('Your choice, ');
  set_color(15,0);
  swrite('Judge');
  set_color(7,0);
  swrite(': ');
  { park cursor }
  sgoto_xy(40,13);
 end;

procedure loadDamageRoll(passedWeapon:integer);
 var
  tempLow: integer;
  tempHigh: integer;
 begin
  tempLow:= 1;
  case passedWeapon of
   { judge's weapons }
   weaponLawgiverMkI: tempLow:=2;
   weaponWidowMaker: tempLow:=2;
   weaponMagonPulser: tempLow:=2;
   weaponLawgiverMkII: tempLow:=3;
   weaponHandCannon: tempLow:=3;
   weaponPacifier: tempLow:=3;
   weaponLawrod: tempLow:=4;
   weaponWallGun: tempLow:=4;
   weaponShotBlaster: tempLow:=4;
   weaponPlasmaRifle: tempLow:=5;
   { mob melee weapons }
   weaponKnife: tempLow:=1;
   weaponHandSpikes: tempLow:=2;
   weaponDagger: tempLow:=2;
   weaponElectroWhip: tempLow:=2;
   weaponVibroKnife: tempLow:=3;
   weaponBat: tempLow:=3;
   weaponMaul: tempLow:=3;
   weaponGravityMace: tempLow:=3;
   weaponGravityHammer: tempLow:=4;
   weaponVibroSword: tempLow:=4;
   { mob ranged weapons }
   weaponHypoDart: tempLow:=1;
   weaponStumpGun: tempLow:=2;  { shotgun }
   weaponSpitGun: tempLow:=2;
   weaponSonicBlaster: tempLow:=2;
   weaponCombatRifle: tempLow:=3;
   weaponLaserRifle: tempLow:=3;
   weaponHeavySpitter: tempLow:=3;
   weaponHeavyLaser: tempLow:=3;
   weaponSonicCannon: tempLow:=4;
   weaponDisintegrator: tempLow:=4;
  end;
  SR.rollLow:= tempLow;

  tempHigh:= 4;
  case passedWeapon of
   { judge's weapons }
   weaponLawgiverMkI: tempHigh:=4;  { 8 }
   weaponWidowMaker: tempHigh:=5;  { 10 }
   weaponMagonPulser: tempHigh:=6;  { 12 }
   weaponLawgiverMkII: tempHigh:=6; { 18 }
   weaponHandCannon: tempHigh:=8;  { 24 }
   weaponPacifier: tempHigh:=10;  { 30 }
   weaponLawrod: tempHigh:=8; { 32 }
   weaponWallGun: tempHigh:=9; { 36 }
   weaponShotBlaster: tempHigh:=10;  { 40 }
   weaponPlasmaRifle: tempHigh:=10;  { 50 }
   { mob melee weapons }
   weaponKnife: tempHigh:=4; { 4 }
   weaponHandSpikes: tempHigh:=4; { 8 }
   weaponDagger: tempHigh:=6; { 12 }
   weaponElectroWhip: tempHigh:=8;  { 16 }
   weaponVibroKnife: tempHigh:=6; { 18 }
   weaponBat: tempHigh:=7; { 21 }
   weaponMaul: tempHigh:=8; { 24 }
   weaponGravityMace: tempHigh:=10; { 30 }
   weaponGravityHammer: tempHigh:=8; { 32 }
   weaponVibroSword: tempHigh:=10; { 40 }
   { mob ranged weapons }
   weaponHypoDart: tempHigh:=4; { 4 }
   weaponStumpGun: tempHigh:=4; { 8 } { shotgun }
   weaponSpitGun: tempHigh:=6; { 12 }
   weaponSonicBlaster: tempHigh:=8;  { 16 }
   weaponCombatRifle: tempHigh:=6; { 18 }
   weaponLaserRifle: tempHigh:=7; { 21 }
   weaponHeavySpitter: tempHigh:=8; { 24 }
   weaponHeavyLaser: tempHigh:=10; { 30 }
   weaponSonicCannon: tempHigh:=8; { 32 }
   weaponDisintegrator: tempHigh:=10; { 40 }
  end;
  SR.rollHigh:= tempHigh;

 end;

function damageValue(tempRoll:integer):integer;
 var
  i: integer;
  toHit:integer;
  tempAttack:integer;
  damageRoll:integer;
  outputString: string;
 begin
  tempAttack:= CP.offenseBonus + (CP.weapon*10);
  toHit:= (100 + tempAttack) - CM.mobDB;
  damageRoll:= 0;

  { debug output for player toHit variable }
  if GV.debug=true then
   begin
    sgoto_xy(7,23);
    set_color(15,0);
    swrite('PH');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    str(tempRoll,outputString);
    swrite(outputString);
    set_color(7,0);
    swrite(' < ');
    set_color(15,0);
    swrite('PTH');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    str(toHit,outputString);
    swrite(outputString+'    ');
   end;

  if tempRoll<toHit then
   begin
    { calculates SR.rollHigh & SR.rollLow }
    loadDamageRoll(CP.weapon);
    for i:= 1 to SR.rollLow do
     begin
      damageRoll:= damageRoll+random(SR.rollHigh)+1;
     end;
   end;

  damageValue:= damageRoll;
 end;

function mobDamageValue(passedRoll:integer):integer;
 var
  i: integer;
  toHit:integer;
  damageRoll:integer;
  tempDefense: integer;
  outputString: string;
 begin
  tempDefense:= CP.defenseBonus + (CP.armor*10);
  toHit:= CM.mobOB - tempDefense;
  damageRoll:= 0;

  { debug output for monster toHit variable }
  if GV.debug=true then
   begin
    sgoto_xy(57,23);
    set_color(15,0);
    swrite('MH');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    str(passedRoll,outputString);
    swrite(outputString);
    set_color(7,0);
    swrite(' < ');
    set_color(15,0);
    swrite('MTH');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    str(toHit,outputString);
    swrite(outputString+'    ');
   end;

  if passedRoll<toHit then
   begin
    { calculates SR.rollHigh & SR.rollLow }
    loadDamageRoll(CM.mobWeapon);
    for i:= 1 to SR.rollLow do
     begin
      damageRoll:= damageRoll+random(SR.rollHigh)+1;
     end;
   end;

  mobDamageValue:= damageRoll;
 end;

function rezPlayer:boolean;
 var
  Ch: char;
  isRobbed: integer;
 begin
  rezPlayer:= false;
  if CP.deathType=deathRezzed then
   begin
    rezPlayer:= true;
    CP.status:= deathAlive;
    CP.deathType:= deathAlive;
    CP.hitpoints:=CP.maxhp;
    sclrscr;
    displayfile('./ANS/FRAME.ANS');
    drawTitle(GV.titleColor);
    sgoto_xy(9,4);
    set_color(9,0);
    swrite('Suddenly, you wake in a blue liquid solution. Breathing apparatus');
    sgoto_xy(9,5);
    swrite('going down your throat. Then you''re violently pulled out of the');
    sgoto_xy(9,6);
    swrite('large vat as technicians quickly remove the tube. Once you can');
    sgoto_xy(9,7);
    swrite('breathe on your own again, they clean you up and send you out.');
    drawPause(9,9);
   end;
  if CP.sleepLoc=locComplexOmega then
   begin
    rezPlayer:= true;
    sclrscr;
    set_color(9,0);
    swriteln('');
    swriteln('  After resting in Complex Omega, you''re ready to take on Mega-City One.');
    swriteln('  You strap on your sidearm, stepping out into Sector 44.');
    swriteln('');
    drawPause(0,0);
   end;

  end;

end.
