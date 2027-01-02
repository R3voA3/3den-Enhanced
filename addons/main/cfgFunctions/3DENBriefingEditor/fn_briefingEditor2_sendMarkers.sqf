#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sends scenario markers to the Briefing Editor WebBrowser control.

    Parameter(s):
    0: CONTROL - WebBrowser control

    Returns:
    -
*/

disableSerialization;
params ["_ctrlBrowser"];

private _markers = (all3DENEntities # 5) apply
{
    private _markerName = (_x get3DENAttribute "markerName") param [0, ""];
    private _markerText = (_x get3DENAttribute "text") param [0, ""];
    private _markerType = (_x get3DENAttribute "itemClass") param [0, ""];
    private _markerIcon = getText (configFile >> "CfgMarkers" >> _markerType >> "icon");

    if (_markerText == "") then
    {
        _markerText = _markerName;
    };

    [_markerName, _markerText, _markerIcon]
};

if (_markers isEqualTo []) exitWith {};

_ctrlBrowser ctrlWebBrowserAction
[
    "ExecJS",
    format ["window.setScenarioMarkers(decodeBase64('%1'))",
    _ctrlBrowser ctrlWebBrowserAction ["ToBase64", toJSON _markers]]
];
