#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Moves selected entities into selected layer.
 *
 * Arguments:
 * 0: Button control <CONTROL>
 *
 * Return Value:
 * True if the entities were moved, false if no layer was selected <BOOLEAN>
 *
 * Public: No
 */

params ["_ctrlButton"];

private _ctrlTV = ctrlParent _ctrlButton displayCtrl IDC_MOVETOLAYER_TREE;

if (tvCurSel _ctrlTV isEqualTo []) exitWith {false};

private _layerID = _ctrlTV tvValue (tvCurSel _ctrlTV);

collect3DENHistory
{
    {
        _x set3DENLayer _layerID;
    } forEach ([["Object", "Group", "Trigger", "Logic", "Waypoint", "Marker", "Comment"]] call ENH_fnc_all3DENSelected);
};

["ENH_actionPerformed"] call BIS_fnc_3DENNotification;

true
