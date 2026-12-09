import QuebecLaw.Family.ParentalUnionPatrimonyAndAllowance

namespace QuebecLaw.Family

example : article521_29PatrimonyEstablished true = true := rfl
example : article521_30Included .familyResidenceOrRightOfUse true true false = true := rfl
example : article521_30Included .motorVehicleUsedForFamilyTravel true false false = false := rfl
example : article521_30Included .familyResidenceOrRightOfUse true true true = false := rfl
example : article521_31MayChangeComposition true true = true := rfl
example : article521_31ExclusionFormSatisfied true false = false := rfl
example : article521_31ExclusionEffectiveDate (some 10) = some 10 := rfl
example : article521_32ProtectedAdultAgreementConditions true true true false = false := rfl
example : article521_32MayChallenge true true true = false := rfl
example : article521_33WithdrawalEffectiveDate true true (some 10) = some 10 := rfl
example : article521_33WithdrawalEffectiveDate (Date := Nat) true true none = none := rfl
example : article521_33PatrimonyDeemedNeverEstablished true 90 = true := rfl
example : article521_33PatrimonyDeemedNeverEstablished true 91 = false := rfl
example : article521_34EqualPartitionRecipients .unionEnded true = some .survivingSpouseAndHeirs :=
  rfl
example : article521_35NetValue 100 45 [20, 15] = 90 := rfl
example : article521_36ContributionEligible true .fruitsOrRevenueOfQualifyingSource = true := rfl
example : article521_36DeductionRatio 1 1 3 1 = some (4, 3) := rfl
example : article521_36DeductionRatio 1 1 0 1 = none := rfl
example : article521_36ReinvestmentDeductionApplies true true = true := rfl
example : article521_37PaymentPermitted (.givingInPayment true false) = false := rfl
example : article521_38CourtMayAwardProperty true = true := rfl
example : article521_38CourtMayOrderInstalments true false = false := rfl
example : article521_38CourtMayOrderExecutionMeasure true = true := rfl
example : article521_39CourtMayAwardCompensatoryPayment true true
    (.alienatedOrMisappropriatedInPrecedingYear false) = false := rfl
example : article521_39CourtMayAwardCompensatoryPayment true true
    (.alienatedMoreThanYearBefore true) = true := rfl
example : article521_40CourtMayDepartFromEqualPartition false true = false := rfl
example : article521_41RenunciationPermitted true .recordedJudicialDeclarationInFamilyMatter =
    true := rfl
example : article521_41DeemedAccepted true false = true := rfl
example : article521_42NotarialRenunciationMayBeAnnulled true true false = true := rfl
example : article521_43MayApply
    .regularEnterpriseCooperationEndedDueToAlienationDissolutionOrLiquidation true = true := rfl
example : article521_43AdvantagesConsidered .death true false = false := rfl
example : article521_44NoSpecificMeansPrescribed .impoverishment = true := rfl
example : article521_45CourtMayAwardProvisionForCosts true = true := rfl
example : article521_46CourtValuationBase true false 12 8 = some 8 := rfl
example : article521_46CourtValuationBase true true 12 8 = none := rfl
example : article521_46FamilyResidenceChaptersApply (.propertyRights true) = true := rfl
example : article521_46MinisterMaySetValuationStandardByRegulation .enrichment = true := rfl
example : article521_47PartialPaymentAgreement true true = true := rfl
example : article521_47AllowanceAfterPayment 12 8 = 4 := rfl

end QuebecLaw.Family
