import QuebecLaw.HighwaySafety.TrafficSignsAndWorkZones

namespace QuebecLaw.HighwaySafety.TrafficSignsAndWorkZones

example : limitedAccessRestrictionAuthorized true true false true = false := by decide
example : autorouteDesignationAuthorized true true true = true := by decide
example : tollSignRequired true false = false := by decide
example : tollSignComplies true true false = false := by decide
example : builtUpAreaPostedLimit true true true = some 50 := by decide
example : municipalSpeedLimit 50 40 true false = 50 := by decide
example : municipalSpeedLimit 50 40 true true = 40 := by decide
example : ministerDecisionPrevails true = true := rfl
example : municipalityMustRemoveSigns true false = false := by decide
example : ministerMayRemoveAtMunicipalExpense true true false true = false := by decide
example : electronicLoggingRequired true true true = true := by decide
example : electronicLoggingComplies true true true false = false := by decide
example : generalSignInstallationAllowed false = false := rfl
example : generalVehicleSignUseAllowed false true = true := by decide
example : unauthorizedSignMayBeRemoved false true = false := by decide
example : occupationOrRoadCheckSignsRequired false false true = true := by decide
example : temporarySignsComply true false = false := by decide
example : workZoneChangeAuthorized true true false = false := by decide
example : workZoneRegisterComplies true true false = false := by decide
example : installationProvesDecision true = true := rfl
example : workZoneSpeedProhibited true 40 40 = false := by decide
example : workZoneSpeedProhibited true 40 41 = true := by decide

end QuebecLaw.HighwaySafety.TrafficSignsAndWorkZones
