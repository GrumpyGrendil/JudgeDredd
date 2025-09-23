unit expcity;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 exploc,
 ddplus;

procedure exploreMCOne;

implementation

procedure exploreMCOne;
 var
  Ch: char;
  exitChoice: boolean;
  testEvent: integer;
  findLoc: integer;
  exploreExit: boolean;
 begin
  sclrscr;
  displayfile('./ANS/CITY.ANS');
  { randomize; }
  findLoc:= random(10)+1;
  findLoc:= random(10)+1;
  findLoc:= random(10)+1;
  findLoc:= random(10)+1;
  { display Location }
  sgoto_xy(28,17);
  set_color(9,0);
  swrite(displayTheLocation(findLoc)+'.');
  CP.sectorLoc:= findLoc;
  drawPause(36,20);
  clearScreenFull;
  exploreLoc;
 end;
end.
