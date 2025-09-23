unit loadrtn;

interface

uses
 vars,
 commfun,
 errolog,
 ddplus;

procedure loadGS;
procedure loadLevels;
function loadTP:integer;
procedure loadTM;
procedure loadTW;
procedure loadCD;
procedure writeWantedList;

implementation

procedure writeWantedList;
 var
  G: text;
  i: integer;
  code: integer;
  tempVal: integer;
  outputString: string;
 begin
  assign(G,'./DATA/WANTED.DAT');
  rewrite(G);

  for i:=0 to GV.wIndex do
   begin
    writeln(G,TW[i].wantedFirstName+','
    +TW[i].wantedLastName+','
    +TW[i].wantedHP+','
    +TW[i].wantedWeapon+','
    +TW[i].wantedArmor+','
    +TW[i].wantedOB+','
    +TW[i].wantedDB+','
    +TW[i].wantedReward+','
    +TW[i].wantedExp+',999');
    writeln(G,TW[i].wantedDeath);
   end;
   close(G);
 end;

procedure loadGS;
var
 F: text;
 s: string;
 outputString: string;
 pos: integer;
 last: integer;
begin
 assign(F,'./DATA/REG.DAT');
 reset(F);
 readln(F,s);
 close(F);

 last:=0;
 pos:=last+1;
 while (pos<=length(s)) and (s[pos]<>',') do
  inc(pos);
 GS.BBSName := copy(s,last+1,(pos-last-1));

 last:=pos;
 pos:=last+1;
 while (pos<=length(s)) and (s[pos]<>',') do
  inc(pos);
 GS.sysOp := copy(s,last+1,(pos-last-1));

 last:=pos;
 pos:=last+1;
 while (pos<=length(s)) and (s[pos]<>',') do
  inc(pos);
 GS.dateStarted := copy(s,last+1,(pos-last-1));

 assign(F,'JUDGE.CFG');
 reset(F);
 readln(F,s);
 close(F);

 GS.gameTurns:= Copy(s,10,2);
 GS.inactivity:= Copy(s,13,3);
 GS.playerBattles:= Copy(s,17,1);
end;

procedure loadLevels;
var
 F: text;
 s: string;
 testLine: string;
 i: integer;
 pIndex: integer;
 pos: integer;
 code: integer;
 last: integer;
 tempLevel: longint;

begin
 assign(F,'./DATA/LVL.DAT');
 reset(F);
 pIndex:=1;
 while not EOF(F) do
  begin
   readln(F,s);
   if s<>'' then
    begin
     testLine:= copy(s,0,1);
     if testLine<>'*' then
      begin
       last:=0;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       LD[pIndex].expNeeded := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       LD[pIndex].gainedHP := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       LD[pIndex].gainedDefense := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       LD[pIndex].gainedAttack := copy(s,last+1,(pos-last-1));
      { Increment ONLY If Line Found }
      inc(pIndex);
      end;
    end;
  end;
 close(F);
end;

function loadTP:integer;
var
 P: text;
 s: string;
 pos: integer;
 last: integer;
 pIndex: integer;
 fileGood: boolean;
 outputString: string;
 Ch: char;
 tempVal: integer;
 code: integer;
 i: integer;
begin
 { clear the array for player REMOVE }
 pIndex:=1;
 while pIndex <= 50 do
 begin
  TP[pIndex].handle:= '';
  TP[pIndex].name:= '';
  TP[pIndex].turns:= '';
  TP[pIndex].pbattle:= '';
  TP[pIndex].totaldays:= '';
  { --- new shit --- }
  TP[pIndex].daysInGame:= '';
  TP[pIndex].dailyLogin:= '';
  TP[pIndex].perpsKilled:= '';
  TP[pIndex].bossesKilled:= '';
  TP[pIndex].deaths:= '';
  { --- new shit ---}
  TP[pIndex].sex:= '';
  TP[pIndex].background:= '';
  TP[pIndex].strength:= '';
  TP[pIndex].endurance:= '';
  TP[pIndex].dexterity:= '';
  TP[pIndex].intelligence:= '';
  TP[pIndex].shield:= '';
  TP[pIndex].ammo:= '';
  TP[pIndex].clips:= '';
  TP[pIndex].medpack:= '';
  TP[pIndex].hitpoints:= '';
  TP[pIndex].maxhp:= '';
  TP[pIndex].status:= '';
  TP[pIndex].deathType:= '';
  TP[pIndex].exp:= '';
  TP[pIndex].level:= '';
  TP[pIndex].offenseBonus:= '';
  TP[pIndex].defenseBonus:= '';
  TP[pIndex].spattack:= '';
  TP[pIndex].spmax:= '';
  TP[pIndex].pvpwins:='';
  TP[pIndex].credits:= '';
  TP[pIndex].bankcreds:= '';
  TP[pIndex].weapon:= '';
  TP[pIndex].armor:= '';
  TP[pIndex].sleepLoc:= '';
  TP[pIndex].sectorLoc:= '';
  { new shit }
  TP[pIndex].wantedOne:='';
  TP[pIndex].wantedTwo:='';
  TP[pIndex].wantedThree:='';
  TP[pIndex].wantedFour:='';

  inc(pIndex);
 end;

 { load TP: Total Players from the Player File }
 GV.gIndex:=1;
 pIndex:=1;

 fileGood:= FileExists('JUDGE.PLR');
 if fileGood=true then
  begin
   assign(P,'JUDGE.PLR');
   reset(P);
  end
 else
  begin
   assign(P,'JUDGE.PLR');
   rewrite(P);
   close(P);
   reset(P);
  end;


 while not EOF(P) do
 begin
  readln(P,s);
  if s<>'' then
   begin
    last:=0;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].handle := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].name := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].turns := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].pBattle := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].totaldays := copy(s,last+1,(pos-last-1));

    { --- new shit --- }

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].daysInGame := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].dailyLogin := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].perpsKilled := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].bossesKilled := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].deaths := copy(s,last+1,(pos-last-1));

    { --- new shit --- }

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].sex := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].background := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].strength := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].endurance := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].dexterity := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].intelligence := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].shield := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].ammo := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].clips := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].medpack := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].hitpoints := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].maxhp := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].status := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].deathType := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].exp := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].level := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].offenseBonus := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].defenseBonus := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].spattack := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].spmax := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].pvpwins := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].credits:= copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].bankCreds:= copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].weapon := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
    inc(pos);
    TP[pIndex].armor := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].sleepLoc := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].sectorLoc := copy(s,last+1,(pos-last-1));

    { --- new shit --- }

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].wantedOne := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].wantedTwo := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].wantedThree := copy(s,last+1,(pos-last-1));

    last:=pos;
    pos:=last+1;
    while (pos<=length(s)) and (s[pos]<>',') do
     inc(pos);
    TP[pIndex].wantedFour := copy(s,last+1,(pos-last-1));

    inc(pIndex);
   end
 end;
 { Set Global Index for Total Players }
 GV.gIndex:= pIndex-1;
 { close JUDGE.PLR }
 close(P);
 { Return Total Loaded }
 loadTP:=pIndex;
end;

procedure loadTM;
var
 P: text;
 s: string;
 i: integer;
 lineTest: string;
 pos: integer;
 last: integer;
 pIndex: integer;
 tempVal1: integer;
 tempVal2: integer;
 code: integer;
 mainColor: integer;
 highColor: integer;
 Ch: char;
begin
 { load TM: Total Monster from the MM.DAT }
 pIndex:=1;
 assign(P,'./DATA/MM.DAT');
 reset(P);

 while not EOF(P) do
  begin
   readln(P,s);
   if s<>'' then
    begin
     lineTest:= copy(s,0,1);
     if lineTest <> '*' then
      begin
       last:=0;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobName := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobHP := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobWeapon := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobArmor := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobOB := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobDB := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobExp := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobCredits := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       TM[pIndex].mobLevel := copy(s,last+1,(pos-last-1));

       readln(P,s);
       TM[pIndex].mobDeath := s;

       inc(pIndex);
      end;
    end
  end;
 close(P);

 GV.totalMobs:= pIndex-1;

 mainColor:=1;
 highColor:=11;

 if GV.drawMonsterManual = true then
  begin
   swriteln('Monster Manual:');
   for i:= 1 to pIndex-1 do
    begin
     { name & hp }
     swriteln('');
     set_color(mainColor,0);
     swrite('Name: ');
     set_color(highColor,0);
     swrite(TM[i].mobName);
     set_color(mainColor,0);
     swrite(' / HP: ');
     set_color(highColor,0);
     swriteln(TM[i].mobHP);
     { weapon & armor & exp}
     val(TM[i].mobWeapon,tempVal1,code);
     val(TM[i].mobArmor,tempVal2,code);
     set_color(mainColor,0);
     swrite('Weapon: ');
     set_color(highColor,0);
     swrite(displayWeapon(tempVal1));
     set_color(mainColor,0);
     swrite(' / Armor: ');
     set_color(highColor,0);
     swrite(displayArmor(tempVal2));
     set_color(mainColor,0);
     swrite(' / Exp: ');
     set_color(highColor,0);
     swriteln(TM[i].mobExp);
     { ob & db }
     set_color(mainColor,0);
     swrite('OB: ');
     set_color(highColor,0);
     swrite(TM[i].mobOB);
     set_color(mainColor,0);
     swrite(' / DB: ');
     set_color(highColor,0);
     swriteln(TM[i].mobDB);
     { creadis & level }
     set_color(mainColor,0);
     swrite('Credits: ');
     set_color(highColor,0);
     swrite(TM[i].mobCredits);
     set_color(mainColor,0);
     swrite(' / Level: ');
     set_color(highColor,0);
     swrite(TM[i].mobLevel);
     { death }
     swriteln('Death:');
     set_color(highColor,0);
     swriteln('  '+TM[i].mobDeath);
     swriteln('');
     sread_char(Ch);
    end;
  end;
end;

procedure loadTW;
 var
  W: Text;
  s: string;
  i: integer;
  pos: integer;
  last: integer;
  pIndex: integer;
  tempVal: integer;
  code: integer;
  lineTest: string;
  outputString: string;
 begin
  { load TW: Wanted NPCs from WANTED.DAT }
  pIndex:=0;
  assign(W,'./DATA/WANTED.DAT');
  reset(W);

  while not EOF(W) do
   begin
    readln(W,s);
    if s<>'' then
     begin
      lineTest:= copy(s,0,1);
      if lineTest <> '*' then
       begin
        last:=0;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedFirstName := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedLastName := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedHP := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedWeapon := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedArmor := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedOB := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedDB := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedReward := copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        TW[pIndex].wantedExp := copy(s,last+1,(pos-last-1));

        readln(W,s);
        TW[pIndex].wantedDeath:= s;

        inc(pIndex);
       end;
     end;
   end;
  GV.wIndex:= pIndex-1;

  if GV.drawWanted=true then
   begin
    for i:=0 to GV.wIndex do
     begin
      str(i,outputString);
      set_color(11,0);
      swriteln('Wanted Criminal # '+outputString);
      set_color(15,0);
      swriteln('Name: '+TW[i].wantedFirstName+' '+TW[i].wantedLastName);
      swriteln('Hit Points: '+TW[i].wantedHP);
      val(TW[i].wantedWeapon,tempVal,code);
      swriteln('Weapon: '+displayWeapon(tempVal));
      swriteln('OB: '+TW[i].wantedOB+' | DB: '+TW[i].wantedDB);
      swriteln('Reward: '+TW[i].wantedReward+ ' | Exp: '+TW[i].wantedExp);
      swriteln('Death: '+TW[i].wantedDeath);
      swriteln('');
      swriteln('');
      swriteln('');
      swriteln('');
      swriteln('');
      drawPause(36,21);
     end;
   end;

  close(W);
end;

procedure loadCD;
 var
  P: text;
  s: string;
  i: integer;
  lineTest: string;
  outputString: string;
  pos: integer;
  last: integer;
  pIndex: integer;
  Ch: char;
 begin
  { load DD: Droid Data from the DD.DAT }
  pIndex:=1;
  assign(P,'./DATA/DD.DAT');
  reset(P);

  while not EOF(P) do
   begin
    readln(P,s);
    if s <>'' then
     begin
      lineTest:= copy(s,0,1);
      if lineTest <> '*' then
       begin
        last:=0;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        DD[pIndex].droidName:= copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        DD[pIndex].droidHP:= copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        DD[pIndex].droidOffense:= copy(s,last+1,(pos-last-1));

        last:=pos;
        pos:=last+1;
        while (pos<=length(s)) and (s[pos]<>',') do
         inc(pos);
        DD[pIndex].droidDefense:= copy(s,last+1,(pos-last-1));

        inc(pIndex);
       end;
     end;
   end;
  close(P);

  if GV.drawDroids = true then
   begin
    swriteln('Driods:');
    { for i:= 1 to pIndex-1 do }
    for i:= 1 to 10 do
     begin
      swriteln('');
      swriteln('Name: '+DD[i].droidName+' / HP: '+DD[i].droidHP);
      swriteln('Offense: '+DD[i].droidOffense+' / Defense: '+DD[i].droidDefense);
      str(i,outputString);
      swriteln('Level: '+outputString);
      swriteln('');
      sread_char(Ch);
     end;
   end;
 end;

end.
