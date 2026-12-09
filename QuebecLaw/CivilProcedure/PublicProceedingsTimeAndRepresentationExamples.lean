import QuebecLaw.CivilProcedure.PublicProceedingsTimeAndRepresentation

namespace QuebecLaw.CivilProcedure

private def jan31Leap : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2024 1 31
private def feb29Leap : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2024 2 29
private def jan1 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 1 1
private def jan2 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 1 2
private def jan5 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 1 5
private def june30 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 6 30
private def july1 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 7 1

example : article78NoticeRequired true .evidenceDisclosureOrExclusion = false := rfl
example : article78NoticeRequired true .other = true := rfl
example : article78MustOrderServiceAndPostpone true true 10 .ordinary = false := rfl
example : article78MustOrderServiceAndPostpone true true 9 .ordinary = true := rfl
example : article78MustOrderServiceAndPostpone true true 1 .waivedByAttorneyGeneral = false := rfl
example : article78MustOrderServiceAndPostpone true true 1
    (.shortenedByCourtToPreventIrreparablePrejudice false) = true := rfl
example : article79PublicInterestStepAvailable true
    .attorneyGeneralAppealsWhetherOrNotPreviouslyParty = true := rfl
example : article80ForcedExecutionBarApplies true true = false := rfl
example : article80MinisterOfFinancePaymentSource true false = some .consolidatedRevenueFund :=
  rfl
example : article81InitialBarEffect .government .judicialReview true false = .courtBarred := rfl
example : article81InitialBarEffect .government .judicialReview true true =
    .courtMayMakeJurisdictionalException := rfl
example : CourtCalendar.ordinarilyClosed jan2 false = true := by native_decide
example : CourtCalendar.withinFirstInstanceRecess june30 false = false := by native_decide
example : CourtCalendar.withinFirstInstanceRecess june30 true = true := by native_decide
example : CourtCalendar.withinFirstInstanceRecess july1 false = true := by native_decide
example : article82UrgentApplicationMayBeHeardOnClosedDay true true true = true := rfl
example : article82FirstInstanceCourtMustHearDuringRecess true .family = true := rfl
example : article82MaySetRecessMeritsTrialDate false = false := rfl
example : article82PriorityRank .habeasCorpus < article82PriorityRank .personalIntegrity := by decide
example : article83NominalLastDay jan31Leap (.calendarMonths 1) = feb29Leap := by native_decide
example : article83NominalLastDay jan1 (.wholeDays 1) = jan2 := by native_decide
example : article83LastDay jan1 (.wholeDays 1)
    (fun date => date.weekday == .sunday) (fun _ => true) 5 = some jan5 := by native_decide
example : article83LastDay jan1 (.wholeDays 1)
    (fun date => date.weekday == .sunday) (fun _ => true) 2 = none := by native_decide
example : article84CourtMayExtendTimeLimit true false true = false := rfl
example : article84CourtMayExtendTimeLimit true true false = true := rfl
example : article84CourtMayShortenTimeLimit false true true = true := rfl
example : article84CourtMayRelieveDefaultConsequences false = false := rfl
example : article85SufficientInterestRequired true = true := rfl
example : article85PublicInterestFactorsMet true true false = false := rfl
example : article86MayRepresentInCourt false .notary = false := rfl
example : article86MayRepresentInCourt true .notary = true := rfl
example : article87ProfessionalRepresentationRequired
    (.partnershipAssociationOrGroupWithoutPersonality true) = false := rfl
example : article87ProfessionalRepresentationRequired .legalPerson = true := rfl
example : article87ProfessionalRequirementMet false .notary = false := rfl
example : article88NonLawyerMandataryPermitted
    .distributionOfExecutionMoneyForLegalPersonOrGroup true = true := rfl
example : article89ActsInOwnNameAndCapacity .mandataryFulfillingProtectionMandate = true := rfl

end QuebecLaw.CivilProcedure
