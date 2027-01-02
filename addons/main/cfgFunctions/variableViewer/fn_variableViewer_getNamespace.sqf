#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_VariableViewer GUI. Used to get selected namespace from uiNamespace.
 *
 * Arguments:
 * -
 *
 * Return Value:
 * The selected namespace <NAMESPACE>
 *
 * Public: No
 */

private _namespace = uiNamespace getVariable ["ENH_VariableViewer_LastNamespace", "missionNamespace"];

if (_namespace isEqualType "") then
{
    call compile _namespace;
}
else
{
    _namespace;
};
