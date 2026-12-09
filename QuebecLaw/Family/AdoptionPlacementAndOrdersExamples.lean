import QuebecLaw.Family.AdoptionPlacementAndOrders

namespace QuebecLaw.Family

example : article557WithdrawalAndPromptReturnRequired true true 30 = true := rfl
example : article557WithdrawalAndPromptReturnRequired true true 31 = false := rfl
example : article558MayApplyForReturn true true false 31 = true := rfl
example : article558MayApplyForReturn true true true 31 = false := rfl
example : article559ListedGround .parentsDeprivedOfAuthorityAndNoTutor = true := rfl
example : article560ApplicantEligible (.collateralRelative 4) = false := rfl
example : article560ApplicantEligible (.child 14) = true := rfl
example : article561UnlikelihoodOfResumingCustodyAndCarePresumed true = false := rfl
example : article562CourtMustDesignateParentalAuthority true = true := rfl
example : article562_1OutsideQuebecAdoptionRulesApply true true = true := rfl
example : article562_2PermanentStayRequirementMet true true false = false := rfl
example : article563PriorAssessmentRequired true true = true := rfl
example : article564CertifiedBodyRequired true true = false := rfl
example : article565DecisionRouteRequirementsMet (.grantedAbroad true false) = true := rfl
example : article565_1NecessaryConsentsVerified true false = false := rfl
example : article565_2CustomaryAdoptionRecognitionAvailable true true false = false := rfl
example : article566PlacementDurationMet true 3 3 = true := rfl
example : article566PlacementDurationMet true 2 4 = false := rfl
example : article567PlacementWaitingPeriodMet 29 = false := rfl
example : article567PlacementWaitingPeriodMet 30 = true := rfl
example : AdoptionPlacementConditions.article568RequirementsMet
    ⟨true, true, true, false, true, true, true⟩ = true := rfl
example : article568_1PlacementMatchesApplicationAndConsents true true false = false := rfl
example : AdoptionPlacementEffect.adopterExercisesParentalAuthority ∈ article569OrderEffects false :=
  by decide
example : article570OrderEffectsEnd false true = true := rfl
example : article571CourtMayRevokeOrder true false = false := rfl
example : article572YouthProtectionDirectorResumesTutorship true true true = true := rfl
example : article573OrdinaryGrantRoute true true = false := rfl
example : article573GrantTermsMustMatch true true false = true := rfl
example : article573_1ConventionCertificateDue true false = false := rfl

end QuebecLaw.Family
