#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Toggles enabled state of slider and edit controls.
 *
 * Arguments:
 * 0: Checkbox <CONTROL>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_ctrlCheckbox"];

private _ctrlGroup = ctrlParentControlsGroup _ctrlCheckbox;
private _state = cbChecked _ctrlCheckbox;

allControls _ctrlGroup apply
{
    if (ctrlType _x in [CT_EDIT, CT_XSLIDER]) then
    {
        _x ctrlEnable _state;
    };
};

nil
