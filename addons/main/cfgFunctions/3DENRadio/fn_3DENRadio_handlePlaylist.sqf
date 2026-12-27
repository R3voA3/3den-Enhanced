#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Handles the playlist of 3DENRadio GUI.
 *
 * Arguments:
 * 0: ListNBox <CONTROL>
 * 1: Key <NUMBER>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

#define IN_PLAYLIST [_songName, _songClass, _songDuration] in _playlist

disableSerialization;

params ["_ctrlSongList", "_key"];

if (_key in [DIK_SPACE, DIK_DELETE]) then
{
    private _playlist = profileNamespace getVariable ["ENH_3DENRadio_playlist", []];
    private _row = lnbCurSelRow _ctrlSongList;
    private _songName = _ctrlSongList lnbText [_row, 0];
    private _songClass = _ctrlSongList lnbData [_row, 0];
    private _songDuration = _ctrlSongList lnbData [_row, 1];

    if (IN_PLAYLIST) then
    {
        _ctrlSongList lnbSetPicture [[_row, 4], TEXTURE_UNCHECKED];
        _ctrlSongList lnbSetValue [[_row, 4], 0];
        _playlist = _playlist - [[_songName, _songClass, _songDuration]];
    }
    else
    {
        _ctrlSongList lnbSetPicture [[_row, 4], TEXTURE_CHECKED];
        _ctrlSongList lnbSetValue [[_row, 4], 1];
        _playlist append [[_songName, _songClass, _songDuration]];
    };
    profileNamespace setVariable ["ENH_3DENRadio_playlist", _playlist];
    saveProfileNamespace;
};
