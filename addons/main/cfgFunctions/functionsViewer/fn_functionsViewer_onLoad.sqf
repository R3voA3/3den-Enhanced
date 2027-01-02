#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_FunctionViewer GUI. Called on load.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

disableSerialization;
params ["_display"];

uiNamespace setVariable ["ENH_Display_FunctionsViewer", _display];

ENH_FunctionsData = call ENH_fnc_functionsViewer_getFunctionsData;

CTRL(IDC_FUNCTIONSVIEWER_LIST) ctrlAddEventHandler ["TreeSelChanged", ENH_fnc_functionsViewer_onTreeSelChanged];
CTRL(IDC_FUNCTIONSVIEWER_CODE) ctrlAddEventHandler ["PageLoaded",
{
    params ["_ctrlCode"];

    _ctrlCode ctrlWebBrowserAction
    [
        "ExecJS",
        format
        [
            "setFontSize(%1)",
            profileNamespace getVariable ["ENH_FunctionsViewer_FontSize", 18]
        ]
    ];

    [
        uiNamespace getVariable ["ENH_FunctionsViewer_SourceText", ""]
    ] call ENH_fnc_functionsViewer_setCode;
}];

_display displayAddEventHandler ["KeyDown", // Focus Search
{
    params ["_display", "_key", "_shift", "_ctrl"];
    if (_key isEqualTo DIK_F && _ctrl && !_shift) then
    {
        ctrlSetFocus CTRL(IDC_FUNCTIONSVIEWER_SEARCH);
    };
    if (_key isEqualTo DIK_F && _ctrl && _shift) then
    {
        ctrlSetFocus CTRL(IDC_FUNCTIONSVIEWER_SEARCHCODE);
    };
}];

call ENH_fnc_functionsViewer_fillCtrlTV;

[CTRL(IDC_FUNCTIONSVIEWER_SEARCH), CTRL(IDC_FUNCTIONSVIEWER_BUTTONSEARCH)] call ENH_fnc_initSearchControls;
