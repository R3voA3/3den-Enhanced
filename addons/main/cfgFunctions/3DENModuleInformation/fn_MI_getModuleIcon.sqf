#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Tries every possible way to get the correct module icon.
 *
 * Arguments:
 * 0: Config path to module <CONFIG>
 *
 * Return Value:
 * Icon path <STRING>
 *
 * Public: No
 */

params ["_cfgModule"];
private _configName = configName _cfgModule;
private _cfgVehicles = configFile >> "CfgVehicles";
private _icon = "";

call
{
    // Get it from vehicle class
    if (isClass (_cfgVehicles >> _configName)) exitWith
    {
        _icon = getText (configFile >> "CfgVehicles" >> _configName >> "icon");
    };

    // Get it from vehicle class that is defined in module config
    if (_icon == "" && {getText (_cfgModule >> "vehicle") != ""}) exitWith
    {
        _icon = getText (_cfgVehicles >> (getText (_cfgModule >> "vehicle")) >> "icon");
    };

    // Get it from module config
    if (_icon == "") exitWith
    {
        _icon = getText (_cfgModule >> "icon");
    };
};

// Check if we have a file or need to convert it
if (_icon != "" && {!fileExists _icon}) then
{
    _icon = getText (configFile >> "CfgVehicleIcons" >> _icon);
};

// Last resort, if it's not a file we hardcode it
if (!fileExists _icon) then
{
    _icon = switch (_configName) do
    {
        case "TriggerUnlock";
        case "TriggerLock";
        case "TriggerArea": {"a3\3den\data\displays\display3den\panelright\modetriggers_ca.paa"};
        default {"a3\weapons_f\data\placeholder_co.paa"};
    };
};

_icon
