import QuebecLaw.OccupationalHealthAndSafety.ProtectiveReassignmentAndEmployerClaims

namespace QuebecLaw.OccupationalHealthAndSafety

example : section32ReturnConditionsMet true false = false := rfl
example : section33ConsultationRequirementMet .specializedNursePractitioner true false true =
    false := rfl
example : section34CommissionRegulationTopicRecognized .identifyContaminants = true := rfl
example : section35ContaminantStoppageMayContinue true false false = true := rfl
example : section36PayRoute 5 true = .regularWageAndEligibleTips := by decide
example : section36PayRoute 6 true = .incomeReplacementIndemnity := by decide
example : section37ReviewRoute false true = .representativeAndEmployer := rfl
example : section37_1CommissionReviewAvailable true 11 = false := by decide
example : section37_2ReviewDecisionEffectiveDespiteContestation true = true := rfl
example : section37_3TribunalContestationAvailable true 10 = true := by decide
example : section38WorkplaceSocialBenefitsContinue true false = false := rfl
example : section39EmploymentBenefitsRetainedSubjectToSection36 true false true = true := rfl
example : section40PregnancyReassignmentMayBeRequested true true true false true = false := rfl
example : section40_1ProtectiveCertificateIssuanceRequirements .pregnancyCare true false false
    false true = true := rfl
example : section41DeliveryQualifies true false = true := rfl
example : section42Or48Sections36Through37_3Apply true = true := rfl
example : section42_1ProtectiveIndemnityExcluded true false = false := rfl
example : section43RegularEmploymentMustBeRestored true = true := rfl
example : section44TemporaryPaymentsNonrecoverable true true = true := rfl
example : section45IndemnityCostChargedToAllEmployers = true := rfl
example : section46BreastfeedingReassignmentMayBeRequested true true true true = true := rfl
example : section47BreastfeedingStoppageMayContinue true false true = false := rfl
example : section48Sections43Through45Apply true = true := rfl

example : section48_0_1ClaimMaximum 120 50 100 90 = 50 := by decide
example : section48_0_1ConcurrentStoppageAndReassignmentWithinCap 40 60 99 = false := by decide
example : section48_0_2EmployerApplicationAdmissible true true true true 130 100 100 = false := by
  decide
example : section48_0_3RecoveryLimitationStartsAt true = .commissionAwarenessOfBadFaith := rfl
example : section48_0_4RepaymentNoticeComplies true true false true = false := rfl
example : section48_0_5CommissionReviewAvailable .repaymentNoticeUnderSection48_0_4 true 30 =
    true := by decide
example : section48_0_6TribunalContestationAvailable true 61 = false := by decide
example : section48_0_7DebtExigible (.reviewOrContestation false) = false := rfl
example : section48_0_8AdaptedRecoveryRulesApply true false = false := rfl
example : section48_0_9EffectiveImmediatelyDespiteReviewOrContestation true = true := rfl
example : section48_0_10EmployerPaymentsChargedToAllEmployers = true := rfl

example : section48_1ProtocolMandateSatisfied true true true false = false := rfl
example : section48_2ProtocolPublicationSatisfied true true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
