import QuebecLaw.LabourCode.EssentialServicesTribunalPowers

namespace QuebecLaw.LabourCode

example : tribunalMayInquireIntoEssentialServicesConflict .lockout true false true = true := rfl
example : tribunalMayInquireIntoEssentialServicesConflict .slowdown false true true = false := rfl
example : tribunalMayIssueEssentialServicesOrder true false false = false := rfl
example : essentialServicesOrderMeasureAvailable .requireComplianceOrAbstention true true =
    true := rfl
example : essentialServicesRedressFundIncludesAccruedInterest 100 9 = 109 := rfl
example : otherConcertedActionTriggersEssentialServicesPowers true true true = true := rfl
example : breachOfRecordedUndertakingConstitutesOrderViolation true true = true := rfl
example : essentialServicesFilingSeat "Gatineau" = .montreal := rfl
example : essentialServicesFilingSeat "Québec" = .quebec := rfl
example : essentialServicesInstrumentFilingMeetsSection111_20 .undertakingUnder111_19
    true true false = false := rfl
example : essentialServicesInstrumentHasForceOfSuperiorCourtJudgment true = true := rfl
example : essentialServicesContemptConductCondition false true false = false := rfl
example : essentialServicesContemptPenaltyWithinCap 50001 0 = false := by decide
example : tribunalMustBriefPartiesOnEssentialServicesForStrike = true := rfl
example : essentialServicesNegotiationMeetsSection111_21_1 true false = false := rfl
example : listedTribunalActProvisionExcluded .section46Paragraph2Or3 true = true := rfl
example : essentialServicesChapterMatterHasHearingAndDecisionPriority true = true := rfl

end QuebecLaw.LabourCode
