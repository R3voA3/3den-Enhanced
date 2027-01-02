#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Saves attribute value from listbox into an array.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 *
 * Return Value:
 * Attribute value <ARRAY>
 *
 * Public: No
 */

params ["_ctrlGroup"];

private _ctrlListbox = _ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00;

private _value = [];

for "_i" from 0 to (lbSize _ctrlListbox - 1) do
{
    _value append [(_ctrlListbox lbText _i)];
};

_value
