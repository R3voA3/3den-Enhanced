#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sends saved Briefing Editor templates to the WebBrowser control.

    Parameter(s):
    0: CONTROL - WebBrowser control

    Returns:
    -
*/

disableSerialization;
params ["_ctrlBrowser"];

private _templates = profileNamespace getVariable ["ENH_BriefingEditor_Templates", []];
private _templatesForWeb = _templates apply
{
    private _title = _x param [0, ""];
    private _text = _x param [1, ""];
    private _subject = _x param [2, "Diary"];
    private _showTitle = true;
    private _created = systemTime;

    if (count _x >= 5) then
    {
        if (_x # 3 isEqualType true) then
        {
            _showTitle = _x # 3;
            _created = _x # 4;
        } else {
            _created = _x # 3;
            _showTitle = _x # 4;
        };

        if (_showTitle isEqualType "") then
        {
            _showTitle = _showTitle == "true";
        };
    };

    [_title, _text, _subject, _showTitle, _created]
};

_ctrlBrowser ctrlWebBrowserAction
[
    "ExecJS",
    format ["window.setStoredTemplates(%1)", toJSON _templatesForWeb]
];
