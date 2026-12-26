#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Date: 2020-10-20

    Description:
    Used by the CfgSentences Browser GUI. Called when the page was changed.

    Parameter(s):
    0: CONTROL - Toolbox
    1: NUMBER - Index

    Returns:
    -
*/

params ["_control", "_selectedIndex"];

private _ctrlTV = (ctrlParent _control displayCtrl IDC_SENTENCESBROWSER_LIST);
private _ctrlTVFavorites = (ctrlParent _control displayCtrl IDC_SENTENCESBROWSER_FAVORITES);

_ctrlTV ctrlEnable ([true, false] select _selectedIndex);
_ctrlTV ctrlSetFade _selectedIndex;

_ctrlTVFavorites ctrlEnable ([false, true] select _selectedIndex);
_ctrlTVFavorites ctrlSetFade ([1, 0] select _selectedIndex);

_ctrlTVFavorites ctrlCommit 0;
_ctrlTV ctrlCommit 0;

uiNamespace setVariable ["ENH_CFGS_ActiveList", [_ctrlTV, _ctrlTVFavorites] select _selectedIndex];
