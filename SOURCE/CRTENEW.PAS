unit crtenew;

interface

uses
 crt,
 vars,
 commfun,
 errolog,
 ddplus;

function createNew:boolean;

implementation

function createNew:boolean;
 var
  Ch: char;
  cRead: char;
  newName: string;
  code: integer;
  tempVal: integer;
  correctName: boolean;
  testName: boolean;
  choiceQuit: boolean;
  outputRace: string;
  outputBackground: string;
  tempCharacter: string;
  checkDone: boolean;
  testInput: boolean;
  tempLength: integer;
  characterPos: integer;
  leaveGame: boolean;
  acceptBackground: boolean;
  acceptCharacter: boolean;
  acceptRoll: boolean;
  acceptFinal: boolean;
  inputEndStats: boolean;
  getSexExit: boolean;
  charRollTry: integer;
  tempStr: integer;
  tempEnd: integer;
  tempDex: integer;
  tempInt: integer;
  tempStat: integer;
  tempHPBonus: integer;
  outputString: string;
  printString: string;
  tempHP: integer;
  goodChar: boolean;
  charChoice: boolean;
  kPressed: boolean;
  chanceIndex: integer;
  checkInput: boolean;

 begin
  sclrscr;
  displayfile('./ANS/INTRO.ANS');
  drawTitle(GV.titleColor);
  drawPause(37,21);
  sclrscr;
  displayfile('./ANS/FRAME.ANS');
  drawTitle(GV.titleColor);
  set_color(9,0);
  sgoto_xy(8,4);
  swrite('New Player');
  set_color(7,0);
  swrite(':');
  sgoto_xy(8,6);
  set_color(15,0);
  swrite('You were not found in the database.');
  sgoto_xy(8,8);
  set_color(15,0);
  swrite('Would you like to create a new character? ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('Y');
  set_color(1,0);
  swrite(']');
  set_color(7,0);
  swrite(': ');
  sgoto_xy(57,8);
  testInput:= false;
  while testInput = false do
   begin
    sread_char(Ch);
    case UpCase(Ch) of
     #13,'Y','N': testInput:= true;
    end;
   end;

  if UpCase(Ch) = 'N' then
   begin
    createNew:=false;
    sgoto_xy(8,10);
    set_color(15,0);
    swrite('Sorry you don''t want to play the game.');
    drawPause(8,12);
    exit;
   end;

  createNew:=true;
  sgoto_xy(8,10);
  set_color(11,0);
  swrite('Excellent!');

  correctName:= false;
  while correctName = false do
   begin
    checkDone:= false;
    while checkDone = false do
     begin
      sgoto_xy(8,12);
      swrite('                                                                   ');
      sgoto_xy(8,14);
      swrite('                                                                   ');
      sgoto_xy(8,16);
      swrite('                                                                   ');
      sgoto_xy(8,12);
      set_color(15,0);
      swrite('Enter your character''s name: ');
      sgoto_xy(37,12);
      set_color(11,0);
      sread(newName);

      if newName='' then
       begin
        sgoto_xy(8,14);
        set_color(15,0);
        swrite('Do you want to quit instead? ');
        set_color(1,0);
        swrite('[');
        set_color(9,0);
        swrite('N');
        set_color(1,0);
        swrite(']');
        set_color(7,0);
        swrite(': ');
        sgoto_xy(42,14);
        choiceQuit:= false;
        while choiceQuit=false do
         begin
          sread_char(Ch);
          case UpCase(Ch) of
           #13, 'Y','N': choiceQuit:= true;
          end;
         end;

        case UpCase(Ch) of
         'Y':
          begin
           createNew:=false;
           checkDone:= true;
           swriteln('');
           swriteln('');
           sgoto_xy(8,16);
           set_color(15,0);
           swriteln('Sorry you don''t want to play the game.');
           swriteln('');
           drawPause(8,18);
           exit;
          end;
         #13,'N':
          begin
           { continue }
          end;
        end; { case end }
       end
      else
       begin
        checkDone:= true;
       end;
     end;

  sgoto_xy(8,14);
  set_color(15,0);
  swrite('Is ');
  set_color(7,0);
  swrite('"');
  set_color(11,0);
  swrite(newName);
  set_color(7,0);
  swrite('"');
  set_color(15,0);
  swrite(' what you really want? ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('Y');
  set_color(1,0);
  swrite(']');
  set_color(7,0);
  swrite(':');
  tempLength:= length(newName);
  characterPos:= tempLength+43;
  sgoto_xy(characterPos,14);

  checkDone:= false;
  while checkDone = false do
   begin
    sread_char(Ch);
    case UpCase(Ch) of
     #13,'Y','N': checkDone:= true;
    end;
   end;

  if UpCase(Ch)=#13 then testInput:= true;
  if UpCase(Ch)='Y' then testInput:= true;
  if UpCase(Ch)='N' then testInput:= false;

  if testInput = true then
   begin
    testName:= checkName(newName);
    if testName=true then
     begin
      correctName:= true;
     end
    else
     begin
      sgoto_xy(8,16);
      set_color(9,0);
      swriteln('Name already taken.');
      sgoto_xy(28,16);
      sread_char(Ch);
     end
   end
  else
   begin
    { swriteln(''); }
   end;
  end;

  { store newName }
  CP.name:= newName;

  acceptFinal:=false;
  while acceptFinal=false do
   begin
  acceptCharacter:=false;
  while acceptCharacter=false do
   begin
  acceptBackground:=false;
  while acceptBackground=false do
   begin
    { draw background options }
    sclrscr;
    displayfile('./ANS/BCKGRD.ANS');
    drawTitle(GV.titleColor);
    sgoto_xy(25,16);
    set_color(7,0);
    swrite('Your choice: ');
    checkDone:=false;
    while checkDone=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       'C','E','P','G':checkDone:=true;
      end;
     end;

    case UpCase(Ch) of
     'C':
      begin
       CP.background:= bckgdClone;
       outputBackground:= 'Clone';
      end;
     'E':
      begin
       CP.background:= bckgdExplorer;
       outputBackground:= 'Explorer';
      end;
     'P':
      begin
       CP.background:= bckgdPilot;
       outputBackground:= 'Pilot';
      end;
     'G':
      begin
       CP.background:= bckgdGambler;
       outputBackground:= 'Gambler';
      end;
    end;
    sgoto_xy(25,16);
    outputRace:='Human';
    swrite('                         ');
    tempCharacter:= outputRace+' / '+outputBackground;
    tempLength:= length(tempCharacter);
    characterPos:=round((80-tempLength)/2);
    sgoto_xy(characterPos,16);
    set_color(14,0);
    swrite(tempCharacter);
    sgoto_xy(31,18);
    set_color(15,0);
    swrite('Keep character? ');
    set_color(1,0);
    swrite('[');
    set_color(9,0);
    swrite('Y');
    set_color(1,0);
    swrite(']');
    set_color(7,0);
    swrite(':');
    sgoto_xy(53,18);
    testInput:=false;
    while testInput=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #13,'Y','N': testInput:= true;
      end;
     end;
    { exit loop to accept background }
    case UpCase(Ch) of
     #13,'Y': acceptBackground:= true;
    end;
  end; { acceptBackground end }

   { ************** }
   { Roll Character }
   { ************** }
   { draw background options }
   sclrscr;
   displayfile('./ANS/CHAROLL.ANS');
   drawTitle(GV.titleColor);
   { randomize; }

   charRollTry:= 5;
   charChoice:= false;
   while charChoice= false do
    begin
     Repeat
        kPressed:= KeyPressed;

        { Roll For Stats }
        { Roll 2d6+6 }
        { Roll 1-10 + 8 in case of snake-eyes }
        { Rolling 8 - 18 }
        if charRollTry>0 then
         begin
        tempStr:=random(10)+8;
        tempStr:=random(10)+8;
        tempEnd:=random(10)+8;
        tempEnd:=random(10)+8;
        tempDex:=random(10)+8;
        tempDex:=random(10)+8;
        tempInt:=random(10)+8;
        tempInt:=random(10)+8;

        { Add Background Modifiers }
        case CP.background of
         bckgdClone:
          begin
           tempStr:=tempStr+10;
          end;
         bckgdExplorer:
          begin
           tempEnd:=tempEnd+10;
          end;
         bckgdPilot:
          begin
           tempDex:=tempDex+10;
          end;
         bckgdGambler:
          begin
           tempInt:=tempInt+10;
          end;
        end; { end case }

        { roll to cycle through seed }
        tempHP:=random(15)+25;
        tempHPBonus := round(tempEnd/3);
        tempHP:=tempHP+tempHPBonus;
         end;
        { Display Stats }
        set_color(11,0);
        sgoto_xy(8,7);
        swrite(CP.name);
        sgoto_xy(8,11);
        swrite('Human');
        sgoto_xy(8,15);
        swrite(outputBackground);
        set_color(14,0);

        { Display Strength }
        Str(tempStr,outputString);
        printString:= outputString;
        if tempStr<10 then printString:= ' '+printString;
        { if tempStr<100 then printString:= ' '+printString; }
        sgoto_xy(57,7);
        set_color(15,0);
        swrite(printString);
        { Display Endurance }
        Str(tempEnd,outputString);
        printString:=outputString;
        if tempEnd<10 then printString:= ' '+printString;
        { if tempCon<100 then printString:= ' '+printString; }
        sgoto_xy(69,7);
        set_color(15,0);
        swrite(printString);
        { Display Dexterity }
        Str(tempDex,outputString);
        printString:= outputString;
        if tempDex<10 then printString:= ' '+printString;
        { if tempAgi<100 then printString:= ' '+printString; }
        sgoto_xy(57,14);
        swrite(printString);
        { Display Intelligence }
        Str(tempInt,outputString);
        printString:=outputString;
        if tempInt<10 then printString:= ' '+printString;
        { if tempInt<100 then printString:= ' '+printString; }
        sgoto_xy(69,14);
        swrite(printString);

        { Display HP }
        Str(tempHP,outputString);
        printString:=outputString;
        if tempHP<10 then printString:= ' '+printString;
        sgoto_xy(38,7);
        set_color(9,0);
        swrite('HP:');
        set_color(15,0);
        swrite(printString);

        { clear out number of chances from the last turn }
        { makes the * shrink as the player comes to the end of their turns }
        sgoto_xy(38,12);
        swrite('      ');
        { draws the number of chances left to roll up a character }
        { draws them as ***** }
        sgoto_xy(38,12);
        chanceIndex:= 0;
        while chanceIndex < charRollTry do
         begin
          set_color(14,0);
          swrite('*');
          inc(chanceIndex);
         end;

        { gives the player 5 attempts to roll up a character }
        { then drops them directly to Sex selection }
        if charRollTry=0 then
         begin
          acceptCharacter:= true;
          goodChar:= true;
          charChoice:= true;
          acceptRoll:= true;
          inputEndStats:=true;
         end
        else
         begin
         dec(charRollTry);
         acceptRoll:= false;
         inputEndStats:=false;
         end;

        { accept current character that's rolled up and displayed }
        while acceptRoll=false do
         begin
          sread_char(Ch);
          case UpCase(Ch) of
           #32,'Y','N':acceptRoll:=true;
          end;
         end;

        if UpCase(Ch)='Y' then
         begin
          acceptCharacter:= true;
          charChoice:= true;
          goodChar:= true;
         end;

        if UpCase(Ch)='N' then
         begin
          sgoto_xy(30,20);
          swrite('                                   ');
          sgoto_xy(24,21);
          set_color(15,0);
          swrite('Do you want to quit instead? ');
          set_color(1,0);
          swrite('[');
          set_color(9,0);
          swrite('N');
          set_color(1,0);
          swrite(']');
          set_color(7,0);
          swrite(': ');


          while inputEndStats=false do
           begin
            sread_char(Ch);
            case UpCase(Ch) of
             #13,'Y','N': inputEndStats:=true;
            end;
            case UpCase(Ch) of
             #13,'N':
              begin
               { restart race & background selection }
               goodChar:=true;
               charChoice:= true;
               acceptCharacter:=false;
              end;
              'Y':
              begin
               createNew:=false;
               sgoto_xy(22,21);
               set_color(15,0);
               swrite('Sorry you don''t want to play the game.');
               drawPause(36,23);
               exit
              end;
            end; { case end }
           end; { while end }
         end; { if LeaveGame end }
       until (kPressed=true) or (goodChar=true);
       if kPressed=true then
        begin
         if cRead=#27 then charChoice:= true;
        end;
      end;    { charChoice Loop End }
    end;

   { Determin Sex }
   { Draw Screen }
   sclrscr;
   displayfile('./ANS/FRAME.ANS');
   drawTitle(GV.titleColor);
   sgoto_xy(8,4);
   set_color(9,0);
   swrite('Sex');
   set_color(7,0);
   swrite(':');
   sgoto_xy(8,6);
   set_color(15,0);
   swrite('Like most of these games, there are only two sexes.');
   { Male }
   sgoto_xy(8,8);
   set_color(1,0);
   swrite('[');
   set_color(11,0);
   swrite('M');
   set_color(1,0);
   swrite(']');
   set_color(11,0);
   swrite('ale');
   set_color(1,0);
   swrite('   - ');
   set_color(13,0);
   swrite('Strength Bonus');
   { Female }
   sgoto_xy(8,9);
   set_color(1,0);
   swrite('[');
   set_color(11,0);
   swrite('F');
   set_color(1,0);
   swrite(']');
   set_color(11,0);
   swrite('emale');
   set_color(1,0);
   swrite(' - ');
   set_color(13,0);
   swrite('Intelligence Bonus');
   { park cursor }
   sgoto_xy(8,10);

   getSexExit:=false;
   while getSexExit=false do
    begin
     sread_char(Ch);
     case UpCase(Ch) of
      'M','F': getSexExit:=true;
     end;
    end;
   case UpCase(Ch) of
    'M':
     begin
      CP.sex:= sexMale;
      tempStr:=tempStr+5;
     end;
    'F':
     begin
      CP.sex:= sexFemale;
      tempInt:=tempInt+5;
     end;
   end;

   { Finalize Character }
   CP.strength:=tempStr;
   CP.endurance:=tempEnd;
   CP.dexterity:=tempDex;
   CP.intelligence:=tempInt;
   CP.maxhp:= tempHP;
   CP.hitpoints:= CP.maxhp;

   { Set Offensive Bonus }
   CP.offenseBonus:= CP.strength + CP.endurance;
   { Set Defensive Bonus }
   CP.defenseBonus:= CP.dexterity + CP.intelligence;

   { Draw Final Character }
   clearScreenFull;
   sgoto_xy(9,4);
   set_color(GV.colorText,0);
   swrite('Character');
   sgoto_xy(9,5);
   set_color(GV.colorSpeech,0);
   swrite('---------');
   { Name }
   sgoto_xy(9,6);
   set_color(GV.colorText,0);
   swrite('Name: ');
   set_color(15,0);
   swrite('Judge ');
   swrite(newName);
   { Race }
   sgoto_xy(9,7);
   set_color(GV.colorText,0);
   swrite('Race: ');
   set_color(15,0);
   swrite('Human');
   { Background }
   sgoto_xy(9,8);
   set_color(GV.colorText,0);
   swrite('Background: ');
   set_color(15,0);
   swrite(displayBackground(CP.background));
   { Strength }
   sgoto_xy(9,10);
   set_color(GV.colorText,0);
   swrite('Strength: ');
   set_color(15,0);
   str(CP.strength,outputString);
   swrite(outputString);
   { Endurance }
   sgoto_xy(9,11);
   set_color(GV.colorText,0);
   swrite('Endurance: ');
   set_color(15,0);
   str(CP.endurance,outputString);
   swrite(outputString);
   { Dexterity }
   sgoto_xy(9,12);
   set_color(GV.colorText,0);
   swrite('Dexterity: ');
   set_color(15,0);
   str(CP.dexterity,outputString);
   swrite(outputString);
   { Intelligence }
   sgoto_xy(9,13);
   set_color(GV.colorText,0);
   swrite('Intelligence: ');
   set_color(15,0);
   str(CP.intelligence,outputString);
   swrite(outputString);
   { Hit Points }
   sgoto_xy(9,15);
   set_color(GV.colorText,0);
   swrite('Hit Points: ');
   set_color(15,0);
   str(CP.hitpoints,outputString);
   swrite(outputString);

   { Offense Bonus }
   sgoto_xy(35,10);
   set_color(GV.colorText,0);
   swrite('Offense Bonus: ');
   set_color(15,0);
   str(CP.offenseBonus,outputString);
   swrite(outputString);
   { Defense Bonus}
   sgoto_xy(35,11);
   set_color(GV.colorText,0);
   swrite('Defense Bonus: ');
   set_color(15,0);
   str(CP.defenseBonus,outputString);
   swrite(outputString);

   sgoto_xy(23,20);
   set_color(12,0);
   swrite('[');
   set_color(15,0);
   swrite(' Do you want to keep this character? ');
   set_color(12,0);
   swrite(']');

   checkInput:= false;
   while checkInput=false do
    begin
     sread_char(Ch);
     case UpCase(Ch) of
      'Y','N': checkInput:=true;
     end;
    end;
    if UpCase(Ch)='Y' then
     begin
      acceptFinal:= true;
      { clear question }
      sgoto_xy(23,20);
      swrite('                                          ');
     end;
   end;

   Val(GS.gameTurns,tempVal,code);
   CP.turns:=tempVal;
   Val(GS.playerBattles,tempVal,code);
   CP.pbattle:=tempVal;
   Val(returnShortDate,tempVal,code);
   CP.totaldays:= tempVal;
   CP.shield:= shieldNone;
   CP.ammo:= 10;
   CP.clips:= 5;
   CP.weapon:= weaponLawgiverMKI;
   CP.armor:= armorBodySuit;
   CP.status:=0;
   CP.deathType:= deathAlive;
   CP.exp:= 0;
   CP.level:= 1;
   CP.spmax:= 2;
   CP.spattack:= CP.spmax;
   CP.pvpwins:= 0;
   CP.daysInGame:= 1;
   CP.dailyLogin:= loggedInAlready;
   CP.perpsKilled:= 0;
   CP.bossesKilled:= 0;
   CP.deaths:= 0;

   { starting cash }
   CP.credits:=(random(5)+1)*100;
   CP.bankcreds:=500;
   CP.sleepLoc:=locMegaCityOne;
   CP.sectorLoc:=cityAcademyofLaw;
   { Give Player 3 Med Packs }
   CP.medpack:=3;
   { set wanted list active }
   CP.wantedOne:= wantedAlive;
   CP.wantedTwo:= wantedAlive;
   CP.wantedThree:= wantedAlive;
   CP.wantedFour:= wantedAlive;

   { increment player index & add this character to the game }
   inc(GV.gIndex);
   charLoc:=GV.gIndex;
   saveGame;

   set_color(15,0);
   swriteln('');
   sgoto_xy(8,21);
   swriteln('Saving... Done!');
   swriteln('');
   drawPause(7,23);
   createNew:=true;
 end;
end.
