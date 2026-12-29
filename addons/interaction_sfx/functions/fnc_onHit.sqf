#include "\x\swift\addons\interaction_sfx\script_component.hpp"
// one HitPart call can hold several entries, look for a direct one that hit the head
private _index = _this findIf {(_x # 10) && {(_x # 5) findIf {toLowerANSI _x == "head"} >= 0}};
if (_index < 0) exitWith {};
private _target = (_this # _index) # 0;
if (headgear _target == "") exitWith {};
// headgear without HitpointsProtectionInfo (caps, hats) returns 0
private _helmProtection = getNumber (configFile >> "CfgWeapons" >> headgear _target >> "ItemInfo" >> "HitpointsProtectionInfo" >> "Head" >> "armor");
if (_helmProtection < 2) exitWith {};
[QGVAR(playSound), [_target, selectRandom GVAR(helmet_hit), 90, 9, "Head"]] call CBA_fnc_globalEvent;
