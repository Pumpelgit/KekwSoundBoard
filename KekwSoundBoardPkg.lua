-- KekwSoundBoard sound list: key = /command, text = what is said in /say.
local _, ns = ...
local dir = "Interface\\AddOns\\KekwSoundBoard\\Sounds\\";
local data = {};
ns.data = data;

data["benny"] = {
	["text"] = 		"* gives it some Benny Hill! *",
	["AllianceEnemyText"] = 	"no'bu ag grom No'ku Zaga",
	["HordeEnemyText"] = 		"nagan an vrum Barad Lars",
	["msg"] = " gives it some Benny!",
	["cmd1"] = "bh",
	["emote"] = "dance",
	["file"] = dir.."bennyhill.mp3",
};

data["leeroy"] = {
	["text"] = 		"* invokes the power of Leeroy Jenkins! *",
	["AllianceEnemyText"] = 	"sturume ras majis va Valesh Lithtos",
	["HordeEnemyText"] = 		"rath'is mog regas gi Moguna Tov'osh",
	["msg"] = " invokes the power of Leeroy Jenkins!",
	["emote"] = "roar",
	["file"] = dir.."leeroy.mp3",
};

data["tcats"] = {
	["text"] = 		"* Thundercats HO *",
	["AllianceEnemyText"] = 	"Farlandowar RU",
	["HordeEnemyText"] = 		"zug'ama MU",
	["msg"] = " screams Thundercats HO!",
	["cmd1"] = "thundercats",
	["file"] = dir.."thundercatsho.mp3",
};

data["power"] = {
	["text"] = 		"* BY THE POWER OF GREYSKULL *",
	["AllianceEnemyText"] = 	"SE RAS MAJIS VA REGENTHOR",
	["HordeEnemyText"] = 		"KO MOG REGAS GI GESH'NUKA",
	["msg"] = " screams BY THE POWER OF GREYSKULL!",
	["file"] = dir.."heman.mp3",
};

data["lls"] = {
	["text"] = 		"* LOVE LOVE SHINE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants to DDR!",
	["emote"] = "dance",
	["file"] = dir.."lls.mp3",
};

data["rocky"] = {
	["text"] = 		"* Who wants to PVP! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is ready for some PVP!",
	["emote"] = "flex",
	["file"] = dir.."rocky.mp3",
};

data["rff"] = {
	["text"] = 		"* FEUER FREI! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " points at the enemy!",
	["emote"] = "openfire",
	["file"] = dir.."rff.mp3",
};

data["pwrr"] = {
	["text"] = 		"* GO GO POWER RANGERS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks its morphin time!",
	["emote"] = "flex",
	["file"] = dir.."pwrrngs.mp3",
};

data["ateam"] = {
	["text"] = 		"* The A TEAM! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " summons the A TEAM!",
	["emote"] = "roar",
	["file"] = dir.."ateam.mp3",
};

data["mortal"] = {
	["text"] = 		"* MORTAL KOMBAT! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " scores BRUTALITY!",
	["emote"] = "roar",
	["file"] = dir.."mortal.mp3",
};

data["imp"] = {
	["text"] = 		"* DUN DUN DUN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " marches in lockstep.",
	["emote"] = "salute",
	["file"] = dir.."imperial_march.mp3",
};

data["tiger"] = {
	["text"] =		"* Eye of the Tiger! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has the eye.... of the tiger!",
	["emote"] = "ready",
	["file"] = dir.."eyeofthetiger.mp3",
};

data["venga"] = {
	["text"] = 		"* RIDE THE VENGABUS *",
	["AllianceEnemyText"] = 	"SALDDOHGDLGDB",
	["HordeEnemyText"] = 		"OBFSGFDGHLHFS",
	["msg"] = " jumps on the Vengabus!",
	["emote"] = "dance",
	["file"] = dir.."venga.mp3",
};

data["goninja"] = {
	["text"] = 		"* GO NINJA GO NINJA GO! *",
	["AllianceEnemyText"] = 	"YGIODFHKLVJKGBH",
	["HordeEnemyText"] = 		"HJKLGEHSLKGHDJKXGFJJGHGK",
	["cmd1"] = "ninja",
	["msg"] = " busts out the ninja moves!",
	["file"] = dir.."ninja.mp3",
};
	
data["matrix"] = {
	["text"] = 		"* THERE IS NO SPOON! *",
	["AllianceEnemyText"] = 	"HGYOGDKJDSJKFGHFUSS",
	["HordeEnemyText"] = 		"RWRYIWUTYFKSDYFDKGGGSHHS",
	["msg"] = " dodges bullets.",
	["emote"] = "flex",
	["file"] = dir.."matrix.mp3",
};

data["ymca"] = {
	["text"] = 		"* Y M C A! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has no need to feel down!",
	["emote"] = "dance",
	["file"] = dir.."YMCA2.mp3",
};

data["ebn"] = {
	["text"] = 		"* Everybody Dance Now! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " dances like they were in a gay steel mill factory!",
	["emote"] = "dance",
	["file"] = dir.."EBN.mp3",
};

data["ctt"] = {
	["text"] = 		"* Can't touch this! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is untouchable!",
	["emote"] = "dance",
	["file"] = dir.."CTT.mp3",
};

data["dogs"] = {
	["text"] = 		"* Who let the dogs out! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants to know who aggrod the dogs!",
	["emote"] = "gasp",
	["file"] = dir.."dogs.mp3",
};

data["bj"] = {
	["text"] = 		"* Billie Jean! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " claims the kid is not their son!",
	["emote"] = "dance",
	["file"] = dir.."billiejean.mp3",
};

data["rampage"] = {
	["text"] = 		"* RAMPAGE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is on a RAMPAGE!",
	["file"] = dir.."rampage.mp3",
};

data["ultrakill"] = {
	["text"] = 		"* ULTRA KILL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has become invincible!",
	["file"] = dir.."ultrakill.mp3",
};

data["mkill"] = {
	["text"] = 		"* MONSTER KILL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a monster!",
	["emote"] = "roar",
	["file"] = dir.."monsterkill.mp3",
};

data["fpsdoug"] = {
	["text"] = 		"* IT'S LIKE BOOM HS!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " molds his hands into holding an Arctic Warfare Magnum.",
	["file"] = dir.."BOOMHS.mp3",
};

data["dots"] = {
	["text"] = 		"* MORE DOTS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " demands more DoTs!",
	["file"] = dir.."moredots.mp3",
};

data["hitit"] = {
	["text"] = 		"* Hit it like ya mean it! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants you to put more effort in.",
	["file"] = dir.."hitit.mp3",
};

data["dkp"] = {
	["text"] = 		"* 50 DKP MINUS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " takes away your DKP!",
	["emote"] = "angry",
	["file"] = dir.."dkp.mp3",
	["nsfw"] = true,
};

data["dots2"] = {
	["text"] = 		"* Need more DoTs! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants more DoTs.",
	["file"] = dir.."moredots2.mp3",
};

data["whelps"] = {
	["text"] = 		"* WHELPS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " aggroed the whelp cave!",
	["file"] = dir.."whelps.mp3",
};

data["sandlol"] = {
	["text"] =		"* SANDLOL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has got a jar of dirt!",
	["file"] = dir.."jarofdirt.mp3",
};

data["repressed"] = {
	["text"] =		"* HELP HELP I'M BEIN REPRESSED! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is being REPRESSED!",
	["file"] = dir.."repressed.mp3",
};

data["napoleon"] = {
	["text"] =		"* You know this boogie is for real. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shows his boogie dance skills! Gosh!",
	["emote"] = "dance",
	["file"] = dir.."napoleon.mp3",
};

data["tunak"] = {
	["text"] =		"* Tunak Tunak Tun... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " mends the tunic!",
	["emote"] = "dance",
	["file"] = dir.."tunaktunak.mp3",
};

data["murloc"] = {
	["text"] = 		"* RLRLRLRLGLRLGLR *",
	["AllianceEnemyText"] = 	"IOEHIOFHNSLFKN",
	["HordeEnemyText"] = 		"IGHEINFGDKLVN",
	["msg"] = " is a murloc!",
	["file"] = dir.."murloc.mp3",
};

data["mcraiders"] = {
	["text"] = 		"* MC Raiders! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "dance",
	["file"] = dir.."mcraiders.mp3",
};

data["byh"] = {
	["text"] = 		"* I can be your healer baby! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " assures you that they are 40 yards away.",
	["file"] = dir.."chealers.mp3",
};

data["thrall"] = {
	["text"] = 		"* Club Thrall! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sees lots of colors!",
	["emote"] = "dance",
	["file"] = dir.."thrall.mp3",
};

data["thrall2"] = {
	["text"] = 		"* Thralls Ball! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " goes into a trance.",
	["emote"] = "dance",
	["file"] = dir.."thrallsball.mp3",
};

data["whine"] = {
	["text"] = 		"* STOP WHINING! *",
	["AllianceEnemyText"] = 	"WKAHOLGHDLSGFL",
	["HordeEnemyText"] = 		"UPORUGPORGLFHGSB",
	["msg"] = " says stop whining!",
	["file"] = dir.."whine.mp3",
};
	
data["rush"] = {
	["text"] = 		"* Charge! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " orders everyone to charge!",
	["emote"] = "charge",
	["file"] = dir.."CHARGE.mp3",
};
	
data["gover"] = {
	["text"] = 		"* Game Over Man! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " calls a wipe!",
	["emote"] = "cry",
	["file"] = dir.."gameover.mp3",
};

data["wonderful"] = {
	["text"] = 		"* I'm Having a wonderful time *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "drool",
	["msg"] = " is having a wonderful time!",
	["file"] = dir.."wonderful time.mp3",
};

data["ytmnd"] = {
	["text"] = 		"* YOU'RE THE MAN NOW, DOG! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "cheer",
	["msg"] = " thinks you've made a breakthrough!",
	["file"] = dir.."ytmnd.mp3",
};

data["pi"] = {
	["text"] = 		"* 3.141592653589793238.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " 3.14159265358979323846264338327950288419716939937510",
	["file"] = dir.."pi",
};

data["wookies"] = {
	["text"] = 		"* SALSA WOOKIES! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " saw some wookies.",
	["file"] = dir.."o fortuna.mp3",
};

data["youlose"] = {
	["text"] = 		"* You LOSE! Good day sir! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " kicks you out of his factory!",
	["file"] = dir.."you lose.mp3",
};

data["pirate"] = {
	["text"] = 		"* Do what you want 'cuz a pirate is free... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a pirate!",
	["file"] = dir.."pirate.mp3",
};

data["kill"] = {
	["text"] = 		"* I REMEMBER YOU *",
	["AllianceEnemyText"] = 	"ITSOFHGDBF",
	["HordeEnemyText"] = 		"JVOPEHICHKL",
	["msg"] = " flashes back a memory.",
	["file"] = dir.."killbill.mp3",
};

data["topgun"] = {
	["text"] = 		"* HIGHWAY TO THE DANGER ZONE!! *",
	["AllianceEnemyText"] = 	"GFIGFSDGFJSDKGJKFGSV",
	["HordeEnemyText"] = 		"RYEWITYISBVSDGJHSDFK",
	["msg"] = " RIDES INTO THE DANGER ZONE!",
	["emote"] = "dance",
	["file"] = dir.."topgun.mp3",
};

data["tralala"] = {
	["text"] = 		"* Ooh, you touch my tralala...! *",
	["AllianceEnemyText"] = 	"GWARSHJHOTIH",
	["HordeEnemyText"] = 		"TYIHFDGFGDNTHUCSHFS",
	["msg"] = " thinks you touched their tralala!",
	["emote"] = "dance",
	["file"] = dir.."tralala.mp3",
};

data["katamari"] = {
	["text"] = 		"* NAA NANANANANA KATAMARI DAMACY! *",
	["AllianceEnemyText"] = 	"NUUU'VOOIHKLFHSL",
	["HordeEnemyText"] = 		"LVHSKLVSL'PIODS'VSHL",
	["msg"] = " rolls a Katamari!",
	["emote"] = "dance",
	["file"] = dir.."katamari.mp3",
};

data["noo"] = {
	["text"] = 		"* NOOOOOOOOO! *",
	["AllianceEnemyText"] = 	"KAAAAAAAAA!",
	["HordeEnemyText"] = 		"MQQQQQQQQQ!",
	["emote"] = "kneel",
	["file"] = dir.."noooo.mp3",
};

data["whatislove"] = {
	["text"] = 		"* WHAT IS LOVE? *",
	["AllianceEnemyText"] = 	"HHFGSLBN'IOGUS'PLIN?",
	["HordeEnemyText"] = 		"ZHGLHS'GO'OWIH?",
	["msg"] = " swings head back and forth in rhythm.",
	["emote"] = "dance",
	["file"] = dir.."whatislove.mp3",
};

data["moskau"] = {
	["text"] = 		"* MOSKAU! MOSKAU! *",
	["AllianceEnemyText"] = 	"HSVZFGSS'HFLSDLF!",
	["HordeEnemyText"] = 		"GSGHSLSH'YEROWYS!",
	["msg"] = " does the Russian Moskau dance.",
	["emote"] = "dance",
	["file"] = dir.."moskau.mp3",
};

data["rit9"] = {
	["text"] = 		"* Running in the 90's! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants to run in the 90s!",
	["emote"] = "dance",
	["file"] = dir.."rit9.mp3",
};

data["crawl"] = {
	["text"] = 		"* CRAWLING IN MY SKIN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " slits their wrists.",
	["cmd1"] = "wrists",
	["emote"] = "cry",
	["file"] = dir.."crawl.mp3",
};

data["cotc"] = {
	["text"] = 		"* CORN ON THE COB! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is hungry.",
	["file"] = dir.."cotc.mp3",
};

data["leek"] = {
	["text"] = 		"* Yaa tsi tsup ari.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " spins a leek.",
	["file"] = dir.."leek.mp3",
};

data["milks"] = {
	["text"] = 		"* Milkshake! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " claims their milkshake is better.",
	["file"] = dir.."milkshake.mp3",
};

data["bde"] = {
	["text"] = 		"* Best day ever! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is having the time of their life!",
	["emote"] = "cheer",
	["file"] = dir.."bde.mp3",
};

data["nedm"] = {
	["text"] =		"* N E D M *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks not even Doom music would make this better.",
	["emote"] = "dance",
	["file"] = dir.."nedm.mp3",
};
	
data["nint64"] = {
	["text"] =		"* OMG NINTENDO SIXTY-FOUR!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tears furiously into the loots!",
	["emote"] = "gasp",
	["file"] = dir.."nintendo64.mp3",
};

data["demon"] = {
	["text"] =		"* ..is a demon slayer *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " strikes down his enemies with holy light!",
	["file"] = dir.."the mystery song.mp3",
};

data["wrong"] = {
	["text"] =		"* WRONG!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " proves you wrong.",
	["file"] = dir.."wrong.mp3",
};
data["finalfantasy"] = {
	["text"] = 		"* Attacked by Green Ogre! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["cmd1"] = "ff",
	["msg"] = " warns you of an approaching enemy!",
	["file"] = dir.."ff-fightsong-start.mp3",
};

data["finalfantasyloop"] = {
	["text"] = 		"* Green Ogre 6hits -9999! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["cmd1"] = "ffl",
	["msg"] = " is locked in combat!",
	["file"] = dir.."ff-fightsong-loop.mp3",
};

data["win"] = {
	["text"] = 		"* YOU ARE A WINNER! *",
	["AllianceEnemyText"] = 	"PGOHEIPFHDKLN",
	["HordeEnemyText"] = 		"EIOPHFDKLNCDL",
	["msg"] = " declares you a winner!",
	["emote"] = "cheer",
	["file"] = dir.."victory.mp3",
};

data["rocky"] = {
	["text"] = 		"* Who wants to PVP! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is ready for some PVP!",
	["emote"] = "flex",
	["file"] = dir.."rocky.mp3",
};

data["rff"] = {
	["text"] = 		"* FEUER FREI! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " points at the enemy!",
	["emote"] = "openfire",
	["file"] = dir.."rff.mp3",
};

data["naruto"] = {
	["text"] = 		"* NARUTARD POWA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has gone beserk because their seal is broken!",
	["emote"] = "roar",
	["file"] = dir.."hv.mp3",
};

data["pkmn"] = {
	["text"] = 		"* Gotta catch em all! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " knows it is their destiny!",
	["file"] = dir.."pokemon.mp3",
};

data["pkmn2"] = {
	["text"] = 		"* Wild NUB wants to fight! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " chooses you!",
	["file"] = dir.."pokemon2.mp3",
};

data["pwrr"] = {
	["text"] = 		"* GO GO POWER RANGERS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks its morphin time!",
	["emote"] = "flex",
	["file"] = dir.."pwrrngs.mp3",
};

data["ateam"] = {
	["text"] = 		"* The A TEAM! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " summons the A TEAM!",
	["emote"] = "roar",
	["file"] = dir.."ateam.mp3",
};

data["mortal"] = {
	["text"] = 		"* MORTAL KOMBAT! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " scores BRUTALITY!",
	["emote"] = "roar",
	["file"] = dir.."mortal.mp3",
};

data["imp"] = {
	["text"] = 		"* DUN DUN DUN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " marches in lockstep.",
	["emote"] = "salute",
	["file"] = dir.."imperial_march.mp3",
};

data["tiger"] = {
	["text"] =		"* Eye of the Tiger! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has the eye.... of the tiger!",
	["emote"] = "ready",
	["file"] = dir.."eyeofthetiger.mp3",
};
data["megatron"] = {
	["text"] = 		"* Excellent. Yeeessss! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is unbeatable! ",
	["file"] = dir.."megatron.mp3",
};

data["llap"] = {
	["text"] = 		"* Live long and prosper. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives you the Vulcan hand sign. ",
	["file"] = dir.."llap.mp3",
};

data["rollout"] = {
	["text"] = 		"* Autobots, transform and roll out. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells everyone to rollout. ",
	["file"] = dir.."rollout.mp3",
};

data["facedeath"] = {
	["text"] = 		"* Your just another weak human afraid to face death. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " calls you a weak human. ",
	["file"] = dir.."facedeath.mp3",
};

data["darkside"] = {
	["text"] = 		"* You don't know the power of the dark side. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tempts you with the dark side. ",
	["file"] = dir.."darkside.mp3",
};

data["bigboned"] = {
	["text"] = 		"* I'm not fat. I'm big boned. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is just big boned. ",
	["file"] = dir.."bigboned.mp3",
};

data["chiksex"] = {
	["text"] = 		"* Sorry I had sex with a chicken. I won't do it again. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " apologizes. ",
	["file"] = dir.."chiksex.mp3",
};

data["jedimaster"] = {
	["text"] = 		"* Don't %$#& with a Jedi Master, son. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " flips you off. ",
	["file"] = dir.."jedimaster.mp3",
};

data["thepulse"] = {
	["text"] = 		"* Here's the pulse. Here's your finger. Far from the pulse, jammed straight up your ass. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you to get your finger out of there. ", 
	["file"] = dir.."thepulse.mp3",
};

data["chewy"] = {
	["text"] = 		"* Raaaaaawwwwwww. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " makes a wookie sound. ",
	["file"] = dir.."chewy.mp3",
};

data["donthug"] = {
	["text"] = 		"* Do not hug me. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you not to hug him. ",
	["file"] = dir.."donthug.mp3",
};

data["authority"] = {
	["text"] = 		"* Maybe this will teach you to listen to authority! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " bitchslaps you. ",
	["file"] = dir.."authority.mp3",
};

data["redalert"] = {
	["text"] = 		"* Red Alert. Battle stations. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " commands you to go to your battle station. ",
	["file"] = dir.."redalert.mp3",
};

data["sidious"] = {
	["text"] = 		"* Wipe them out. All of them *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you to kill them all. ",
	["file"] = dir.."sidious.mp3",
};

data["twoap"] = {
	["text"] = 		"* 2 %$#&ing AP! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gets 2 attack power. ",
	["file"] = dir.."twoap.mp3",
};

data["jasb1"] = {
	["text"] = 		"* Jay and Silent Bob are in the house! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is stoned. ",
	["file"] = dir.."jasb1.mp3",
};

data["jasb2"] = {
	["text"] = 		"* Freeze, you terrorist sons of bitches!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shoots Moopy. ",
	["file"] = dir.."jasb2.mp3",
};

data["trynot"] = {
	["text"] = 		"* Do, or do not. There is no try. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " becomes possessed by Yoda. ",
	["file"] = dir.."trynot.mp3",
};

data["theone"] = {
	["text"] = 		"* I am nobodys bitch. You are mine! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " will be the one! ",
	["file"] = dir.."theone.mp3",
};

data["wtf"] = {
	["text"] = 		"* What the f%$#? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is amazed. ",
	["file"] = dir.."wtf.mp3",
};

data["authority"] = {
	["text"] = 		"* Maybe this will teach you to listen to authority! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " demands respect. ",
	["file"] = dir.."authority.mp3",
};

data["prime"] = {
	["text"] = 		"* Well, that's just Prime. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks annoyed. ",
	["file"] = dir.."prime.mp3",
};

data["info"] = {
	["text"] = 		"* I'm the boss..... Need the info.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants to know what's going on. ",
	["file"] = dir.."info.mp3",
};

data["rbobby"] = {
	["text"] = 		"* HELP ME!!!!!!!!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " yells for help. ",
	["file"] = dir.."rbobby.mp3",
};

data["poc"] = {
	["text"] = 		"* THE POWER OF CHRIST COMPELS YOU! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tries to get the demons out of you. ",
	["file"] = dir.."powerofchrist.mp3",
};

data["father"] = {
	["text"] = 		"* I am your father. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you who your dad is. ",
	["file"] = dir.."vaderfather.mp3",
};

data["jedi"] = {
	["text"] = 		"* The force is with you young skywalker. But you are not a jedi yet. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " says your not strong enough. ",
	["file"] = dir.."vaderjedi.mp3",
};

data["scumbag"] = {
	["text"] = 		"* Were you born a scumbag?. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks your a scumbag. ",
	["file"] = dir.."bornscumbag.mp3",
};

data["vagin"] = {
	["text"] = 		"* I want entry to your vagin. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " asks you how much you want. ",
	["file"] = dir.."entrytovagin.mp3",
};

data["fu"] = {
	["text"] = 		"* Fuck you asshole! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."fu.mp3",
};

data["gotohell"] = {
	["text"] = 		"* If I were human, I believe my response would be, go to hell.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you to go to hell. ",
	["file"] = dir.."gotohell.mp3",
};

data["balls"] = {
	["text"] = 		"* I think you need your balls reattached. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."reattached.mp3",
};

data["sis"] = {
	["text"] = 		"* I like you. You can come over to my house and fuck my sister! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."sister.mp3",
};

data["ssfart"] = {
	["text"] = 		"* Surround sound fart! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " farts all around you. ",
	["file"] = dir.."fart.mp3",
};

data["ssx"] = {
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."ssx.mp3",
};

data["suck"] = {
	["text"] = 		"* You Suck! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."yousuck.mp3",
};

data["gum"] = {
	["text"] = 		"* I'm here to kick ass and chew bubblegum... And i'm all out of gum. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."gum.mp3",
};

data["httk"] = {
	["text"] = 		"* Hail to the king, baby. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."httk.mp3",
};

data["gas"] = {
	["text"] = 		"",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sniffs at you. ",
	["file"] = dir.."gas.mp3",
};

data["cgs"] = {
	["text"] = 		"* Come get some! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."cgs.mp3",
};
data["unstoppable"] = {
	["text"] = 		"* UNSTOPPABLE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is unstoppable!",
	["file"] = dir.."unstoppable.mp3",
};

data["humiliation"] = {
	["text"] = 		"* HUMILIATION! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " just totally noob'd his opponent!",
	["emote"] = "cackle",
	["file"] = dir.."humiliation.mp3",
};

data["rampage"] = {
	["text"] = 		"* RAMPAGE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is on a RAMPAGE!",
	["file"] = dir.."rampage.mp3",
};

data["ultrakill"] = {
	["text"] = 		"* ULTRA KILL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has become invincible!",
	["file"] = dir.."ultrakill.mp3",
};

data["killingspree"] = {
	["text"] = 		"* KILLING SPREE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is on a Killing Spree!",
	["file"] = dir.."killingspree.mp3",
};

data["prepare"] = {
	["text"] = 		"* PREPARE TO FIGHT! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " hits B, 8, 2, B, 4, 2, B, 1, and 4!",
	["file"] = dir.."prepare.mp3",
};

data["xkill"] = {
	["text"] = 		"* MULTI KILL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a mindless killer!",
	["file"] = dir.."xkill.mp3",
};

data["mkill"] = {
	["text"] = 		"* MONSTER KILL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a monster!",
	["emote"] = "roar",
	["file"] = dir.."monsterkill.mp3",
};

data["glike"] = {
	["text"] = 		"* GOD LIKE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a GOD!",
	["file"] = dir.."godlike.mp3",
};

data["bomb"] = {
	["text"] = 		"* SOME SET US UP THE BOMB! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " planted the bomb!",
	["file"] = dir.."bomb.mp3",
};


data["headshot"] = {
	["text"] = 		"* HEADSHOT *",
	["AllianceEnemyText"] = 	"HGPERIHGDNFGV",
	["HordeEnemyText"] = 		"IEOFSSLBDLS",
	["cmd1"] = "shot",
	["msg"] = " crits for HEADSHOT!",
	["file"] = dir.."headshot.mp3",
};

data["fpsdoug"] = {
	["text"] = 		"* IT'S LIKE BOOM HS!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " molds his hands into holding an Arctic Warfare Magnum.",
	["file"] = dir.."BOOMHS.mp3",
};
data["lind"] = {
	["text"] = 		"* LOVE IS IN DANGER! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is in danger!",
	["emote"] = "dance",
	["file"] = dir.."lind.mp3",
};

data["nof"] = {
	["text"] = 		"* NIGHT OF FIRE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " hopes you better say...",
	["emote"] = "dance",
	["file"] = dir.."nof.mp3",
};

data["gp"] = {
	["text"] = 		"* Grand Prix! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is gripping his steering wheel.... so tight!",
	["emote"] = "dance",
	["file"] = dir.."gp.mp3",
};

data["hb"] = {
	["text"] = 		"* Heartbeat! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " listens to their heartbeat.",
	["emote"] = "dance",
	["file"] = dir.."heart.mp3",
};

data["yatta"] = {
	["text"] = 		"* YATTA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " bounces from left to right.",
	["emote"] = "dance",
	["file"] = dir.."yatta.mp3",
};
data["wryy"] = {
	["text"] = 		"* WRYYYYY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " jumps on someone with a steamroller!",
	["emote"] = "roar",
	["file"] = dir.."WRYYYYYYYYYYY.mp3",
};

data["desu"] = {
	["text"] = 		"* Soshite toki ga ugoki desu. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " continues time.",
	["file"] = dir.."desu.mp3",
};

data["toki"] = {
	["text"] = 		"* TOKI WO TOMARE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " prepares to unleash a barage of knives!",
	["file"] = dir.."toki.mp3",
};

data["zaw"] = {
	["text"] = 		"* ZA WARUDO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " freezes time!",
	["emote"] = "roar",
	["file"] = dir.."zawarudo.mp3",
};

data["mudabu"] = {
	["text"] = 		"* MUDABUDABUDA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " unleashes a flurry of punches!",
	["file"] = dir.."mudabudabuda.mp3",
};

data["muda"] = {
	["text"] = 		"* MUDADA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does not think so!",
	["file"] = dir.."mudada.mp3",
};
data["db"] = {
	["text"] = 		"* Dont you have some poor defenseless Human to Disembowl! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " disembowels you! ",
	["file"] = dir.."db.mp3",
};

data["troops"] = {
	["text"] = 		"* Alert the troops, We attack at dawn. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " Orders you to prepare for an attack. ",
	["file"] = dir.."troops.mp3",
};

data["rickjames"] = {
	["text"] = 		"* Im Rickjames bitch. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " slaps you for 1000 dmg. ",
	["file"] = dir.."rickjames.mp3",
};

data["stewie1"] = {
	["text"] = 		"* This is my crossbow, This is my gun, This ones for fighting, this ones for fun. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shows you his uber crossbow. ",
	["file"] = dir.."stewie1.mp3",
};

data["victory"] = {
	["text"] = 		"* Victory is mine. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks that you just got pwned. ",
	["file"] = dir.."victory.mp3",
};

data["xfile"] = {
	["text"] = 		"* Alliance screwing sheep? sounds like an xfile. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wonders why allys would do this. ",
	["file"] = dir.."xfile.mp3",
};

data["brain"] = {
	["text"] = 		"* Alright brain, you dont like me and i dont like you but lets through this and i can get back to killing you with beer. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " continues drinking. ",
	["file"] = dir.."brain.mp3",

};

data["rosham"] = {
	["text"] = 		"* Wants to roshambo you for it. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " challenges you to a rhoshambo contest. ",
	["file"] = dir.."rosham.mp3",
};

data["blade"] = {
	["text"] = 		"* Enters the Thrall Techno Club. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "dance",
	["file"] = dir.."blade.mp3",
};

data["despicable"] = {
	["text"] = 		"* Your Despicable. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " frowns upon you. ",
	["file"] = dir.."despicable.mp3",
};

data["damned"] = {
	["text"] = 		"* Your damned if your do, your damned if you dont. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives up. ",
	["file"] = dir.."damned.mp3",
};

data["IOUS"] = {
	["text"] = 		"* Its official you Suck! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " laughs at how bad you suck. ",
	["file"] = dir.."IOUS.mp3",
};

data["donotgo"] = {
	["text"] = 		"* Do not go in there. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " pulls up pants after taking a huge dump. ",
	["file"] = dir.."donotgo.mp3",
};

data["numnuts"] = {
	["text"] = 		"* What is your major malfunction Numnuts*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " slaps you silly and tells you to drop and give him 20. ",
	["file"] = dir.."numnuts.mp3",
};

data["to"] = {
	["text"] = 		"* At what point did you forget WERE TRYING TO TAKE OVER THE WORLD*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."to.mp3",
};

data["beback"] = {
	["text"] = 		"* I'll be back. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " threatens you with the wrath of thrall. ",
	["file"] = dir.."beback.mp3",
};

data["hasta"] = {
	["text"] = 		"* Hasta La Vista Baby. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "wave",
	["file"] = dir.."hasta.mp3",
};

data["mkedit"] = {
	["text"] = 		"* Test your might. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "flex",
	["file"] = dir.."mkedit.mp3",
};

data["pg"] = {
	["text"] = 		"* Pussy gnomes. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " kicks the gnome, OH going, going gone. TOUCHDOWN. ",
	["file"] = dir.."pg.mp3",
};

data["chefsong"] = {
	["text"] = 		"* Say Everybody have you seen my balls, there big salty and brown. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "dance",
	["file"] = dir.."chefsong.mp3",
};

data["smellslikeass"] = {
	["text"] = 		"* Oh man it smells like ass in alliance territory. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "smell",
	["file"] = dir.."smellslikeass.mp3",
};

data["pussy"] = {
	["text"] = 		"* Is that all you got pussy. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "beckon",
	["file"] = dir.."pussy.mp3",
};

data["bologna"] = {
	["text"] = 		"* Looks like Nitrosoxide taking a ride on the bologna pony. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "cheer",
	["file"] = dir.."bologna.mp3",
};

data["witchtit"] = {
	["text"] = 		"* Its Colder than a witches titty out here. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "shivers",
	["file"] = dir.."witchtit.mp3",
};

data["salami"] = {
	["text"] = 		"* Looks like Nitrosoxide is slipping her the old salami. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "cheer",
	["file"] = dir.."salami.mp3",
};

data["tunatown"] = {
	["text"] = 		"* Looks like Nitrosoxide is taking the skin boat to tuna town. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "cheer",
	["file"] = dir.."tunatown.mp3",
};

data["holynight"] = {
	["text"] = 		"* Oh Holy night. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."holynight.mp3",
};

data["rabies"] = {
	["text"] = 		"* It bit me. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."rabies.mp3",
};

data["sayhello"] = {
	["text"] = 		"* Say hello to my little friend. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "roar",
	["file"] = dir.."sayhello.mp3",
};

data["belly"] = {
	["text"] = 		"* Get In my belly. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "roar",
	["file"] = dir.."belly.mp3",
};

data["bleep"] = {
	["text"] = 		"* CENSORED $$$$$$$ $$$$$$ $$$$$$$. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "gasp",
	["file"] = dir.."bleep.mp3",
};

data["chickenpop"] = {
	["text"] = 		"* Popeyes chicken is F**king awesome!!!!. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "roar",
	["file"] = dir.."chickenpop.mp3",
};

data["darkpower"] = {
	["text"] = 		"* If you only knew the power of the darkside*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "",
	["file"] = dir.."darkpower.mp3",
};

data["deathwarrant"] = {
	["text"] = 		"* Who the f**k said that*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "point",
	["file"] = dir.."deathwarrant.mp3",
};

data["eat"] = {
	["text"] = 		"* Puts he food in his mouth. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "",
	["file"] = dir.."eat.mp3",
};

data["haha"] = {
	["text"] = 		"* Hahahaha SHUT UP*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "",
	["file"] = dir.."haha.mp3",
};

data["missionimp"] = {
	["text"] = 		"* Goes into stealth mode*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "",
	["file"] = dir.."missionimp.mp3",
};

data["mining"] = {
	["text"] = 		"* Day is never finished. Masters got me working. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "",
	["file"] = dir.."mining.mp3",
};
data["df1"] = {
	["text"] = 		"* DRAGONFORCE! *",
	["AllianceEnemyText"] = 	"no'bu ag grom No'ku Zaga",
	["HordeEnemyText"] = 		"nagan an vrum Barad Lars",
	["msg"] = " summons epic theme music!",
	["emote"] = "roar",
	["file"] = dir.."df1.mp3",
};

data["epic"] = {
	["text"] = 		"* EPIC! *",
	["AllianceEnemyText"] = 	"Farlandowar RU",
	["HordeEnemyText"] = 		"zug'ama MU",
	["msg"] = " makes an epic manuever!",
	["file"] = dir.."epic.mp3",
};

data["goodtime"] = {
	["text"] = 		"* Havin' a Good Time! *",
	["AllianceEnemyText"] = 	"SE RAS MAJIS VA REGENTHOR",
	["HordeEnemyText"] = 		"KO MOG REGAS GI GESH'NUKA",
	["msg"] = " is having an excellent time.",
	["emote"] = "dance",
	["file"] = dir.."goodtime.mp3",
};

data["lonely"] = {
	["text"] = 		"* No one loves me... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is soo lonely...",
	["emote"] = "cry",
	["file"] = dir.."lonely.mp3",
};

data["facemelter"] = {
	["text"] = 		"* Face MELTER! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " blares out a fierce warcry!",
	["emote"] = "roar",
	["file"] = dir.."facemelter.mp3",
};

data["pokemon"] = {
	["text"] = 		"* Gotta Catch'em All! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a pokemon master!",
	["emote"] = "cheer",
	["file"] = dir.."Pokemon.mp3",
};

data["tfu"] = {
	["text"] = 		"* Druids in Disguise!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has transformed back into feralbot!",
	["file"] = dir.."TFUp1.mp3",
};


data["nopass"] = {
	["text"] = 		"* YOU SHALL NOT PASS!!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " plants his foot with epic firmness!",
	["emote"] = "roar",
	["file"] = dir.."youshallnotpass.mp3",
};

data["lotion"] = {
	["text"] = 		"* It rubs the lotion on it's skin...*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you the consequences...",
	["file"] = dir.."lotion.mp3",
};

data["thebest"] = {
	["text"] = 		"* YOURE THE BEST! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is the best around.",
	["emote"] = "flex",
	["file"] = dir.."thebest.mp3",
};

data["pushit"] = {
	["text"] = 		"* Push it to the limit! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks its time to get serious.",
	["file"] = dir.."pushit.mp3",
};

data["goodisdumb"] = {
	["text"] = 		"* Good is Dumb.*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " knows that that evil rules.",
	["emote"] = "point",
	["file"] = dir.."goodisdumb.mp3",
};

data["mylife"] = {
	["text"] = 		"* FOR AUIR!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " defends the Protoss!",
	["emote"] = "roar",
	["file"] = dir.."mylife.mp3",
};

data["stride"] = {
	["text"] = 		"* Nothin' Gonna Break My Stride.*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " struts proudly.",
	["file"] = dir.."stride.mp3",
};

data["internet"] = {
	["text"] = 		"* ITS NOT A BIG TRUCK!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tells you about the internets!",
	["file"] = dir.."internet.mp3",
};

data["murder"] = {
	["text"] = 		"* NO MERCY.*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " will murder all in his path.",
	["emote"] = "roar",
	["file"] = dir.."murder.mp3",
};

data["byebye"] = {
	["text"] = 		"* Goodbye Friend!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " bids you farewell!",
	["emote"] = "wave",
	["file"] = dir.."byebye.mp3",
};

data["sparta1"] = {
	["text"] = 		"* THIS IS WHERE WE HOLD THEM!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " prepares his troops for battle!",
	["emote"] = "point",
	["file"] = dir.."sparta1.mp3",
};

data["sparta2"] = {
	["text"] = 		"* PREPARE FOR GLORY!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " prepares his troops for battle!",
	["emote"] = "roar",
	["file"] = dir.."sparta2.mp3",
};

data["madness"] = {
	["text"] = 		"* THIS IS SPARTAAA!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " will not be threatened.",
	["emote"] = "roar",
	["file"] = dir.."madness.mp3",
};

data["hell"] = {
	["text"] = 		"* TONIGHT WE DINE IN HELL!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tastes battle!",
	["emote"] = "roar",
	["file"] = dir.."hell.mp3",
};

data["9000"] = {
	["text"] = 		"* ITS OVER 9000!!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " crushes his scouter in his bare hands!",
	["emote"] = "roar",
	["file"] = dir.."9000.mp3",
};

data["rockso"] = {
	["text"] = 		"* THE ROCK AND ROLL CLOOOOWN!*",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does cocaaaiine!",
	["emote"] = "cheer",
	["file"] = dir.."rockso.mp3",
};
data["68Correct"] = {
	["text"] = 		"* what are the odds? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sets the odds at 68.71% chance of being correct.",
	["file"] = dir.."6871.mp3",
};

data["annoying"] = {
	["text"] = 		"* wanna hear the most annoying noise in the world? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " makes the most annoying noise in the world.",
	["emote"] = "roar",
	["file"] = dir.."ahhhh.mp3",
};

data["alrighty"] = {
	["text"] = 		"* ALRIGHTY THEN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks your an idiot.",
	["file"] = dir.."alrighthen.mp3",
};

data["offer"] = {
	["text"] = 		"* I'm gonna make you an offer you can't refuse. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " makes you an offer you can't refuse.",
	["emote"] = "threaten",
	["file"] = dir.."anoffer.mp3",
};

data["rsry"] = {
	["text"] = 		"* I'm really really sorry! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " apologises profusely.",
	["file"] = dir.."apology2.mp3",
};

data["ibb"] = {
	["text"] = 		"* I'll be back! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " vow's his return.",
	["emote"] = "threaten",
	["file"] = dir.."arnie.mp3",
};

data["king"] = {
	["text"] = 		"* I am the king! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " declares his superiority!",
	["emote"] = "dance",
	["file"] = dir.."belikeyou.mp3",
};

data["bing"] = {
	["text"] = 		"* Bing! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " goes bing!",
	["file"] = dir.."bing.mp3",
};

data["bond"] = {
	["text"] = 		"* The name's Bond, James Bond! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " pretends to be a spy.",
	["file"] = dir.."bond.mp3",
};

data["buddy"] = {
	["text"] = 		"* Look Buddy! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives it some lip.",
	["file"] = dir.."buddy.mp3",
};

data["butthead"] = {
	["text"] = 		"* What you looking at! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " calls you a butthead.",
	["file"] = dir.."butthead.mp3",
};

data["cbye"] = {
	["text"] = 		"* Kiss my butt goodbye! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " makes his farewells.",
	["file"] = dir.."byebye.mp3",
};

data["atleast"] = {
	["text"] = 		"* At least I have chicken - LEEROY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has some chicken.",
	["file"] = dir.."chicken.mp3",
};

data["comply"] = {
	["text"] = 		"* YOU HAVE 20 SECONDS TO COMPLY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " presses you for action.",
	["file"] = dir.."comply.mp3",
};

data["devoted"] = {
	["text"] = 		"* I'm hopelessly devoted to you! <vomit> *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is sickeningly ingratiating.",
	["file"] = dir.."devoted.mp3",
};

data["angry"] = {
	["text"] = 		"* DONT MAKE ME ANGRY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " starts to turn green.",
	["file"] = dir.."dontmake.mp3",
};

data["eeww"] = {
	["text"] = 		"* EEEEEEEeeeewwwwwww! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is disgusted.",
	["file"] = dir.."eewww.mp3",
};

data["eheh"] = {
	["text"] = 		"* Eh Eh Eeeeeh! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " prods you with he finger.",
	["file"] = dir.."eheheeh.mp3",
};

data["elol"] = {
	["text"] = 		"* Mwahahaha! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " laughs with an evil glint in his eye.",
	["file"] = dir.."evillaugh.mp3",
};

data["comfail"] = {
	["text"] = 		"* We have a failure to communicate! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is dissapointed at our attempts to interact succesfully.",
	["file"] = dir.."failuretocomm.mp3",
};

data["feelgood"] = {
	["text"] = 		"* I FEEL GOOD! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is feeling great.",
	["emote"] = "dance",
	["file"] = dir.."feelgood.mp3",
};

data["feellucky"] = {
	["text"] = 		"* You gotta ask yourself, do you feel lucky? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " taunts you.",
	["emote"] = "threaten",
	["file"] = dir.."feellucky.mp3",
};

data["finest"] = {
	["text"] = 		"* This will be our finest hour! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is filled with confidence.",
	["file"] = dir.."finesthour.mp3",
};

data["friendship"] = {
	["text"] = 		"* This is the beginnning of a beautiful friendship! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " likes you.",
	["file"] = dir.."friendship.mp3",
};

data["gdamn"] = {
	["text"] = 		"* G'damnit leeroy! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " accuses you of acting like Leeroy Jenkins.",
	["file"] = dir.."gdleeroy.mp3",
};

data["gifted"] = {
	["text"] = 		"* You are a god damn genius!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks your pretty smart.",
	["file"] = dir.."gifted.mp3",
};

data["chatup"] = {
	["text"] = 		"* Of all the gin joints, in all the world... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " feeds you a sleazy line.",
	["file"] = dir.."ginjoint.mp3",
};

data["hamster"] = {
	["text"] = 		"* You mother was a hamster! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " laughs at you.",
	["file"] = dir.."hamster.mp3",
};

data["truth"] = {
	["text"] = 		"* YOU CANT HANDLE THE TRUTH! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " laughs at you.",
	["file"] = dir.."handletruth.mp3",
};

data["hasta"] = {
	["text"] = 		"* Hasta la vista, baby! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks menacing.",
	["file"] = dir.."hastababy.mp3",
};

data["hotpussy"] = {
	["text"] = 		"* Here kitty kitty!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sings a song.",
	["file"] = dir.."hotpussy.mp3",
};

data["houston"] = {
	["text"] = 		"* Houston we have a problem! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shows signs of concern.",
	["file"] = dir.."houstonproblem.mp3",
};

data["lady"] = {
	["text"] = 		"* I am a lady! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " expresses his femininity.",
	["file"] = dir.."iamlady.mp3",
};

data["nofault"] = {
	["text"] = 		"* LEEROY! - It's not my fault *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " pleades innocence.",
	["file"] = dir.."innocent.mp3",
};

data["gay"] = {
	["text"] = 		"* I just went gay! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has switched sides.",
	["file"] = dir.."justwentgay.mp3",
};

data["lookin"] = {
	["text"] = 		"* Here's lookin at you kid! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives you a wink.",
	["file"] = dir.."lookin2.mp3",
};

data["loser"] = {
	["text"] = 		"* LOL YOU LOSER! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " laughs at your moronic actions.",
	["file"] = dir.."loser5.mp3",
};

data["makeday"] = {
	["text"] = 		"* Go ahead! Make my day! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " taunts you.",
	["file"] = dir.."makemyday.mp3",
};

data["mission"] = {
	["text"] = 		"* We're on a mission from God! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks up at the sky...",
	["file"] = dir.."mission.mp3",
};

data["mmd"] = {
	["text"] = 		"* Go ahaed! Make my day! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks at you menacingly.",
	["file"] = dir.."makeday.mp3",
};

data["boyfriend"] = {
	["text"] = 		"* Can't I just have a normal boyfriend? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " screams!",
	["file"] = dir.."normalboyfriend.mp3",
};

data["og"] = {
	["text"] = 		"* I AM THE ONLY GAY IN THE VILLAGE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is the only gay in the village.",
	["file"] = dir.."og.mp3",
};

data["ohyeah"] = {
	["text"] = 		"* OH YEAH! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is the pimp daddy!",
	["emote"] = "dance",
	["file"] = dir.."ohyeah.mp3",
};

data["askme"] = {
	["text"] = 		"* You ask me another question and I'll beat the sh*t out of u. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks menacing.",
	["emote"] = "threaten",
	["file"] = dir.."onemorequestion.mp3",
};

data["pos"] = {
	["text"] = 		"* That is one BIG pile of sh*t! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks concerned.",
	["file"] = dir.."pileofshit.mp3",
};

data["panther"] = {
	["text"] = 		"* Smooth baby! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " feels a little pink!",
	["emote"] = "dance",
	["file"] = dir.."ppanther.mp3",
};

data["shag"] = {
	["text"] = 		"* You shag-a-delic baby! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is looking at you groovy!",
	["emote"] = "sexy",
	["file"] = dir.."shagpwr.mp3",
};

data["shrimp"] = {
	["text"] = 		"* Let's throw another shrimp on the barbie! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is getting excited!",
	["file"] = dir.."shrimpbarbie.mp3",
};

data["smokin"] = {
	["text"] = 		"* SMOKIN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is smokin!",
	["file"] = dir.."smokin.mp3",
};

data["survival"] = {
	["text"] = 		"* I'm getting a 32.33% chance of survival! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is calculating the odd's of success.",
	["file"] = dir.."survival.mp3",
};

data["imboss"] = {
	["text"] = 		"* Throw me a frickin' bone here! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is the boss.",
	["file"] = dir.."theboss.mp3",
};

data["thinking"] = {
	["text"] = 		"* I'm trying to think, but nothing happens! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is trying to think.",
	["file"] = dir.."thinking.mp3",
};

data["tiggers"] = {
	["text"] = 		"* I'm the only one! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " dances like a tigger.",
	["emote"] = "dance",
	["file"] = dir.."tiggers.mp3",
};

data["tree"] = {
	["text"] = 		"* Make like a tree...and get outta here! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a bit stupid.",
	["file"] = dir.."tree.mp3",
};

data["insult1"] = {
	["text"] = 		"* Your head is as empty as a eunoch's underpants! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " insults you.",
	["file"] = dir.."undrpnts.mp3",
};

data["weakestlink"] = {
	["text"] = 		"* You are the weakest link! GOODBYE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " insults you.",
	["file"] = dir.."weakestlink.mp3",
};

data["girls"] = {
	["text"] = 		"* Where's the girls at?! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is lookin for the laydeez!",
	["file"] = dir.."whitewomen.mp3",
};

data["favour"] = {
	["text"] = 		"* Why don't you do the world a favour! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " insults you!",
	["file"] = dir.."worldfavor.mp3",
};

data["yesmom"] = {
	["text"] = 		"* Yes Mommy! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " agrees.",
	["file"] = dir.."yesmom.mp3",
};

data["theforce"] = {
	["text"] = 		"* The force is with you young skywalker! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " feels your presence.",
	["file"] = dir.."yngskwlk.mp3",
};

data["father"] = {
	["text"] = 		"* I AM YOUR FATHER! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is your father.",
	["file"] = dir.."yourfather.mp3",
};

data["boogie"] = {
	["text"] = 		"* Get down, get down! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " boogies on down.",
	["emote"] = "dance",
	["file"] = dir.."Boogie.mp3",
};

data["gtfo"] = {
	["text"] = 		"* Get the out ma house B! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " politely asks you to leave.",
	["emote"] = "threaten",
	["file"] = dir.."GTFO.mp3",
};

data["lollipop"] = {
	["text"] = 		"* Sunshine and lollipops!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is elated.",
	["emote"] = "dance",
	["file"] = dir.."Lollipops.mp3",
};

data["makelove"] = {
	["text"] = 		"* I gonna make love to you woman!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " propositions you.",
	["emote"] = "dance",
	["file"] = dir.."makelove.mp3",
};

data["iamtheone"] = {
	["text"] = 		"* I AM THE ONE AND ONLY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is Chesney Hawks.",
	["emote"] = "dance",
	["file"] = dir.."OneOnly.mp3",
};

data["bikini"] = {
	["text"] = 		"* Check my bikini! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shows of their new bikini.",
	["emote"] = "dance",
	["file"] = dir.."itsybitsy.mp3",
};

data["startrek"] = {
	["text"] = 		"* Star Trekking accross the universe! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a tekky!",
	["emote"] = "dance",
	["file"] = dir.."StarTrek.FUCKYOUSEAN",
};

data["stayalive"] = {
	["text"] = 		"* Ah, ah ah ah stayin alive!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looks like John Trovolta.",
	["emote"] = "dance",
	["file"] = dir.."StayAlive.mp3",
};

data["wurzel"] = {
	["text"] = 		"* I got a brand new combine harvester! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a tube. Oh dear!",
	["emote"] = "dance",
	["file"] = dir.."Wurzel.mp3",
};
data["zug"] = {
	["text"] = 		"* I just want to say.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a mummy!",
	["file"] = dir.."mummyzug256.mp3",
};

data["getcha"] = {
	["text"] = 		"* YOU AINT GETTIN S...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does not want to share!",
	["file"] = dir.."getcha.mp3",
};

data["dots"] = {
	["text"] = 		"* MORE DOTS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " demands more DoTs!",
	["file"] = dir.."moredots.mp3",
};

data["hitit"] = {
	["text"] = 		"* Hit it like ya mean it! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants you to put more effort in.",
	["file"] = dir.."hitit.mp3",
};

data["dkp"] = {
	["text"] = 		"* 50 DKP MINUS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " takes away your DKP!",
	["emote"] = "angry",
	["file"] = dir.."dkp.mp3",
};

data["dots2"] = {
	["text"] = 		"* Need more DoTs! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants more DoTs.",
	["file"] = dir.."moredots2.mp3",
};

data["whelps"] = {
	["text"] = 		"* WHELPS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " aggroed the whelp cave!",
	["file"] = dir.."whelps.mp3",
};

data["atkp"] = {
	["text"] = 		"* 2 F ING AP! *",
	["alttext"] =		"* 2 FUCKING AP! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gets two AP!",
	["file"] = dir.."twofinap.mp3",
};

data["beast"] = {
	["text"] = 		"* DO YOU KNOW HOW BEAST...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " hates Huhuran!",
	["emote"] = "angry",
	["file"] = dir.."beast.mp3",
};

data["cloudsong"] = {
	["text"] = 		"* YOU STOLE MY CLOUDSONG! *",
	["AllianceEnemyText"] = 	"PUGPSVLHSDLGSDGSD",
	["HordeEnemyText"] = 		"GHSDGHL'VSHH'NUU",
	["msg"] = " says you stole their cloudsong!",
	["emote"] = "threaten",
	["file"] = dir.."cloudsong.mp3",
};
data["sandlol"] = {
	["text"] =		"* SANDLOL! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has got a jar of dirt!",
	["file"] = dir.."jarofdirt.mp3",
};

data["repressed"] = {
	["text"] =		"* HELP HELP I'M BEIN REPRESSED! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is being REPRESSED!",
	["file"] = dir.."repressed.mp3",
};

data["napoleon"] = {
	["text"] =		"* You know this boogie is for real. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " shows his boogie dance skills! Gosh!",
	["emote"] = "dance",
	["file"] = dir.."napoleon.mp3",
};

data["tunak"] = {
	["text"] =		"* Tunak Tunak Tun... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " mends the tunic!",
	["emote"] = "dance",
	["file"] = dir.."tunaktunak.mp3",
};

data["murloc"] = {
	["text"] = 		"* RLRLRLRLGLRLGLR *",
	["AllianceEnemyText"] = 	"IOEHIOFHNSLFKN",
	["HordeEnemyText"] = 		"IGHEINFGDKLVN",
	["msg"] = " is a murloc!",
	["file"] = dir.."murloc.mp3",
};

data["tehpwnerer"] = {
	["text"] = 		"* So this one time.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is teh_pwnerer.",
	["cmd1"] = "tpr",
	["emote"] = "talk",
	["file"] = dir.."shamanrogue.mp3",
};

data["mcraiders"] = {
	["text"] = 		"* MC Raiders! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "dance",
	["file"] = dir.."mcraiders.mp3",
};

data["shadowform"] = {
	["text"] = 		"* Is shadowform okay? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is itchy to melt faces.",
	["cmd1"] = "shf",
	["file"] = dir.."shadowform.mp3",
};

data["druidtank"] = {
	["text"] = 		"* Why don't we have a druid tank Rag? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants a druid to tank Rag.",
	["cmd1"] = "druid",
	["emote"] = "frown",
	["file"] = dir.."druidtank.mp3",
};

data["byh"] = {
	["text"] = 		"* I can be your healer baby! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " assures you that they are 40 yards away.",
	["file"] = dir.."chealers.mp3",
};

data["thrall"] = {
	["text"] = 		"* Club Thrall! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sees lots of colors!",
	["emote"] = "dance",
	["file"] = dir.."thrall.mp3",
};

data["thrall2"] = {
	["text"] = 		"* Thralls Ball! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " goes into a trance.",
	["emote"] = "dance",
	["file"] = dir.."thrallsball.mp3",
};

data["mreh"] = {
	["text"] = 		"* MREH *",
	["AllianceEnemyText"] = 	"KGHPEHRFSDK",
	["HordeEnemyText"] = 		"IGJEFIHFLDXB",
	["msg"] = " mrehs",
	["file"] = dir.."mreh.mp3",
};

data["whine"] = {
	["text"] = 		"* STOP WHINING! *",
	["AllianceEnemyText"] = 	"WKAHOLGHDLSGFL",
	["HordeEnemyText"] = 		"UPORUGPORGLFHGSB",
	["msg"] = " says stop whining!",
	["file"] = dir.."whine.mp3",
};
	
data["rush"] = {
	["text"] = 		"* Charge! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " orders everyone to charge!",
	["emote"] = "charge",
	["file"] = dir.."CHARGE.mp3",
};
	
data["gover"] = {
	["text"] = 		"* Game Over Man! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " calls a wipe!",
	["emote"] = "cry",
	["file"] = dir.."gameover.mp3",
};
	
data["kame"] = {
	["text"] = 		"* KAMEHAMEHA!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " charges energy into his palms!",
	["file"] = dir.."kame.mp3",
};
data["juggernaut"] = {
	["text"] = 		"* Don't you know who I am? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is the juggernaut, bitch!",
	["file"] = dir.."juggernaut.mp3",
};

data["hax"] = {
	["text"] = 		"* WTF UBER HAX!!1 *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "gasp",
	["msg"] = " thinks they got new hax!",
	["file"] = dir.."hax.mp3",
};

data["cuppycake"] = {
	["text"] = 		"* You're my cuppycake gumdrop.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "giggle",
	["msg"] = " thinks you're the apple of their eye.",
	["file"] = dir.."cuppycake.mp3",
};

data["wonderful"] = {
	["text"] = 		"* Having a wonderful time! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "drool",
	["msg"] = " is having a wonderful time!",
	["file"] = dir.."wonderful time.mp3",
};

data["spinnaz"] = {
	["text"] = 		"* I ride spinnaz... they don't stop... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " rides spinnaz, also loots!",
	["file"] = dir.."ride spinnaz.mp3",
};

data["ytmnd"] = {
	["text"] = 		"* YOU'RE THE MAN NOW, DOG! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "cheer",
	["msg"] = " thinks you've made a breakthrough!",
	["file"] = dir.."ytmnd.mp3",
};

data["pi"] = {
	["text"] = 		"* 3.141592653589793238.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " 3.14159265358979323846264338327950288419716939937510",
	["file"] = dir.."pi.mp3",
};

data["ohsnap"] = {
	["text"] = 		"* OH SNAP! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["emote"] = "ghasp",
	["msg"] = " is suprized.",
	["file"] = dir.."ohsnap.mp3",
};

data["wookies"] = {
	["text"] = 		"* SALSA WOOKIES! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " saw some wookies.",
	["file"] = dir.."o fortuna.mp3",
};

data["gonnadie"] = {
	["text"] = 		"* WE ARE GOING TO DIE :( *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is not going to make it!",
	["emote"] = "cry",
	["file"] = dir.."hulk-sad piano.mp3",
};

data["youlose"] = {
	["text"] = 		"* You LOSE! Good day sir! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " kicks you out of his factory!",
	["file"] = dir.."you lose.mp3",
};

data["pirate"] = {
	["text"] = 		"* Do what you want 'cuz a pirate is free... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is a pirate!",
	["file"] = dir.."pirate.mp3",
};

data["kill"] = {
	["text"] = 		"* I REMEMBER YOU *",
	["AllianceEnemyText"] = 	"ITSOFHGDBF",
	["HordeEnemyText"] = 		"JVOPEHICHKL",
	["msg"] = " flashes back a memory.",
	["file"] = dir.."killbill.mp3",
};


data["fail"] = {
	["text"] = 		"* YOU HAVE FAILED! *",
	["AllianceEnemyText"] = 	"JOPEGHFND",
	["HordeEnemyText"] = 		"FJIOEWHFDN",
	["msg"] = " says you fail!",
	["file"] = dir.."failed.mp3",
};

data["topgun"] = {
	["text"] = 		"* HIGHWAY TO THE DANGER ZONE!! *",
	["AllianceEnemyText"] = 	"GFIGFSDGFJSDKGJKFGSV",
	["HordeEnemyText"] = 		"RYEWITYISBVSDGJHSDFK",
	["msg"] = " RIDES INTO THE DANGER ZONE!",
	["emote"] = "dance",
	["file"] = dir.."topgun.mp3",
};

data["tralala"] = {
	["text"] = 		"* Ooh, you touch my tralala...! *",
	["AllianceEnemyText"] = 	"GWARSHJHOTIH",
	["HordeEnemyText"] = 		"TYIHFDGFGDNTHUCSHFS",
	["msg"] = " thinks you touched their tralala!",
	["emote"] = "dance",
	["file"] = dir.."tralala.mp3",
};

data["hassan"] = {
	["text"] = 		"* AYAYLELEAYALELEALA! *",
	["AllianceEnemyText"] = 	"HHOTHEKLGYIOTHELGL",
	["HordeEnemyText"] = 		"YGYEDLGHLNDFKJYFLLDGHCCKS",
	["emote"] = "roar",
	["file"] = dir.."hassan.mp3",
};

data["barrel"] = {
	["text"] = 		"* DO A BARREL ROLL! *",
	["AllianceEnemyText"] = 	"LGRYIGHDFLH",
	["HordeEnemyText"] = 		"MVGYODHFVLSDGAAA",
	["msg"] = " does a barrel roll!",
	["file"] = dir.."barrelroll.mp3",
};

data["katamari"] = {
	["text"] = 		"* NAA NANANANANA KATAMARI DAMACY! *",
	["AllianceEnemyText"] = 	"NUUU'VOOIHKLFHSL",
	["HordeEnemyText"] = 		"LVHSKLVSL'PIODS'VSHL",
	["msg"] = " rolls a Katamari!",
	["emote"] = "dance",
	["file"] = dir.."katamari.mp3",
};

data["noo"] = {
	["text"] = 		"* NOOOOOOOOO! *",
	["AllianceEnemyText"] = 	"KAAAAAAAAA!",
	["HordeEnemyText"] = 		"MQQQQQQQQQ!",
	["emote"] = "kneel",
	["file"] = dir.."noooo.mp3",
};

data["stole"] = {
	["text"] = 		"* STOLE MY FLAG! *",
	["AllianceEnemyText"] = 	"HFLSD'GHSD'FHSLF!",
	["HordeEnemyText"] = 		"FSDH'SHF'HHS!",
	["msg"] = " chases after their flag thief.",
	["file"] = dir.."stolemybike.mp3",
};

data["whatislove"] = {
	["text"] = 		"* WHAT IS LOVE? *",
	["AllianceEnemyText"] = 	"HHFGSLBN'IOGUS'PLIN?",
	["HordeEnemyText"] = 		"ZHGLHS'GO'OWIH?",
	["msg"] = " swings head back and forth in rhythm.",
	["emote"] = "dance",
	["file"] = dir.."whatislove.mp3",
};

data["moskau"] = {
	["text"] = 		"* MOSKAU! MOSKAU! *",
	["AllianceEnemyText"] = 	"HSVZFGSS'HFLSDLF!",
	["HordeEnemyText"] = 		"GSGHSLSH'YEROWYS!",
	["msg"] = " does the Russian Moskau dance.",
	["emote"] = "dance",
	["file"] = dir.."moskau.mp3",
};

data["rit9"] = {
	["text"] = 		"* Running in the 90's! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wants to run in the 90s!",
	["emote"] = "dance",
	["file"] = dir.."rit9.mp3",
};

data["crawl"] = {
	["text"] = 		"* CRAWLING IN MY SKIN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " slits their wrists.",
	["cmd1"] = "wrists",
	["emote"] = "cry",
	["file"] = dir.."crawl.mp3",
};

data["gog"] = {
	["text"] = 		"* The goggles! They do nothing! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " finds that their goggles do nothing!",
	["file"] = dir.."thegoggles.mp3",
};

data["cotc"] = {
	["text"] = 		"* CORN ON THE COB! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is hungry.",
	["file"] = dir.."cotc.mp3",
};

data["leek"] = {
	["text"] = 		"* Yaa tsi tsup ari.. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " spins a leek.",
	["file"] = dir.."leek.mp3",
};

data["milks"] = {
	["text"] = 		"* Milkshake! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " claims their milkshake is better.",
	["file"] = dir.."milkshake.mp3",
};

data["pill"] = {
	["text"] = 		"* CRAZY PILLS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is going crazy!",
	["emote"] = "roar",
	["file"] = dir.."crazy.mp3",
};

data["bde"] = {
	["text"] = 		"* Best day ever! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is having the time of their life!",
	["emote"] = "cheer",
	["file"] = dir.."bde.mp3",
};

data["ual"] = {
	["text"] = 		"* Ualuealue! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " adsjhfawshfgiuadhsjnads!",
	["emote"] = "drool",
	["file"] = dir.."ualuealue.mp3",
};

data["epic"] = {
	["text"] =		"* EPIC WoW Maneuver! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " pulls an epic maneuver!",
	["file"] = dir.."ghost love score.mp3",
};

data["nedm"] = {
	["text"] =		"* N E D M *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks not even Doom music would make this better.",
	["emote"] = "dance",
	["file"] = dir.."nedm.mp3",
};
	
data["nint64"] = {
	["text"] =		"* OMG NINTENDO SIXTY-FOUR!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tears furiously into the loots!",
	["emote"] = "gasp",
	["file"] = dir.."nintendo64.mp3",
};

data["demon"] = {
	["text"] =		"* ..is a demon slayer *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " strikes down his enemies with holy light!",
	["file"] = dir.."the mystery song.mp3",
};

data["wrong"] = {
	["text"] =		"* WRONG!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " proves you wrong.",
	["file"] = dir.."wrong.mp3",
};

data["37"] = {
	["text"] = 		"* 37... In a Row?! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " isn't supposed to be here today.",
	["emote"] = "gasp",
	["file"] = dir.."37.mp3",
};

data["aids"] = {
	["text"] = 		"* Everyone has Aids! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " mocks broadway and pays RENT.",
	["emote"] = "dance",
	["file"] = dir.."aids.mp3",
};

data["america"] = {
	["text"] = 		"* AMERICA! #$%@ Yeah! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " fights Terrorism Team America style.",
	["emote"] = "roar",
	["file"] = dir.."america.mp3",
};

data["army"] = {
	["text"] =		"* Clatto... Verata... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " summons an army of darkness.",
	["file"] = dir.."ArmyOfDarkness.mp3",
};

data["badger"] = {
	["text"] =		"* Badger Badger Badger... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sees a snake!",
	["emote"] = "gasp",
	["file"] = dir.."badger.mp3",
};

data["bananas"] = {
	["text"] =		"* B-A-N-A-N-A-S *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " learns to spell with Gwen Stephani.",
	["emote"] = "dance",
	["file"] = dir.."bananas.mp3",
};

data["billnye"] = {
	["text"] =		"* Bill Nye the Science Guy! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " performs an experiment.",
	["file"] = dir.."billnye.mp3",
};

data["bulbous"] = {
	["text"] =		"* Fire a warning shot! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " commands you to fire.",
	["emote"] = "openfire",
	["file"] = dir.."bulbousass.mp3",
};

data["bullets"] = {
	["text"] =		"* Bullets!? My only Weakness! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is sad you found a weakness.",
	["emote"] = "gasp",
	["file"] = dir.."bullets.mp3",
};

data["barter"] = {
	["text"] =		"* The Pirate Steve be in no man's debt! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " makes a deal with you.",
	["emote"] = "roar",
	["file"] = dir.."burriedtreasure.mp3",
};

data["cake"] = {
	["text"] =		"* You gotta do the cookin' by the book! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " bakes a cake.",
	["emote"] = "dance",
	["file"] = dir.."cake.mp3",
};

data["candybars"] = {
	["text"] =		"* CandyBars! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is feeling the effects.",
	["emote"] = "drool",
	["file"] = dir.."candybars.mp3",
};

data["cantdo"] = {
	["text"] =		"* I'm sorry. I can't do that Dave. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " won't open the pod bay doors.",
	["file"] = dir.."cantdo.mp3",
};

data["baseketball1"] = {
	["text"] =		"* I'm givin' it all I've got! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks they're Scotty.",
	["emote"] = "roar",
	["file"] = dir.."captain.mp3",
};

data["carryon"] = {
	["text"] =		"* Carry on my wayward son! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " busts out some Kansas.",
	["emote"] = "dance",
	["file"] = dir.."carryon.mp3",
};

data["chuck"] = {
	["text"] =		"* #%$@in' Chuck Norris! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " doesn't like the judges call.",
	["emote"] = "roar",
	["file"] = dir.."chucknorris2.mp3",
};

data["dodgeball"] = {
	["text"] =		"* Dodgeball is a sport of violence! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " picks the best team.",
	["file"] = dir.."dodgeballis.mp3",
};

data["indy"] = {
	["text"] =		"* We named the dog Indiana! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " prefers to be called Indiana.",
	["emote"] = "cry",
	["file"] = dir.."DogIndiana.mp3",
};

data["dude"] = {
	["text"] =		"* I guess you've got a point there... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " explains the issue elequently.",
	["emote"] = "drool",
	["file"] = dir.."dude.mp3",
};

data["excited"] = {
	["text"] =		"* You're Excited!? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is very excited.",
	["emote"] = "cheer",
	["file"] = dir.."excited.mp3",
};

data["fifteen"] = {
	["text"] =		"* You don't know Jungle Love!? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sings some Morris Day.",
	["emote"] = "dance",
	["file"] = dir.."fifteenbucks.mp3",
};

data["goodenough"] = {
	["text"] =		"* How ya feelin' there Mac? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " asks if you are ok?",
	["file"] = dir.."goodenough.mp3",
};

data["googly"] = {
	["text"] =		"* That's great... but who are the Chefs? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " points out your mistake.",
	["emote"] = "cry",
	["file"] = dir.."googly.mp3",
};

data["moose"] = {
	["text"] =		"* Just 'cause you're hung like a moose... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " explains the issue elequently.",
	["emote"] = "flex",
	["file"] = dir.."gottadoporn.mp3",
};

data["hollaback"] = {
	["text"] =		"* I aint no hollaback girl! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " aint no hollabackgirl.",
	["emote"] = "dance",
	["file"] = dir.."hollaback.mp3",
};

data["huckleberry"] = {
	["text"] =		"* I'm your huckleberry! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " has got your back.",
	["file"] = dir.."huckleberry.mp3",
};

data["jahmon"] = {
	["text"] =		"* click, click, beep, beep *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " tries to speak in Jammonese.",
	["emote"] = "drool",
	["file"] = dir.."Jahmon.mp3",
};

data["jeopardy"] = {
	["text"] =		"* ...and you wagered? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " mocks Trebek's deigo mustache.",
	["file"] = dir.."jeopardy1.mp3",
};

data["jester"] = {
	["text"] =		"* YeeHaw! Jester's Dead! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gets his wingman killed.",
	["emote"] = "flex",
	["file"] = dir.."jester.mp3",
};

data["koolaid"] = {
	["text"] =		"* Get off my Kool-Aid! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " defends his womanz.",
	["emote"] = "anger",
	["file"] = dir.."koolaid.mp3",
};

data["koolaid2"] = {
	["text"] =		"* It's Koolaid! Oh Yeah! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " breaks through a wall!",
	["emote"] = "roar",
	["file"] = dir.."koolaid2.mp3",
};

data["livetowin"] = {
	["text"] =		"* Live To Win! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " lives to win.",
	["emote"] = "flex",
	["file"] = dir.."livetowin.mp3",
};

data["mailcall"] = {
	["text"] =		"* You've got mail! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gets silk in the mail from Graff.",
	["emote"] = "cry",
	["file"] = dir.."mailmotherBLEEPer.mp3",
};

data["malemodel"] = {
	["text"] =		"* ...even male models can die in a freak gasoline fight accident. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives a eugoogoly.",
	["emote"] = "cry",
	["file"] = dir.."MaleModels.mp3",
};

data["syous"] = {
	["text"] =		"* thanks for noticing me *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " looses his tail.",
	["emote"] = "frown",
	["file"] = dir.."noticing.mp3",
};

data["obey"] = {
	["text"] =		"* Obey My Dog! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " mind washes you.",
	["emote"] = "roar",
	["file"] = dir.."obeymydog.mp3",
};

data["pinky"] = {
	["text"] =		"* Are you pondering what I'm pondering? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wonders where he's gonna find rubber pants his size.",
	["emote"] = "drool",
	["file"] = dir.."PinkyAndBrain.mp3",
};

data["irule"] = {
	["text"] =		"* I'm a firm believer in a ruling class. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " hates people, but loves gatherings.",
	["emote"] = "flex",
	["file"] = dir.."RulingClass.mp3",
};

data["sd1"] = {
	["text"] =		"* We can Dance! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does the safety dance.",
	["emote"] = "dance",
	["file"] = dir.."safetydance1.mp3",
};

data["sd2"] = {
	["text"] =		"* Do the Safety Dance! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " keeps doing the safety dance.",
	["emote"] = "dance",
	["file"] = dir.."safetydance2.mp3",
};

data["score"] = {
	["text"] =		"* As of now we are keeping score. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " flies below the hard deck.",
	["emote"] = "ready",
	["file"] = dir.."score.mp3",
};

data["smell"] = {
	["text"] =		"* Smell that rookie? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " smells your fear.",
	["emote"] = "spit",
	["file"] = dir.."SmellFear.mp3",
};

data["smooth"] = {
	["text"] =		"* I'm a smooth pimp of love! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " snootches to the mother#$%@in' noonch.",
	["emote"] = "flex",
	["file"] = dir.."smoothpimp.mp3",
};

data["snakes"] = {
	["text"] =		"* Why is it always snakes? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is afraid of snakes.",
	["emote"] = "cry",
	["file"] = dir.."snakes.mp3",
};

data["stinghero"] = {
	["text"] =		"* Sting is a hero of mine. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks of his heroes.",
	["emote"] = "salute",
	["file"] = dir.."stingisahero.mp3",
};

data["stupid"] = {
	["text"] =		"* Your sons are dead because they were stupid. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " buzzed the tower too many times.",
	["emote"] = "cry",
	["file"] = dir.."stupid.mp3",
};

data["loco"] = {
	["text"] =		"* Don't you know I'm loco?! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is ready for a fight.",
	["emote"] = "threaten",
	["file"] = dir.."talkinloco.mp3",
};

data["wabbit"] = {
	["text"] =		"* KILL DA WABBIT!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " loads their shotgun guitar!",
	["emote"] = "roar",
	["file"] = dir.."KILLDAWABBIT.mp3",
};

data["tank"] = {
	["text"] =		"* Aggro is mine! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " takes all the aggro.",
	["emote"] = "taunt",
	["file"] = dir.."tanksong.mp3",
};

data["playoffs"] = {
	["text"] =		"* PLAYOFFS!!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " exclaims PLAYOFFS!!!",
	["emote"] = "doubt",
	["file"] = dir.."playoffs.mp3",
};

data["bears"] = {
	["text"] =		"* THE BEARS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks the bears are who they are.",
	["emote"] = "rude",
	["file"] = dir.."thebears.mp3",
};

data["forty"] = {
	["text"] =		"* I'm forty. I'm not a kid! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " is forty. Their not a kid!",
	["emote"] = "point",
	["file"] = dir.."forty.mp3",
};

data["practice"] = {
	["text"] =		"* It's Practice! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " thinks you're talking bout practice.",
	["emote"] = "",
	["file"] = dir.."practice.mp3",
};

data["llama"] = {
	["text"] =		"* Here's a llama! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " sees a llama.",
	["emote"] = "",
	["file"] = dir.."llama.mp3",
};

data["whee"] = {
	["text"] =		"* Gonads and strife *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " grabs some gonads and strife.",
	["emote"] = "cheer",
	["file"] = dir.."whee.mp3",
};

data["turno"] = {
	["text"] =		"* NO SERA EN MI TURNO!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " wake ups.",
	["file"] = dir.."turno.mp3",
};

data["tupadre"] = {
	["text"] =		"* TU PADRE!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " te nombra.",
	["emote"] = "point",
	["file"] = dir.."tupadre.mp3",
};

data["trololodog"] = {
	["text"] =		"* TROLOLOLOLOLO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " trolololols.",
	["file"] = dir.."trololodog.mp3",
};

data["muero"] = {
	["text"] =		"* QUE ME MUERO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " it's getting killing.",
	["emote"] = "roar",
	["file"] = dir.."muero.mp3",
};

data["mentira"] = {
	["text"] =		"* ESO ES MENTIRA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " descubre tu embuste.",
	["emote"] = "anger",
	["file"] = dir.."mentira.mp3",
};

data["ladecima"] = {
	["text"] =		"* LA DECIMA!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " levanta la décima!",
	["emote"] = "roar",
	["file"] = dir.."ladecima.mp3",
};

data["juvita"] = {
	["text"] =		"* TOME JUVITA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " drinks juvita.",
	["emote"] = "sit",
	["file"] = dir.."juvita.mp3",
};

data["huele"] = {
	["text"] =		"* HUELE A POLE! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " te hace la pole.",
	["emote"] = "roar",
	["file"] = dir.."huelepole.mp3",
};

data["harder"] = {
	["text"] =		"* WORKING HARDER!. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " works harder.",
	["emote"] = "dance",
	["file"] = dir.."harder.mp3",
};

data["fuuuuck2"] = {
	["text"] =		"* FUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUCK! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " curses.",
	["emote"] = "roar",
	["file"] = dir.."fuuuuck2.mp3",
};

data["follon"] = {
	["text"] =		"* Se va abe... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " avisa.",
	["emote"] = "roar",
	["file"] = dir.."follon.mp3",
};

data["fuuuuck"] = {
	["text"] =		"* FUUUUUUUCK! FUUUUUUUUUUUUUUUUCK! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " curses.",
	["emote"] = "roar",
	["file"] = dir.."fuuuuck.mp3",
};

data["fckblizz"] = {
	["text"] =		"* FUCKING BLIZZARDDDD!. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " curses blizzard.",
	["emote"] = "roar",
	["file"] = dir.."fckblizz.mp3",
};

data["faster"] = {
	["text"] =		"* Fernando is faster than you! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " te arranca las pegatinas.",
	["emote"] = "lol",
	["file"] = dir.."faster.mp3",
};

data["dududu2"] = {
	["text"] =		"* DUDUDU! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives dududu.",
	["emote"] = "dance",
	["file"] = dir.."dududu2.mp3",
};

data["dududu"] = {
	["text"] =		"* DUDUDU. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " gives dududu.",
	["emote"] = "dance",
	["file"] = dir.."dududu.mp3",
};

data["10euros"] = {
	["text"] =		"* Que me des 10 euros! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "quiere sus 10 euros.",
	["emote"] = "roar",
	["file"] = dir.."10euros.mp3",
};

data["20flute"] = {
	["text"] = 		"* 20th Century Fox Theme! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "makes an opening",
	["emote"] = "roar",
	["file"] = dir.."20flute.mp3",
};

data["afregar"] = {
	["text"] = 		"* A fregar! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "te manda a fregar",
	["emote"] = "point",
	["file"] = dir.."afregar.mp3",
};

data["bailando"] = {
	["text"] = 		"* Seguimos bailando! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "se mueve al ritmo",
	["emote"] = "dance",
	["file"] = dir.."bailando.mp3",
};

data["backtraced"] = {
	["text"] =		"* Because I backtraced it!. *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " backtraced you.",
	["emote"] = "point",
	["file"] = dir.."backtraced.mp3",
};

data["chicogallina"] = {
	["text"] =		"* Gallina, chico gallina! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " piensa que eres un gallina.",
	["emote"] = "chicken",
	["file"] = dir.."chicogallina.mp3",
};

data["woo"] = {
	["text"] =		"* WOOOOOOOOOOOOOOOOOOO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " screams.",
	["emote"] = "agrees",
	["file"] = dir.."woo.mp3",
};

data["wombo"] = {
	["text"] =		"* WOMBO COMBO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does the wombo combo.",
	["emote"] = "flex",
	["file"] = dir.."wombo.mp3",
};

data["wombo2"] = {
	["text"] =		"* WOMBO COMBO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does the wombo combo.",
	["emote"] = "flex",
	["file"] = dir.."wombo2.mp3",
};

data["wombo3"] = {
	["text"] =		"* WOMBO COMBO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does the wombo combo.",
	["emote"] = "flex",
	["file"] = dir.."wombo3.mp3",
};

data["villarato"] = {
	["text"] =		"* VILLARATO VILLARATO!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " denuncia el villarato.",
	["emote"] = "roar",
	["file"] = dir.."villarato.mp3",
};

data["sanganchao"] = {
	["text"] =		"* SAN GANCHAO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se queda en la puzolana.",
	["emote"] = "cry",
	["file"] = dir.."sanganchao.mp3",
};

data["russel"] = {
	["text"] =		"* LET'S DO THE RUSSEL COIGHT! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " does the russel coight.",
	["emote"] = "dance",
	["file"] = dir.."russel.mp3",
};

data["repu"] = {
	["text"] =		"* TARARA...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " roba el badulaque.",
	["emote"] = "dance",
	["file"] = dir.."republicans.mp3",
};

data["repu2"] = {
	["text"] =		"* TARARARA...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " roba el badulaque.",
	["emote"] = "dance",
	["file"] = dir.."republicans2.mp3",
};

data["platano"] = {
	["text"] =		"* CORRE PLATANO!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " anima a su platano.",
	["emote"] = "cheer",
	["file"] = dir.."platano.mp3",
};

data["pero"] = {
	["text"] =		"* PERO QUE ****! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se sorprende.",
	["emote"] = "point",
	["file"] = dir.."pero.mp3",
};

data["misojos"] = {
	["text"] =		"* MIS OJOS! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se queda sin ojos.",
	["emote"] = "cry",
	["file"] = dir.."misojos.mp3",
};

data["mago"] = {
	["text"] =		"* LO HIZO UN MAGO *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " explica como sucedio,",
	["emote"] = "point",
	["file"] = dir.."mago.mp3",
};

data["loki"] = {
	["text"] =		"* WIS...YOSTIFAAAI...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " canta.",
	["emote"] = "dance",
	["file"] = dir.."loki.mp3",
};

data["loki2"] = {
	["text"] =		"* URAPAN MEXICAN SON...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " canta.",
	["emote"] = "dance",
	["file"] = dir.."loki2.mp3",
};

data["loki3"] = {
	["text"] =		"* URAPAN MEXICAN LOKI! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " canta.",
	["emote"] = "dance",
	["file"] = dir.."loki3.mp3",
};

data["eso"] = {
	["text"] =		"* PERO COMO PUEDES DECIR ESO! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se indigna.",
	["emote"] = "roar",
	["file"] = dir.."eso.mp3",
};

data["efectivamente"] = {
	["text"] =		"* EFECTIVAMENTE...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " desvela el misterio.",
	["emote"] = "nod",
	["file"] = dir.."efectivamante.mp3",
};

data["devolver"] = {
	["text"] =		"* DEVOLVERLE QUE? *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " te choricea.",
	["emote"] = "nod",
	["file"] = dir.."devolver.mp3",
};

data["compa"] = {
	["text"] =		"* ANDA CALIENTE EL CARTEL...! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " controla el mercado.",
	["emote"] = "dance",
	["file"] = dir.."compa.mp3",
};

data["barquito"] = {
	["text"] =		"* UN BAAARQUITO.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " its gonna die.",
	["emote"] = "dance",
	["file"] = dir.."barquito.mp3",
};
data["aprenguin"] = {
	["text"] =		"* QUE N'APRENGUIN!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " enseña cómo se ficha.",
	["emote"] = "point",
	["file"] = dir.."aprenguin.mp3",
};
data["desmientemelo"] = {
	["text"] =		"* SINO, DESMIENTEMELO!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " da la primicia.",
	["emote"] = "point",
	["file"] = dir.."desmientemelo.mp3",
};
data["batman"] = {
	["text"] =		"* NANANANANANANA!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " invoca a Batman.",
	["emote"] = "dance",
	["file"] = dir.."batman.mp3",
};
data["batman2"] = {
	["text"] =		"* NARANANARANA NA!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " transiciona.",
	["emote"] = "bye",
	["file"] = dir.."batman2.mp3",
};
data["allahu"] = {
	["text"] =		"* ALLAHU AKBAAAAAAAR!!!!!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se inmola.",
	["emote"] = "roar",
	["file"] = dir.."allahu.mp3",
};
data["decima2"] = {
	["text"] =		"* YA ESTA AQUI!!!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " ve la decima.",
	["emote"] = "cheer",
	["file"] = dir.."decima2.mp3",
};
data["halamadrid"] = {
	["text"] =		"* HALA MADRID!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se prepara para el loot.",
	["emote"] = "dance",
	["file"] = dir.."halamadrid.mp3",
};
data["tsu"] = {
	["text"] =		"* TSUUUUUUUUUUUUUUUU!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " celebra la victoria.",
	["emote"] = "roar",
	["file"] = dir.."uuh.mp3",
};
data["violador"] = {
	["text"] =		"* TEMASOOO!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se une a la lucha.",
	["emote"] = "dance",
	["file"] = dir.."elvioladorerestufull.mp3",
};
data["erestu"] = {
	["text"] =		"* Eres tuu!.... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se une a la lucha.",
	["emote"] = "roar",
	["file"] = dir.."erestu.mp3",
};
data["siuuu"] = {
	["text"] =		"* Muchas grasias afision... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " SIUU",
	["emote"] = "cheer",
	["file"] = dir.."siuuu.mp3",
};
data["minegro"] = {
	["text"] =		"* De quien fue la culpa?... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " no lo se",
	["emote"] = "dance",
	["file"] = dir.."minegro.mp3",
};
data["lostios"] = {
	["text"] =		"* DONDE ESTAN LOS TIOH... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " en el chiringuito",
	["emote"] = "roar",
	["file"] = dir.."lostioh.mp3",
};
data["wohoo"] = {
	["text"] =		"* WOHOOOOO *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " yo reparar",
	["emote"] = "roar",
	["file"] = dir.."wohoo.mp3",
};
data["hehey"] = {
	["text"] =		"* HE HEEEEEEY *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " HE HEEEEEY",
	["emote"] = "cheer",
	["file"] = dir.."hehey.wav",
};
data["estefania1"] = {
	["text"] =		"* ESTEFANIAAAAAAAAAA *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " corre desesperadamente",
	["emote"] = "roar",
	["file"] = dir.."estefania1.wav",
};
data["estefania2"] = {
	["text"] =		"* ESTEFANIAAAAAAAAAA!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " corre desesperadamente",
	["emote"] = "roar",
	["file"] = dir.."estefania2.wav",
};
data["ss3"] = {
	["text"] =		"* You're gonna love this... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "roar",
	["file"] = dir.."ss3.mp3",
};
data["lowrider"] = {
	["text"] =		"* ... *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "shrug",
	["file"] = dir.."lowrider.mp3",
};
data["itsfriday"] = {
	["text"] =		"* ITS FRIDAY THEN, ITS SATURDAY, SUNDAY! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."itsfriday.mp3",
};
data["monica"] = {
	["text"] =		"* Noooo Monicaaaa!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "roar",
	["file"] = dir.."nooomonica.mp3",
};
data["fase1"] = {
	["text"] =		"* Fase 1 Completada!!! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "roar",
	["file"] = dir.."fase1.mp3",
};
data["domingueros"] = {
	["text"] =		"* Parecemos domingueros *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "roar",
	["file"] = dir.."domingueros.mp3",
};
data["coffindance"] = {
	["text"] =		"* F *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."coffindance.wav",
};
data["warrior"] = {
	["text"] =		"* Fight like a WARRIOR *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "roar",
	["file"] = dir.."warrior.mp3",
};
data["tururu"] = {
	["text"] =		"* Turu ru tu tu *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."tururu.wav",
};
data["pegao"] = {
	["text"] =		"* ...Y yo la invite a bailar  *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."pegao.wav",
};
data["involucrao"] = {
	["text"] =		"* ...involucrao contigo hasta el fin  *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."involucrao.wav",
};
data["memiro"] = {
	["text"] =		"* Me miro y la mire  *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = "",
	["emote"] = "dance",
	["file"] = dir.."memiro.wav",
};

-- Sonidos añadidos (sonidos dc)
data["gatoRisa"] = {
	["text"] =		"* gatoRisa *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."gatoRisa.mp3",
};
data["ranarisa"] = {
	["text"] =		"* ranarisa *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."ranarisa.mp3",
};
data["gondor"] = {
	["text"] =		"* gondor *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."gondor.mp3",
};
data["hayuno"] = {
	["text"] =		"* hayuno *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."hayuno.mp3",
};
data["lohtioh"] = {
	["text"] =		"* lohtioh *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."lohtioh.mp3",
};
data["orcosLOTR"] = {
	["text"] =		"* orcosLOTR *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."orcosLOTR.mp3",
};
data["pajaro"] = {
	["text"] =		"* pajaro *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."pajaro.mp3",
};
data["tension"] = {
	["text"] =		"* tension *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."tension.mp3",
};
data["tevoymata"] = {
	["text"] =		"* tevoymata *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."tevoymata.mp3",
};
data["toma"] = {
	["text"] =		"* toma *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["file"] = dir.."toma.mp3",
};
data["payaso"] = {
	["text"] =		"* Se rie como un payaso loco! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " se rie como un payaso loco.",
	["emote"] = "laugh",
	["file"] = dir.."payaso.wav",
};
data["peru"] = {
	["text"] =		"* ALERTA! ALERTA PERU! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " da la alerta peruana!",
	["emote"] = "gasp",
	["file"] = dir.."peru.mp3",
};
data["max"] = {
	["text"] =		"* Tu tu tu du, MAX VERSTAPPEN! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " adelanta a todos como Max Verstappen.",
	["emote"] = "cheer",
	["file"] = dir.."max.mp3",
};
data["cena"] = {
	["text"] =		"* AND HIS NAME IS JOHN CENA! *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " invoca a John Cena!",
	["emote"] = "flex",
	["file"] = dir.."cena.mp3",
};
