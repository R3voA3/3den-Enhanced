#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the CfgMusic attribute.
 *
 * Arguments:
 * 0: Controls group <CONTROL>
 *
 * Return Value:
 * Attribute value, array of CfgMusic classes <ARRAY>
 *
 * Public: No
 */

params ["_ctrlGroup"];

private _ctrlClassesTree = _ctrlGroup controlsGroupCtrl IDC_ATTRIBUTE_CONTROL_00;
private _classes = [];

for "_i" from 0 to (_ctrlClassesTree tvCount []) - 1 do
{
    if (_ctrlClassesTree tvValue [_i] > 0) then
    {
        _classes pushBack (_ctrlClassesTree tvData [_i]);
    };
};

_classes
