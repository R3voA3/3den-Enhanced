#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Formats an integer to given number of digits for display purpose.
 *
 * Arguments:
 * 0: Any number, will be rounded <NUMBER>
 * 1: Number of digits (1000 = 4, 100 = 3, ...) <NUMBER>
 *
 * Return Value:
 * Integer string representation <STRING>
 *
 * Example:
 * [125, 4] call ENH_fnc_formatInteger; // "0125"
 *
 * Public: Yes
 */

params ["_integer", ["_digitCount", 3]];

private _strInteger = str round _integer;

while {count _strInteger < _digitCount} do
{
    _strInteger = "0" + _strInteger;
};

_strInteger
