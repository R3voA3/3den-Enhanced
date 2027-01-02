#include "\x\enh\addons\main\script_component.hpp"

disableSerialization;

params ["_display"];

private _ctrlBrowser = _display displayCtrl 100;

private _fnc_sendTemplates =
{
    params ["_ctrlBrowser"];

    private _templates = profileNamespace getVariable ["ENH_BriefingEditor_Templates", []];
    private _encodedTemplates = _templates apply
    {
        _x params
        [
            ["_title", "", [""]],
            ["_text", "", [""]],
            ["_subject", "Diary", [""]],
            ["_created", systemTime],
            ["_showTitle", true, [true]]
        ];

        [
            _ctrlBrowser ctrlWebBrowserAction ["ToBase64", _title],
            _ctrlBrowser ctrlWebBrowserAction ["ToBase64", _text],
            _ctrlBrowser ctrlWebBrowserAction ["ToBase64", _subject],
            _ctrlBrowser ctrlWebBrowserAction ["ToBase64", str _showTitle],
            _ctrlBrowser ctrlWebBrowserAction ["ToBase64", str _created]
        ]
    };

    _ctrlBrowser ctrlWebBrowserAction
    [
        "ExecJS",
        format ["window.setStoredTemplates(%1)", str _encodedTemplates]
    ];
};

uiNamespace setVariable ["ENH_BriefingEditor2_sendTemplates", _fnc_sendTemplates];

private _fnc_sendSyntaxData =
{
    params ["_ctrlBrowser", "_syntaxType", "_functionName"];

    private _syntaxData = [_syntaxType] call ENH_fnc_getSyntaxHighlightingData;
    _ctrlBrowser ctrlWebBrowserAction
    [
        "ExecJS",
        format ["%1(decodeBase64('%2'))",
        _functionName,
        _ctrlBrowser ctrlWebBrowserAction ["ToBase64", toJSON _syntaxData]]
    ];
};

uiNamespace setVariable ["ENH_BriefingEditor2_sendSyntaxData", _fnc_sendSyntaxData];

private _fnc_sendMarkers =
{
    params ["_ctrlBrowser"];

    private _encodeBase64 =
    {
        params ["_value"];
        _ctrlBrowser ctrlWebBrowserAction ["ToBase64", _value];
    };

    private _markers = (all3DENEntities # 5) apply {
        private _markerName = (_x get3DENAttribute "markerName") param [0, ""];
        private _markerText = (_x get3DENAttribute "text") param [0, ""];
        private _markerType = (_x get3DENAttribute "itemClass") param [0, ""];
        private _markerIcon = getText (configFile >> "CfgMarkers" >> _markerType >> "icon");

        if (_markerText == "") then {
            _markerText = _markerName;
        };

        [
            [_markerName] call _encodeBase64,
            [_markerText] call _encodeBase64,
            [_markerIcon] call _encodeBase64
        ]
    };

    if (_markers isEqualTo []) exitWith {};

    _ctrlBrowser ctrlWebBrowserAction
    [
        "ExecJS",
        format ["window.setScenarioMarkers(%1)", str _markers]
    ];
};

uiNamespace setVariable ["ENH_BriefingEditor2_sendMarkers", _fnc_sendMarkers];

_ctrlBrowser ctrlAddEventHandler ["PageLoaded",
{
    params ["_ctrlBrowser"];
    [_ctrlBrowser, "SQF", "setSyntaxData"] call (uiNamespace getVariable "ENH_BriefingEditor2_sendSyntaxData");
    [_ctrlBrowser, "StructuredText", "setStructuredTextSyntaxData"] call (uiNamespace getVariable "ENH_BriefingEditor2_sendSyntaxData");
    [_ctrlBrowser] call (uiNamespace getVariable "ENH_BriefingEditor2_sendMarkers");
    [_ctrlBrowser] call (uiNamespace getVariable "ENH_BriefingEditor2_sendTemplates");
}];

_ctrlBrowser ctrlAddEventHandler ["JSDialog",
{
    params ["_ctrlBrowser", "", "_message"];

    if (_message == "ENH_TEMPLATE_LOAD") exitWith
    {
        [_ctrlBrowser] call (uiNamespace getVariable "ENH_BriefingEditor2_sendTemplates");
        true
    };

    if (_message find "ENH_TEMPLATE_SAVE:" == 0) exitWith
    {
        private _payload = _message select [18];
        private _templates = [];

        {
            private _fields = _x splitString "|";
            if (count _fields >= 4) then
            {
                private _title = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _fields # 0];
                private _text = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _fields # 1];
                private _subject = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _fields # 2];
                private _showTitleValue = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _fields # 3];
                private _showTitle = _showTitleValue == "true";
                private _created = systemTime;
                if (count _fields >= 5) then
                {
                    _created = _ctrlBrowser ctrlWebBrowserAction ["FromBase64", _fields # 4];
                };
                _templates pushBack [_title, _text, _subject, _created, _showTitle];
            };
        } forEach (_payload splitString "~");

        profileNamespace setVariable ["ENH_BriefingEditor_Templates", _templates];
        saveProfileNamespace;
        true
    };

    false
}];

[_ctrlBrowser] spawn
{
    params ["_ctrlBrowser"];
    uiSleep 1;
    [_ctrlBrowser] call (uiNamespace getVariable "ENH_BriefingEditor2_sendMarkers");
};
