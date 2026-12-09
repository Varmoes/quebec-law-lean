import QuebecLaw.Obligations.HypothecSurrenderAndPossession

namespace QuebecLaw.Obligations

example : HypothecSurrenderKind.voluntary ≠ .forced := by decide
example : HypothecVoluntarySurrenderFacts.article2764MeetsRequirements
    ⟨true, true, false, true, false⟩ = false := rfl
example : HypothecVoluntarySurrenderFacts.article2764MeetsRequirements
    ⟨true, false, true, true, true⟩ = true := rfl
example : HypothecForcedSurrenderFacts.article2765OrdinaryGroundsMet
    ⟨true, true, true, false⟩ = false := rfl
example : article2765JudgmentSpecifiesRequiredTerms true true false = false := rfl
example : article2766CourtMayRequireSecurity false false true = true := rfl
example : article2767GroundsForAcceleratedSurrender true true false true = true := rfl
example : article2767ImmediateExerciseAuthorized false = false := rfl
example : article2767ServiceRequired .application = false := rfl
example : article2767ServiceRequired .order = true := rfl
example : article2767DutyOnRescission true true = some .repayAlienationPrice := rfl
example : article2768CreditorHasSimpleAdministration true true = false := rfl
example : article2769BecomesPersonallyLiable true false true = true := rfl
example : article2770MustSurrenderSubjectToPriority true = true := rfl
example : article2771MayRequireSale false true = true := rfl
example : article2771SurrenderRequiredWithSecurity true false = false := rfl
example : article2772RealRightRevives true true false true = false := rfl
example : article2773AdministrationAfterTakingPossession true true =
    some .delegateWithFullAdministration := rfl
example : article2774PreservesLesseeRights true = true := rfl
example : HypothecPossessionTerminationFacts.article2775PossessionTerminates
    ⟨false, false, true, false⟩ = true := rfl
example : article2776AccountRequired true = true := rfl
example : article2776ReturnAndRegistrationRequired true true true = none := rfl
example : article2776ReturnAndRegistrationRequired true false false =
    some .currentPropertyLocation := rfl
example : article2777SurplusToRemit true 100 55 10 5 = some 30 := rfl
example : article2777SurplusToRemit false 100 55 10 5 = none := rfl

end QuebecLaw.Obligations
