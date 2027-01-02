#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_FunctionViewer GUI. Called when the Copy button is pressed.
 *
 * Arguments:
 * -
 *
 * Return Value:
 * -
 *
 * Public: No
 */

disableSerialization;

private _display = uiNamespace getVariable ["ENH_Display_FunctionsViewer", displayNull];
private _fncName = CTRL(IDC_FUNCTIONSVIEWER_NAME);
private _fncPath = CTRL(IDC_FUNCTIONSVIEWER_PATH);
private _fncCode = uiNamespace getVariable ["ENH_FunctionsViewer_SourceText", ""];

// Of one of the controls has no text, something is wrong. Exit!
if (_fncCode == "" || {ctrlText _fncName == ""} || {ctrlText _fncPath == ""}) exitWith {};

copyToClipboard ("// " + ctrlText _fncName + endl + "// " + ctrlText _fncPath + endl + endl + _fncCode);

playSound "FD_Finish_F";
