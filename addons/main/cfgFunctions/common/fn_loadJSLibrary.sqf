#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Loads the shared JavaScript library into a WebBrowser control.

    Parameter(s):
    0: CONTROL - WebBrowser control

    Returns:
    -
*/

disableSerialization;
params ["_ctrlBrowser"];

_ctrlBrowser ctrlWebBrowserAction ["ExecJS", loadFile "\x\enh\addons\main\GUI\JSLibrary.js"];
