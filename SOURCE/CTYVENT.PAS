unit ctyvent;

interface

uses
 vars,
 commfun,
 errolog,
 cmbtrtn,
 ddplus;

procedure cityEvent;

implementation

var
 firstName: string;
 lastName: string;

procedure drawEventScreen;
 begin
  set_color(11,0);
  sgoto_xy(33,2);
  swrite('  CITY  EVENT  ');
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Event');
  set_color(7,0);
  swrite(':');
  sgoto_xy(8,5);
  drawLine(7,15,32);
 end;

function findWanted: integer;
 var
  testDeath: integer;
  tempVal: integer;
  code: integer;
  wanted: integer;
  multi: integer;
  openCriminals: boolean;
  i: integer;
 begin
  openCriminals:= false;
  if CP.wantedOne=wantedAlive then openCriminals:= true;
  if CP.wantedTwo=wantedAlive then openCriminals:= true;
  if CP.wantedThree=wantedAlive then openCriminals:= true;
  if CP.wantedFour=wantedAlive then openCriminals:= true;
  { kicks back 0 if all 4 are dead }
  if openCriminals=false then
   begin
    wanted:= 0;
   end
  else
   begin
    { make sure to pull back a character that is alive }
    { 1 in wantedAlive = alive | 0 = dead }
    testDeath:= 0;
    while testDeath=0 do
     begin
      wanted:= random(4)+1;
      wanted:= random(4)+1;
      wanted:= random(4)+1;
      tempVal:=0;
      case wanted of
       1:
        begin
         if CP.wantedOne=wantedAlive then tempVal:= 1;
        end;
       2:
        begin
         if CP.wantedTwo=wantedAlive then tempVal:= 2;
        end;
       3:
        begin
         if CP.wantedThree=wantedAlive then tempVal:= 3;
        end;
       4:
        begin
         if CP.wantedFour=wantedAlive then tempVal:= 4;
        end;
      end;

      testDeath:= tempVal;
     end;
   end;
   findWanted:= wanted;
 end;

procedure foundWanted;
 var
  tempVal: integer;
  saveVal: integer;
  tempRoll: integer;
  tempString: string;
  tempLoc: string;
  code: integer;
  multi: integer;
 begin
  { generates 1 - 4 for the CP record }
  tempVal:= findWanted;
  saveVal:= tempVal;
  multi:= 0;
  if CP.level=2 then multi:= 4;
  if CP.level=3 then multi:= 8;
  if CP.level=4 then multi:= 12;
  if CP.level=5 then multi:= 16;
  if CP.level=6 then multi:= 20;
  if CP.level=7 then multi:= 24;
  if CP.level=8 then multi:= 28;
  if CP.level=9 then multi:= 32;
  if CP.level=10 then multi:= 36;
  tempVal:= tempVal + multi;

  if tempVal<>0 then
   begin
    tempString:= TW[tempVal].wantedFirstName+' '+TW[tempVal].wantedLastName;
    { pass named name }
    CM.mobName:= tempString;
    { pass death string }
    CM.mobDeath:= TW[tempVal].wantedDeath;
    CM.mobPVP:= 0; { Clear PVP register }
    Val(TW[tempVal].wantedHP,CM.mobHP,code);
    Val(TW[tempVal].wantedWeapon,CM.mobWeapon,code);
    Val(TW[tempVal].wantedArmor,CM.mobArmor,code);
    Val(TW[tempVal].wantedOB,CM.mobOB,code);
    Val(TW[tempVal].wantedDB,CM.mobDB,code);
    Val(TW[tempVal].wantedExp,CM.mobExp,code);
    Val(TW[tempVal].wantedReward,CM.mobCredits,code);
    CM.mobLevel:= 0;
    { pass back 1 - 4 for the CP record }
    CM.mobWanted:= saveVal;

    sgoto_xy(9,6);
    set_color(GV.colorText,0);
    tempRoll:= random(20)+1;
    tempRoll:= random(20)+1;
    tempRoll:= random(5)+1;
    tempLoc:= 'Mega Mutual.';
    case tempRoll of
     1: tempLoc:= 'a city-cab.';
     2: tempLoc:= 'a cheap hotel.';
     3: tempLoc:= 'a street vendor.';
     4: tempLoc:= 'an alley entrance.';
    end;
    swrite('You walk over to a group of men standing by '+tempLoc);
    sgoto_xy(9,7);
    swrite('One of them seems nervous, so you pry into him. He snaps, and');
    sgoto_xy(9,8);
    swrite('he turns out to be ');
    set_color(GV.colorSpeech,0);
    swrite(tempString);
    set_color(GV.colorText,0);
    swrite('.');
    drawPause(36,20);
    cityFight(fightNamed);
    clearScreenFull;
   end
  else
   begin
    sgoto_xy(9,6);
    set_color(GV.colorText,0);
    swrite('Walking down an alley you find an ');
    set_color(GV.colorSpeech,0);
    swrite('Elmonit Card');
    set_color(GV.colorText,0);
    swrite(' on the ground.');
    { rolls 2 to 500 }
    tempVal:= random(20)+1;
    tempVal:= random(499)+2;
    sgoto_xy(9,7);
    swrite('You pocket ');
    set_color(10,0);
    Str(tempVal,tempString);
    swrite(tempString);
    set_color(GV.colorText,0);
    swrite(' credits.');
    CP.credits:= CP.credits+tempVal;
    drawPause(36,20);
   end;
 end;

procedure clearBottomPursuit;
 begin
  set_color(0,0);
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

procedure clearSidePursuit;
 begin
  set_color(0,0);
  sgoto_xy(33,6);
  swrite('                                        ');
  sgoto_xy(33,7);
  swrite('                                        ');
  sgoto_xy(33,8);
  swrite('                                        ');
  sgoto_xy(33,9);
  swrite('                                        ');
  end;

procedure pursuitCombat;
 var
  code: integer;
  tempCrim: integer;
 begin
  tempCrim:= 0;
  if CP.level=2 then tempCrim:= 4;
  if CP.level=3 then tempCrim:= 8;
  if CP.level=4 then tempCrim:= 12;
  if CP.level=5 then tempCrim:= 16;
  if CP.level=6 then tempCrim:= 20;
  if CP.level=7 then tempCrim:= 24;
  if CP.level=8 then tempCrim:= 28;
  if CP.level=9 then tempCrim:= 32;
  if CP.level=10 then tempCrim:= 36;

  CM.mobName:= firstName + ' ' + lastName;
  CM.mobDeath:= ('You stopped the escape. Prisoners will think twice about that!');
  CM.mobPVP:= 0; { Clear PVP register }
  Val(TW[tempCrim].wantedHP,CM.mobHP,code);
  Val(TW[tempCrim].wantedWeapon,CM.mobWeapon,code);
  Val(TW[tempCrim].wantedArmor,CM.mobArmor,code);
  Val(TW[tempCrim].wantedOB,CM.mobOB,code);
  Val(TW[tempCrim].wantedDB,CM.mobDB,code);
  Val(TW[tempCrim].wantedExp,CM.mobExp,code);
  Val(TW[tempCrim].wantedReward,CM.mobCredits,code);
  CM.mobLevel:= 0;
  CM.mobWanted:= -1; { no article generated, treated as normal mob on death }
  CM.mobCredits:= CM.mobCredits + 50;

  clearBottomPursuit;
  clearSidePursuit;

  sgoto_xy(35,6);
  set_color(GV.colorText,0);
  swrite('You corner ');
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  set_color(GV.colorText,0);
  swrite(', as the');
  sgoto_xy(35,7);
  swrite('street comes to a dead end. He looks');
  sgoto_xy(35,8);
  swrite('to the left and right, but there''s');
  sgoto_xy(35,9);
  swrite('no way out.');
  drawPause(36,20);
  cityFight(fightPursuit);
  clearScreenFull;
 end;

{ Bum: Let Him Live }
procedure freeBum;
 var
  tempCash: integer;
  outputString: string;
 begin
  tempCash:= round(random(100)+100);
  Str(tempCash,outputString);
  CP.credits:= CP.credits+tempCash;
  set_color(GV.colorSpeech,0);
  sgoto_xy(9,15);
  swrite('"I''ll let you go this time, but I don''t want to see you');
  sgoto_xy(9,16);
  swrite('again,"');
  set_color(GV.colorText,0);
  swrite(' you say, taking the cup out of his hand. It looks');
  sgoto_xy(9,17);
  swrite('like you made ');
  set_color(10,0);
  swrite(outputString);
  set_color(GV.colorText,0);
  swrite(' credits from the old guy.');
  drawPause(36,19);
end;

{ Bum: Kill Him }
procedure killBum;
 begin
  set_color(GV.colorSpeech,0);
  sgoto_xy(9,15);
  swrite('"I''ve seen you before,');
  set_color(GV.colorText,0);
  swrite(' you say as you pull out your weapon.');
  sgoto_xy(9,16);
  swrite('The man turns to run, but you kill him on the spot. After');
  sgoto_xy(9,17);
  swrite('it''s over, you look, but he didn''t have any credits.');
  drawPause(36,19);
 end;

{ find Bum }
procedure foundBum;
 var
  rollForBum: integer;
 begin
  sgoto_xy(9,6);
  set_color(GV.colorText,0);
  swrite('Coming around the corner, you see a man holding a cup and');
  sgoto_xy(9,7);
  swrite('walking up to people, asking them for any spare credits. At');
  sgoto_xy(9,8);
  swrite('least it looks like that, so you wait. It''s illegal to beg in');
  sgoto_xy(9,9);
  swrite('the city. So the moment you see someone put a few creds in his');
  sgoto_xy(9,10);
  swrite('cup, you move in.');
  sgoto_xy(9,12);
  swrite('The old guy turns white as a ghost, ');
  set_color(GV.colorSpeech,0);
  swrite('"Please, don''t kill me. I');
  sgoto_xy(9,13);
  swrite('won''t do it again." ');
  set_color(GV.colorText,0);
  swrite('Shaking, he holds out the cup.');
  drawPause(36,15);
  rollForBum:= random(20)+1;
  rollForBum:= random(20)+1;
  rollForBum:= random(20)+1;
  if (rollForBum>10) then killBum
  else freeBum;
end;

{ found Model }
procedure foundModel;
 var
  outputString: string;
 begin
  sgoto_xy(9,6);
  set_color(GV.colorText,0);
  swrite('Suddenly, a group of punks walk out of an alley. You watch them');
  sgoto_xy(9,7);
  swrite('scan the area as you slip behind a vendor''s stall. It doesn''t');
  sgoto_xy(9,8);
  swrite('take long before they start harassing a young woman. You move');
  sgoto_xy(9,9);
  swrite('in to deal with punks, but they flee the moment they see you.');
  sgoto_xy(9,10);
  swrite('Instead of giving chase, you check to see how the beautiful');
  sgoto_xy(9,11);
  swrite('model is doing.');

  sgoto_xy(9,13);
  set_color(GV.colorSpeech,0);
  swrite('"Thank you, officer," ');
  set_color(GV.colorText,0);
  swrite('the model says, kissing you on the cheek.');
  set_color(GV.colorSpeech,0);
  sgoto_xy(9,14);
  swrite('"You have a good day," ');
  set_color(GV.colorText,0);
  swrite('she says, running off.');

  drawPause(9,16);
 end;

{ found Hag }
procedure foundHag;
 var
  tempCash: integer;
  outputString: string;
 begin
  tempCash:= random(75)+75;
  Str(tempCash,outputString);
  CP.credits:= CP.credits+tempCash;
  sgoto_xy(9,6);
  set_color(GV.colorText,0);
  swrite('Suddenly, a group of punks walk out of an alley. You watch them');
  sgoto_xy(9,7);
  swrite('scan the area as you slip behind a vendor''s stall. It doesn''t');
  sgoto_xy(9,8);
  swrite('take long before they start harassing an old haggard woman. You');
  sgoto_xy(9,9);
  swrite('move in to deal with punks, but they flee the moment they see');
  sgoto_xy(9,10);
  swrite('you. Instead of giving chase, you check to see how the old lady');
  sgoto_xy(9,11);
  swrite('is doing.');

  sgoto_xy(9,13);
  set_color(GV.colorSpeech,0);
  swrite('"Thank you, officer," ');
  set_color(GV.colorText,0);
  swrite('the old lady says. ');
  set_color(GV.colorSpeech,0);
  swrite('"I don''t have much,');
  sgoto_xy(9,14);
  swrite('but here are ');
  set_color(10,0);
  swrite(outputString);
  set_color(GV.colorSpeech,0);
  swrite(' credits that could go towards the Judge''s');
  sgoto_xy(9,15);
  swrite('fund. Thanks again."');
  drawPause(9,17);
 end;

procedure findLady;
 var
  rollForLady: integer;
 begin
  rollForLady:= random(20)+1;
  rollForLady:= random(20)+1;
  rollForLady:= random(20)+1;
  if (rollForLady>10) then foundModel
  else foundHag;
 end;

procedure drawStreet(streetNumber,testTurn: integer);
 begin
  clearSidePursuit;
  set_color(9,0);
  sgoto_xy(35,6);

  { draw intro }
  case streetNumber of
   1:
    begin
     swrite('You catch up to the perp as he causes');
     sgoto_xy(35,7);
     swrite('a commotion, running down the street');
    end;
   2:
    begin
     swrite('The perp keeps fleeing as he runs');
    end;
   3:
    begin
     swrite('The perp won''t give up as he runs');
    end;
  end;

  { draw turn }
  case testTurn of
   { go straight }
   pursuitStraight:
    begin
     case streetNumber of
      1:
       begin
        sgoto_xy(35,8);
        swrite('as he pushes people out of the way.');
       end;
      2:
       begin
        sgoto_xy(35,7);
        swrite('down the street, pushing people out');
        sgoto_xy(35,8);
        swrite('of the way.');
       end;
      3:
       begin
        sgoto_xy(35,7);
        swrite('for his life. He tries to lose you');
        sgoto_xy(35,8);
        swrite('in this crowed section of the city.');
       end;
     end;
    end;

   { turn left }
   pursuitLeft:
    begin
     case streetNumber of
      1:
       begin
        sgoto_xy(35,8);
        swrite('and turning left as he pushes people');
        sgoto_xy(35,9);
        swrite('out of the way.');
       end;
      2:
       begin
        sgoto_xy(35,7);
        swrite('down the street, turning left as he');
        sgoto_xy(35,8);
        swrite('pushes people out of the way.');
       end;
      3:
       begin
        sgoto_xy(35,7);
        swrite('for his life, turning left, he tries');
        sgoto_xy(35,8);
        swrite('to lose you in this crowded section');
        sgoto_xy(35,9);
        swrite('of the city.');
       end;
     end;
    end;

   { turn right }
   pursuitRight:
    begin
     case streetNumber of
      1:
       begin
        sgoto_xy(35,8);
        swrite('and turning right as he pushes people');
        sgoto_xy(35,9);
        swrite('out of the way.');
       end;
      2:
       begin
        sgoto_xy(35,7);
        swrite('down the street, turning right as he');
        sgoto_xy(35,8);
        swrite('pushes people out of the way.');
       end;
      3:
       begin
        sgoto_xy(35,7);
        swrite('for his life, turning right, he tries');
        sgoto_xy(35,8);
        swrite('to lose you in this crowded section');
        sgoto_xy(35,9);
        swrite('of the city.');
       end;
     end;
    end;

  end;
 end;

function checkInput(turnTest:integer): boolean;
 var
  Ch: char;
  exitChoice: boolean;
  tempReturn: boolean;
 begin
  { park cursor }
  sgoto_xy(22,19);

  tempReturn:= false;
  exitChoice:= false;
  while exitChoice = false do
   begin
    sread_char(Ch);
    case UpCase(Ch) of
     'G','R','L': exitChoice:= true;
    end;
   end;

  if (UpCase(Ch)='G') and (turnTest=pursuitStraight) then tempReturn:= true;
  if (UpCase(Ch)='L') and (turnTest=pursuitLeft) then tempReturn:= true;
  if (UpCase(Ch)='R') and (turnTest=pursuitRight) then tempReturn:= true;

  checkInput:= tempReturn;
 end;

procedure pursuitFail;
 begin
  sclrscr;
  displayfile('./ANS/FAILED.ANS');
  drawPause(36,20);
 end;

procedure pursuit3;
 var
  tempTurn: integer;
 begin
  tempTurn:= random(3)+1;
  drawStreet(3,tempTurn);
  if checkInput(tempTurn) = true then pursuitCombat
  else pursuitFail;
 end;

procedure pursuit2;
 var
  tempTurn: integer;
 begin
  tempTurn:= random(3)+1;
  drawStreet(2,tempTurn);
  if checkInput(tempTurn) = true then pursuit3
  else pursuitFail;
 end;

procedure foundPursuit;
 var
  tempTurn: integer;
  testTurn: boolean;
 begin
  sclrscr;
  displayfile('./ANS/RADIO.ANS');
  firstName:= newFirstName;
  lastName:= newLastName;
  sgoto_xy(31,5);
  set_color(GV.colorText,0);
  swrite ('"Attention! Attention, all units.');
  sgoto_xy(31,6);
  set_color(GV.colorSpeech,0);
  swrite(firstName + ' ' + lastName);
  set_color(GV.colorText,0);
  swrite(' escaped from Devil''s Island.');
  sgoto_xy(31,7);
  swrite('He is armed and dangerous. His last');
  sgoto_xy(31,8);
  swrite('known location was ' + DisplayTheLocation(CP.sectorLoc) + '.');
  sgoto_xy(31,9);
  swrite('Proceed with caution."');
  drawPause(36,20);

  sclrscr;
  displayfile('./ANS/STREET.ANS');
  tempTurn:= random(3)+1;
  drawStreet(1,tempTurn);
  if checkInput(tempTurn) = true then pursuit2
  else pursuitFail;

 end;

procedure cityEvent;
 var
  testRoll: integer;
 begin
  drawEventScreen;
  { 1d5: 1-5 }
  testRoll:= random(5)+1;
  testRoll:= random(5)+1;
  testRoll:= random(5)+1;

  { during debug, always create a pursuit }
  if GV.debug=true then testRoll:= 5;

  case(testRoll) of
    1: findLady;
    2: findLady;
    3: foundBum;
    4: foundWanted;
    5: foundPursuit;
   end;
 end;

end.