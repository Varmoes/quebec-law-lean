import QuebecLaw.Obligations.AssociationGovernance

namespace QuebecLaw.Obligations

example : article2267FormRecognized .conductClearlyShowingIntent = true := rfl
example : article2267FormRecognized .ambiguousConduct = false := rfl
example : AssociationContractMatter.management ∈ article2268ContractMatters := by decide
example : article2268AdmissionPresumed false = true := rfl
example : article2269EligibleUnderDefaultSelection false true = true := rfl
example : article2269FounderIsDirectorByDefault false true true = false := rfl
example : article2270DirectorActsAsMandatary true = true := rfl
example : article2270DirectorPowerConferred false true false = true := rfl
example : article2270DirectorPowerConferred false false false = false := rfl
example : article2271ProceedingCovered .isSued true = true := rfl
example : article2272MayParticipate true = true := rfl
example : article2272DecisionRule false 3 6 = .defaultMajorityNotMet := rfl
example : article2272DecisionRule false 4 6 = .defaultMajorityMet := rfl
example : article2272DecisionRule true 3 6 = .contractRuleApplies := rfl
example : article2273InformationRight true = true := rfl
example : article2273ExerciseMeetsModeledDuties false true = false := rfl

end QuebecLaw.Obligations
