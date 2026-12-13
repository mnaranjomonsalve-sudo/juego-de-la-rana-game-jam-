#region Creditos

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _texto = 

"Made by Mart_nme\n\n" + 

"CREDITOS\n\n" +

"CHARACTER\n" +
"Froggo! - Duckhive\n" +
"Modified for Rana al 11\n" +
"https://duckhive.itch.io/froggo\n\n" +

"SOUND EFFECTS\n" +
"Frog Ribbit - Jerimee (CC0 1.0)\n" +
"https://freesound.org/people/Jerimee/sounds/527528/\n\n" +

"Free Retro Game SFX Pack - ArslanEren-Dev (CC0 1.0)\n" +
"Made with Pixemith\n" +
"https://arslaneren-dev.itch.io/free-retro-game-sfx-pack\n\n" +

"Bee Buzz - plinkfx / Maximilian Feix (CC0 1.0)\n" +
"https://pixelfx.io/sfx/bee-buzz/\n\n" +

"Bitcade Free SFX Pack Vol. 1 - Schniersky / Bitcade (CC0 1.0)\n" +
"https://schniersky.itch.io/bitcade-free-sfx-pack\n\n" +

"MUSIC\n" +
"Overworld - Bitcade Free Music Pack Vol. 1\n" +
"Music: Bitcade Audio - https://schniersky.itch.io/bitcade (CC BY 4.0)\n\n" +

"02-level-up - bobkingg (CC0 1.0)\n" +
"Chiptune Victory Jingles\n" +
"https://bobkingg.itch.io/chiptune-victory-jingles-8-bit-fanfares-win-stingers";

var _x_centro = display_get_gui_width() / 2
var _y_centro = display_get_gui_height() / 2

draw_text(_x_centro, _y_centro, _texto);

#endregion