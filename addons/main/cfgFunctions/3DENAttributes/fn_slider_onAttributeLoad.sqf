#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by simple slider attributes. Called when attribute is loaded.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 * 1: Attribute value <NUMBER>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_ctrlGroup", "_value"];

[(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00), (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01), "x"] call BIS_fnc_initSliderValue;
[(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00), (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01), "x", _value] call BIS_fnc_initSliderValue;
