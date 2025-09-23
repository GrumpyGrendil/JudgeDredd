unit acdmylw;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 cmbtdrd,
 hiscore,
 ddplus;

procedure enterAcademyofLaw;

implementation

procedure drawAcademy;
 begin
  sgoto_xy(33,2);
  set_color(11,0);
  swrite('  JUDGE DREDD  ');

  { displayfile('./ANS/ACDMYLW.ANS'); }
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Academy of Law');

  sgoto_xy(9,7);
  set_color(15,0);
  swrite('Under some of the harshest training, cadets fill the halls');
  sgoto_xy(9,8);
  swrite('between classes inside the Academy of Law. The Academy strives');
  sgoto_xy(9,9);
  swrite('for excellence. Only two out of seven will make it.');

  { hall of records }
  sgoto_xy(10,11);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('H');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('all of Records');

  { judge's review }
  sgoto_xy(10,12);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('J');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('udge''s Review');

  { spar with judge }
  sgoto_xy(10,13);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('S');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('par with Judge');

  { view character }
  sgoto_xy(10,14);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('iew Character');

  { return to city }
  sgoto_xy(10,15);
  set_color(1,0);
  swrite('[');
  set_color(11,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(9,0);
  swrite('eturn to City');

  sgoto_xy(9,17);
  set_color(15,0);
  swrite('Your choice');
  set_color(7,0);
  swrite(': ');

 end;

procedure enterAcademyofLaw;
 var
  Ch: char;
  exitChoice: boolean;
  testEvent: integer;
  tempLoc: integer;
 begin
  GV.exitAcademy:= false;
  drawGHFrame;
  drawAcademy;
  while GV.exitAcademy=false do
   begin
    { park cursor }
    sgoto_xy(22,17);

    exitChoice:=false;
    while exitChoice=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #27,'H','J','S','V','R': exitChoice:= true;
      end;
     end;

    case UpCase(Ch) of
     'J':
      begin
       clearScreen;
       trainCharacter;
       clearScreen;
       drawAcademy;
      end;
     'H':
      begin
       clearScreen;
       drawHighScore;
       clearScreen;
       drawAcademy;
      end;
     'S':
      begin
       { Spar with Judge }
      end;
     'V':
      begin
       drawStats;
       drawGHFrame;
       drawAcademy;
      end;
     #27,'R':
      begin
       GV.exitAcademy:= true;
      end;
    end; { end case }

   end; { end while }
 end;

end.
