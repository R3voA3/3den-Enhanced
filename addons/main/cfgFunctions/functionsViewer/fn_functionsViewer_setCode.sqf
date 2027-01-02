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

private _syntaxData = ["SQF"] call ENH_fnc_getSyntaxHighlightingData;

_ctrlCode ctrlWebBrowserAction
[
    "ExecJS",
    format ["setSyntaxData(decodeBase64('%1')); setCode(decodeBase64('%2'))",
    _ctrlCode ctrlWebBrowserAction ["ToBase64", toJSON _syntaxData],
    _ctrlCode ctrlWebBrowserAction ["ToBase64", _text]
    ]
];
