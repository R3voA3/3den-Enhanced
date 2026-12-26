#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Date: 2020-10-20

    Description:
    Used by the CfgSentences Browser GUI. Searches through CfgSentences and retrieves all classes.

    Parameter(s):
    0: STRING - Filter, can be ALL or anything else

    Returns:
    -
*/

private _display = uiNamespace getVariable ["ENH_CFGS_Display", displayNull];
private _ctrlTV = CTRL(IDC_SENTENCESBROWSER_LIST);
private _ctrlCount = CTRL(IDC_SENTENCESBROWSER_COUNT);
private _counter = 0;

params [["_filter", "ALL"]];

tvClear _ctrlTV;

{
    if (_filter == "ALL" || {_filter in toUpper configName _x}) then // Only filter if filter is not "all"
    {
        private _indexMission = _ctrlTV tvAdd [[], toUpper configName _x];
        private _topics = "true" configClasses _x;
        {
            private _indexDialogue = _ctrlTV tvAdd [[_indexMission], toUpper configName _x];
            private _sentences = "true" configClasses (_x >> "Sentences");
            {
                private _text = getText (_x >> "text");
                if (_text == "") then {_text = getText (_x >> "textPlain")};
                if (_text == "") then {_text = str _x};

                private _soundArray = getArray (_x >> "speech");
                if (_soundArray isNotEqualTo []) then
                {
                    _ctrlTV tvAdd [[_indexMission, _indexDialogue], _text];
                    _ctrlTV tvSetData [[_indexMission, _indexDialogue, _forEachIndex], str _x];
                    _counter = _counter + 1;
                };
            } forEach _sentences;
        } forEach _topics;
        _ctrlTV tvSort [[_indexMission], false];
    };
} forEach ("true" configClasses (configFile >> "CfgSentences"));

_ctrlTV tvSort [[], false];
_ctrlCount ctrlSetText ("#" +  str _counter);
