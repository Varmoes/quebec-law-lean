import QuebecLaw.Successions.TestamentaryCapacityAndForm

open QuebecLaw.Successions

example : article707CapacityAssessmentTime 42 = 42 := rfl
example : article708MinorMayDisposeByWill false = false := rfl
example : article709CourtMayConfirmWill true false true true = true := rfl
example : article709CourtMayConfirmWill true true false false = false := rfl
example : article711RepresentativeProhibitedFromMakingWill true true = true := rfl
example : article712FormAllowed (some .notarial) = true := rfl
example : article712FormAllowed none = false := rfl
example : article713FormValidity false true = true := rfl
example : article714DefectiveFormMayStand .notarial true true = false := rfl
example : article714DefectiveFormMayStand .witnessed true true = true := rfl
example : article714DefectiveFormMayStand .holograph true false = false := rfl
example : article715FormalityMayConditionValidity false = false := rfl
example : article716NotarialWillFormalitiesMet true true 1 true true = false := rfl
example : article716NotarialWillFormalitiesMet true true 2 true true = true := rfl
