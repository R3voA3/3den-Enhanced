#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the map indicators attribute. Called when the attribute is saved.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 *
 * Return Value:
 * Array with booleans, attribute value <ARRAY>
 *
 * Public: No
 */

params ["_ctrlGroup"];

[
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00),
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01),
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_02),
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_03)
]
