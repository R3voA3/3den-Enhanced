#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_VariableViewer GUI. Called when a different namespace was selected.
 *
 * Arguments:
 * 0: ComboBox control <CONTROL>
 * 1: Selected index <NUMBER>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["", "_index"];

uiNamespace setVariable
[
    "ENH_VariableViewer_LastNamespace",
    (uiNamespace getVariable
    [
        "ENH_VariableViewer_Namespaces",
        ["missionNamespace"]
    ]) param [_index, "missionNamespace", ["", objNull, locationNull, grpNull]]
];

[] call ENH_fnc_variableViewer_fillLNB;
