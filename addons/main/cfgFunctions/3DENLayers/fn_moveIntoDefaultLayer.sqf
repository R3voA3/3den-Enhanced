#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Moves entity into set default layer.
 *
 * Arguments:
 * 0: Eden entity <OBJECT>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_entity"];

private _defaultLayer = call ENH_fnc_getDefaultLayer;

if (_defaultLayer != -1) then
{
    _entity set3DENLayer _defaultLayer;
};

nil
