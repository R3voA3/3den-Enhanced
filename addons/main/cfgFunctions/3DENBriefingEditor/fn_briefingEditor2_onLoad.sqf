#include "\x\enh\addons\main\script_component.hpp"

disableSerialization;

params ["_display"];

private _ctrlBrowser = _display displayCtrl IDC_BRIEFINGEDITOR2_BROWSER;

_ctrlBrowser ctrlAddEventHandler ["PageLoaded",
{
    params ["_ctrlBrowser"];
    [_ctrlBrowser, "SQF", "setSyntaxData"] call ENH_fnc_briefingEditor2_sendSyntaxData;
    [_ctrlBrowser, "StructuredText", "setStructuredTextSyntaxData"] call ENH_fnc_briefingEditor2_sendSyntaxData;
    [_ctrlBrowser] call ENH_fnc_briefingEditor2_sendMarkers;
    [_ctrlBrowser] call ENH_fnc_briefingEditor2_sendTemplates;
}];

_ctrlBrowser ctrlAddEventHandler ["JSDialog",
{
    _this call ENH_fnc_briefingEditor2_handleJSDialog;
}];

[_ctrlBrowser] spawn
{
    params ["_ctrlBrowser"];
    uiSleep 1;
    [_ctrlBrowser] call ENH_fnc_briefingEditor2_sendMarkers;
};
