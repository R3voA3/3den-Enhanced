#include "\x\enh\addons\main\script_component.hpp"

disableSerialization;
params [["_zoom", 0, [0]]];

private _display = uiNamespace getVariable ["ENH_Display_FunctionsViewer", displayNull];
private _fontSize = profileNamespace getVariable ["ENH_FunctionsViewer_FontSize", 18];
_fontSize = ((_fontSize + _zoom) max 10) min 32;

profileNamespace setVariable ["ENH_FunctionsViewer_FontSize", _fontSize];
saveProfileNamespace;

private _ctrlCode = CTRL(IDC_FUNCTIONSVIEWER_CODE);
_ctrlCode ctrlWebBrowserAction ["ExecJS", format ["setFontSize(%1)", _fontSize]];
