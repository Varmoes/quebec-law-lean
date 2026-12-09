import QuebecLaw.LabourStandards.CommissionPowersAndContributions

namespace QuebecLaw.LabourStandards

example : section28_1ContributionTermsAuthorized true false = false := rfl
example : section29_7ContributionRateWithinLimit 1 100 = true := by decide
example : section29_7ContributionRateWithinLimit 2 100 = false := by decide
example : section32TransmissionAndApprovalRequired .committees = false := rfl
example : section35GovernmentMayApprove .clothingIndustryReports true = true := rfl
example : section39CommissionPowerRecognized (.interveneInLabourStandardsProceeding true) =
    false := rfl
example : section39_5PartialPaymentConsentSufficient (.group 2 4) = false := by decide
example : section39_8CommissionRecoverySuitAvailable true true false = true := rfl
example : section39_0_0_1CommissionMustEnsureEnforcement
    ⟨true, true, true, true, true, true, true, false⟩ = false := rfl
example : section39_0_0_2SuperiorCourtJudgmentEffectFrom true true 8 = some 8 := rfl
example : section39_0_0_3OppositionAvailable true true (.civilCodeArticle3155Paragraph 6) =
    false := by decide
example : section39_0_0_4AdvisoryCommitteeRequirements true true true
    ⟨true, true, true, true, true, true, true, true, false⟩ = false := rfl
example : section39_0_0_5CommitteeAdministrationComplies true true false = false := rfl
example : section39_0_0_6MemberExpensesReimbursable true false = false := rfl
example : section39_0_0_7OpinionBindsCommission = false := rfl

example : section39_0_1EmployerSubjectToContribution .fabrique true = false := by decide
example : section39_0_1Remuneration true 100 90 5 2 = 107 := rfl
example : section39_0_1RemunerationFullyExcluded (.exclusiveInDwellingCareAndRelatedDuties true) =
    false := rfl
example : section39_0_1HealthExclusionWithinProportion .creeHealthAndSocialServicesAct 50 100 1 2 =
    true := by decide
example : section39_0_1EmployeeWorksInQuebec (.bothDuringRegularPeriod true) = false := rfl
example : section39_0_1EmployeeWorksInQuebec .ordinarilyBothForOtherRemuneration = true := rfl
example : section39_0_1OtherEmployerDeemedToPay ⟨true, true, true, true, true, true, true⟩ =
    false := rfl
example : section39_0_2ContributionNumerator 1000 1 (some (.leatherGloves, 100, 2)) = 1200 := rfl
example : section39_0_3PaymentComplies true true 6 5 = false := by decide
example : section39_0_4AnnualStatementComplies true true false = false := rfl
example : section39_0_5AnnualNetRemittance 60 20 5 = 35 := by decide
example : section39_0_6FiscalRulesTakePrecedence 144 = true := by decide

end QuebecLaw.LabourStandards
