#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * Used by the ENH_ESE GUI. Used to search the item listbox.
 *
 * Arguments:
 * 0: Control Edit <CONTROL>
 *
 * Return Value:
 * -
 *
 * Public: No
 */

#define ADD_ENTRY [_ctrlItems, _displayName, _configName, _picture, _addonIcon, _configName + "\n" + _descriptionShort] call ENH_fnc_ESE_lbAdd

disableSerialization;

params ["_ctrlSearch"];
private _display = uiNamespace getVariable "ENH_Display_ESE";
private _ctrlItems = CTRL(IDC_ESE_AVAILABLEITEMSLIST);
private _filter = toUpper ctrlText _ctrlSearch;

if (_filter == "") then
{
    CTRL(IDC_ESE_BUTTONSEARCH) ctrlSetText "\a3\3DEN\Data\Displays\Display3DEN\search_start_ca.paa";
}
else
{
    CTRL(IDC_ESE_BUTTONSEARCH) ctrlSetText "\a3\3DEN\Data\Displays\Display3DEN\search_end_ca.paa";
};

lbClear _ctrlItems;
{
    _x params ["_configName", "_displayName", "_picture", "_addonClass", "_addonIcon", "_descriptionShort"];

    if (_filter == "" || _filter == "MOD " || _filter == "CLASS ") then
    {
        ADD_ENTRY;
    }
    else
    {
        if (_filter select [0, 4] == "MOD " && {_filter select [5] in toUpper _addonClass}) then
        {
            ADD_ENTRY;
        }
        else
        {
            if (_filter select [0, 6] == "CLASS " && {_filter select [7] in toUpper _configName}) then
            {
                ADD_ENTRY;
            }
            else
            {
                if (_filter in toUpper _displayName) then
                {
                    ADD_ENTRY;
                };
            };
        };
    };
} forEach (_display getVariable ["ENH_ESE_FilteredItems", []]);

lbSort [_ctrlItems, "ASC"];
