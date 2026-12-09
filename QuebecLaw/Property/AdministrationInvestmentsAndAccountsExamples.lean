import QuebecLaw.Property.AdministrationInvestmentsAndAccounts

namespace QuebecLaw.Property

example : Article1339Investment.presumedSound
    (.bondOrEvidenceOfIndebtedness (.company false true false false)) = false := rfl
example : Article1339Investment.presumedSound (.hypothecaryClaim true false 68 100 20 4) =
    true := by decide
example : Article1339Investment.presumedSound (.hypothecaryClaim true false 68 100 20 3) =
    false := by decide
example : Article1339Investment.presumedSound (.commonShares true true 100 100) = false := by decide
example : Article1339Investment.presumedSound (.fundOrPrivateTrustSecurities true 60 100) =
    true := by decide
example : investmentNotProhibitedByArticle1340 true false = false := rfl
example : investmentSelectionFactorsConsidered true false false = true := rfl
example : administratorMayDepositEntrustedMoney 31 true false false = false := by decide
example : administratorMayDepositEntrustedMoney 31 true false true = true := by decide
example : administratorMayMaintainExistingOrReplacementInvestment true false = true := rfl
example : administratorLiableWithoutFurtherProofOfFault true false = false := rfl
example : investmentNamingMeetsArticle1344 .beneficiary false = false := rfl
example : administrationApportionmentMeetsArticle1345 false false true = true := rfl
example : defaultRevenueDebit .judicialAccountCost true = .noClassificationByArticle1346 := rfl
example : defaultRevenueDebit .remunerationOrReasonableJointAdministrationExpense false =
    .half := rfl
example : expensePortionGenerallyDebitedToCapital .taxesAttributableToCapital true = true := rfl
example : netRevenueEntitlementStart (some 10) (some 20) 30 = 10 := rfl
example : distributionDueDate none 12 = 12 := rfl
example : beneficiaryEntitledAtExtinction (.dividend false) = false := rfl
example : administratorSummaryAccountFrequencyMeetsArticle1351 true = true := rfl
example : interestedPersonMayApplyForExpertAudit true false = false := rfl
example : multipleAdministratorsMustRenderSingleAccount true false = true := rfl
example : administratorMustAllowBeneficiaryToExamineRecords true true = true := rfl

end QuebecLaw.Property
