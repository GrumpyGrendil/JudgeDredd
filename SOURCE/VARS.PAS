UNIT vars;

INTERFACE

const
 { gender }
 sexMale = 1;
 sexFemale = 2;

 { character background }
 bckgdClone = 1;
 bckgdExplorer = 2;    { Strength Bonus }
 bckgdPilot = 3;       { Agility Bonus }
 bckgdGambler = 4;   { Constitution Bonus }

 { stat bonus increase during level }
 levelForClone = 4;
 levelForExplorer = 5;
 levelForPilot = 5;
 levelForGambler = 5;

 { attack types }
 fTypeNormal = 1;
 fTypeBurst = 2;
 fTypePVP = 3;
 fTypeBoss = 4;
 fTypeMedPack = 5;

 { fight types }
 fightNormal = 1;
 fightNamed = 2;
 fightPursuit = 3;

 { wanted criminals }
 wantedAlive = 1;
 wantedDead = 0;

 { judge weapons }
 weaponNone = 0;
 weaponLawgiverMkI = 1;
 weaponWidowMaker = 2;
 weaponMagonPulser = 3;
 weaponLawgiverMkII = 4;
 weaponHandCannon = 5;
 weaponPacifier = 6;     { Riot Gun }
 weaponLawrod = 7;  { Shot Gun }
 weaponWallGun = 8; { Wall Guard Gun }
 weaponShotBlaster = 9; { Scatter Gun }
 weaponPlasmaRifle = 10;
 { mob melee weapons }
 weaponKnife = 11;           { 5 word length }
 weaponHandSpikes = 12;      { 11 word length }
 weaponDagger = 13;          { 6 word length }
 weaponElectroWhip = 14;     { 12 word length }
 weaponVibroKnife = 15;      { 11 word length }
 weaponBat = 16;             { 9 word length }
 weaponMaul = 17;            { 4 word length }
 weaponGravityMace = 18;     { 12 word length }
 weaponGravityHammer = 19;   { 14 word length }
 weaponVibroSword = 20;      { 11 word length }
 { mob ranged weapons }
 weaponHypoDart = 21;        { 9 word length }
 weaponStumpGun = 22;        { 9 word length - shotgun }
 weaponSpitGun = 23;         { 8 word length }
 weaponSonicBlaster = 24;    { 13 word length }
 weaponCombatRifle = 25;     { 12 word length }
 weaponLaserRifle = 26;      { 11 word length }
 weaponHeavySpitter = 27;    { 7 word length }
 weaponHeavyLaser = 28;      { 11 word length }
 weaponSonicCannon = 29;     { 12 word length }
 weaponDisintegrator = 30;   { 13 word length }

 { Armor }
 armorNone = 0;
 armorBodySuit = 1;
 armorShellJacket = 2;
 armorCombatGear = 3;
 armorProtectiveSuit = 4;
 armorRiotSuit = 5;
 armorRadSuit = 6;
 armorChameleonSuit = 7;
 armorCombatSuit = 8;
 armorBattleSuit = 9;
 armorHolocaustSuit = 10;

 { Shields }
 shieldNone = 0;
 shieldRiot = 1; { DB buff +10  }
 shieldBlast = 2; { DB buff +20 }
 shieldEnergy = 3; { DB buff +30 }

 { location the player loggs out at }
 { used when exiting }
 locMegaCityOne = 1;
 locComplexOmega = 2;

 { pursuit directions }
 pursuitStraight = 1;
 pursuitLeft = 2;
 pursuitRight = 3;

 { City Locations }
 cityAggroDome = 1;  { sector 157 }
 cityChorazoFlats = 2; { sector 67 }
 cityDeltaAlley = 3; { sector 240 }
 cityHeavenlyHaven = 4; { sector 42 }
 cityKritzKars = 5; { sector 65 }
 cityMegaMart = 6; { secotr 69 }
 cityNixonPlaza = 7; { sector 73 }
 cityPeachTrees = 8; { sector 13 }
 citySubwayTen = 9; { sector 6 }
 cityThePit = 10; { sector 301 }
 cityAcademyofLaw = 11; { sector 1 }
 cityHallofJustice = 12; { sector 44 }

 { death status }
 deathAlive = 1;
 deathHealingTanks = 2;
 deathPVP = 3;
 deathRezzed = 4;
 deathAFK = 5;
 deathTraining = 6;
 deathLongWalk = 7;

 { player rank }
 rankMax = 10;
 rankStreetJudge = 1;
 rankTacCommander = 2;
 rankDeputyWatchCmd = 3;
 rankWatchCommander = 4;
 rankDeputySectorChief = 5;
 rankSectorChief = 6;
 rankDeputyRegionalCmd = 7;
 rankRegionalCommander = 8;
 rankDivisionalChief = 9;
 rankSeniorJudge = 10;

 { item costs }
 ammoCost = 25;
 ammoRefill = 10;
 medpacCost = 75;

 { daily login }
 notLoggedIn = 1;
 loggedInAlready = 2;

type
 TotalData = record
               handle: string[64];
               name: string[16];
               turns: string[2];
               pbattle: string[2];
               totaldays: string[6];
               daysInGame: string[6];
               dailyLogin: string[1];
               perpsKilled: string[7];
               bossesKilled: string[5];
               deaths: string[5];
               sex: string[1];
               background: string[1];
               strength: string[4];
               endurance: string[4];
               dexterity: string[4];
               intelligence: string[4];
               shield: string[2];
               ammo: string[2];
               clips: string[3];
               medpack: string[3];
               hitpoints: string[4];
               maxhp: string[4];
               status: string[6]; { Date of Death Stored Here }
               deathType: string[1];
               exp: string[7];
               level: string[2];
               offenseBonus: string[4];
               defenseBonus: string[4];
               spattack: string[2];
               spmax: string[2];
               pvpwins: string[7];
               credits: string[7];
               bankcreds: string[7];
               weapon: string[2];
               armor: string[2];
               sleepLoc: string[1];
               sectorLoc: string[2];
               wantedOne: string[1];
               wantedTwo: string[1];
               wantedThree: string[1];
               wantedFour: string[1];
              end;

 PlayerData = record
               handle: string[64];
               name: string[16];
               turns: integer;
               pbattle: integer;
               totaldays: longint;
               daysInGame: longint;
               dailyLogin: integer;
               perpsKilled: longint;
               bossesKilled: integer;
               deaths: integer;
               sex: integer;
               background: integer;
               strength: integer;
               endurance: integer;
               dexterity: integer;
               intelligence: integer;
               shield: integer;
               ammo: integer;
               clips: integer;
               medpack: integer;
               hitpoints: integer;
               maxhp: integer;
               status: longint;
               deathType: integer;
               exp: longint;
               level: integer;
               offenseBonus: integer;
               defenseBonus: integer;
               spattack: integer;
               spmax: integer;
               pvpwins: longint;
               credits: longint;
               bankcreds: longint;
               weapon: integer;
               armor: integer;
               sleepLoc: integer;
               sectorLoc: integer;
               wantedOne: integer;
               wantedTwo: integer;
               wantedThree: integer;
               wantedFour: integer;
              end;

 MobData = record
            mobName: string[15];
            mobHP: string[4];
            mobWeapon: string[2];
            mobArmor: string[2];
            mobOB:string[4];
            mobDB:string[4];
            mobExp: string[4];
            mobCredits: string[4];
            mobLevel: string[2];
            mobDeath: string[80];
           end;

 Mob = record
        mobName: string[15];
        mobHP: integer;
        mobWeapon: integer;
        mobArmor: integer;
        mobOB: integer;
        mobDB: integer;
        mobExp: integer;
        mobCredits: integer;
        mobLevel: integer;
        mobDeath: string[80];
        mobPVP:integer;
        mobWanted:integer;
       end;

 WantedNPCs = record
               wantedFirstName: string[15];
               wantedLastName: string[15];
               wantedHP: string[3];
               wantedWeapon: string[2];
               wantedArmor: string[2];
               wantedOB: string[3];
               wantedDB: string[3];
               wantedReward: string[4];
               wantedExp: string[4];
               wantedDeath:string[80];
              end;

 Wanted = record
           wantedFirstName: string[15];
           wantedLastName: string[15];
           wantedHP: integer;
           wantedWeapon: integer;
           wantedArmor: integer;
           wantedOB: integer;
           wantedDB: integer;
           wantedReward: integer;
           wantedExp: integer;
           wantedDeath:string[80];
          end;

 GlobalVars = record
                appExit: boolean;
                debug: boolean;
                drawMonsterManual: boolean;
                drawDroids: boolean;
                drawWanted: boolean;
                checkLevel: boolean;
                colorText: integer;
                colorSpeech: integer;
                colorTitle: integer;
                compileDate: string[10];
                versionNum: string[5];
                chiefJudge: string[30];
                titleColor: integer;
                printExit: boolean;
                exitExplore: boolean;
                exitFight: boolean;
                exitAcademy: boolean;
                mainLoop: boolean;
                cityNewsStory: integer;
                saveCurrentGame: boolean;
                totalMobs: integer;
                mobIndex: integer;
                gIndex: integer;
                wIndex: integer;
               end;

 GameStats = record
              sysOp: string[30];
              BBSName: string[30];
              gameTurns: string[2];
              inactivity: string[3];
              playerBattles: string[1];
              dateStarted: string[6];
              gameTitle: string[20];
              gamePrintTitle: string[20];
             end;

 DroidData = record
              droidName: string[30];
              droidHP: string[4];
              droidOffense: string[4];
              droidDefense: string[4];
             end;

 StoredLevelData = record
                    expNeeded: string[8];
                    gainedHP: string[3];
                    gainedAttack: string[3];
                    gainedDefense: string[3];
                   end;

 LevelData = record
              expNeeded: longint;
              gainedHP: integer;
              gainedAttack: integer;
              gainedDefense: integer;
             end;


 CitySector = record
               { sectorNumber: string[15];
               sectorName: string[15];  }
               sectorAlert1: string[60];
               sectorAlert2: string[60];
              end;

 StoreRoll = record
              rollLow: integer;
              rollHigh: integer;
             end;

VAR
 SaveExitProc: POINTER;
 charLoc: integer;
 TP: array[1..50] of TotalData;
 TM: array[1..50] of MobData;
 LD: array[1..10] of StoredLevelData;
 DD: array[1..10] of DroidData;
 MM: array[1..11] of MobData;
 TW: array[1..40] of WantedNPCs;
 CP: PlayerData;
 CM: Mob;
 WM: Wanted;
 CS: CitySector;
 GS: GameStats;
 NL: LevelData;
 GV: GlobalVars;
 SR: StoreRoll;

 implementation

end.
