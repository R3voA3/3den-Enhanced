#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the SPR attribute. Called when attribute is saved.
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

[
    lbCurSel (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00),
    sliderPosition (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01),
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_03),
    cbChecked (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_04),
    ctrlText (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_05 controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01)
]
