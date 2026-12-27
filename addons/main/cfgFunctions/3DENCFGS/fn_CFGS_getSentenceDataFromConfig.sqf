#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the CfgSentences Browser GUI. Returns all data relevant for a sentence.
 *
 * Arguments:
 * 0: Config path as string. Saved in tvData <STRING>
 *
 * Return Value:
 * [<readableConfigPath>,<bikbPath>,<topic>,<sentence>,<soundPath>] <ARRAY>
 *
 * Public: No
 */

params ["_configStr"];

private _config = [_configStr, configNull] call BIS_fnc_configPath;
private _configArray = _configStr call BIS_fnc_configPath;
private _topic = _configArray select 3;
private _sentence = _configArray select 5;

private _configTopic = _configArray select [0, 4];
private _bikbPath = getText (([_configTopic, configNull] call BIS_fnc_configPath) >> "file");

private _soundPath = (getArray (_config >> "speech") select 0) select [1]; // Trim leadeing / to make it work with playSound3D
private _readableConfigPath = _configArray joinString " >> ";

[_readableConfigPath, _bikbPath, _topic, _sentence, _soundPath]
