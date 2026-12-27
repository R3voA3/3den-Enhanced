#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Exports classname of selected song and copies it to the clipboard.
 *
 * Arguments:
 * 0: ListNBox <CONTROL>
 * 1: Pressed key <NUMBER>
 * 2: CTRL pressed <BOOLEAN>
 *
 * Return Value:
 * See BIS_fnc_3DENNotification <NUMBER>
 *
 * Public: No
 */

disableSerialization;

params ["_ctrlSongList", "_key", "", "_ctrl"];

if (_key isEqualTo 46 && _ctrl) then // CTRL + C
{
    copyToClipboard str (_ctrlSongList lnbData [lnbCurSelRow _ctrlSongList, 0]);
    ["ENH_DataCopied"] call BIS_fnc_3DENNotification;
};
