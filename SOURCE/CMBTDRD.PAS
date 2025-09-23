unit cmbtdrd;

interface

uses
 vars,
 commfun,
 errolog,
 drwscrn,
 ddplus;

procedure trainCharacter;

implementation
 var
  exitTraining: boolean;

procedure needDroid;
 var
  code: integer;
 begin
  CM.mobName:= DD[CP.level].droidName;
  Val(DD[CP.level].droidHP,CM.mobHP,code);
  Val(DD[CP.level].droidOffense,CM.mobOB,code);
  Val(DD[CP.level].droidDefense,CM.mobDB,code);
  { used in attack table }
  CM.mobArmor:= CP.level+1;
  CM.mobWeapon:= CP.level;
 end;

function bckLevel:integer;
 var
  tempBonus: integer;
 begin
  tempBonus:= 0;
  case CP.background of
   bckgdClone: tempBonus:= levelForClone;
   bckgdExplorer: tempBonus:= levelForExplorer;
   bckgdPilot: tempBonus:= levelForPilot;
   bckgdGambler: tempBonus:= levelForGambler;
  end;
  bckLevel:= tempBonus;
 end;

procedure levelCharacter;
 var
  tempEndurance: integer;
 begin
  { Level Character }
  { increment level }
  GV.checkLevel:= true;
  inc(CP.level);
  { add random CP.endurance to maxhp }
  { set hitpoints to max hitpoints }
  tempEndurance:= round(CP.endurance/2);
  tempEndurance:= round(tempEndurance/2);
  tempEndurance:= random(tempEndurance)+tempEndurance;
  CP.maxhp:= CP.maxhp + tempEndurance;
  CP.hitpoints:= CP.maxhp;
  { increment all stats bckLevel }
  { bckLevel returns levelForClass i.e. levelForClone in vars }
  CP.strength:= CP.strength+bckLevel;
  CP.endurance:= CP.endurance+bckLevel;
  CP.dexterity:= CP.dexterity+bckLevel;
  CP.intelligence:= CP.intelligence+bckLevel;
  { +1 to the background stat }
  case CP.background of
   bckgdClone: inc(CP.strength);
   bckgdExplorer: inc(CP.endurance);
   bckgdPilot: inc(CP.dexterity);
   bckgdGambler: inc(CP.intelligence);
  end;
 { calculate new OB & DVB }
  CP.offenseBonus:= CP.strength + CP.endurance;
  CP.defenseBonus:= CP.dexterity + CP.intelligence;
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
  Str(CM.mobHP,outputString);
  set_color(15,0);
  swrite(outputString);
 end;

procedure clearOptions;
 begin
 set_color(0,0);
 sgoto_xy(9,13);
 swrite('                                                           ');
 sgoto_xy(9,14);
 swrite('                                                           ');
 sgoto_xy(9,15);
 swrite('                                                           ');
 sgoto_xy(9,16);
 swrite('                                                           ');
 sgoto_xy(9,17);
 swrite('                                                           ');
 sgoto_xy(9,18);
 swrite('                                                           ');
 sgoto_xy(9,19);
 swrite('                                                           ');
 sgoto_xy(9,20);
 swrite('                                                           ');
 sgoto_xy(9,21);
 swrite('                                                           ');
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

  { Special Attack }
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
  swrite(' Remaining)          ');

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
  swrite(' Remaining)          ');

  { View Character }
  sgoto_xy(9,16);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('V');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('iew Character');

  { Retreat }
  sgoto_xy(9,17);
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('R');
  set_color(1,0);
  swrite(']');
  set_color(15,0);
  swrite('etreat');

  { Your Choice }
  sgoto_xy(9,19);
  set_color(7,0);
  swrite('Your choice ');
  set_color(1,0);
  swrite('[');
  set_color(9,0);
  swrite('A');
  set_color(1,0);
  swrite(']');
  { park cursor }
  set_color(7,0);
  sgoto_xy(24,19);
  swrite(': ');
  sgoto_xy(26,19);

 end;

procedure drawHeader;
 begin
  { draw catagory }
  sgoto_xy(9,4);
  set_color(5,0);
  swrite('Academy of Law');
  set_color(7,0);
  swrite(': ');
  set_color(5,0);
  swrite('Review');
 end;

procedure drawTraining;
 var
  outputString: string;
 begin
  { sclrscr; }
  { displayfile('./ANS/TRAIN.ANS'); }
  clearScreen;
  drawHeader;
  drawPlayerText;
  drawOptions;
 end;

procedure drawHitBot(playerDamage,fightType:integer);
 var
  outputString: string;
 begin
  sgoto_xy(9,6);
  swrite('                                                                  ');
  sgoto_xy(9,6);
  Str(playerDamage,outputString);
  case fightType of
   fTypeNormal:
    begin
     set_color(GV.colorText,0);
     swrite('You hit the ');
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
      end { end if }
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
         swrite(', unloading into it for ');
         set_color(12,0);
         swrite(outputString);
         set_color(GV.colorText,0);
         swrite(' damage.');
        end; { end if }
      end; { end if }
    end;
  end; { end case }
 end;

procedure drawMissBot(fightType:integer);
 var
  outputString: string;
  tempReplyBot: integer;
 begin
  outputString:= displayWeapon(CP.weapon);
  sgoto_xy(9,6);
  swrite('                                                                  ');
  sgoto_xy(9,6);
  set_color(GV.colorText,0);
  tempReplyBot:= random(3)+1;
  if tempReplyBot>3 then tempReplyBot:= 1;
  case tempReplyBot of
   1:
    { Miss }
    begin
     swrite('You try to hit the ');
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
      swrite('You hit the ');
      set_color(GV.colorSpeech,0);
      swrite(CM.mobName);
      set_color(GV.colorText,0);
      swrite(', but it bounces off its plating.');
     end;
   3:
    { Dodge }
    begin
     swrite('The ');
     set_color(GV.colorSpeech,0);
     swrite(CM.mobName);
     set_color(GV.colorText,0);
     swrite(' dodges out of the way, avoiding your hit.');
    end;
  end; { end case }
 end;

procedure drawBotHit(botDamage,fightType:integer);
 var
  outputString: string;
 begin
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  Str(botDamage,outputString);
  set_color(12,0);
  swrite('*** ');
  set_color(GV.colorText,0);
  swrite('The ');
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  set_color(GV.colorText,0);
  swrite(' uses its ');
  set_color(GV.colorSpeech,0);
  swrite(displayWeapon(CM.mobWeapon));
  set_color(GV.colorText,0);
  swrite(' doing ');
  set_color(12,0);
  swrite(outputString);
  set_color(GV.colorText,0);
  swrite(' damage! ');
  set_color(12,0);
  swrite('***');
 end;

procedure drawBotMiss(fightType:integer);
 var
  outputString: string;
  tempReplyBot: integer;
 begin
  outputString:= displayWeapon(CM.mobWeapon);
  sgoto_xy(9,7);
  swrite('                                                                  ');
  sgoto_xy(9,7);
  set_color(15,0);
  swrite('*** ');
  set_color(GV.colorText,0);
  swrite('The ');
  set_color(GV.colorSpeech,0);
  swrite(CM.mobName);
  tempReplyBot:= random(3)+1;
  if tempReplyBot>3 then tempReplyBot:= 1;
  case tempReplyBot of
   1:
    { Miss }
    begin
     set_color(GV.colorText,0);
     swrite(' misses with its ');
     set_color(GV.colorSpeech,0);
     swrite(outputString);
    end;
   2:
    { Bounce }
    begin
     set_color(GV.colorText,0);
     swrite(' attacks, but it bounces off your armor');
    end;
   3:
    { Dodge }
    begin
     set_color(GV.colorText,0);
     swrite(' hits with his ');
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

procedure drawBotDeath;
 var
  newRank: string;
 begin
  { clearHighText; }
  clearScreen;
  drawHeader;
  drawPlayerText;
  levelCharacter;
  newRank:= displayFullRank(CP.level);
  set_color(GV.colorText,0);
  sgoto_xy(9,6);
  swrite('With your final hit, you watch the droid blow to bits.');
  sgoto_xy(9,7);
  swrite('One of the Council of Five calls down to you.');
  sgoto_xy(9,8);
  set_color(GV.colorSpeech,0);
  swrite('"Well done '+newRank+'."');
  { clearOptions; }
  drawPause(9,19);

 end;

procedure attackDroid(fightType:integer);
 var
  playerOffense: integer;
  playerDefense: integer;
  playerDamage: integer;
  droidOffense: integer;
  droidDefense: integer;
  droidDamage: integer;
  outputString: string;
  playerHit: integer;
  droidHit: integer;
  tempVal: integer;
  testAmmo: boolean;
  deadRoll: integer;
  deadRollAmount: integer;
 begin
  playerOffense:= CP.offenseBonus;
  playerDefense:= CP.defenseBonus;
  droidOffense:= CM.mobOB;
  droidDefense:= CM.mobDB;
  { roll the die a random number of times }
  deadRollAmount:= random(5)+1;
  while deadRollAmount>0 do
   begin
    deadRoll:= random(100)+1;
    dec(deadRollAmount);
   end;
  { add offense and subtract defense bonus }
  { playerHit:= ((random(100)+1)+playerOffense)-droidDefense; }
  playerHit:= random(100)+1;

  { roll the die a random number of times }
  deadRollAmount:= random(5)+1;
  while deadRollAmount>0 do
   begin
    deadRoll:= random(100)+1;
    dec(deadRollAmount);
   end;
  { add offense and subtract defense bonus }
  { droidHit:= ((random(100)+1)+droidOffense)-playerDefense; }
  droidHit:= random(100)+1;

  playerDamage:= damageValue(playerHit);
  droidDamage:= mobDamageValue(droidHit);

  { draw fight}
  clearHighText;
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
         CP.hitpoints:= CP.maxhp;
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
       set_color(10,0);
       swrite('You are fully healed and don''t need to use a med pack.');
      end;
    end;
   fTypeNormal:
    begin
     { player attack }
     testAmmo:= checkAmmo;
     if playerDamage>0 then
      begin
       if testAmmo=true then
        { have ammo, apply attack }
        begin
         CM.mobHP:= CM.mobHP-playerDamage;
         if CM.mobHP<0 then CM.mobHP:= 0;
        end
       else
        { No ammo, need to reload }
        begin
         playerDamage:= 0;
        end;
      end;
    end;
   fTypeBurst:
    begin
     { player burst attack }
     if CP.spattack>0 then
      begin
       testAmmo:= checkAmmo;
       playerDamage:= playerDamage*2;
       if playerDamage<6 then playerDamage:= 6;
       if testAmmo=true then
        { have ammo, apply attack }
        begin
         CM.mobHP:= CM.mobHP-playerDamage;
         { if CM.mobHP<0 then CM.mobHP:= 0; }
        end
       else
        { No ammo, need to reload }
        begin
         playerDamage:= 0;
        end;
      end;
    end;
  end; { end case }

  { mob attack }
  if CM.mobHP>0 then
   begin
    if droidDamage>0 then
     begin
      CP.hitpoints:= CP.hitpoints-droidDamage;
     end;
   end;

  { draw player attack if not taking a med pack }
  case fightType of
   fTypeNormal, fTypeBurst:
    begin
     { draw player attack }
     if playerDamage>0 then
      begin
       drawHitBot(playerDamage,fightType);
       if CM.mobHP<=0 then
        begin
         drawBotDeath;
         exitTraining:= true;
        end;
      end
     else
      begin
       { force HitMob if burst attack with 0 damage }
       if fightType=fTypeBurst then
        begin
         drawHitBot(playerDamage,fightType);
        end
       else
        begin
         { if you have ammo, draw miss }
         { out of ammo draws at checkAmmo }
         if testAmmo=true then drawMissBot(fightType);
        end;
      end;
    end;
  end;

  { draw mob attack }
  if CM.mobHP>0 then
   begin
    if droidDamage>0 then
     begin
      drawBotHit(droidDamage,fightType);
      if CP.hitpoints<=0 then
       begin
        drawDeath(CM.mobName);
        drawPlayerText;
        drawOptions;
        sgoto_xy(9,19);
        swrite('                                                     ');
        drawPause(9,19);
        CP.deathType:=deathTraining;
        exitTraining:= true;
        GV.exitAcademy:= true;
        GV.mainLoop:= false;
        GV.appExit:= true;

       end;
     end
    else
     begin
      drawBotMiss(fightType);
     end;
   end;
  drawPlayerText;
  drawOptions;
  { park cursor }
  sgoto_xy(26,19);
 end;

procedure retreatFromDroid;
 begin
  clearScreen;
  drawHeader;
  sgoto_xy(9,7);
  set_color(15,0);
  swrite('***');
  set_color(9,0);
  swrite(' The battle droid lets you escape damage-free. ');
  set_color(15,0);
  swrite('***');
  drawPause(36,21);
 end;

procedure charTraining;
 var
  Ch: char;
  choiceTrain: boolean;
  testFirstTime: boolean;
 begin
  testFirstTime:= true;
  exitTraining:= false;
  drawTraining;
  { im seeing a flash after killing the droid when leveling, looking like options }
  while exitTraining=false do
   begin
    { draws intro text the first time it comes around }
    { clears the output area the rest of the time }
    if testFirstTime=true then
     begin
      testFirstTime:= false;
      set_color(GV.colorText,0);
      sgoto_xy(9,6);
      swrite('Standing before the Council of Five, you bow to the judges');
      sgoto_xy(9,7);
      swrite('as a combat drone enters, spinning above your head.');
      { Park Cursor }
      sgoto_xy(26,19);
     end;

    choiceTrain:= false;
    while choiceTrain=false do
     begin
      sread_char(Ch);
       case UpCase(Ch) of
        #13,'A','B','U','V','R': choiceTrain:= true;
       end;
     end;

    case UpCase(Ch) of
     #13,'A':
      begin
       attackDroid(fTypeNormal);
       if exitTraining=true then clearScreen;
      end;
     'B': attackDroid(fTypeBurst);
     'U': attackDroid(fTypeMedPack);
     'V':
      begin
       drawStats;
       drawGHFrame;
       drawTraining;
       sgoto_xy(9,6);
       swrite('                                                                  ');
       sgoto_xy(9,6);
       set_color(GV.colorText,0);
       swrite('The drone hovers above you, trying to anticipate your attack.');
       sgoto_xy(9,7);
       swrite('                                                                  ');
       { Park Cursor }
       sgoto_xy(26,19);
      end;
     'R':
      begin
       retreatFromDroid;
       exitTraining:= true;
       clearScreen;
      end;
    end;
   end;
 end;

procedure trainCharacter;
 var
  outputString: string;
 begin
  sgoto_xy(9,4);
  set_color(GV.colorTitle,0);
  swrite('Academy of Law');
  set_color(7,0);
  swrite(': ');
  set_color(GV.colorTitle,0);
  swrite('Review');
  if testLevel=0 then
   begin
    sgoto_xy(9,7);
    set_color(15,0);
    swrite('You step into the center of the review chamber. The Council of');
    sgoto_xy(9,8);
    swrite('Five look down at you, waiting for the drone to enter.');
    drawPause(36,21);
    needDroid;
    clearScreen;
    charTraining;
   end
  else
   begin
    if testLevel>0 then
     begin
      sgoto_xy(9,7);
      set_color(15,0);
      swrite('You step into the center of the review chamber. The Council of');
      sgoto_xy(9,8);
      swrite('Five look down at you wondering why you are here?');
      sgoto_xy(9,10);
      str(testLevel,outputString);
      set_color(9,0);
      swrite('You need ');
      set_color(11,0);
      swrite(outputString);
      set_color(15,0);
      set_color(9,0);
      swrite(' experience in order to level.');
      drawPause(36,21);
      clearScreen;
     end
    else
     begin
      sgoto_xy(9,7);
      set_color(GV.colorText,0);
      swrite('As a Senoir Judge, you''ve gone as far as you can here.');
      sgoto_xy(9,8);
      swrite('You need to take the law to the lawless.');
      sgoto_xy(9,10);
      swrite('Go to the ');
      set_color(GV.colorSpeech,0);
      swrite('Grand Hall');
      set_color(GV.colorText,0);
      swrite(' and take ');
      set_color(GV.colorSpeech,0);
      swrite('''The Long Walk''');
      set_color(GV.colorText,0);
      swrite(' to get your');
      sgoto_xy(9,11);
      swrite('name on the High Score.');
      drawPause(36,21);
      clearScreen;
     end;
   end;
 end;

end.
