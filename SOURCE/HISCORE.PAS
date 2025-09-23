unit hiscore;

interface

uses
 vars,
 commfun,
 errolog,
 ddplus;

procedure drawHighScore;

implementation

type
 HighScore = record
              name: string[30];
              perpsKilled: string[7];
              bossesKilled: string[6];
             end;

var
 highTotalIndex: integer;
 HS: array[1..15] of HighScore;

procedure loadHighScore;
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
 assign(F,'./DATA/HS.DAT');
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
       HS[pIndex].name := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       HS[pIndex].perpsKilled := copy(s,last+1,(pos-last-1));

       last:=pos;
       pos:=last+1;
       while (pos<=length(s)) and (s[pos]<>',') do
        inc(pos);
       HS[pIndex].bossesKilled := copy(s,last+1,(pos-last-1));

      { Increment ONLY If Line Found }
      inc(pIndex);
      end;
    end;
  end;
 highTotalIndex:= pIndex-1;
 close(F);
end;

procedure drawHeader;
 begin
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Academy of Law');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Hall of Records');
 end;

procedure drawNone;
 begin
  sgoto_xy(9,7);
  set_color(11,0);
  swrite('No senior judge has dared to take the law to the lawless.');
  sgoto_xy(9,9);
  set_color(15,0);
  swrite('No one has beat the game!');
 end;

procedure drawPlayers;
 var
  i: integer;
 begin
  sgoto_xy(9,6);
  set_color(9,0);
  swrite('Senior Judges that have beat the game:');
  for i:=1 to highTotalIndex do
   begin
    sgoto_xy(9,7+i);
    set_color(11,0);
    swrite(HS[i].name);
    { perps killed }
    sgoto_xy(40,7+i);
    set_color(9,0);
    swrite('Perps');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    swrite(HS[i].perpsKilled);
    { bosses killed }
    sgoto_xy(56,7+i);
    set_color(7,0);
    swrite('|  ');
    set_color(9,0);
    swrite('Bosses');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    swrite(HS[i].bossesKilled);
   end;
 end;

procedure drawHighScore;
 begin
  loadHighScore;
  clearScreen;
  drawHeader;
  if highTotalIndex=0 then drawNone
  else drawPlayers;
  drawPause(36,21);
 end;

end.
