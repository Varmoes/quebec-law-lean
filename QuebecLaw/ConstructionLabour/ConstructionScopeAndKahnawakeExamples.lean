import QuebecLaw.ConstructionLabour.ConstructionScopeAndKahnawake

namespace QuebecLaw.ConstructionLabour

example : section19ActApplies .french true [.tailingsFacility] = false := rfl
example : section19ExclusionApplies .french (.specifiedSingleFamilyDwellingWork true false true) =
    false := rfl
example : section19ExclusionApplies .english (.specifiedSingleFamilyDwellingWork true false true) =
    true := rfl
example : section19ExclusionApplies .english (.volunteerWork true false) = false := rfl
example : section19ContractorHiringAllowed .other true true = false := rfl
example : section19ContractorHiringAllowed .heavyEquipment true false = true := rfl
example : section19SimultaneousSameSiteLimitMet false [.other, .heavyEquipment, .other] =
    false := by decide
example : section19ContractorHourlyRemunerationDemandMeetsFloor 45 40 5 = true := by decide
example : section19_1MayPersonallyRepresentForConstruction (.legalPersonShareholder 0)
    true true true false = false := by decide
example : section19_2ConstructionWorkCapacityAllowed none = false := rfl
example : section20_2AgreementOverridesConflict true true true = false := rfl
example : section20_3ImplementingRegulationAuthorized true false = false := rfl
example : section20_4TablingTimely (.fromResumption 30) = true := by decide
example : section20_5InitialPostingComplies true false true 20260501 20260502 = false := rfl
example : section21DecisionBindsForWorkAssignment true true = true := rfl
example : section21NoticeRequirementMet false = false := rfl

end QuebecLaw.ConstructionLabour
