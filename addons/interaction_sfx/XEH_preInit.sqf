#include "script_component.hpp"
#include "XEH_PREP.hpp"

GVAR(ENABLE) = true;
GVAR(IRONSIGHTS_ENABLE) = true;
GVAR(fallsounds) = ["body_fall_01_wave","body_fall_02_wave","body_fall_03_wave","body_fall_04_wave"];
GVAR(suffcationSounds) = ["suffocation_1","suffocation_2","suffocation_3","suffocation_4","suffocation_5","suffocation_6"];
GVAR(deathSounds) = ["death_1","death_2","death_3","death_4","death_5","death_6","death_7","death_8","death_9","death_10"];
GVAR(stealthDeathSounds) = ["stealh_scream1","stealh_scream2","stealh_scream3","stealh_scream4","stealh_scream5","stealh_scream6","stealh_scream7","stealh_scream8","stealh_scream9"];
GVAR(deathSounds_inside) = ["death_Inside_building_1","death_Inside_building_2","death_Inside_building_3","death_Inside_building_4"];
GVAR(helmet_hit) = ["bullet_impact_helmet_01_wave","bullet_impact_helmet_02_wave","bullet_impact_helmet_03_wave"];



[QGVAR(playSound), FUNC(playSound)] call CBA_fnc_addEventHandler;
["cameraView", FUNC(onScope)] call CBA_fnc_addPlayerEventHandler;

[QGVAR(ENABLE), "CHECKBOX", ["Enable death and hit sounds", ""], ["SwiftSFX", "Sounds"], true] call CBA_fnc_addSetting;
[QGVAR(IRONSIGHTS_ENABLE), "CHECKBOX", ["Enable ironsight sounds", ""], ["SwiftSFX", "Sounds"], true] call CBA_fnc_addSetting;
[QGVAR(INSIDE_ENABLE), "CHECKBOX", ["Use indoor death sounds", "Units killed under a building roof use the indoor death sounds"], ["SwiftSFX", "Sounds"], true, 1] call CBA_fnc_addSetting;
