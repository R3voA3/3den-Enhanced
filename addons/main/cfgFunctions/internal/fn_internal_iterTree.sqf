#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Logs all menu strip entries to the RPT.
 *
 * Arguments:
 * 0: A menu strip control <CONTROL>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params [["_menuStrip", controlNull]];

private _fnc_iterTree =
{
    params ["_menuStrip", "_path"];

    diag_log format
    [
        "%1Menu item %2: %3",
        _path apply {INDENT} joinString "", // Add indentation for each level
        _path,
        _menuStrip menuText _path
    ];

    if ((_menuStrip menuText _path) == "Open Command Palette") then
    {
        _menuStrip menuSetShortcut [_path, (2048 + 0x16)];
    };

    private _size = _menuStrip menuSize _path;

    if (_size > 0) then
    {
        for "_i" from 0 to _size do
        {
            [_menuStrip, _path + [_i]] call _fnc_iterTree;
        };
    };
};

[_menuStrip, []] call _fnc_iterTree;

nil
