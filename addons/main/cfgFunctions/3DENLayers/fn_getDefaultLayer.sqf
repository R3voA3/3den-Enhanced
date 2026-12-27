#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Returns default layer ID. Always returns first index in the ARRAY
 * if multiple layers are defined (should never happen)
 *
 * Arguments:
 * -
 *
 * Return Value:
 * Default layer ID, -1 if not found <NUMBER>
 *
 * Public: No
 */

all3DENEntities param [6, []] select {_x get3DENAttribute "ENH_DefaultLayer" select 0} param [0, -1];
