#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Handles placing of entities in building if all conditions are met.
 *
 * Arguments:
 * 0: Eden Editor display <DISPLAY>
 * 1: Mouse button ID <NUMBER>
 *
 * Return Value:
 * True on success, false if left mouse button was not pressed <BOOLEAN OR NOTHING>
 *
 * Public: No
 */

params ["_display3DEN", "_button"];

// Only left mouse button counts
if (_button != 0) exitWith {false};

private _display3DEN = findDisplay IDD_DISPLAY3DEN;
private _cursorInBuilding = _display3DEN getVariable ["ENH_CursorInBuilding", false];
private _building = _display3DEN getVariable ["ENH_CurrentBuilding", objNull];

if (_cursorInBuilding) then
{
    private _ID = addMissionEventHandler ["EachFrame",
    {
        _thisArgs params ["_frame", "_building"];

        // Placement needs to happen next frame
        // otherwise onEntityDragged will happen after it
        // and place units incorrectly
        if (diag_frameNo >= _frame + 1) then
        {
            removeMissionEventHandler [_thisEvent, _thisEventHandler];

           [_building] call ENH_fnc_garrison2_fillBuildingPositions;
        };
    },
        [diag_frameNo, _building]
    ];

    findDisplay IDD_DISPLAY3DEN setVariable ["ENH_EachFrameID", _ID];
};

[0] call ENH_fnc_garrison2_exit;

true
