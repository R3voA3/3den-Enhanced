#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used to reset search in the ENH_IM GUI.
 *
 * Arguments:
 * 0: Search Button <CONTROL>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

disableSerialization;

params ["_ctrlButton"];

private _display = ctrlParent _ctrlButton;

CTRL(IDC_ESE_SEARCH) ctrlSetText "";
CTRL(IDC_ESE_BUTTONSEARCH) ctrlSetText "\a3\3DEN\Data\Displays\Display3DEN\search_start_ca.paa";
CTRL(IDC_ESE_FILTERSEARCH) lbSetCurSel 0;

CTRL(IDC_ESE_SEARCH) call ENH_fnc_ESE_search;
