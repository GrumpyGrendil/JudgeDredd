unit hospitl;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 ddplus;

procedure hospitalHeals(redrawBack:boolean);

implementation

procedure drawCryoIntro;
 begin
  set_color(GV.colorText,0);
  sgoto_xy(9,7);
  swrite('Tanks full of bacta-fluid line the room. Liquid nanoites repair');
  sgoto_xy(9,8);
  swrite('damage done to people who float in suspended liquid. The doctor');
  sgoto_xy(9,9);
  swrite('in the back asks, ');
  set_color(GV.colorSpeech,0);
  swrite('"Do you need any of our services?"');
 end;

procedure drawHeader;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('   HOSPITAL    ');
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Eisenhower General Hospital');
  set_color(7,0);
  swrite(':');
  sgoto_xy(8,5);
  drawLine(7,15,32);
 end;

procedure drawCryoChoice(redrawBack: boolean);
 begin
  drawHeader;
  sgoto_xy(9,11);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('H');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('eal All Wounds');

  sgoto_xy(9,12);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('B');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('uy Implants');

  sgoto_xy(9,13);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('iew Character');

  sgoto_xy(9,14);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  if redrawBack=true then
   begin
    swrite('eturn To City');
   end
  else
   begin
    swrite('eturn To '+displayLocation(CP.sectorLoc));
   end;
  sgoto_xy(9,16);
  set_color(7,0);
  swrite('Your choice: ');
 end;

function testCreds(creditAmount:integer):boolean;
 begin
  if CP.credits>= creditAmount then testCreds:= true
  else testCreds:= false;
 end;

procedure drawHealExit;
 begin
  drawHeader;
  sgoto_xy(9,7);
  set_color(GV.colorText,0);
  swrite('The pain is a little more than expected.');
  sgoto_xy(9,8);
  set_color(GV.colorSpeech,0);
  swrite('"Ow,"');
  set_color(GV.colorText,0);
  swrite(' you say, rubbing your arm. ');
  set_color(GV.colorSpeech,0);
  swrite('"What did you put in me?"');
  sgoto_xy(9,10);
  set_color(GV.colorText,0);
  swrite('The technician smiles to himself.');
  sgoto_xy(9,12);
  set_color(GV.colorSpeech,0);
  swrite('"You''re good. See you next time."');
  drawPause(9,14);
 end;

function healPlayer:boolean;
 var
  Ch: char;
  healExit: boolean;
  exitChoice: boolean;
  creditsNeeded: integer;
  outputString: string;
 begin
  clearScreenFull;
  drawHeader;
  creditsNeeded:= (CP.maxhp - CP.hitpoints)*(CP.level+1);
  healPlayer:= false;
  if creditsNeeded=0 then
   begin
    sgoto_xy(9,7);
    set_color(GV.colorText,0);
    swrite('Looking you over thoroughly, the technician finds nothing wrong');
    sgoto_xy(9,8);
    swrite('with you. ');
    set_color(GV.colorSpeech,0);
    swrite('"Damn,"');
    set_color(GV.colorText,0);
    swrite(' you hear him curse under his breath.');
    drawPause(9,10);
    clearScreenFull;
   end
  else
   begin
     Str(creditsNeeded,outputString);
     sgoto_xy(9,7);
     set_color(GV.colorSpeech,0);
     swrite('"Need a little nanite boost, do you?"');
     sgoto_xy(9,8);
     swrite('"It''ll cost ');
     set_color(10,0);
     swrite(outputString);
     set_color(GV.colorSpeech,0);
     swrite(' credits to heal you back to full health."');
     sgoto_xy(9,10);
     set_color(GV.colorText,0);
     swrite('The technician looks a little too eager, holding a syringe');
     sgoto_xy(9,11);
     swrite('full of blue liquid.');
     sgoto_xy(9,13);
     set_color(GV.colorText,0);
     swrite('Do you allow the injection? ');
     set_color(1,0);
     swrite('[');
     set_color(9,0);
     swrite('Y');
     set_color(1,0);
     swrite('] ');

     healExit:= false;
     while healExit= false do
      begin
       exitChoice:= false;
       while exitChoice=false do
        begin
         sread_char(Ch);
         case UpCase(Ch) of
          #13,'Y','N': exitChoice:= true;
         end;
        end;
       case UpCase(Ch) of
        #13,'Y':
         begin
          if testCreds(creditsNeeded)=true then
           begin
            CP.credits:=CP.credits-creditsNeeded;
            CP.hitpoints:= CP.maxhp;
            healPlayer:= true;
            healExit:= true;
           end
          else
           begin
            set_color(13,0);
            sgoto_xy(9,15);
            swrite('You don''t have the credits!!!!');
            drawPause(9,17);
            clearScreenFull;
            healExit:= true;
           end;
         end;
        'N':
         begin
          healExit:= true;
          clearScreenFull;
         end;
       end;
      end;
   end;
 end;

procedure hospitalHeals(redrawBack:boolean);
 var
  Ch: char;
  cryoExit: boolean;
  exitChoice: boolean;

 begin
  if redrawBack=true then
   begin
    sclrscr;
    displayfile('./ANS/FRAME.ANS');
   end
  else
   begin
    clearScreen;
   end;
  drawHeader;
  drawCryoIntro;
  drawCryoChoice(redrawBack);
  { park cursor }
  { sgoto_xy(22,16); }

  cryoExit:= false;
  while cryoExit= false do
   begin
    exitChoice:= false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'R','H','B','V': exitChoice:= true;
      end;
     end;
    case UpCase(Ch) of
     #27,'R': cryoExit:= true;

     'H':
      begin
       if healPlayer=false then
        begin
         drawCryoIntro;
         drawCryoChoice(redrawBack);
        end
       else
        begin
         clearScreenFull;
         drawHealExit;
         cryoExit:= true;
        end;
      end;
     'V':
      begin
       drawStats;
       sclrscr;
       displayfile('./ANS/FRAME.ANS');
       drawHeader;
       drawCryoIntro;
       drawCryoChoice(redrawBack);
      end;

    end;
   end;
 end;

end.