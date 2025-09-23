unit mmutual;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 ddplus;

procedure megaMutual(passedLoc: integer);

var
 exitBank: boolean;

implementation

procedure drawHeader;
 begin
  { title }
  sgoto_xy(33,2);
  set_color(GV.titleColor,0);
  swrite('  MEGA MUTUAL  ');
  { Mega City One: Mega Mutual }
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Mega-City One');
  set_color(7,0);
  swrite(': ');
  set_color(GV.colorTitle,0);
  swrite('Mega Mutual');
  { drawLine }
  sgoto_xy(8,5);
  drawLine(7,15,32);
 end;


procedure depositCreds;
 var
  passCredits: boolean;
  depositTotal: longInt;
  outputString: string;
 begin
  clearScreenFull;
  drawHeader;
  { Credits On Hand }
  sgoto_xy(9,7);
  set_color(9,0);
  Str(CP.credits,outputString);
  swrite('Credits On Hand');
  set_color(7,0);
  swrite(': ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
  { Credits In Bank }
  sgoto_xy(9,8);
  set_color(9,0);
  Str(CP.bankcreds,outputString);
  swrite('Credits In Bank');
  set_color(7,0);
  swrite(': ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
  sgoto_xy(9,10);
  set_color(GV.colorText,0);
  swrite('The electronic teller scans your balance. ');
  set_color(GV.colorSpeech,0);
  swrite('"How much would you');
  sgoto_xy(9,11);
  swrite('like to deposit in your account?"');
  sgoto_xy(9,13);
  set_color(GV.colorText,0);
  swrite('The teller waits for you to enter the amount.');
  { Deposit }
  sgoto_xy(9,14);
  set_color(15,0);
  swrite('Deposit ');
  Str(CP.credits,outputString);
  set_color(1,0);
  swrite('[');
  set_color(10,0);
  swrite(outputString);
  set_color(1,0);
  swrite(']');
  set_color(7,0);
  swrite(': ');
  passCredits:= true;
  set_color(10,0);
  sread_num_longint(depositTotal);
  if depositTotal=0 then
   begin
    if CP.credits=0 then
     begin
      set_color(7,0);
      sgoto_xy(9,16);
      swrite('Nothing to store.');
      passCredits:=false;
     end
    else
     begin
      CP.bankcreds:=CP.bankcreds+CP.credits;
      CP.credits:=0;
      set_color(15,0);
      sgoto_xy(9,16);
      swrite('Credits Transfered.');
      passCredits:=false;
     end;
   end;
  if depositTotal>CP.credits then
   begin
    sgoto_xy(9,16);
    set_color(7,0);
    swrite('You don''t have that much.');
    passCredits:= false;
   end;
  { Pass Credits Between Character and Bank }
  if passCredits=true then
   begin
    CP.credits:=CP.credits-depositTotal;
    CP.bankcreds:=CP.bankcreds+depositTotal;
    set_color(15,0);
    sgoto_xy(9,16);
    swrite('Credits Transfered.');
   end;
  drawPause(9,18);
 end;

procedure withdrawalCreds;
 var
  passCredits: boolean;
  withdrawTotal: longInt;
  outputString: string;
 begin
  clearScreenFull;
  drawHeader;
  { Credits On Hand }
  sgoto_xy(9,7);
  set_color(9,0);
  Str(CP.credits,outputString);
  swrite('Credits On Hand');
  set_color(7,0);
  swrite(': ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
  { Credits In Bank }
  sgoto_xy(9,8);
  set_color(9,0);
  Str(CP.bankcreds,outputString);
  swrite('Credits In Bank');
  set_color(7,0);
  swrite(': ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
  sgoto_xy(9,10);
  set_color(GV.colorText,0);
  swrite('The electronic teller scans your balance. ');
  set_color(GV.colorSpeech,0);
  swrite('"How much would you');
  sgoto_xy(9,11);
  swrite('like to withdraw from your account?"');
  sgoto_xy(9,13);
  set_color(GV.colorText,0);
  swrite('The teller waits for you to enter the amount.');

  { Withdraw }
  sgoto_xy(9,14);
  set_color(15,0);
  swrite('Withdraw');
  set_color(7,0);
  swrite(': ');
  passCredits:= true;
  set_color(10,0);
  { park cursor }
  sgoto_xy(19,14);
  sread_num_longint(withdrawTotal);
  if CP.bankcreds = 0 then
   begin
    sgoto_xy(9,16);
    set_color(7,0);
    swrite('No credits in the bank.');
   end
  else
   begin
    if withdrawTotal>CP.bankcreds then
     begin
      sgoto_xy(9,16);
      set_color(7,0);
      swrite('You don''t have that much.');
     end
    else
     begin
      if withdrawTotal=0 then
       begin
        sgoto_xy(9,16);
        set_color(15,0);
        swrite('Nothing Transfered.');
       end
      else
       begin
        CP.credits:= CP.credits+withdrawTotal;
        CP.bankcreds:= CP.bankcreds-withdrawTotal;
        sgoto_xy(9,16);
        set_color(15,0);
        swrite('Credits Transfered.');
       end;
     end;
   end;
  drawPause(9,18);
 end;

procedure drawBankCredits;
 var
  outputString: string;
 begin
  { Credits }
  sgoto_xy(38,12);
  Str(CP.credits,outputString);
  set_color(9,0);
  swrite('Credits On Hand: ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
  { Credits In Bank }
  sgoto_xy(38,13);
  Str(CP.bankcreds,outputString);
  set_color(9,0);
  swrite('Credits In Bank: ');
  set_color(10,0);
  swrite(outputString);
  { set_color(10,0); }
  { swrite(chr(156)); }
 end;

procedure drawBankChoice(locPassed: integer);
 begin
  { draw choices }
  { D: Deposit }
  sgoto_xy(9,12);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('D');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('eposit Credits');
  { W: Withdrawal }
  sgoto_xy(9,13);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('W');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ithdrawal Credits');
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
  { R: Return To Station }
  sgoto_xy(9,15);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  if locPassed=locMegaCityOne then
   begin
    swrite('eturn To City');
   end
  else
   begin
    swrite('eturn To Complex Omega');
   end;
 end;

procedure drawChoice(lineNumber:integer);
 begin
  sgoto_xy(9,lineNumber);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');
 end;

procedure drawBankFT(passLoc: integer);
 var
  lineNumber: integer;
 begin
  drawFrame;
  drawHeader;

  lineNumber:= 6;
  sgoto_xy(9,lineNumber);
  if passLoc=locComplexOmega then
   begin
    set_color(GV.colorText,0);
    swrite('Turning on your vid-console, a teller comes up on the screen.');
    inc(lineNumber);
   end;
  sgoto_xy(9,lineNumber);
  set_color(GV.colorSpeech,0);
  swrite('"Welcome to Mega Mutual,"');
  set_color(GV.colorText,0);
  swrite(' says an electronic teller.');
  inc(lineNumber);
  if passLoc=locMegaCityOne then
   begin
    sgoto_xy(9,lineNumber);
    set_color(GV.colorSpeech,0);
    swrite('"We will store any extra credits you have on hand, invest them');
    inc(lineNumber);
    sgoto_xy(9,lineNumber);
    swrite('in ways to guarantee profit, and then pay you a dividend every');
    inc(lineNumber);
    sgoto_xy(9,lineNumber);
    swrite('day for your troubles."');
   end
  else
   begin
    sgoto_xy(9,lineNumber);
    set_color(GV.colorSpeech,0);
    swrite('"We will store any extra credits you have on hand, and invest');
    inc(lineNumber);
    sgoto_xy(9,lineNumber);
    swrite('them in ways to guarantee profit."');
   end;
  drawBankChoice(passLoc);
  drawBankCredits;
  drawChoice(19);

  sgoto_xy(9,17);
  set_color(GV.colorSpeech,0);
  swrite('"What would you like to do?" ');
  set_color(GV.colorText,0);
  swrite('the teller asks.');
  { park cursor }
  sgoto_xy(22,19);
 end;

procedure drawBank(locationPassed: integer);
 begin
  clearScreenFull;
  drawHeader;
  sgoto_xy(9,6);
  set_color(GV.colorSpeech,0);
  swrite('"Is there anything else I can help you with today?"');
  set_color(GV.colorText,0);
  swrite(' the teller');
  sgoto_xy(9,7);
  swrite('asks, rattling her keys.');
  sgoto_xy(9,9);
  swrite('It seems the machine is annoyed at you for taking so long.');
  sgoto_xy(9,10);
  swrite('Cycles add up for her.');

  drawBankChoice(locationPassed);
  drawBankCredits;
  drawChoice(17);

  { park cursor }
  sgoto_xy(22,17);
 end;

procedure megaMutual(passedLoc: integer);
 var
  Ch: char;
  choiceStorage: boolean;
  firstTime: boolean;
 begin
  exitBank:= false;
  firstTime:= true;
  while exitBank=false do
   begin
    if firstTime=true then
     begin
      firstTime:= false;
      drawBankFT(passedLoc);
     end
    else
     begin
      drawBank(passedLoc);
     end;
    choiceStorage:= false;
    while choiceStorage=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'D','W','V','R': choiceStorage:= true;
       'G':
        begin
         if GV.debug=true then choiceStorage:= true;
        end;
      end;
     end;

    case UpCase(Ch) of
     'D': depositCreds;
     'W': withdrawalCreds;
     'V':
      begin
       drawStats;
       drawFrame;
      end;
     'G':
      begin
       CP.credits:= CP.credits+50000;
       sgoto_xy(9,19);
       set_color(10,0);
       swrite('50,000');
       swrite(chr(156));
       set_color(9,0);
       swrite(' granted.');
       drawPause(36,21);
       drawFrame;
      end;

     #27,'R': exitBank:= true;
    end;
   end;
 end;

end.