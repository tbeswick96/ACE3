#include "..\script_component.hpp"
/*
 * Author: UKSF
 * Checks if the unit is within 7.5 m of an object that boosts a training level
 * without being a facility. The object carries the given variable set to true.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Object variable <STRING>
 *
 * Return Value:
 * Near Training Boost <BOOL>
 *
 * Example:
 * [player, "ace_medical_boostsTraining"] call ace_common_fnc_isNearTrainingBoost
 *
 * Public: No
 */

params ["_unit", "_variable"];

[[_unit, _variable], {
    params ["_unit", "_variable"];
    (_unit nearObjects 7.5) findIf {alive _x && {_x getVariable [_variable, false]}} != -1
}, _unit, format [QGVAR(nearTrainingBoost_%1), _variable], 1] call FUNC(cachedCall)
