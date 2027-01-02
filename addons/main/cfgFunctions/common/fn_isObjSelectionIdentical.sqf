#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Checks if currently selected objects are all of the same class.
 *
 * Arguments:
 * NOTHING
 *
 * Return Value:
 * True if identical, false if not <BOOLEAN>
 *
 * Public: Yes
 */

private _objs = get3DENSelected "Object" apply {typeOf _x};

_objs - [_objs#0] isEqualTo [];
