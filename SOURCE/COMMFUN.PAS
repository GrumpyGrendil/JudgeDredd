unit commfun;

interface

Uses
 dos,
 vars,
 ddplus;

function newFirstName: string;
function newLastName: string;
function waitYesNo:boolean;
function checkAmmo:boolean;
function checkTurns:boolean;
function L0(w: word): string;
function convertUpperCase(pName: string): string;
function checkName(newName: string): boolean;
procedure drawTitle(color:integer);
function FileExists(FileName:string):boolean;
function isSexMale(passedChar:integer):boolean;
function testLevel:longint;
procedure needLevel;
procedure drawPause(xCords,yCords:integer);
procedure drawSpace(total: integer);
function rtnNmFrmHndl(charHandle:string):string;
function returnShortDate: string;
function weaponPrice(weapon: integer):longint;
function weaponSalePrice(weapon: integer):longint;
function armorPrice(armor: integer):longint;
function armorSalePrice(armor: integer):longint;
function costString(item:integer): string;
function costHalfString(item:integer): string;
procedure drawDeath(passedMob:string);
procedure clearScreenFull;
procedure clearScreen;
procedure clearHighText;
procedure clearLowText;
procedure clearBottomText;
procedure drawFrame;
procedure drawGHFrame;
procedure drawLine(color1, color2, length:integer);
function displayWeapon(weaponType:integer):string;
function displayArmor(armorType:integer):string;
function shieldAmount(shieldType:integer):integer;
function displayShield(shieldType:integer):string;
function displayLocation(currentLocation:integer):string;
function displayTheLocation(currentLocation:integer):string;
function displaySector(currentLocation:integer):string;
function displayRank(currentRank:integer):string;
function displayFullRank(currentRank:integer):string;
function displayCode(currentLocation:integer):string;
function displayBackground(playerBackground:integer):string;
function BoolStr(tempBool:boolean):string;
function StrBool(tempString:string):boolean;
procedure saveGame;

implementation

function newFirstName: string;
 var
  newName: string;
  F: text;
  i: integer;
  randomName: integer;
 begin
  randomName:= random(20)+1;
  randomName:= random(20)+1;
  randomName:= random(20)+1;
  randomName:= random(20)+1;
  randomName:= random(40)+1;
  newName:= 'Benton';
  assign(F,'./DATA/FNAME.DAT');
  reset(F);
  for i:= 1 to randomName do
   begin
    readln(F,newName);
   end;
  close(F);
  newFirstName:= newName;
 end;

function newLastName: string;
 var
  newName: string;
  F: text;
  i: integer;
  randomName: integer;
 begin
  randomName:= random(20)+1;
  randomName:= random(20)+1;
  randomName:= random(40)+1;
  newName:= 'Haggar';
  assign(F,'./DATA/LNAME.DAT');
  reset(F);
  for i:= 1 to randomName do
   begin
    readln(F,newName);
   end;
  close(F);
  newLastName:= newName;
 end;

function waitYesNo:boolean;
 var
  Ch: char;
  exitChoice: boolean;
  returnChoice: boolean;
 begin
  exitChoice:= false;
  returnChoice:= false;
  while exitChoice=false do
   begin
    sread_char(Ch);
    case UpCase(Ch) of
     #27,'Y','N': exitChoice:= true;
    end; { end case }
   end;  { end while }
  if UpCase(Ch)='Y' then returnChoice:= true;
  waitYesNo:= returnChoice;
 end;

function checkAmmo:boolean;
 begin
  if CP.ammo>0 then
   begin
    checkAmmo:= true;
    dec(CP.ammo);
   end
  else
   if CP.clips>0 then
    begin
     dec(CP.clips);
     CP.ammo:=ammoRefill;
     checkAmmo:= false;
     { print you reload }
     sgoto_xy(9,6);
     set_color(15,0);
     swrite('***');
     set_color(13,0);
     swrite(' You are out of ammo, so you reload your weapon. ');
     set_color(15,0);
     swrite('***');
    end
   else
    begin
     checkAmmo:= false;
     sgoto_xy(9,6);
     set_color(15,0);
     swrite('***');
     set_color(13,0);
     swrite(' You are out of ammo and have nothing to reload. ');
     set_color(15,0);
     swrite('***');
    end;
 end;

function checkTurns:boolean;
 var
  tempCheck: boolean;
 begin
  tempCheck:= true;
  if CP.turns<=0 then
   begin
    sgoto_xy(9,17);
    swrite('                                                                ');
    sgoto_xy(9,18);
    swrite('                                                                ');
    sgoto_xy(9,19);
    swrite('                                                                ');
    sgoto_xy(9,20);
    swrite('                                                                ');
    sgoto_xy(9,21);
    swrite('                                                                ');
    sgoto_xy(10,17);
    set_color(GV.colorText,0);
    swrite('Sorry. You have no more turns for today.');
    sgoto_xy(10,18);
    set_color(GV.colorSpeech,0);
    swrite('Come back tomorrow!');
    drawPause(10,21);
    tempCheck:= false;
    GV.exitExplore:=true;
   end;
   checkTurns:= tempCheck;
 end;

function L0(w:word):string;
 var
  s: string;
 begin
  Str(w,s);
  if w<10 then
   L0:='0'+s
  else
   L0:=s;
 end;

function convertUpperCase(pName: string): string;
var
 l: integer;
 pos: integer;
 tempCh: char;
 outputString: string;
 upperString: string;
begin
 l:= length(pName);
 pos:= 1;
 upperString:= '';
 while pos <= l do
 begin
  tempCh:= UpCase(pName[pos]);
  insert(tempCh,upperString,pos);
  inc(pos);
 end;
 convertUpperCase:= upperString;
end;

function checkName(newName: string): boolean;
var
 F: text;
 i: integer;
 s: string;
 outputString: string;
begin
 i:= 1;
 checkName:= true;
 while i <= GV.gIndex  do
 begin
  Str(i,outputString);
  { reutrn false if the newName = someone in the Total Player dataset }
  if convertUpperCase(newName) = convertUpperCase(TP[i].name) then checkName:= false;
  inc(i);
 end;

 { returns false if new name = reserved name }
 { when the player gets on the high score, their name becomes reserved }
 assign(F,'./DATA/RSVNM.DAT');
 reset(F);
 while not EOF(F) do
  begin
   readln(F,s);
   if convertUpperCase(newName) = convertUpperCase(s) then checkName:= false;
  end;
 close(F);

end;

procedure drawTitle(color:integer);
 var
  tempLength:integer;
  namePos:integer;
 begin
  tempLength:=length(GS.gameTitle);
  namePos:=round((80-tempLength)/2);
  sgoto_xy(namePos,2);
  set_color(color,0);
  swrite(GS.gameTitle);
 end;

function FileExists(FileName:string):boolean;
 var
  F: file;
 begin
  {$I-}
  Assign(F, Filename);
  FileMode:=0;
  Reset(F);
  Close(F);
  {$I+}
  FileExists:= (IOResult = 0) and (FileName <> '');
 end;

function isSexMale(passedChar:integer):boolean;
 var
  code: integer;
  tempVal: integer;
  tempSex: boolean;
 begin
  tempSex:= false;
  Val(TP[passedChar].sex,tempVal,code);
  if tempVal=sexMale then tempSex:= true;
  isSexMale:= tempSex;
 end;

procedure needLevel;
var
 code: integer;
 tempLevel: integer;
begin
 tempLevel:= CP.level;
 inc(tempLevel);
 if tempLevel > rankMax then tempLevel:= rankMax;
 Val(LD[tempLevel].expNeeded,NL.expNeeded,code);
 Val(LD[tempLevel].gainedHP,NL.gainedHP,code);
 Val(LD[tempLevel].gainedAttack,NL.gainedAttack,code);
 Val(LD[tempLevel].gainedDefense,NL.gainedDefense,code);
end;

function testLevel:longint;
var
 tempTest: longint;
begin
 { Returns Experience Needed To Level }
 { Or -1 If Character Is Max Level }
 needLevel;
 tempTest:= NL.expNeeded-CP.exp;
 if tempTest < 0 then tempTest:= 0;
 { if level is max level return -1 }
 if CP.level = rankSeniorJudge then tempTest:= -1;
 testLevel:= round(tempTest);
end;

procedure drawPause(xCords, yCords:integer);
var
 Ch: char;
 choiceInput: boolean;
begin
 if (xCords<>0) and (yCords<>0) then sgoto_xy(xCords,yCords);
 set_color(1,0);
 swrite('[');
 set_color(9,0);
 swrite('Paused');
 set_color(1,0);
 swrite('] ');
 set_color(1,0);

 if (xCords<>0) and (yCords<>0) then sgoto_xy(xCords+9,yCords);

 while skeypressed do sread_char(Ch);

 choiceInput:=false;
 while choiceInput=false do
  begin
   sread_char(Ch);
   case Ch of
    #13,#27,#32: choiceInput:=true;
   end;
  end;
 swriteln('');
end;

procedure drawSpace(total: integer);
var
 i: integer;
begin
 for i:= 1 to total do
  begin
   swrite(' ');
  end;
end;

function rtnNmFrmHndl(charHandle:string):string;
 var
  pIndex: integer;
 begin
  rtnNmFrmHndl:='None';
  pIndex:=1;
  while pIndex<=GV.gIndex do
  begin
   if TP[pIndex].handle = charHandle then
    begin
     rtnNmFrmHndl:=TP[pIndex].name;
    end;
   inc (pIndex);
  end;
 end;

function returnShortDate:string;
 var
  shortYear, currentDate : string;
  Year, Month, Day, Hour : word;
 begin
  GetDate(Year,Month,Day,Hour);
  shortYear := L0(Year);
  shortYear := copy(shortYear,3,2);
  returnShortDate := shortYear+L0(Month)+L0(Day);
 end;

function weaponPrice(weapon: integer):longint;
 var
  tempPrice:longint;
 begin
  tempPrice:=0;
  case weapon of
   weaponLawgiverMkI: tempPrice:= 500;
   weaponWidowMaker: tempPrice:= 1000;
   weaponMagonPulser: tempPrice:= 2500;
   weaponLawgiverMkII: tempPrice:= 5000;
   weaponHandCannon: tempPrice:= 10000;
   weaponPacifier: tempPrice:= 15000;
   weaponLawrod: tempPrice:= 30000;
   weaponWallGun: tempPrice:= 50000;
   weaponShotBlaster: tempPrice:= 75000;
   weaponPlasmaRifle: tempPrice:= 100000;

  end;
  weaponPrice:= tempPrice;
 end;

function weaponSalePrice(weapon: integer):longint;
 var
  tempPrice:longint;
 begin
  tempPrice:=0;
  case weapon of
   weaponLawgiverMkI: tempPrice:= 250;
   weaponWidowMaker: tempPrice:= 500;
   weaponMagonPulser: tempPrice:= 1250;
   weaponLawgiverMkII: tempPrice:= 2500;
   weaponHandCannon: tempPrice:= 5000;
   weaponPacifier: tempPrice:= 7500;
   weaponLawrod: tempPrice:= 15000;
   weaponWallGun: tempPrice:= 25000;
   weaponShotBlaster: tempPrice:= 37000;
   weaponPlasmaRifle: tempPrice:= 50000;

  end;
  weaponSalePrice:= tempPrice;
 end;

function armorPrice(armor: integer):longint;
 var
  tempPrice:longint;
 begin
  tempPrice:=0;
  case armor of
   armorBodySuit: tempPrice:= 500;
   armorShellJacket: tempPrice:= 1000;
   armorCombatGear: tempPrice:= 2500;
   armorProtectiveSuit: tempPrice:= 5000;
   armorRiotSuit: tempPrice:= 10000;
   armorRadSuit: tempPrice:= 15000;
   armorChameleonSuit: tempPrice:= 30000;
   armorCombatSuit: tempPrice:= 50000;
   armorBattleSuit: tempPrice:= 75000;
   armorHolocaustSuit: tempPrice:= 100000;
  end;
 armorPrice:= tempPrice;
 end;

function armorSalePrice(armor: integer):longint;
 var
  tempPrice:longint;
 begin
  tempPrice:=0;
  case armor of
   armorBodySuit: tempPrice:= 250;
   armorShellJacket: tempPrice:= 500;
   armorCombatGear: tempPrice:= 1250;
   armorProtectiveSuit: tempPrice:= 2500;
   armorRiotSuit: tempPrice:= 5000;
   armorRadSuit: tempPrice:= 7500;
   armorChameleonSuit: tempPrice:= 15000;
   armorCombatSuit: tempPrice:= 25000;
   armorBattleSuit: tempPrice:= 37000;
   armorHolocaustSuit: tempPrice:= 50000;
  end;
 armorSalePrice:= tempPrice;
 end;

function costString(item:integer): string;
 var
  tempString: string;
 begin
  tempString:= '500';
  case item of
   2: tempString:= '1,000';
   3: tempString:= '2,500';
   4: tempString:= '5,000';
   5: tempString:= '10,000';
   6: tempString:= '15,000';
   7: tempString:= '30,000';
   8: tempString:= '50,000';
   9: tempString:= '75,000';
   10: tempString:= '100,000';
  end;
  costString:= tempString;
 end;

function costHalfString(item:integer): string;
 var
  tempString: string;
 begin
  tempString:= '250';
  case item of
   2: tempString:= '500';
   3: tempString:= '1,250';
   4: tempString:= '2,500';
   5: tempString:= '5,000';
   6: tempString:= '7,500';
   7: tempString:= '15,000';
   8: tempString:= '25,000';
   9: tempString:= '37,000';
   10: tempString:= '50,000';
  end;
  costHalfString:= tempString;
 end;

procedure drawDeath(passedMob: string);
var
 code:integer;
 tempVal:longint;
 outputString:string;
begin

 CP.sleepLoc:= 0;
 CP.credits:= 0;
 Val(returnShortDate,CP.status,code);
 inc(CP.deaths);
 CP.deathType:=deathHealingTanks;
 set_color(7,0);
 sgoto_xy(9,8);
 swrite('You have succumbed to the wounds from the ');
 set_color(12,0);
 swrite(passedMob);
 set_color(7,0);
 swriteln('!!!');
 GV.exitExplore:= true;
 GV.mainLoop:= false;
 sgoto_xy(9,13);
 swrite('                                         ');
 sgoto_xy(9,14);
 swrite('                                         ');
 sgoto_xy(9,15);
 swrite('                                         ');
 sgoto_xy(9,16);
 swrite('                                         ');
end;

procedure drawFrame;
 begin
  sclrscr;
  displayfile('./ANS/FRAME.ANS');
 end;

procedure drawGHFrame;
 begin
  sclrscr;
  displayfile('./ANS/GHFRAME.ANS');
 end;

procedure clearBottomText;
 begin
  set_color(0,0);
  sgoto_xy(9,20);
  swrite('                                                                  ');
  sgoto_xy(9,21);
  swrite('                                                                  ');
 end;

procedure clearHighText;
 begin
  set_color(0,0);
  sgoto_xy(9,6);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,8);
  swrite('                                                                  ');
 end;

procedure clearLowText;
 begin
  set_color(0,0);
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,8);
  swrite('                                                                  ');
  sgoto_xy(9,9);
  swrite('                                                                  ');
 end;

procedure clearScreenFull;
 begin
  set_color(0,0);
  sgoto_xy(8,4);
  swrite('                                                                   ');
  sgoto_xy(8,5);
  swrite('                                                                   ');
  sgoto_xy(8,6);
  swrite('                                                                   ');
  sgoto_xy(8,7);
  swrite('                                                                   ');
  sgoto_xy(8,8);
  swrite('                                                                   ');
  sgoto_xy(8,9);
  swrite('                                                                   ');
  sgoto_xy(8,10);
  swrite('                                                                   ');
  sgoto_xy(8,11);
  swrite('                                                                   ');
  sgoto_xy(8,12);
  swrite('                                                                   ');
  sgoto_xy(8,13);
  swrite('                                                                   ');
  sgoto_xy(8,14);
  swrite('                                                                   ');
  sgoto_xy(8,15);
  swrite('                                                                   ');
  sgoto_xy(8,16);
  swrite('                                                                   ');
  sgoto_xy(8,17);
  swrite('                                                                   ');
  sgoto_xy(8,18);
  swrite('                                                                   ');
  sgoto_xy(8,19);
  swrite('                                                                   ');
  sgoto_xy(8,20);
  swrite('                                                                   ');
  sgoto_xy(8,21);
  swrite('                                                                   ');
 end;

procedure clearScreen;
 begin
  set_color(0,0);
  sgoto_xy(9,4);
  swrite('                                                                  ');
  sgoto_xy(9,6);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,8);
  swrite('                                                                  ');
  sgoto_xy(9,9);
  swrite('                                                                  ');
  sgoto_xy(9,10);
  swrite('                                                                  ');
  sgoto_xy(9,11);
  swrite('                                                                  ');
  sgoto_xy(9,12);
  swrite('                                                                  ');
  sgoto_xy(9,13);
  swrite('                                                                  ');
  sgoto_xy(9,14);
  swrite('                                                                  ');
  sgoto_xy(9,15);
  swrite('                                                                  ');
  sgoto_xy(9,16);
  swrite('                                                                  ');
  sgoto_xy(9,17);
  swrite('                                                                  ');
  sgoto_xy(9,18);
  swrite('                                                                  ');
  sgoto_xy(9,19);
  swrite('                                                                  ');
  sgoto_xy(9,20);
  swrite('                                                                  ');
  sgoto_xy(9,21);
  swrite('                                                                  ');
 end;

procedure drawLine(color1, color2, length:integer);
var
 i: integer;
begin
 for i:= 1 to length do
  begin
   set_color(color1,0);
   swrite('-');
   set_color(color2,0);
   swrite('=');
  end;
 set_color(color1,0);
 swriteln('-');
end;


function displayWeapon(weaponType:integer):string;
 var
  tempWeapon: string;
 begin
  tempWeapon:= 'None';
  case weaponType of
   weaponLawgiverMkI:   tempWeapon:= 'Lawgiver MKI';
   weaponWidowMaker:    tempWeapon:= 'Widow Maker';
   weaponMagonPulser:   tempWeapon:= 'Magon Pulser';
   weaponLawgiverMkII:  tempWeapon:= 'Lawgiver MKII';
   weaponHandCannon:    tempWeapon:= 'Hand Cannon';
   weaponPacifier:      tempWeapon:= 'Pacifier';
   weaponLawrod:        tempWeapon:= 'Lawrod, Colt';
   weaponWallGun:       tempWeapon:= 'Wall Gun';
   weaponShotBlaster:   tempWeapon:= 'Shot Blaster';
   weaponPlasmaRifle:   tempWeapon:= 'Plasma Rifle';
   { mob melee weapons }
   weaponKnife:         tempWeapon:= 'Knife';
   weaponHandSpikes:    tempWeapon:= 'Hand Spikes';
   weaponDagger:        tempWeapon:= 'Dagger';
   weaponElectroWhip:   tempWeapon:= 'Electro-Whip';
   weaponVibroKnife:    tempWeapon:= 'Vibro Knife';
   weaponBat:           tempWeapon:= 'Steel Bat';
   weaponMaul:          tempWeapon:= 'Maul';
   weaponGravityMace:   tempWeapon:= 'Gravity Mace';
   weaponGravityHammer: tempWeapon:= 'Gravity Hammer';
   weaponVibroSword:    tempWeapon:= 'Vibro Sword';
   { mob ranged weapons }
   weaponHypoDart:      tempWeapon:= 'Hypo Dart';
   weaponStumpGun:      tempWeapon:= 'Stump Gun';   { shotgun }
   weaponSpitGun:       tempWeapon:= 'Spit Gun';
   weaponSonicBlaster:  tempWeapon:= 'Sonic Blaster';
   weaponCombatRifle:   tempWeapon:= 'Combat Rifle';
   weaponLaserRifle:    tempWeapon:= 'Laser Rifle';
   weaponHeavySpitter:  tempWeapon:= 'Spitter';
   weaponHeavyLaser:    tempWeapon:= 'Heavy Laser';
   weaponSonicCannon:   tempWeapon:= 'Sonic Cannon';
   weaponDisintegrator: tempWeapon:= 'Disintegrator';
  end;
  displayWeapon:= tempWeapon;
 end;

function displayArmor(armorType:integer):string;
 var
  tempArmor: string;
 begin
  tempArmor:= 'None';
  case armorType of
   armorBodySuit:       tempArmor:= 'Body Suit';
   armorShellJacket:    tempArmor:= 'Shell Jacket';
   armorCombatGear:     tempArmor:= 'Combat Gear';
   armorProtectiveSuit: tempArmor:= 'Protective Suit';
   armorRiotSuit:       tempArmor:= 'Riot Suit';
   armorRadSuit:        tempArmor:= 'Rad Suit';
   armorChameleonSuit:  tempArmor:= 'Chameleon Suit';
   armorCombatSuit:     tempArmor:= 'Combat Suit';
   armorBattleSuit:     tempArmor:= 'Battle Suit';
   armorHolocaustSuit:  tempArmor:= 'Holocaust Suit';
  end;
  displayArmor:= tempArmor;
 end;

function shieldAmount(shieldType:integer):integer;
 var
  tempShield: integer;
 begin
  case shieldType of
   shieldNone: tempShield:= 0;
   shieldRiot: tempShield:= 10;
   shieldBlast: tempShield:= 20;
   shieldEnergy: tempShield:= 30;
  end;
  shieldAmount:= tempShield;
 end;

function displayShield(shieldType:integer):string;
 var
  tempShield: string;
 begin
  tempShield:= 'None';
  case shieldType of
   shieldRiot:   tempShield:='Riot';
   shieldBlast:  tempShield:='Blast';
   shieldEnergy: tempShield:='Energy';
  end;
  displayShield:= tempShield;
 end;

 function displayLocation(currentLocation:integer):string;
  var
   tempLoc: string;
  begin
   tempLoc:= 'The Void';
   case currentLocation of
    cityAcademyofLaw: tempLoc:= 'Academy of Law';
    cityAggroDome: tempLoc:= 'Aggro Dome';
    cityChorazoFlats: tempLoc:= 'Chorazo Flats';
    cityDeltaAlley: tempLoc:= 'Delta Alley';
    cityHallofJustice: tempLoc:= 'Hall of Justice';
    cityHeavenlyHaven: tempLoc:= 'Heavenly Haven';
    cityKritzKars: tempLoc:= 'Kritz Kars';
    cityMegaMart: tempLoc:= 'Mega-Mart';
    cityNixonPlaza: tempLoc:= 'Nixon Plaza';
    cityPeachTrees: tempLoc:= 'Peach Trees';
    citySubwayTen: tempLoc:= 'Subway Ten';
    cityThePit: tempLoc:= 'The Pit';
   end;
   displayLocation:=tempLoc;
  end;

 function displayTheLocation(currentLocation:integer):string;
  var
   tempLoc: string;
  begin
   tempLoc:= 'the Void';
   case currentLocation of
    cityAcademyofLaw: tempLoc:= 'the Academy of Law';
    cityAggroDome: tempLoc:= 'the Aggro Dome';
    cityChorazoFlats: tempLoc:= 'Chorazo Flats';
    cityDeltaAlley: tempLoc:= 'Delta Alley';
    cityHallofJustice: tempLoc:= 'the Hall of Justice';
    cityHeavenlyHaven: tempLoc:= 'Heavenly Haven';
    cityKritzKars: tempLoc:= 'Kritz Kars';
    cityMegaMart: tempLoc:= 'the Mega-Mart';
    cityNixonPlaza: tempLoc:= 'Nixon Plaza';
    cityPeachTrees: tempLoc:= 'Peach Trees';
    citySubwayTen: tempLoc:= 'Subway Ten';
    cityThePit: tempLoc:= 'The Pit';
   end;
   displayTheLocation:=tempLoc;
  end;

 function displaySector(currentLocation:integer):string;
  var
   tempSector: string;
  begin
   tempSector:= '999';
   case currentLocation of
    cityAcademyofLaw: tempSector:= '1';
    cityAggroDome: tempSector:='157';
    cityChorazoFlats: tempSector:='67';
    cityDeltaAlley: tempSector:='240';
    cityHallofJustice: tempSector:='44';
    cityHeavenlyHaven: tempSector:='42';
    cityKritzKars: tempSector:='65';
    cityMegaMart: tempSector:='69';
    cityNixonPlaza: tempSector:='73';
    cityPeachTrees: tempSector:='13';
    citySubwayTen: tempSector:='6';
    cityThePit: tempSector:='301';
   end;
   displaySector:= tempSector;
  end;

 function displayRank(currentRank:integer):string;
  var
   tempRank: string;
  begin
   tempRank:='Cadet';
   case currentRank of
    rankStreetJudge: tempRank:='Street Judge';
    rankTacCommander: tempRank:='Tac Commander';
    rankDeputyWatchCmd: tempRank:='Deputy Watch Cmd.';
    rankWatchCommander: tempRank:='Watch Commander';
    rankDeputySectorChief: tempRank:='Deputy Sector Chief';
    rankSectorChief: tempRank:='Sector Chief';
    rankDeputyRegionalCmd: tempRank:='Deputy Regional Cmd.';
    rankRegionalCommander: tempRank:='Regional Commander';
    rankDivisionalChief: tempRank:='Divisional Chief';
    rankSeniorJudge: tempRank:='Senior Judge';
   end;
   displayRank:=tempRank;
  end;

function displayFullRank(currentRank:integer):string;
  var
   tempRank: string;
  begin
   tempRank:='Cadet';
   case currentRank of
    rankStreetJudge: tempRank:='Street Judge';
    rankTacCommander: tempRank:='Tactical Commander';
    rankDeputyWatchCmd: tempRank:='Deputy Watch Commander';
    rankWatchCommander: tempRank:='Watch Commander';
    rankDeputySectorChief: tempRank:='Deputy Sector Chief';
    rankSectorChief: tempRank:='Sector Chief';
    rankDeputyRegionalCmd: tempRank:='Deputy Regional Commander';
    rankRegionalCommander: tempRank:='Regional Commander';
    rankDivisionalChief: tempRank:='Divisional Chief';
    rankSeniorJudge: tempRank:='Senior Judge';
   end;
   displayFullRank:=tempRank;
  end;

function displayCode(currentLocation:integer):string;
  var
   tempCode: string;
  begin
   tempCode:='MC144HJ';
   case currentLocation of
    cityAcademyofLaw: tempCode:='MC1-1-AL';
    cityHallofJustice: tempCode:='MC1-44-HJ';
    cityAggroDome: tempCode:='MC1-157-AD';
    cityChorazoFlats: tempCode:='MC1-67-CF';
    cityDeltaAlley: tempCode:='MC1-240-DA';
    cityHeavenlyHaven: tempCode:='MC1-42-HH';
    cityKritzKars: tempCode:='MC1-65-KK';
    cityMegaMart: tempCode:='MC1-69-MM';
    cityNixonPlaza: tempCode:='MC1-73-NP';
    cityPeachTrees: tempCode:='MC1-13-PT';
    citySubwayTen: tempCode:='MC1-6-S10';
    cityThePit: tempCode:='MC1-301-TP';
   end;
   displayCode:=tempCode;

 end;

function displayBackground(playerBackground:integer):string;
 var
  tempBackground: string;
 begin
  tempBackground:= 'Clone';
  case playerBackground of
   bckgdClone: tempBackground:= 'Clone';
   bckgdExplorer: tempBackground:= 'Explorer';
   bckgdPilot: tempBackground:= 'Pilot';
   bckgdGambler: tempBackground:= 'Gambler';
  end;
  displayBackground:= tempBackground;
 end;

function BoolStr(tempBool:boolean):string;
 var
  outputString: string;
 begin
  outputString:='0';
  if tempBool=true then outputString:='1';
  BoolStr:= outputString;
 end;

function StrBool(tempString:string):boolean;
 var
  outputBool: boolean;
 begin
  outputBool:=false;
  if tempString='1' then outputBool:=true;
  StrBool:= outputBool;
 end;

procedure saveGame;
 var
  F: text;
  i: integer;
  outputString: string;
 begin
  if charLoc<>0 then
   begin
    TP[charLoc].handle:= CP.handle;
    TP[charLoc].name:= CP.name;
    Str(CP.turns,outputString);
    TP[charLoc].turns:= outputString;
    Str(CP.pbattle,outputString);
    TP[charLoc].pbattle:= outputString;
    TP[charLoc].totaldays:= returnShortDate;
    { --- new shit --- }
    Str(CP.daysInGame,outputString);
    TP[charLoc].daysInGame:= outputString;
    Str(CP.dailyLogin,outputString);
    TP[charLoc].dailyLogin:= outputString;
    Str(CP.perpsKilled,outputString);
    TP[charLoc].perpsKilled:= outputString;
    Str(CP.bossesKilled,outputString);
    TP[charLoc].bossesKilled:= outputString;
    Str(CP.deaths,outputString);
    TP[charLoc].deaths:= outputString;
    { --- new shit --- }
    Str(CP.sex,outputString);
    TP[charLoc].sex:= outputString;
    Str(CP.background,outputString);
    TP[charLoc].background:= outputString;
    Str(CP.strength,outputString);
    TP[charLoc].strength:= outputString;
    Str(CP.endurance,outputString);
    TP[charLoc].endurance:= outputString;
    Str(CP.dexterity,outputString);
    TP[charLoc].dexterity:= outputString;
    Str(CP.intelligence,outputString);
    TP[charLoc].intelligence:= outputString;
    Str(CP.shield,outputString);
    TP[charLoc].shield:= outputString;
    Str(CP.ammo,outputString);
    TP[charLoc].ammo:= outputString;
    Str(CP.clips,outputString);
    TP[charLoc].clips:= outputString;
    Str(CP.medpack,outputString);
    TP[charLoc].medpack:= outputString;
    Str(CP.hitpoints,outputString);
    TP[charLoc].hitpoints:= outputString;
    Str(CP.maxhp,outputString);
    TP[charLoc].maxhp:= outputString;
    Str(CP.status,outputString);
    TP[charLoc].status:= outputString;
    Str(CP.deathType,outputString);
    TP[charLoc].deathType:=outputString;
    Str(CP.exp,outputString);
    TP[charLoc].exp:= outputString;
    Str(CP.level,outputString);
    TP[charLoc].level:= outputString;
    Str(CP.offenseBonus,outputString);
    TP[charLoc].offenseBonus:= outputString;
    Str(CP.defenseBonus,outputString);
    TP[charLoc].defenseBonus:= outputString;
    Str(CP.spattack,outputString);
    TP[charLoc].spattack:= outputString;
    Str(CP.spmax,outputString);
    TP[charLoc].spmax:= outputString;
    Str(CP.pvpwins,outputString);
    TP[charLoc].pvpwins:= outputString;
    Str(CP.credits,outputString);
    TP[charLoc].credits:= outputString;
    Str(CP.bankcreds,outputString);
    TP[charLoc].bankcreds:= outputString;
    Str(CP.weapon,outputString);
    TP[charLoc].weapon:= outputString;
    Str(CP.armor,outputString);
    TP[charLoc].armor:= outputString;
    Str(CP.sleepLoc,outputString);
    TP[charLoc].sleepLoc:= outputString;
    Str(CP.sectorLoc,outputString);
    TP[charLoc].sectorLoc:= outputString;
    { --- new shit --- }
    Str(CP.wantedOne,outputString);
    TP[charLoc].wantedOne:= outputString;
    Str(CP.wantedTwo,outputString);
    TP[charLoc].wantedTwo:= outputString;
    Str(CP.wantedThree,outputString);
    TP[charLoc].wantedThree:= outputString;
    Str(CP.wantedFour,outputString);
    TP[charLoc].wantedFour:= outputString;

    assign(F,'JUDGE.PLR');
    rewrite(F);

    for i:=1 to GV.gIndex do
    begin
     writeln(F,TP[i].handle+','
     +TP[i].name+','
     +TP[i].turns+','
     +TP[i].pBattle+','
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
     +'999');
    end;
    close(F);
   end;

 end;

end.
