#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Adds an entry to the listbox
 *
 * Arguments:
 * 0: Button control <CONTROL>
 *
 * Return Value:
 * True if the entry was added, false if the input was empty <BOOLEAN>
 *
 * Public: No
 */

params ["_ctrlButton"];

private _ctrlGroup = ctrlParentControlsGroup _ctrlButton;
private _ctrlListbox = _ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00;
private _ctrlEdit = _ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01;
private _value = ctrlText _ctrlEdit;

if (_value == "") exitWith {false};

_value splitString " ,;" apply
{
    _ctrlListbox lbAdd _x;
};

_ctrlEdit ctrlSetText "";

true
