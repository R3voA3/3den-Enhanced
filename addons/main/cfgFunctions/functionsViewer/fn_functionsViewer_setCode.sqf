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
    ["keywords", getArray (configFile >> "CfgSQFSyntaxHighlighting" >> "keywords")],
    ["functionPrefixes", getArray (configFile >> "CfgSQFSyntaxHighlighting" >> "functionPrefixes")],
    ["preprocessorCommands", getArray (configFile >> "CfgSQFSyntaxHighlighting" >> "preprocessorCommands")],
    ["operators", getArray (configFile >> "CfgSQFSyntaxHighlighting" >> "operators")],
    ["commands", getArray (configFile >> "CfgSQFSyntaxHighlighting" >> "commands")],
    ["colors", createHashMapFromArray
    [
        ["colorComments", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorComments")],
        ["colorStrings", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorStrings")],
        ["colorVariables", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorVariables")],
        ["colorNumbers", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorNumbers")],
        ["colorKeywords", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorKeywords")],
        ["colorCommands", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorCommands")],
        ["colorFunctions", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorFunctions")],
        ["colorOperators", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorOperators")],
        ["colorPreprocessor", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorPreprocessor")],
        ["colorSelection", getText (configFile >> "CfgSQFSyntaxHighlighting" >> "colorSelection")]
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
