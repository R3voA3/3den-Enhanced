#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Checks if given object has an inventory (ammobox, vehicle).
 *
 * Arguments:
 * 0: Object <OBJECT>
 *
 * Return Value:
 * true if it has storage, false if not <BOOLEAN>
 *
 * Public: Yes
 */

params ["_object"];

getNumber (configOf _object >> "maximumLoad") > 0
