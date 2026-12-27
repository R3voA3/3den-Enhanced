#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Removes an entry from the listbox
 *
 * Arguments:
 * 0: Button control <CONTROL>
 *
 * Return Value:
 * True if the entry was removed, false if no entry was selected <BOOLEAN>
 *
 * Public: No
 */

params ["_ctrlButton"];

private _ctrlGroup = ctrlParentControlsGroup _ctrlButton;
private _ctrlListbox = _ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00;

private _index = lbCurSel _ctrlListbox;

if (_index == -1) exitWith {false};

_ctrlListbox lbDelete _index;
// _ctrlListbox lbSetCurSel 0;

true
