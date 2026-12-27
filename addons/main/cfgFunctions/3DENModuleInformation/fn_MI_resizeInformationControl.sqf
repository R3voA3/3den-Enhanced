#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Resizes the structured text control to fit its content without exceeding its parent group.
 *
 * Arguments:
 * 0: Structured Text Control of ENH_ModuleInformation GUI. <CONTROL>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

params ["_ctrlStructuredText"];

// Resize control but only as small as controls group
_ctrlStructuredText ctrlSetPositionH ((ctrlTextHeight _ctrlStructuredText) max (ctrlPosition (ctrlParentControlsGroup _ctrlStructuredText) # 3));
_ctrlStructuredText ctrlCommit 0;

nil
