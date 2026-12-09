import QuebecLaw.CivilProcedure.ProtectionOrdersSeizureAndReview

namespace QuebecLaw.CivilProcedure

private def leapDay : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2024 2 29
private def cappedEnd : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2029 2 28
private def later : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2029 3 1

example : article514RemainsInForce (.interlocutoryInjunctionDissolvedOnMerits true) false =
    true := rfl
example : article514RemainsInForce .injunctionUnderAppeal true = false := rfl
example : article514AppealJudgeMayGrantSpecifiedProvisionalStay true = true := rfl
example : article515CourtMayOrderDestructionOrRemoval true false = false := rfl
example : article515_1OrderWithinProtectiveScope true true .cease = true := rfl
example : article515_1ApplicationRouteAvailable .ministerOfJusticeForm
    (.otherPersonOrBody false true) = true := rfl
example : article515_1ApplicationRouteAvailable .briefOutlineOfAllegedFacts
    (.otherPersonOrBody false false) = false := rfl
example : article515_1ApplicationDeemedUnderOath true = true := rfl
example : article515_2OrdinaryNoticeRequirementsMet true false = false := rfl
example : article515_2WithoutNotificationDurationPermitted 10 = true := rfl
example : article515_2WithoutNotificationDurationPermitted 11 = false := rfl
example : article515_2MayExtendOrIssueBeyondTenDaysBeforeTrial true true = true := rfl
example : article515_3ApplicationRequiresUrgentTrialAndDecision true = true := rfl
example : article515_3DurationWithinInitialCap leapDay cappedEnd = true := by native_decide
example : article515_3DurationWithinInitialCap leapDay later = false := by native_decide
example : article515_3SubsequentOrderRouteAvailable .issueAnew = true := rfl
example : Article515_4ClerkNotificationFacts.requirementsMet ⟨true, true, true, false⟩ =
    false := rfl
example : article515_4TechnologicalNotificationPermitted true = true := rfl
example : article515_4ContemptProvisionsInapplicable true = true := rfl
example : article515_4OrderRemainsEnforceableDespiteContestOrAppeal false = true := rfl
example : article516SeizurePermittedAtStage (.underAppeal false) = false := rfl
example : article516Custody true = .personFromWhomPropertyWasSeized := rfl
example : article516PostjudgmentSeizureRulesApply false = true := rfl
example : article517SeizurePermitted .plaintiffMayRevendicateMovable true false = false := rfl
example : article517SeizurePermitted (.entitledToPreferenceOnPrice false) false true =
    false := rfl
example : article518SeizurePermitted true true false = false := rfl
example : article519SpouseMaySeizeOwnMovables .partitionOfParentalUnionPatrimony true true =
    true := rfl
example : article519SpouseMaySeizeOtherSpousesProperty .divorce true false true = false := rfl
example : article519CourtDeterminesCustody true = true := rfl
example : Article520PrejudgmentExecutionFacts.requirementsMet
    ⟨true, some .allDefendantsMovables, true, true, true, false, true⟩ = false := rfl
example : Article520PrejudgmentExecutionFacts.requirementsMet
    ⟨true, some .specifiedMovablesOrImmovables, true, true, false, false, true⟩ = true := rfl
example : article521FilingAndServiceTimelyIfRequired true (some (5, 5)) = true := rfl
example : article521FilingAndServiceTimelyIfRequired true (some (5, 6)) = false := rfl
example : article522DefendantMaySeekQuashing true 5 = true := rfl
example : article522DefendantMaySeekQuashing true 6 = false := rfl
example : article522QuashingDisposition false = .confirmSeizureWithScopeRevisionAvailable := rfl
example : article523GuaranteeAmount (.valueOfSeizedProperty 300) = 300 := rfl
example : article523RecognizedGuaranteeSufficient .insuranceGuaranteeingDefendantsPerformance
    false = false := rfl
example : article523DefendantMayReferRefusedGuaranteeToCourt true = true := rfl
example : article524CourtMayOrderSequestration true false = false := rfl
example : article524SelectionRequirementsMet true (some .partiesConvenedOnSpecifiedDateToChoose) =
    true := rfl
example : article524TrialCourtMayOrderWhileAppealed true true true = true := rfl
example : article525SequestratorPossessionRequirementsMet true true true false = false := rfl
example : article526ConventionalObligationsApply false = true := rfl
example : article526ClerkTaxesCostsAndRemuneration true = true := rfl
example : article526PartiesSolidarilyOweCostsAndRemuneration true = false := rfl
example : article527DisputedApplicationPresentationRequirementsMet true 4 = false := rfl
example : article527DisputedApplicationPresentationRequirementsMet true 5 = true := rfl
example : article528HasForceOfCourtJudgment true .juridicalAgreement = true := rfl
example : article528ReviewScopeCompliant true true false = false := rfl
example : article529ConclusionAvailable (.compelQualifiedOfficeholder true true) = false := rfl
example : article529ConclusionAvailable (.reviewOrQuashCoveredJudgmentOrDecision false true) =
    true := rfl
example : article529ReviewRequirementsMet false true true = false := rfl
example : article529ReviewRequirementsMet true true true = true := rfl

end QuebecLaw.CivilProcedure
