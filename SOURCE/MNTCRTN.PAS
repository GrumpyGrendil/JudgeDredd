unit mntcrtn;

interface

uses
 dos,
 vars,
 commfun,
 errolog,
 loadrtn,
 ddplus;

procedure checkMaintenance;
procedure forceMaintenance;
procedure saveJudge;

implementation

 var
  fMaintenance: boolean;

procedure runMaintenance(currentDate,turns,days,pBattle,commander:string);
var
 F: text;
 P: text;
 i: integer;
 fdi: integer;
 code: integer;
 lcode: longint;
 tempSPMax: integer;
 daysVal: integer;
 days_total: integer;
 tempStatus: longint;
 tempDate: longint;
 tempMoonPhase: integer;
 pIndex: integer;
 cYear: integer;
 cMonth: integer;
 cDay: integer;
 tempSleepLoc: integer;
 cYearString: string;
 cMonthString: string;
 cDayString: string;
 pYear: integer;
 pMonth: integer;
 pDay: integer;
 gNeeds: integer;
 oldNeeds: integer;
 pYearString: string;
 pMonthString: string;
 pDayString: string;
 outputString: string;
 month_days: array[1..12] of integer;
 { tempString: string; }
 tempHandle: string;
 tempVal: integer;
begin;
 if GV.saveCurrentGame=true then
  begin
   { swriteln('Running Maintenance'); }
   assign(F,'JUDGE.CFG');
   rewrite(F);
   writeln(F,currentDate+','+turns+','+days+','+pBattle+','+commander);
   writeln(F,'^        ^  ^   ^ ^');
   writeln(F,'|        |  |   | |');
   writeln(F,'|        |  |   | Senior Judge');
   writeln(F,'|        |  |   Player Fights [Val:3-9]');
   writeln(F,'|        |  Days Until Player Is Deleted [Val: 100-365]');
   writeln(F,'|        Player Turns Per Day [Val: 20-99]');
   writeln(F,'Date When Maintenance Was Run. Val Needs To Be 8 Digits. Year/Month/Day');
   close(F);

   cYearString:= copy(currentDate,3,2);
   cMonthString:= copy(currentDate,5,2);
   cDayString:= copy(currentDate,7,2);

   Val(cDayString,cDay,code);
   Val(cMonthString,cMonth,code);
   Val(cYearString,cYear,code);

   month_days[1]:= 31;
   month_days[2]:= 28;
   month_days[3]:= 31;
   month_days[4]:= 30;
   month_days[5]:= 31;
   month_days[6]:= 30;
   month_days[7]:= 31;
   month_days[8]:= 31;
   month_days[9]:= 30;
   month_days[10]:= 31;
   month_days[11]:= 30;
   month_days[12]:= 31;

   pIndex:= loadTP;

   for i:=1 to pIndex-1 do
    begin
     days_total:= 0;
     pYearString:= copy(TP[i].totaldays,0,2);
     pMonthString:= copy(TP[i].totaldays,3,2);
     pDayString:= copy(TP[i].totaldays,5,2);

     Val(pDayString,pDay,code);
     Val(pMonthString,pMonth,code);
     Val(pYearString,pYear,code);

     if cYear = pYear then
      begin
       if cMonth = pMonth then
        begin
         days_total:= cDay-pDay;
        end
       else
        begin
         for fdi:= pMonth+1 to cMonth-1 do
          begin
           days_total:= days_total + month_days[fdi];
          end;
         days_total:= days_total + (cDay+(month_days[pMonth]-pDay));
        end
      end
     else
      begin
       for fdi:= 1 to cMonth-1 do
        begin
         days_total:= days_total+month_days[fdi];
        end;
       for fdi:= pMonth+1 to 12 do
        begin
         days_total:= days_total+month_days[fdi];
        end;
       if cYear - pYear >= 0 then
        begin
         days_total:= days_total + ((cYear - pYear - 1)*365) +
                      (month_days[pMonth] - pDay + cDay);
        end
      end; { end if }

     if TP[i].totaldays<>'REMOVE' then
      begin
       { If The Player Hasn't Been On In X Days:(judge.cfg) REMOVE }
       Val(days,daysVal,code);
       if days_total >= daysVal then TP[i].totaldays:= 'REMOVE';
      end;
    end; { end For statement }


   (* Resets A Dead User If /R Is The Second Param Passed On the Command line *)
   if USER_LAST_NAME= '' then
    begin
     tempHandle:= USER_FIRST_NAME
    end
   else
    tempHandle:= USER_FIRST_NAME + ' ' + USER_LAST_NAME;

   if TP[i].handle = tempHandle then
    begin
     if ParamStr(2)='/r' then
      begin
       TP[i].status:= '1';
       TP[i].deathType:= '1';
       TP[i].hitpoints:=TP[i].maxhp;
       set_color(13,0);
       swriteln('');
       swriteln('Resetting User...');
       drawPause(0,0);
      end;
    end;

   { do not execute this routine if forcing maintenance }
   if fMaintenance=false then
    begin
     { Resets HP, SP, daily login }
     { Clears Death If Player Died The Day Before: Passing -1 for drawRumor }
     Val(returnShortDate,tempDate,code);
     for i:=1 to pIndex-1 do
      begin
       { TP[i].sleepLoc:=tempString; }
       { Restore Hit Points To Max }
       TP[i].hitpoints:=TP[i].maxhp;
       { Restore Special Attack Points To Max }
       TP[i].spattack:=TP[i].spmax;
       { clear login for the day }
       str(notLoggedIn,outputString);
       TP[i].dailyLogIn:=outputString;
       { forced manuel reset }
       if ParamStr(2)='/m' then
        begin
         val(TP[i].deathType,tempVal,code);
         case tempVal of
          deathHealingTanks, deathPVP, deathAFK, deathTraining:
           begin
            Str(deathRezzed,outputString);
            TP[i].deathType:= outputString;
           end;
         end; { end case }
        end
       else
        begin
         { test to see if player died before maintenance is run }
         Val(TP[i].status,tempStatus,code);
         if tempStatus > 10 then
          begin
           { Set the status to Rezzed so the game knows rez player on log in }
           Str(deathRezzed,outputString);
           if tempStatus < tempDate then TP[i].deathType:= outputString;
          end;
        end; { end if }
      end; { end for }
    end;


  end
 else
  begin
   pIndex:=GV.gIndex+1;
  end;

 { Write out Player Save File for characters that are not REMOVED }
 assign(P,'JUDGE.PLR');
 rewrite(P);
 for i:=1 to pIndex-1 do
 begin
 { if forced maintenance do not reset turns or pBattles }
 if fMaintenance=true then
  begin
   turns:= TP[i].turns;
   pBattle:= TP[i].pBattle;
  end;

 if TP[i].totaldays <> 'REMOVE' then
  writeln(P,TP[i].handle+','
  +TP[i].name+','
  { not the same as COMMFUN }
  { directly writes turns/pbattles to the player save file }
  +turns+','
  +pBattle+','
  +TP[i].totaldays+','
  { --- new shit --- }
  +TP[i].daysInGame+','
  +TP[i].dailyLogin+','
  +TP[i].perpsKilled+','
  +TP[i].bossesKilled+','
  +TP[i].deaths+','
  { --- new shit --- }
  +TP[i].sex+','
  +TP[i].background+','
  +TP[i].strength+','
  +TP[i].endurance+','
  +TP[i].dexterity+','
  +TP[i].intelligence+','
  +TP[i].shield+','
  +TP[i].ammo+','
  +TP[i].clips+','
  +TP[i].medpack+','
  +TP[i].hitpoints+','
  +TP[i].maxhp+','
  +TP[i].status+','
  +TP[i].deathType+','
  +TP[i].exp+','
  +TP[i].level+','
  +TP[i].offenseBonus+','
  +TP[i].defenseBonus+','
  +TP[i].spattack+','
  +TP[i].spmax+','
  +TP[i].pvpwins+','
  +TP[i].credits+','
  +TP[i].bankcreds+','
  +TP[i].weapon+','
  +TP[i].armor+','
  +TP[i].sleepLoc+','
  +TP[i].sectorLoc+','
  { --- new shit --- }
  +TP[i].wantedOne+','
  +TP[i].wantedTwo+','
  +TP[i].wantedThree+','
  +TP[i].wantedFour+','
  { --- }
  +'999');
 end;
 close(P);

 (* swriteln('Maintenance Complete'); *)
end;

procedure checkMaintenance;
var
 F: text;
 s: string;
 date: string;
 days: string;
 turns: string;
 pBattle: string;
 dateVal: longint;
 currentDateVal: longint;
 pBLength: integer;
 code: integer;
 currentDate: string;
 Year, Month, Day, Hour: word;
 printDate: string;
 Ch: char;
begin;
 { is this forced maintenance }
 fMaintenance:= false;
 assign(F,'JUDGE.CFG');
 reset(F);
 readln(F,s);
 close(F);

 date:= Copy(s,0,8);
 turns:= Copy(s,10,2);
 days:= Copy(s,13,3);
 pBattle:= Copy(s,17,1);
 pBLength:= Length(s) - 18;
 GV.chiefJudge:= Copy(s,19,pBLength);

 Val(date,dateVal,code);
 GetDate(Year,Month,Day,Hour);
 currentDate := L0(Year)+L0(Month)+L0(Day);
 Val(currentDate,currentDateVal,code);

 if GV.debug=true then
  begin
   sclrscr;
   swriteln('Checking Maintenance');
   swriteln('Current Date: '+currentDate);
   swriteln('Config. Date: '+date);
   swriteln('');
   drawPause(0,0);
  end;

 (* Passing /r On The Command Line Will Reset Player *)
 (* Restoring Turns. It Also Brings Player Back From The Dead *)
 (* Passing /m on the command line will Force Maintenance *)
 (* Sleep with restoring player turns *)
 if ParamStr(2)='/r' then dateVal:= 0;
 if ParamStr(2)='/m' then dateVal:= 0;

 if currentDateVal > dateVal then
  runMaintenance(currentDate,turns,days,pBattle,GV.chiefJudge);

end;

procedure forceMaintenance;
 var
  F: text;
  s: string;
  days: string;
  turns: string;
  pBattle: string;
  currentDate: string;
  pBLength: integer;
  Year, Month, Day, Hour: word;

 begin
  { is this forced maintenance }
  fMaintenance:= true;
  assign(F,'JUDGE.CFG');
  reset(F);
  readln(F,s);
  close(F);

  turns:= Copy(s,10,2);
  days:= Copy(s,13,3);
  pBattle:= Copy(s,17,1);
  pBLength:= Length(s) - 18;
  GV.chiefJudge:= Copy(s,19,pBLength);

  GetDate(Year,Month,Day,Hour);
  currentDate:= L0(Year)+L0(Month)+L0(Day);

  GV.saveCurrentGame:=false;
  runMaintenance(currentDate,turns,days,pBattle,GV.chiefJudge);

 end;

procedure saveJudge;
 var
  F: text;
  s: string;
  days: string;
  turns: string;
  pBattle: string;
  currentDate: string;
  Year, Month, Day, Hour: word;

 begin
  assign(F,'JUDGE.CFG');
  reset(F);
  readln(F,s);
  close(F);

  turns:= Copy(s,10,2);
  days:= Copy(s,13,3);
  pBattle:= Copy(s,17,1);

  GetDate(Year,Month,Day,Hour);
  currentDate:= L0(Year)+L0(Month)+L0(Day);

  assign(F,'JUDGE.CFG');
  rewrite(F);
  writeln(F,currentDate+','+turns+','+days+','+pBattle+','+CP.name);
  writeln(F,'^        ^  ^   ^ ^');
  writeln(F,'|        |  |   | |');
  writeln(F,'|        |  |   | Senior Judge');
  writeln(F,'|        |  |   Player Fights [Val:3-9]');
  writeln(F,'|        |  Days Until Player Is Deleted [Val: 100-365]');
  writeln(F,'|        Player Turns Per Day [Val: 20-99]');
  writeln(F,'Date When Maintenance Was Run. Val Needs To Be 8 Digits. Year/Month/Day');
  close(F);

 end;
end.
