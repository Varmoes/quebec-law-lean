import QuebecLaw.Obligations.PersonsInsuranceBeneficiaryDesignation

namespace QuebecLaw.Obligations

example : Article2445ProceedsPayee.specifiedBeneficiary.allowedUnderArticle2445 = true :=
  by decide
example : Article2445ProceedsPayee.bearer.allowedUnderArticle2445 = false := by decide
example : article2445MayDesignateSubrogatedPolicyholder true true = true := rfl
example : article2445MayDesignateSubrogatedPolicyholder false true = false := rfl

example : Article2446DesignationForm.inWill.sufficientForm = true := by decide
example : Article2446DesignationForm.unwritten.sufficientForm = false := by decide
example : Article2447PersonAtExigibility.exists.satisfiesExistenceRule = true := rfl
example : Article2447PersonAtExigibility.satisfiesExistenceRule
    (.conceivedButUnborn true true false) = false := rfl
example : Article2447PersonAtExigibility.satisfiesExistenceRule
    (.conceivedButUnborn true true true) = true := rfl
example : Article2447DesignatedRole.beneficiary.presumedExistenceAnchor =
    .insuredSumBecomesPayable := rfl
example : Article2447DesignatedRole.subrogatedPolicyholder.presumedExistenceAnchor =
    .precedingPolicyholderDies := rfl

example : article2448InsuredAndBeneficiary true false = .insuredSurvivedBeneficiary := rfl
example : article2448InsuredAndBeneficiary true true = .beneficiarySurvivedInsured := rfl
example : article2448SuccessivePolicyholders true = .precedingPolicyholderSurvivedSuccessor :=
  rfl
example : article2448InsuredAndBeneficiary false true = .noPresumptionUnderModelledBranch := rfl

example : Article2449DesignationClass.revocableAfterInsurerReceipt
    .marriedOrCivilUnionSpouseByNonTestamentaryWriting false = false := rfl
example : Article2449DesignationClass.otherBeneficiary.revocableAfterInsurerReceipt false =
    true := rfl
example : Article2449DesignationClass.subrogatedPolicyholder.revocableAfterInsurerReceipt
    true = true := rfl
example : article2449RevocationFormSufficient true false = false := rfl

example : article2450ClauseSurvivesWillIssue true = false := rfl
example : article2450ClauseSurvivesWillIssue false = true := rfl
example : article2450TestamentaryClausePrevails .subsequentDesignationOrRevocation true =
    false := rfl
example : article2450TestamentaryClausePrevails .earlierDesignation false = false := rfl
example : article2450TestamentaryClausePrevails .earlierDesignation true = true := rfl

example : article2451BeneficiaryDesignationStillRevocable false false = true := rfl
example : article2451BeneficiaryDesignationStillRevocable true false = false := rfl
example : article2452DesignationOrRevocationOpposable false = false := rfl
example : article2452ReceivedEarlierHasPriority 7 8 = true := by decide
example : article2452ReceivedEarlierHasPriority 7 7 = false := by decide
example : article2452InsurerDischargedByPayment true true false = false := rfl
example : article2452InsurerDischargedByPayment true true true = true := rfl
example : article2453InsurerMayAssertNullityOrForfeiture true = true := rfl

example : article2454PolicyholderEntitledToBenefits false = true := rfl
example : article2454PolicyholderEntitledToBenefits true = false := rfl
example : article2454DefaultBenefitsAppliedToDuePremium 70 100 false = 70 := by decide
example : article2454DefaultBenefitsAppliedToDuePremium 100 70 false = 70 := by decide
example : article2454DefaultBenefitsAppliedToDuePremium 100 70 true = 0 := rfl

end QuebecLaw.Obligations
