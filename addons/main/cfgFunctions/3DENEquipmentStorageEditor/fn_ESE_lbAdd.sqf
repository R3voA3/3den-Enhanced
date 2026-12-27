#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_ESE GUI. Adds an item to a listbox. Can be used for any listbox.
 *
 * Arguments:
 * 0: Control Listbox <CONTROL>
 * 1: Item Text <STRING>
 * 2: Item Data <STRING>
 * 3: Left Picture <STRING>
 * 4: Right Picture <STRING>
 * 5: Tooltip <STRING>
 * 6: Text right <STRING>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

disableSerialization;

params
[
    ["_ctrlLb", controlNull],
    ["_lbText", ""],
    ["_lbData", ""],
    ["_pictureLeft", ""],
    ["_pictureRight", ""],
    ["_tooltip", ""],
    ["_textRight", ""]
];

if (_lbText != "") then
{
    private _index = _ctrlLb lbAdd _lbText;
    _ctrlLb lbSetData [_index, _lbData];
    _ctrlLb lbSetPicture [_index, _pictureLeft];
    _ctrlLb lbSetPictureRight [_index, _pictureRight];
    _ctrlLb lbSetTooltip [_index, _tooltip];
    _ctrlLb lbSetTextRight [_index, _textRight]
};
