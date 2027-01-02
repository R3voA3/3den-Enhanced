#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Handles Briefing Editor WebBrowser dialog messages.

    Parameter(s):
    0: CONTROL - WebBrowser control
    1: STRING - Dialog type
    2: STRING - Dialog message

    Returns:
    BOOL
*/

disableSerialization;
params ["_ctrlBrowser", "", "_message"];

systemChat _message;

if (_message == "ENH_TEMPLATE_LOAD") exitWith
{
    [_ctrlBrowser] call ENH_fnc_briefingEditor2_sendTemplates;
    true
};

if (_message find "ENH_TEMPLATE_SAVE" == 0) exitWith
{
    private _templatesString = _message select [18];
    private _templates = [];

    {
        private _fields = _x splitString "|";
        _fields params [["_title", ""], ["_text", ""], ["_subject", ""], ["_date", ""], ["_showTitle", ""]];

        systemChat _title;

        _title = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _title];
        _text = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _text];
        _subject = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _subject];
        _showTitle = (_ctrlBrowser ctrlWebBrowserAction ["FromBase64", _showTitle]) == "true";
        _date = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _date];

        if (_date == "") then {_date = systemTime};

        _templates pushBack [_title, _text, _subject, _date, _showTitle];
    } forEach (_templatesString splitString "~");

    profileNamespace setVariable ["ENH_BriefingEditor_Templates", _templates];
    saveProfileNamespace;
    true
};

false
