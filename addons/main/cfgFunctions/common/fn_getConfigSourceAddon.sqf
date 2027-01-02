#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Returns addon name and image of given config.
 *
 * Arguments:
 * 0: Config to be checked <CONFIG>
 *
 * Return Value:
 * Array in format: <ARRAY>
 * Addon class <0: STRING>
 * Addon name <1: STRING>
 * Addon image/icon <2: STRING>
 * In case of not addon (vanilla) an empty array is returned
 *
 * Public: Yes
 */

params [["_config", configNull]];

// Get the DLC, make sure it's a DLC and was not modified by a mod (CBA, ACE)
private _sourceConfigs = configSourceAddonList _config;

// Exit if there are no source addons
if (_sourceConfigs isEqualTo []) exitWith {[]};

private _mods = configSourceModList (configFile >> "CfgPatches" >> _sourceConfigs # 0);

// Exit if there are no mods
if (_mods isEqualTo []) exitWith {[]};

private _addonClass = _mods # 0;

// Exit if class name is empty (Vanilla Arma 3)
if (_addonClass == "") exitWith {[]};

// Return class, name and image of the addon
[_addonClass, modParams [_addonClass, ["name"]] # 0, modParams [_addonClass, ["logoSmall"]] # 0]
