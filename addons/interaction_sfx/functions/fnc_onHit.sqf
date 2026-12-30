#include "\x\swift\addons\interaction_sfx\script_component.hpp"
// one HitPart call can hold several entries, look for a direct one that hit the head
private _index = _this findIf {(_x # 10) && {(_x # 5) findIf {toLowerANSI _x == "head"} >= 0}};
if (_index < 0) exitWith {};
private _target = (_this # _index) # 0;
if (headgear _target == "") exitWith {};
// headgear without HitpointsProtectionInfo (caps, hats) returns 0
private _helmProtection = getNumber (configFile >> "CfgWeapons" >> headgear _target >> "ItemInfo" >> "HitpointsProtectionInfo" >> "Head" >> "armor");
if (_helmProtection < 2) exitWith {};
// a bullet can trigger HitPart more than once (penetration) and shotguns hit with several pellets, only ping once per shot
// 0.05 s is shorter than the gap between shots at 1000 rpm, so automatic fire still pings for every hit
if (diag_tickTime - (_target getVariable [QGVAR(lastHelmetHit), -1]) < 0.05) exitWith {};
_target setVariable [QGVAR(lastHelmetHit), diag_tickTime];
[QGVAR(playSound), [_target, selectRandom GVAR(helmet_hit), 90, 9, "Head"]] call CBA_fnc_globalEvent;
