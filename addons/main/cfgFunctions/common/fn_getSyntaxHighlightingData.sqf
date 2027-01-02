#include "\x\enh\addons\main\script_component.hpp"

/*
    Author: R3vo

    Description:
    Returns syntax highlighting data.

    Parameter(s):
    0: STRING - Syntax type, can be "SQF" or "StructuredText"

    Returns:
    HASHMAP
*/

disableSerialization;
params [["_syntaxType", "SQF", [""]]];

private _config = configFile >> "ENH_SyntaxHighlightingDefinitions" >> _syntaxType;

switch (_syntaxType) do
{
    case "SQF":
    {
        createHashMapFromArray
        [
            ["keywords", getArray (_config >> "keywords")],
            ["functionPrefixes", getArray (_config >> "functionPrefixes")],
            ["preprocessorCommands", getArray (_config >> "preprocessorCommands")],
            ["operators", getArray (_config >> "operators")],
            ["commands", getArray (_config >> "commands")],
            ["colors", createHashMapFromArray
            [
                ["colorComments", getText (_config >> "colorComments")],
                ["colorStrings", getText (_config >> "colorStrings")],
                ["colorVariables", getText (_config >> "colorVariables")],
                ["colorNumbers", getText (_config >> "colorNumbers")],
                ["colorKeywords", getText (_config >> "colorKeywords")],
                ["colorCommands", getText (_config >> "colorCommands")],
                ["colorFunctions", getText (_config >> "colorFunctions")],
                ["colorOperators", getText (_config >> "colorOperators")],
                ["colorPreprocessor", getText (_config >> "colorPreprocessor")],
                ["colorSelection", getText (_config >> "colorSelection")]
            ]]
        ];
    };
    case "StructuredText":
    {
        createHashMapFromArray
        [
            ["tags", getArray (_config >> "tags")],
            ["colors", createHashMapFromArray
            [
                ["colorEntity", getText (_config >> "colorEntity")],
                ["colorT", getText (_config >> "colorT")],
                ["colorFont", getText (_config >> "colorFont")],
                ["colorBr", getText (_config >> "colorBr")],
                ["colorMarker", getText (_config >> "colorMarker")],
                ["colorImg", getText (_config >> "colorImg")],
                ["colorExecute", getText (_config >> "colorExecute")],
                ["colorExecuteClose", getText (_config >> "colorExecuteClose")],
                ["colorA", getText (_config >> "colorA")]
            ]]
        ];
    };
    default { createHashMap };
};
