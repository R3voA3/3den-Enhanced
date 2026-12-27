#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the map indicators attribute. Called when attribute is loaded.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 * 1: Array with booleans, attribute value <ARRAY>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_ctrlGroup", "_value"];
_value params ["_hideFriendly", "_hideEnemy", "_hideMines", "_hidePing"];

(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00) cbSetChecked _hideFriendly;
(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_01) cbSetChecked _hideEnemy;
(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_02) cbSetChecked _hideMines;
(_ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_03) cbSetChecked _hidePing;
