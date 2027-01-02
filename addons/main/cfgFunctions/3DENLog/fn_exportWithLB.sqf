#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Modifies an array to be outputted with linebreaks for easier legibility.
 * ["test", "test", "test"]
 * ["test",
 * "test",
 * "test"]
 *
 * Arguments:
 * 0: Array which should be modified <ARRAY>
 * 1: Put output into brackets <BOOLEAN: (OPTIONAL, DEFAULT TRUE)>
 *
 * Return Value:
 * Modified array as string <STRING>
 *
 * Public: No
 */

private _array = param [0, [], [[]]];
private _addBrackets = param [1, true, [true]];

private _export = "";
{
    if (_forEachIndex < count _array - 1) then
    {
        _export = _export + str _x + ", " + endl;
    }
    else
    {
        _export = _export + str _x;
    };
} forEach _array;

if _addBrackets then {_export = "[" + _export + "]"};

_export
