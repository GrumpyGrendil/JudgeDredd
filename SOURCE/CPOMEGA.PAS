unit cpomega;

interface

uses
 vars,
 commfun,
 errolog,
 mmutual,
 drwscrn,
 ddplus;

function complexOmega:boolean;

implementation

var
 exitComplex: boolean;

procedure drawHeader;
 begin
  { title }
  sgoto_xy(33,2);
  set_color(GV.titleColor,0);
  swrite('  JUDGE DREDD  ');
  { Mega City One: Complex Omega }
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Mega-City One');
  set_color(7,0);
  swrite(': ');
  set_color(GV.colorTitle,0);
  swrite('Complex Omega');
  { drawLine }
  { sgoto_xy(8,5); }
  { drawLine(7,15,32); }
 end;

procedure drawDossierHeader;
 begin
  { title }
  sgoto_xy(33,2);
  set_color(GV.titleColor,0);
  swrite('  JUDGE DREDD  ');
  { Mega City One: Complex Omega: Personal Dossier }
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Mega-City One');
  set_color(7,0);
  swrite(': ');
  set_color(GV.colorTitle,0);
  swrite('Complex Omega');
  set_color(7,0);
  swrite(': ');
  set_color(GV.colorTitle,0);
  swrite('Personal Dossier');
 end;

procedure drawComplexChoice;
 begin
  { draw choices }
  { B: Bank Account }
  sgoto_xy(9,12);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('B');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ank Account');
  { P: Personal Dossier }
  sgoto_xy(9,13);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('P');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ersonal Dossier');
  { V: View Character }
  sgoto_xy(9,14);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('iew Character');
  { R: Return To City }
  sgoto_xy(9,15);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('eturn To City');
  { Q: Quit To BBS }
  sgoto_xy(9,16);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('Q');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('uit To BBS');
 end;

procedure drawChoice(lineNumber:integer);
 begin
  sgoto_xy(9,lineNumber);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
 end;

function needsMeet:boolean;
 var
  tempNeed: boolean;
  daysNeeded: integer;
 begin
  tempNeed:= false;
  { converts longint to int }
  daysNeeded:= round((CP.perpsKilled+CP.bossesKilled)/10);
  if daysNeeded > CP.daysInGame then tempNeed:= true;

  needsMeet:= tempNeed;
 end;

procedure drawDossier;
 var
  outputString: string;
 begin
  drawDossierHeader;
  sgoto_xy(9,7);
  set_color(9,0);
  swrite('Grabbing your remote, you punch up your personal dossier on');
  sgoto_xy(9,8);
  swrite('the vid-screen in your living room.');
  { name }
  sgoto_xy(9,10);
  swrite('Name');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  swrite('Judge '+CP.name);
  { rank }
  sgoto_xy(9,11);
  set_color(9,0);
  swrite('Rank');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  swrite(displayFullRank(CP.level));

  sgoto_xy(9,13);
  set_color(9,0);
  swrite('Days with the Department');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  str(CP.daysInGame,outputString);
  swrite(outputString);

  sgoto_xy(9,14);
  set_color(9,0);
  swrite('Criminals Dispatched');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  str(CP.perpsKilled,outputString);
  swrite(outputString);

  sgoto_xy(9,15);
  set_color(9,0);
  swrite('Bosses Killed');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  str(CP.bossesKilled,outputString);
  swrite(outputString);

  sgoto_xy(9,16);
  set_color(9,0);
  swrite('Deaths');
  set_color(7,0);
  swrite(': ');
  set_color(11,0);
  str(CP.deaths,outputString);
  swrite(outputString);

  sgoto_xy(9,18);
  set_color(13,0);
  if needsMeet=true then swrite('The Council of Five is happy with your progress.')
  else swrite('The Council of Five expects more out of you.');
  drawPause(36,21);
 end;

procedure drawComplexFT;
 begin
  drawGHFrame;
  drawHeader;
  sgoto_xy(9,7);
  set_color(GV.colorText,0);
  swrite('You head back to Complex Omega, running into your service-bot,');
  sgoto_xy(9,8);
  set_color(GV.colorText,0);
  swrite('Walter');
  set_color(GV.colorText,0);
  swrite('. He''s happy when he sees you, and welcomes you in with a');
  sgoto_xy(9,9);
  set_color(GV.colorSpeech,0);
  swrite('"Home Again, Home Again. Jiggity Jig."');

  drawComplexChoice;
  drawChoice(19);
  { park cursor }
  sgoto_xy(22,19);
 end;

procedure drawComplex;
 begin
  clearScreen;
  drawHeader;
  sgoto_xy(9,7);
  set_color(GV.colorText,0);
  swrite('You have a small apartment here in Complex Omega, all Judges do.');
  sgoto_xy(9,8);
  swrite('It comes with a service-bot, ');
  set_color(GV.colorText,0);
  swrite('Walter');
  set_color(GV.colorText,0);
  swrite('. He takes care of the daily');
  sgoto_xy(9,9);
  swrite('chores. Looking up, he says, ');
  set_color(GV.colorSpeech,0);
  swrite('"You know you could help?"');

  drawComplexChoice;
  drawChoice(19);

  { park cursor }
  sgoto_xy(22,19);
 end;

procedure personalDossier;
 begin
  drawDossier;
  clearScreen;
 end;

function complexOmega:boolean;
 var
  Ch: char;
  choiceComplex: boolean;
  firstTime: boolean;
  tempReturn: boolean;
 begin
  CP.sectorLoc:= cityHallofJustice;
  exitComplex:= false;
  firstTime:= true;
  while exitComplex=false do
   begin
    if firstTime=true then
     begin
      firstTime:= false;
      drawComplexFT;
     end
    else
     begin
      drawComplex;
     end;
    choiceComplex:= false;
    while choiceComplex=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'B','P','V','R','Q': choiceComplex:= true;
      end;
     end;

    case UpCase(Ch) of
     'B':
      begin
       megaMutual(locComplexOmega);
       drawGHFrame;
      end;
     'P':
      begin
       clearScreen;
       personalDossier;
      end;
     'V':
      begin
       drawStats;
       drawGHFrame;
      end;
     #27,'R':
      begin
       tempReturn:= true;
       exitComplex:= true;
      end;
     'Q':
      begin
       tempReturn:= false;
       CP.sectorLoc:= cityHallofJustice;
       CP.sleepLoc:= locComplexOmega;
       GV.mainLoop:= false;
       exitComplex:= true;
      end;
    end;
   end;
  { stops from draw the city on exit }
  { false must be passed }
  complexOmega:= tempReturn;
 end;

end.
