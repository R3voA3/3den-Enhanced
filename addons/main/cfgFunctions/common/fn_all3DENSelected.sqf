#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Puts all selected Eden entities into one array for easy access.
 *
 * Arguments:
 * 0: Array of strings. Entity types to return. For possible values see https:// community.bistudio.com/wiki/get3DENSelected <ARRAY>
 * Default: ["Object", "Group", "Trigger", "Logic", "Waypoint", "Marker"]
 *
 * Return Value:
 * List of selected entities <ARRAY>
 *
 * Example:
 * [] call ENH_fnc_all3DENSelected; // Returns all selected entities no matter what type
 *
 * Public: Yes
 */

params [["_whiteList", ["Object", "Group", "Trigger", "Logic", "Waypoint", "Marker"]]];

private _return = [];

{
    _return append (get3DENSelected _x);
} forEach _whiteList;

_return
