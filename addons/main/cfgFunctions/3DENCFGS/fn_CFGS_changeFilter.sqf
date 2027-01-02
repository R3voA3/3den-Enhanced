#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the CfgSentences Browser GUI. Called when filter is changed.
 *
 * Arguments:
 * 0: Toolbox <CONTROL>
 * 1: Index <NUMBER>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_ctrlFilter", "_selectedIndex"];
[_ctrlFilter lbData _selectedIndex] call ENH_fnc_CFGS_getCfgSentences;

(ctrlParent _ctrlFilter) displayCtrl IDC_SENTENCESBROWSER_SEARCH ctrlSetText "";
