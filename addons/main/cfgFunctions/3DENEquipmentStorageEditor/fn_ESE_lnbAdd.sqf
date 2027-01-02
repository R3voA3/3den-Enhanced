#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_ESE GUI. Adds an item to a listNbox.
 *
 * Arguments:
 * 0: Control ListNbox <CONTROL>
 * 1: Item Data <STRING>
 * 2: Item Text <STRING>
 * 3: Image of the first column <STRING>
 * 4: Image of the fourth column <STRING>
 * 5: Value set in the second column (Text of second column will be that value) <NUMBER>
 * 6: Tooltip <STRING>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

disableSerialization;

params ["_ctrlLnb", "_data", "_text", "_image", "_addonIcon", "_value", "_tooltip", "_specificType"];

if (_text != "") then
{
    private _row = _ctrlLnb lnbAddRow ["", _text, str _value, ""];

    // Column #0
    _ctrlLnb lnbSetData [[_row, 0], _data];
    _ctrlLnb lnbSetPicture [[_row, 0], _image];
    _ctrlLnb lnbSetTooltip [[_row, 0], _tooltip];

    // Column #1
    _ctrlLnb lnbSetValue [[_row, 1], _value];
    _ctrlLnb lnbSetData [[_row, 1], _specificType];

    // Column #2 - Count
    _ctrlLnb lnbSetText [[_row, 2], str _value];

    // Column #3 - Addon Icon
    _ctrlLnb lnbSetPicture [[_row, 3], _addonIcon];
    _ctrlLnb lnbSetData [[_row, 3], _addonIcon]
};

nil
