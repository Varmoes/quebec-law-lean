import QuebecLaw.CivilProcedure.ClerksAndAttorneyGeneral

open QuebecLaw.CivilProcedure

example : article71EmergencyClerkJurisdiction .stay true true true false = false := rfl
example : article71EmergencyClerkJurisdiction .excluded true true true true = false := rfl
example : article72SpecialClerkMayRule .enumeratedApplication true false = true := rfl
example : article72SpecialClerkMayRule .pleadingDuringProceedingOrExecution true false = false := rfl
example : article72HomologationRoute true false true = .referToJudgeOrCourt := rfl
example : article73SpecialClerkNonContentiousJurisdiction true true = false := rfl
example : article74ClerkReviewForum .appellateClerk = some .appellateJudge := rfl
example : article74ClerkReviewApplicationCompliant true true true 10 = true := rfl
example : article74ClerkReviewApplicationCompliant true true true 11 = false := rfl
example : article75StateMayUsePrivateDisputeProcess true true false true = false := rfl
example : article76MayRuleOnGround .charterReparationAgainstCoveredPublicDefendant true false =
    false := rfl
example : article77NoticeRequirementsMet
    ⟨true, true, true, true, 30, false, true, true, false, false⟩ = true := rfl
example : article77NoticeRequirementsMet
    ⟨true, true, true, true, 29, false, false, false, false, false⟩ = false := rfl
example : article77NoticeRequirementsMet
    ⟨true, true, true, true, 29, true, true, false, false, false⟩ = false := rfl
