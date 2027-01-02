#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sends syntax highlighting data to the Briefing Editor WebBrowser control.

    Parameter(s):
    0: CONTROL - WebBrowser control
    1: STRING - Syntax type
    2: STRING - JavaScript function name

    Returns:
    -
*/

disableSerialization;
params ["_ctrlBrowser", "_syntaxType", "_functionName"];

private _syntaxData = [_syntaxType] call ENH_fnc_getSyntaxHighlightingData;
_ctrlBrowser ctrlWebBrowserAction
[
    "ExecJS",
    format ["window.%1(decodeBase64('%2'))",
    _functionName,
    _ctrlBrowser ctrlWebBrowserAction ["ToBase64", toJSON _syntaxData]]
];
