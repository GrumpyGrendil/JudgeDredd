unit wanted;

interface

uses
 vars,
 commfun,
 errolog,
 loadrtn,
 drwscrn,
 ddplus;

procedure wantedCriminals;

implementation

var
 foundCriminal: integer;

function findMultiplier: integer;
 var
  multiplier: integer;
 begin
  multiplier:= 0;
  if CP.level=2 then multiplier:= 4;
  if CP.level=3 then multiplier:= 8;
  if CP.level=4 then multiplier:= 12;
  if CP.level=5 then multiplier:= 16;
  if CP.level=6 then multiplier:= 20;
  if CP.level=7 then multiplier:= 24;
  if CP.level=8 then multiplier:= 28;
  if CP.level=9 then multiplier:= 32;
  if CP.level=10 then multiplier:= 36;
  findMultiplier:= multiplier;
 end;

function findReward: integer;
 var
  tempBase: integer;
  tempRnd: integer;
 begin
  tempBase:= 10;
  if CP.level=2 then tempBase:= 15;
  if CP.level=3 then tempBase:= 20;
  if CP.level=4 then tempBase:= 25;
  if CP.level=5 then tempBase:= 30;
  if CP.level=6 then tempBase:= 35;
  if CP.level=7 then tempBase:= 40;
  if CP.level=8 then tempBase:= 45;
  if CP.level=9 then tempBase:= 50;
  if CP.level=10 then tempBase:= 55;

  { roll several times to cycle through the seed }
  tempRnd:= random(20)+1;
  tempRnd:= random(20)+1;
  tempRnd:= random(20)+1;
  tempRnd:= random(20)+1;
  tempRnd:= random(20)+tempBase;
  tempRnd:= tempRnd*100;
  findReward:= tempRnd;
 end;

 procedure clearBigBottom;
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
 end;

procedure drawIntro;
 begin
  set_color(15,0);
  sgoto_xy(9,18);
  swrite('The Justice Department tracks all criminal activity in the city.');
  sgoto_xy(9,19);
  swrite('Judges are required to check in regularly.');
 end;

procedure drawChoice;
 begin
  sgoto_xy(33,14);
  set_color(7,0);
  swrite('Your choice: ');
 end;

{ find a random criminal for the poster }
{ make sure he's alive }
procedure findWanted;
 var
  code: integer;
  tempVal: integer;
  tempRoll: integer;
  exitRoll: boolean;
  searchFor: boolean;
  i: integer;
  x: integer;
  multi: integer;
  openCriminals: boolean;
 begin
  tempRoll:=random(20)+1;
  tempRoll:=random(20)+1;
  tempRoll:=random(20)+1;

  multi:= findMultiplier;
  openCriminals:= false;
  if CP.wantedOne=wantedAlive then openCriminals:= true;
  if CP.wantedTwo=wantedAlive then openCriminals:= true;
  if CP.wantedThree=wantedAlive then openCriminals:= true;
  if CP.wantedFour=wantedAlive then openCriminals:= true;
  { kicks back 0 if all 4 are dead }
  if openCriminals=false then
   begin
    foundCriminal:= 0;
   end
  else
   begin
    exitRoll:= false;
    while exitRoll=false do
     begin
      { generates 1 - 4 }
      tempRoll:=random(4)+1;
      case tempRoll of
       1:
        begin
         if CP.wantedOne=wantedAlive then
          begin
           foundCriminal:= tempRoll;
           exitRoll:= true;
          end;
        end;
       2:
        begin
         if CP.wantedTwo=wantedAlive then
          begin
           foundCriminal:= tempRoll;
           exitRoll:= true;
          end;
        end;
       3:
        begin
         if CP.wantedThree=wantedAlive then
          begin
           foundCriminal:= tempRoll;
           exitRoll:= true;
          end;
        end;
       4:
        begin
         if CP.wantedFour=wantedAlive then
          begin
           foundCriminal:= tempRoll;
           exitRoll:= true;
          end;
        end;
      end;
    end;
   end;

  if foundCriminal<>0 then foundCriminal:= foundCriminal + findMultiplier;
  WM.wantedFirstName:=TW[foundCriminal].wantedFirstName;
  WM.wantedLastName:=TW[foundCriminal].wantedLastName;
  Val(TW[foundCriminal].wantedReward,WM.wantedReward,code);
 end;

procedure drawPoster;
 var
  outputString: string;
 begin
  sgoto_xy(9,14);
  set_color(11,0);
  swrite(WM.wantedFirstName+' '+WM.wantedLastName);
  sgoto_xy(17,15);
  set_color(14,0);
  Str(WM.wantedReward,outputString);
  swrite(outputString);
 end;

procedure drawHeader;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');
 end;

procedure drawWanted;
 var
  printCriminals: integer;
  endPrint: integer;
  lineNumber: integer;
  tempVal: integer;
  code: integer;
  outputFName: string;
  outputLName: string;
  multi: integer;
  recordIndex: integer;
 begin
  sclrscr;
  displayfile('./ANS/WANTED.ANS');
  drawHeader;
  drawPoster;
  lineNumber:=5;
  recordIndex:= 1;
  multi:= findMultiplier;
  printCriminals:= multi+1;
  endPrint:= printCriminals+4;
  while printCriminals < endPrint do
   begin
    outputFName:= TW[printCriminals].wantedFirstName;
    outputLName:= TW[printCriminals].wantedLastName;
    sgoto_xy(30,lineNumber);
    set_color(15,0);
    swrite(outputFName+' '+outputLName);
    sgoto_xy(52,lineNumber);
    set_color(14,0);
    swrite(TW[printCriminals].wantedReward);

    case recordIndex of
     1: tempVal:= CP.wantedOne;
     2: tempVal:= CP.wantedTwo;
     3: tempVal:= CP.wantedThree;
     4: tempVal:= CP.wantedFour;
    end;

    if tempVal=1 then
     begin
      set_color(15,0);
      sgoto_xy(61,lineNumber);
      swrite('Alive');
     end
    else
     begin
      set_color(12,0);
      sgoto_xy(62,lineNumber);
      swrite('Dead');
     end;
    inc (printCriminals);
    inc (lineNumber);
    inc (recordIndex);
   end; { end while }
 end; { end routine }

procedure drawWantedIntro;
 begin
  sgoto_xy(19,18);
  set_color(15,0);
  swrite('Criminals currently wanted by the Justice Department.');
 end;

procedure claimReward;
 var
  multi: integer;
  posIndex: integer;
  criminalFound: integer;
  criminalName: string;
  criminalReward: string;
  saveCriminal: integer;
  outputString: string;
  tempDeath: string;
  tempVal: integer;
  tempReward: integer;
  tempLength: integer;
  code: integer;
  last: integer;
  pos: integer;
  s: string;
 begin
  clearBigBottom;
  criminalFound:= 0;
  for posIndex:= 1 to 4 do
   begin

    case posIndex of
     1: tempVal:= CP.wantedOne;
     2: tempVal:= CP.wantedTwo;
     3: tempVal:= CP.wantedThree;
     4: tempVal:= CP.wantedFour;
    end;

    if tempVal=0 then
     begin
      criminalFound:= posIndex;
      break;
     end;
   end;

  if criminalFound=0 then
   begin
    sgoto_xy(9,18);
    set_color(GV.colorText,0);
    swrite('There are no outstanding payments for you.');
    drawPause(36,21);
   end
  else
   begin
    saveCriminal:= criminalFound;
    multi:= findMultiplier;
    criminalFound:= saveCriminal+multi;
    criminalName:= TW[criminalFound].wantedFirstName+' '+TW[criminalFound].wantedLastName;
    criminalReward:= TW[criminalFound].wantedReward;
    { payout credits }
    Val(criminalReward,tempVal,code);
    CP.credits:= CP.credits+tempVal;
    { reset criminal }
    TW[criminalFound].wantedFirstName:= newFirstName;
    TW[criminalFound].wantedLastName:= newLastName;

    { set value to 1 so the criminal is alive }
    case saveCriminal of
     1: CP.wantedOne:= 1;
     2: CP.wantedTwo:= 1;
     3: CP.wantedThree:= 1;
     4: CP.wantedFour:= 1;
    end;
    tempReward:= findReward;
    Str(tempReward,outputString);
    TW[criminalFound].wantedReward:= outputString;
    last:=0;
    pos:=last+1;
    s:= TW[criminalFound].wantedDeath;
    tempLength:= length(s);
    while (pos<=length(s)) and (s[pos]<>' ')do
     inc(pos);
    tempDeath:= copy(s,pos+1,tempLength);
    TW[criminalFound].wantedDeath:= TW[criminalFound].wantedLastName + ' ' + tempDeath;
    { save all wanted criminals }
    writeWantedList;

    sgoto_xy(9,18);
    set_color(GV.colorText,0);
    swrite ('The Department pays you ');
    set_color(10,0);
    swrite(criminalReward);
    set_color(GV.colorText,0);
    swrite (' credits for killing ');
    set_color(GV.colorSpeech,0);
    swrite(criminalName);
    set_color(GV.colorText,0);
    swrite('.');
    sgoto_xy(9,19);
    swrite('Thank you for your service.');

    drawPause(36,21);
   end;
 end;

procedure wantedCriminals;
 var
  Ch: char;
  exitChoice: boolean;
  exitWanted: boolean;
 begin
  findWanted;
  drawWanted;
  drawWantedIntro;
  drawPoster;
  { park cursor }
  sgoto_xy(43,14);
  exitWanted:= false;
  while exitWanted=false do
   begin
    exitChoice:= false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'R','C','V': exitChoice:= true;
      end; { end case }
     end; { end while }
    case UpCase(Ch) of
     #27,'R': exitWanted:= true;
     'C':
      begin
       claimReward;
       drawWanted;
       clearBigBottom;
       { park cursor }
       sgoto_xy(43,14);
      end;
     'V':
      begin
       drawStats;
       drawWanted;
       clearBigBottom;
       { park cursor }
       sgoto_xy(43,14);
      end;
    end;
   end;
 end;


end.
