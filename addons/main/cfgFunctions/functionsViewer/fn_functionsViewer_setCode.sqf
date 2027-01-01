#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sets the source text in the Functions Viewer WebBrowser editor.

    Parameter(s):
    0: STRING - Source text

    Returns:
    -
*/

disableSerialization;
params ["_text"];

private _display = uiNamespace getVariable ["ENH_Display_FunctionsViewer", displayNull];
private _ctrlCode = CTRL(IDC_FUNCTIONSVIEWER_CODE);
uiNamespace setVariable ["ENH_FunctionsViewer_SourceText", _text];

if (isNull _ctrlCode) exitWith {};

private _base64 = _ctrlCode ctrlWebBrowserAction ["ToBase64", _text];
_ctrlCode ctrlWebBrowserAction ["ExecJS", format ["setCode(decodeBase64('%1'))", _base64]];
