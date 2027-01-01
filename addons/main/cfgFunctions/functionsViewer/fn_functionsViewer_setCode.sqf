#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Sets the source text in the Functions Viewer WebBrowser editor.

    Parameter(s):
    0: STRING - Source text

    Returns:
    -
*/

disableSerialization;
params ["_text"];

private _display = uiNamespace getVariable ["ENH_Display_FunctionsViewer", displayNull];
private _ctrlCode = CTRL(IDC_FUNCTIONSVIEWER_CODE);

uiNamespace setVariable ["ENH_FunctionsViewer_SourceText", _text];

private _syntaxData = createHashMapFromArray
[
    ["keywords", getArray (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "keywords")],
    ["functionPrefixes", getArray (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "functionPrefixes")],
    ["preprocessorCommands", getArray (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "preprocessorCommands")],
    ["operators", getArray (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "operators")],
    ["commands", getArray (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "commands")],
    ["colors", createHashMapFromArray
    [
        ["colorComments", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorComments")],
        ["colorStrings", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorStrings")],
        ["colorVariables", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorVariables")],
        ["colorNumbers", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorNumbers")],
        ["colorKeywords", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorKeywords")],
        ["colorCommands", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorCommands")],
        ["colorFunctions", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorFunctions")],
        ["colorOperators", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorOperators")],
        ["colorPreprocessor", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorPreprocessor")],
        ["colorSelection", getText (configFile >> "ENH_CfgSQFSyntaxHighlighting" >> "colorSelection")]
    ]]
];

// Convert SQF strings first to make sure they are ASCII
_ctrlCode ctrlWebBrowserAction
[
    "ExecJS",
    format ["setSyntaxData(decodeBase64('%1')); setCode(decodeBase64('%2'))",
    _ctrlCode ctrlWebBrowserAction ["ToBase64", toJSON _syntaxData],
    _ctrlCode ctrlWebBrowserAction ["ToBase64", _text]
    ]
];
