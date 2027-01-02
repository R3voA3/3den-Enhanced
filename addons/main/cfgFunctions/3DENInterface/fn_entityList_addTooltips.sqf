#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Loops through the asset browser and adds the item text as tooltip
 * to prevent long texts from being cut off. Function is recursive.
 *
 * Arguments:
 * ARRAY: Path of current tree view item
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params [["_path", []]];

if !(_path isEqualType []) then {_path = []};

private _ctrlTV = findDisplay IDD_DISPLAY3DEN displayCtrl IDC_DISPLAY3DEN_EDIT;

for "_i" from 0 to (_ctrlTV tvCount _path) - 1 do
{
    private _currentPath = _path + [_i];
    _ctrlTV tvSetTooltip [_currentPath, _ctrlTV tvText _currentPath];
    [_currentPath] call ENH_fnc_entityList_addTooltips;
};
