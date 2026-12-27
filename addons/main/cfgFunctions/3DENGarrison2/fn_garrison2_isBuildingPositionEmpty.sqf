#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Checks if provided building position is already taken by any 3DEN entity of type object
 *
 * Arguments:
 * 0: Building position <ARRAY>
 *
 * Return Value:
 * True when empty, false otherwise <BOOLEAN>
 *
 * Public: No
 */

params [["_buildingPosition", [0, 0, 0]]];

all3DENEntities params ["_all3DENObjects"];

_all3DENObjects = _all3DENObjects - [findDisplay IDD_DISPLAY3DEN getVariable ["ENH_CurrentBuilding", objNull]];

_all3DENObjects inAreaArrayIndexes
[
    _buildingPosition,
    0.5,
    0.5,
    0,
    false,
    2,
    false
] isEqualTo []
