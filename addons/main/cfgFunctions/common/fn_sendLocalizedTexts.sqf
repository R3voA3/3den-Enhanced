#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sends localized text to a WebBrowser control.

    Parameter(s):
    0: CONTROL - WebBrowser control
    1: ARRAY - Stringtable keys

    Returns:
    -
*/

disableSerialization;
params ["_ctrlBrowser", "_keys"];

private _localizedTexts = createHashMap;
{
    _localizedTexts set [_x, localize _x];
} forEach _keys;

_ctrlBrowser ctrlWebBrowserAction
[
    "ExecJS",
    format ["window.setLocalizedTexts(decodeBase64('%1'))",
    _ctrlBrowser ctrlWebBrowserAction ["ToBase64", toJSON _localizedTexts]]
];
