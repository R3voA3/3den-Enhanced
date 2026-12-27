#include "\x\enh\addons\main\script_component.hpp"

/*
 * Author: R3vo
 * A function to quickly disable grass while editing.
 *
 * Arguments:
 * -
 *
 * Return Value:
 * true / false <BOOLEAN>
 *
 * Public: No
 */

if !(is3DEN) exitWith {false};

disableSerialization;

if (isNil "ENH_eden_terrainGrid") then
{
    ENH_eden_terrainGrid = getTerrainGrid;
    setTerrainGrid 50;
}
else
{
    setTerrainGrid 3.125;
    ENH_eden_terrainGrid = nil;
};

["ENH_actionPerformed"] call BIS_fnc_3DENNotification;

true
