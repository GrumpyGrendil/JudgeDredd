unit cmbtrtn;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 loadrtn,
 ddplus;


procedure findCriminal;
procedure cityFight(fightType:integer);

implementation

var
 fightStarts: boolean;
 tempReplyMob: integer;
 tempReplyPlayer: integer;
 introText1: string;
 introText2: string;

procedure storeMob(mob: integer);
  var
   outputString: string;
  begin
   MM[GV.mobIndex].mobName:= TM[mob].mobName;
   MM[GV.mobIndex].mobHP:= TM[mob].mobHP;
   MM[GV.mobIndex].mobWeapon:= TM[mob].mobWeapon;
   MM[GV.mobIndex].mobArmor:= TM[mob].mobArmor;
   MM[GV.mobIndex].mobOB:= TM[mob].mobOB;
   MM[GV.mobIndex].mobDB:= TM[mob].mobDB;
   MM[GV.mobIndex].mobExp:= TM[mob].mobExp;
   MM[GV.mobIndex].mobCredits:= TM[mob].mobCredits;
   MM[GV.mobIndex].mobLevel:= TM[mob].mobLevel;
   MM[GV.mobIndex].mobDeath:= TM[mob].mobDeath;
   inc(GV.mobIndex);
  end;

procedure findCriminal;
  var
   i: integer;
   code: integer;
   mobLevel: integer;
   mobChoice: integer;
   testLevel: integer;
  begin
   GV.mobIndex:= 1;

   { pulls down a set of mobs equal to the players level }
   for i:= 1 to GV.totalMobs do
    begin
     Val(TM[i].mobLevel,mobLevel,code);
     if mobLevel = CP.level then storeMob(i);
     { pulls down another set that's 1 level below the player }

     if GV.debug=false then
      begin
       testLevel:= CP.level-1;
       if mobLevel = testLevel then storeMob(i);
      end;
    end;

   dec(GV.mobIndex);
   mobChoice:= random(GV.mobIndex)+1;
   CM.mobName:= MM[mobChoice].mobName;
   CM.mobDeath:= MM[mobChoice].mobDeath;
   CM.mobPVP:= 0; { Clear PVP register }
   CM.mobWanted:= 0; { Normal Mob - Not Named Criminal }
   Val(MM[mobChoice].mobHP,CM.mobHP,code);
   Val(MM[mobChoice].mobWeapon,CM.mobWeapon,code);
   Val(MM[mobChoice].mobArmor,CM.mobArmor,code);
   Val(MM[mobChoice].mobOB,CM.mobOB,code);
   Val(MM[mobChoice].mobDB,CM.mobDB,code);
   Val(MM[mobChoice].mobExp,CM.mobExp,code);
   Val(MM[mobChoice].mobCredits,CM.mobCredits,code);
   Val(MM[mobChoice].mobLevel,CM.mobLevel,code);
  end;

procedure drawPlayerText;
 var
  outputString: string;
 begin
  set_color(9,0);
  sgoto_xy(9,10);
  swrite('                                                                  ');
  sgoto_xy(9,10);
  swrite(CP.name+'''s ');
  set_color(7,0);
  swrite('Hitpoints: ');
  Str(CP.hitpoints,outputString);
  set_color(15,0);
  swrite(outputString);

  set_color(9,0);
  sgoto_xy(9,11);
  swrite('                                                                  ');
  sgoto_xy(9,11);
  swrite(CM.mobName+'''s ');

  set_color(7,0);
  swrite('Hitpoints: ');
  set_color(7,0);
  Str(CM.mobHP,outputString);
  set_color(15,0);
  swrite(outputString);
 end;

procedure drawOptions;
 var
  outputString: string;
 begin
  { Attack }
  sgoto_xy(9,13);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('ttack');

  { Burst Attack }
  sgoto_xy(9,14);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('B');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('urst Attack ');
  set_color(7,0);
  swrite('(');
  set_color(9,0);
  Str(CP.spattack,outputString);
  swrite(outputString);
  set_color(7,0);
  swrite(' Remaining)      ');

  { Use Medpack }
  sgoto_xy(9,15);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('U');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('se Med Pack ');
  set_color(7,0);
  swrite('(');
  set_color(9,0);
  Str(CP.medpack,outputString);
  swrite(outputString);
  set_color(7,0);
  swrite(' Remaining)      ');

  { Retreat }
  sgoto_xy(9,16);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('etreat');

  { Your Choice }
  sgoto_xy(9,18);
  set_color(7,0);
  swrite('Your choice ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  set_color(7,0);
  swrite(':');
 end;

procedure drawHeader;
 begin
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Fight');
  set_color(7,0);
  swrite(':               ');
 end;

procedure clearDeath;
 begin
  set_color(0,0);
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

procedure drawIntroText(fightType: integer);
 var
  F: text;
  s: string;
  x: integer;
  tempText: integer;
  totalText: integer;
  outputString: string;
 begin
  { Entries in IT.DAT }
  totalText:= 5;
  drawHeader;
  sgoto_xy(8,5);
  drawLine(7,15,32);
  clearHighText;
  { Generates 0-4 }
  tempText:= random(totalText);
  { Open Intro Text }
  { Skip Over random(totalText) }
  { Output two lines }

  { switch fightType for Normal, Named, or Pursuit fights }
  case fightType of
   fightNormal:
    begin
     assign(F,'./DATA/IT.DAT');
     reset(F);
     for x:= 1 to tempText do
      begin
       readln(F,s);
       readln(F,s);
      end;
     readln(F,s);
     CS.sectorAlert1:= s;
     readln(F,s);
     CS.sectorAlert2:= s;
     close(F);

     sgoto_xy(9,6);
     set_color(GV.colorText,0);
     swrite(CS.sectorAlert1);
     sgoto_xy(9,7);
     swrite(CS.sectorAlert2);
     sgoto_xy(9,8);
     swrite('It turns out this ');
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     swrite(' is wanted.');
    end;
   fightNamed:
    begin
     sgoto_xy(9,6);
     set_color(GV.colorText,0);
     swrite('You recognize this criminal''s name from the wanted list.');
     sgoto_xy(9,7);
     set_color(GV.colorSpeech,0);
     swrite (CM.mobName);
     set_color(GV.colorText,0);
     swrite(' isn''t going to go down easily.');
    end;
   fightPursuit:
    begin
     sgoto_xy(9,6);
     set_color(GV.colorText,0);
     swrite('With this perp cornered, you pull out your weapon.');
     sgoto_xy(9,7);
     set_color(GV.colorSpeech,0);
     swrite (CM.mobName);
     set_color(GV.colorText,0);
     swrite(' isn''t going to go down easily.');
    end;

  end;

  drawPlayerText;
  { park cursor }
  sgoto_xy(26,18);

 end;

procedure drawHitMob(playerDamage,fightType:integer);

 var
  outputString:string;
 begin
  sgoto_xy(9,6);
  Str(playerDamage,outputString);
  case fightType of
   fTypeNormal:
    begin
     set_color(GV.colorText,0);
     if CM.mobWanted=0 then
      begin
       swrite('You hit the ');
      end
     else
      begin
       swrite('You hit ');
      end;
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     swrite(' for ');
     set_color(12,0);
     swrite(outputString);
     set_color(GV.colorText,0);
     swrite(' damage.');
    end;
   fTypeBurst:
    begin
     { check if player has any special attacks }
     if CP.spattack<=0 then
      begin
       set_color(12,0);
       swrite('You have no more burst attacks for today.');
      end
     else
      begin
       { check if player did damage }
       if playerDamage>0 then
        begin
           dec(CP.spattack);
           set_color(GV.colorText,0);
           if CM.mobWanted=0 then
            begin
             swrite('You burst the ');
            end
           else
            begin
             swrite('You burst ');
            end;
           set_color(GV.colorSpeech,0);
           swrite(CM.mobName);
           set_color(GV.colorText,0);
           swrite(', unloading into him for ');
           set_color(12,0);
           swrite(outputString);
           set_color(GV.colorText,0);
           swrite(' damage.');
        end;
      end;
    end;
  end; { case end }
 end;

procedure drawMissMob(fightType:integer);
 var
  outputString: string;
 begin
  outputString:=displayWeapon(CP.weapon);
  { clearCombatScreen; }
  sgoto_xy(9,6);
  set_color(GV.colorText,0);
  inc(tempReplyPlayer);
  if tempReplyPlayer>3 then tempReplyPlayer:=1;

  case tempReplyPlayer of
   { Miss }
   1:
    begin
     if CM.mobWanted=0 then
      begin
       swrite('You try to hit the ');
      end
     else
      begin
       swrite('You try to hit ');
      end;
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     swrite(', but miss with your ');
     set_color(GV.colorSpeech,0);
     swrite(outputString);
     set_color(GV.colorText,0);
     swrite('.');
    end;
   2:
    { Bounce }
    begin
     if CM.mobWanted=0 then
      begin
       swrite('You hit the ');
      end
     else
      begin
       swrite('You hit ');
      end;
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     if CM.mobArmor=1 then
      swrite(', but it bounces off his clothing.')
     else
      swrite(', but it bounces off his armor.');
    end;
   3:
    { Dodge }
    begin
     if CM.mobWanted=0 then
      begin
       set_color(GV.colorText,0);
       swrite('The ');
      end;
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     swrite(' dodges out of the way, avoiding the hit.');
    end;
  end;   { end case }
 end;

procedure drawMobDeath(mobExp,mobCredits:integer);
 var
  outputString:string;
  tempCreds: integer;
 begin
  clearDeath;
  sgoto_xy(9,7);
  set_color(GV.colorText,0);
  swrite(CM.mobdeath);
  sgoto_xy(9,8);
  { award exp }
  CP.exp:= CP.exp+mobExp;
  set_color(GV.colorText,0);
  if CM.mobWanted=0 then
   begin
    swrite('For killing the ');
    inc(CP.perpsKilled);
   end
  else
   begin
    { award credits }
    tempCreds:= random(250)+2;
    mobCredits:= tempCreds;
    swrite('For killing ');
    if CM.mobWanted > 0 then
     begin
      case CM.mobWanted of
       1: CP.wantedOne:= wantedDead;
       2: CP.wantedTwo:= wantedDead;
       3: CP.wantedThree:= wantedDead;
       4: CP.wantedFour:= wantedDead;
      end;
      inc(CP.bossesKilled);
     end
    else
     begin
      inc(CP.perpsKilled);
     end; { end if > 0 }
   end; { end if = 0 }
  { award credits }
  CP.credits:= CP.credits+mobCredits;
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  set_color(GV.colorText,0);
  swrite(', you get ');
  Str(mobCredits,outputString);
  set_color(10,0);
  swrite(outputString);
  set_color(GV.colorText,0);
  swrite(' credits and ');
  str(mobExp,outputString);
  set_color(15,0);
  swrite(outputString);
  set_color(GV.colorText,0);
  swrite(' exp.');
  { draw final hitpoints }
  drawPlayerText;
  { draw pause }
  drawPause(36,21);
 end;

procedure drawMobHit(mobDamage,fightType:integer);
 var
  outputString: string;
 begin
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  Str(mobDamage,outputString);
  set_color(12,0);
  swrite('*** ');
  if CM.mobWanted=0 then
   begin
    set_color(GV.colorText,0);
    swrite('The ');
   end;
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  set_color(GV.colorText,0);
  swrite(' uses his ');
  set_color(GV.colorSpeech,0);
  swrite(displayWeapon(CM.mobWeapon));
  set_color(GV.colorText,0);
  swrite(' doing ');
  set_color(12,0);
  swrite(outputString);
  set_color(GV.colorText,0);
  swrite(' damage! ');
  set_Color(12,0);
  swrite('***');
 end;

procedure drawMobMiss(fightType:integer);
 var
  outputString: string;
 begin
  outputString:= displayWeapon(CM.mobWeapon);
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  set_color(15,0);
  swrite('*** ');
  if CM.mobWanted=0 then
   begin
    set_color(GV.colorText,0);
    swrite('The ');
   end;
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  inc(tempReplyMob);
  if tempReplyMob>3 then tempReplyMob:=1;
  case tempReplyMob of
   1:
    { Miss }
    begin
     set_color(GV.colorText,0);
     swrite(' misses with his ');
     set_color(GV.colorSpeech,0);
     swrite(outputString);
    end;
   2:
    { Bounce }
    begin
     set_color(GV.colorText,0);
     swrite (' attacks, but it bounces off your armor');
    end;
   3:
    { Dodge }
    begin
     set_color(GV.colorText,0);
     swrite (' hits with his ');
     set_color(GV.colorSpeech,0);
     swrite(outputString);
     set_color(GV.colorText,0);
     swrite(', but you dodge');
    end;
  end;
  set_color(GV.colorText,0);
  swrite('. ');
  set_color(15,0);
  swrite('***');
 end;

procedure drawDebugAmmo;
 var
  outputString: string;
 begin
  if GV.debug=true then
   begin
    sgoto_xy(37,23);
    set_color(15,0);
    swrite('Ammo');
    set_color(7,0);
    swrite(': ');
    set_color(15,0);
    Str(CP.ammo,outputString);
    swrite(outputString+'    ');
   end;
 end;

procedure attackMob(fightType:integer);
 var
  playerOffense: integer;
  playerDefense: integer;
  playerDamage: integer;
  mobOffense: integer;
  mobDefense: integer;
  mobDamage: integer;
  mobExp: integer;
  mobCredits: integer;
  outputString: string;
  playerHit: integer;
  mobHit: integer;
  tempVal: integer;
  testAmmo: boolean;
  deadRoll: integer;
  deadRollAmount: integer;
 begin
  playerOffense:= CP.offenseBonus;
  playerDefense:= CP.defenseBonus;
  mobOffense:= CM.mobOB;
  mobDefense:= CM.mobDB;
  mobExp:= round(CM.mobExp/2);
  mobExp:= random(mobExp)+mobExp;
  mobCredits:= round(CM.mobCredits/2);
  mobCredits:= random(mobCredits)+mobCredits;
  { roll the die a random number of times }
  deadRollAmount:=random(5)+1;
  while deadRollAmount>0 do
   begin
    deadRoll:=random(100)+1;
    dec(deadRollAmount);
   end;
  { add offense and subtract defense bonus }
  { playerHit:= ((random(100)+1)+playerOffense)-mobDefense; }
  playerHit:= random(100)+1;

  { roll the die a random number of times }
  deadRollAmount:=random(5)+1;
  while deadRollAmount>0 do
   begin
    deadRoll:=random(100)+1;
    dec(deadRollAmount);
   end;
  { add offense and subtract defense bonus }
  { mobHit:= ((random(100)+1)+mobOffense)-playerDefense; }
  mobHit:= random(100)+1;

  playerDamage:= damageValue(playerHit);
  mobDamage:= mobDamageValue(mobHit);
  clearHighText;

  { drawFight; }
  case fightType of
   fTypeMedPack:
    begin
     sgoto_xy(9,6);
     set_color(GV.colorText,0);
     if CP.hitpoints<CP.maxhp then
      begin
     if CP.medpack>0 then
      begin
       dec(CP.medpack);
       CP.hitpoints:=CP.maxhp;
       swrite('Injecting the ');
       set_color(10,0);
       swrite('med pack');
       set_color(GV.colorText,0);
       swrite(', nanites surge through your body.');
      end
     else
      begin
       swrite('You have no ');
       set_color(12,0);
       swrite('med packs');
       set_color(GV.colorText,0);
       swrite(' to inject!!!');
      end;
      end
     else
      begin
       swrite('You are fully healed and don''t need to use a med pack.');
      end;
    end;
   fTypeNormal:
    begin
     { player attack }
     testAmmo:=checkAmmo;
     if playerDamage>0 then
      begin
       if testAmmo=true then
        { have ammo, apply attack }
        begin
         CM.mobHP:= CM.mobHP-playerDamage;
         { if CM.mobHP<0 then CM.mobHP:= 0; }
        end
       else
        { No ammo, need to reload }
        begin
         playerDamage:=0;
        end;
      end;
    end;
   fTypeBurst:
    begin
     { player burst attack }
     if CP.spattack>0 then
      begin
       testAmmo:=checkAmmo;
       playerDamage:=playerDamage*2;
       if playerDamage<6 then playerDamage:=6;
       if testAmmo=true then
        { have ammo, apply attack }
        begin
         CM.mobHP:= CM.mobHP-playerDamage;
         if CM.mobHP<0 then CM.mobHP:= 0;
        end
       else
        { No ammo, need to reload }
        begin
         playerDamage:=0;
        end;
      end;
    end;

  end; { case end }

   { mob attack }
  if CM.mobHP>0 then
   begin
    if mobDamage>0 then
     begin
      CP.hitpoints:= CP.hitpoints-mobDamage;
     end;
   end;

  case fightType of
  { draw player attack if not taking a med pack }
  fTypeNormal, fTypeBurst:
   begin
    { draw player attack }
    if playerDamage>0 then
     begin
      drawHitMob(playerDamage,fightType);
      if CM.mobHP<=0 then
       begin
        drawDebugAmmo;
        drawMobDeath(mobExp,mobCredits);
        GV.exitFight:=true;
       end;
     end
    else
     begin
      { force HitMob if burst attack with 0 damage }
      if fightType=fTypeBurst then
       begin
        drawHitMob(playerDamage,fightType);
       end
      else
       begin
        { if you have ammo, draw miss }
        { out of ammo draws at checkAmmo }
        if testAmmo=true then drawMissMob(fightType);
        { --- }
       end;
      { --- }
     end;
   end;
  end;

  { draw mob attack }
  if CM.mobHP>0 then
   begin
    if mobDamage>0 then
     begin
      drawMobHit(mobDamage,fightType);
      if CP.hitpoints<=0 then
       begin
        drawDeath(CM.mobName);
        drawPlayerText;
        { drawOptions; }
        drawDebugAmmo;
        sgoto_xy(9,18);
        swrite('                                                           ');
        drawPause(36,21);
        GV.exitFight:= true;
        GV.exitExplore:= true;
        GV.mainLoop:= false;
        GV.appExit:= true;
       end;
     end
    else
     begin
      drawMobMiss(fightType);
     end;
   end;

  drawPlayerText;
  drawDebugAmmo;
  { park cursor }
  sgoto_xy(26,18);
 end;

procedure drawCombat(fightType: integer);
 begin
  set_color(11,0);
  sgoto_xy(33,2);
  swrite('    COMBAT     ');
  clearScreenFull;
  sgoto_xy(8,5);
  drawLine(7,15,32);
  drawIntroText(fightType);
 end;

procedure retreatFromMob(fightType:integer);
 var
  playerDefense: integer;
  mobOffense: integer;
  tempRoll: integer;
  mobDamage: integer;
  outputString: string;
 begin
  playerDefense:= CP.defenseBonus;
  mobOffense:=CM.mobOB;
  tempRoll:=random(100)+1;
  tempRoll:=random(100)+1;
  tempRoll:=random(100)+1;
  tempRoll:=random(100)+1;
  clearScreenFull;
  sgoto_xy(8,5);
  drawLine(7,15,32);
  drawHeader;
  tempRoll:= random(100)+1;
  mobDamage:= mobDamageValue(tempRoll);
  if mobDamage>0 then
   begin
    CP.hitpoints:=CP.hitpoints-mobDamage;
    Str(mobDamage,outputString);
    sgoto_xy(9,6);
    set_color(12,0);
    swrite('*** ');
    { if it's a named mob, do not draw the article }
    if CM.mobWanted=0 then
     begin
      set_color(GV.colorText,0);
      swrite('The ');
     end;
    set_color(GV.colorSpeech,0);
    swrite(CM.mobName);
    set_color(GV.colorText,0);
    swrite(' hits one more time, using his ');
    set_color(GV.colorSpeech,0);
    swrite(displayWeapon(CM.mobWeapon));
    set_color(GV.colorText,0);
    swrite('. ');
    set_color(12,0);
    swrite('***');

    sgoto_xy(9,7);
    if CP.hitpoints<=0 then
     begin
      set_color(12,0);
      swrite('*** ');
      set_color(GV.colorText,0);
      swrite('You bleed out for ');
      set_color(12,0);
      swrite(outputString);
      set_color(GV.colorText,0);
      swrite(' damage! ');
      set_color(12,0);
      swrite('***');
      drawDeath(CM.mobName);
      drawDebugAmmo;
     end
    else
     begin
      set_color(12,0);
      swrite('*** ');
      set_color(GV.colorText,0);
      swrite('You lose ');
      set_color(12,0);
      swrite(outputString);
      set_color(GV.colorText,0);
      swrite(' health, escaping with your life. ');
      set_color(12,0);
      swrite('***');
      drawDebugAmmo;
     end;
   end
  else
   begin
    sgoto_xy(9,6);
    set_color(15,0);
    swrite('*** ');
    if CM.mobWanted=0 then
     begin
      set_color(GV.colorText,0);
      swrite('The ');
     end;
    set_color(GV.colorSpeech,0);
    swrite(CM.mobName);
    set_color(GV.colorText,0);
    swrite(' tries to strike. You escape damage free. ');
    set_color(15,0);
    swrite('***');
    drawDebugAmmo;

   end;

  drawPause(9,10);
  GV.exitFight:=true;
 end;

procedure cityFight(fightType: integer);
 var
  Ch: char;
  choiceFight: boolean;
 begin
  fightStarts:= true;
  tempReplyMob:= 0;
  tempReplyPlayer:= 0;
  GV.exitFight:= false;
  drawCombat(fightType);
  while GV.exitFight=false do
   begin
    { draw the options if the mob is alive }
    { changed the sturctor to stop a flash at the end of the fight }
    if CM.mobHP>0 then drawOptions;
    choiceFight:= false;
    while choiceFight=false do
     begin
      sread_char(Ch);
      case UpCase(Ch) of
       #13,'A','B','R','U': choiceFight:= true;
      end;
     end;

    case UpCase(Ch) of
     #13,'A': attackMob(fTypeNormal);
     'R': retreatFromMob(fTypeNormal);
     'B': attackMob(fTypeBurst);
     'U': attackMob(fTypeMedPack);
    end;

   end;
 end;

end.