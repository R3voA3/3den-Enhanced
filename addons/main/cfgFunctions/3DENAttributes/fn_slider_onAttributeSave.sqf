#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by simple slider attributes. Called when the attribute is saved.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 *
 * Return Value:
 * Attribute value <NUMBER>
 *
 * Public: No
 */

params ["_ctrlGroup"];

sliderPosition (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00)
