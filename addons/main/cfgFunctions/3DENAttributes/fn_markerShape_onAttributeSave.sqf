#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the marker shape attribute. Called when attribute is saved.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 *
 * Return Value:
 * Attribute value <STRING>
 *
 * Public: No
 */

params ["_ctrlGroup"];

CUSTOM_MARKER_SHAPES select lbCurSel (_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00);
