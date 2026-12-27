#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: 3den Enhanced
 * Gets a module's synchronization children from its module description
 * config when available, falling back to the module config itself.
 *
 * Arguments:
 * 0: Module config <CONFIG>
 *
 * Return Value:
 * Synchronization child class names <ARRAY>
 *
 * Public: No
 */

params ["_parentConfig"];

private _cfgModuleDescription = _parentConfig >> "ModuleDescription";

if (isClass _cfgModuleDescription) exitWith
{
    getArray (_cfgModuleDescription >> "sync")
};

getArray (_parentConfig >> "sync")
