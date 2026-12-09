import QuebecLaw.Obligations.SolidaryDebtors

namespace QuebecLaw.Obligations

example : article1521IndivisibilityEstablished false = false := rfl
example : article1521IndivisibilityEstablished true = true := rfl

example : article1522PerformanceRule true 1 1 =
    .performedAsIndivisibleBetweenPartiesButDivisibleAmongHeirs := by decide
example : article1522PerformanceRule true 2 1 = .specialRuleDoesNotApply := by decide
example : article1522PerformanceRule false 1 1 = .specialRuleDoesNotApply := rfl

private def solidaryFacts : Article1523CoDebtFacts := ⟨true, true, true⟩
private def noDischargeFacts : Article1523CoDebtFacts := ⟨true, true, false⟩

example : solidaryFacts.meetsSolidaryDefinition = true := rfl
example : noDischargeFacts.meetsSolidaryDefinition = false := rfl
example : article1524SolidaryDespiteDifference solidaryFacts .conditionAppliesToOne = true := rfl
example : article1524SolidaryDespiteDifference noDischargeFacts .termAllowedToOne = false := rfl

example : article1525OperationOfEnterprise true .providingService = true := rfl
example : article1525OperationOfEnterprise false .producingOrRealizingProperty = false := rfl
example : article1525SolidarityBasis false false true = .presumedEnterpriseObligation := rfl
example : article1525SolidarityBasis true false true = .expressStipulationOrLaw := rfl
example : article1525SolidarityBasis false true false = .expressStipulationOrLaw := rfl
example : article1525SolidarityBasis false false false = .notEstablishedUnderArticle1525 := rfl

example : article1526ReparationObligationSolidary true 1 = false := by decide
example : article1526ReparationObligationSolidary true 2 = true := by decide
example : article1526ReparationObligationSolidary false 2 = false := by decide

example : article1527PaymentEffect true ⟨false, false⟩ true = .equivalentOnly := rfl
example : article1527PaymentEffect true ⟨false, true⟩ false =
    .equivalentAndExposureToAdditionalDamages := rfl
example : article1527PaymentEffect true ⟨true, false⟩ false =
    .equivalentAndExposureToAdditionalDamages := rfl
example : article1527PaymentEffect true ⟨false, false⟩ false = .outsideRule := rfl
example : article1527PaymentEffect false ⟨false, true⟩ true = .outsideRule := rfl

example : article1528DemandRule true = .paymentMayBeSoughtWithoutBenefitOfDivision := rfl
example : article1528DemandRule false = .outsideSolidaryDebtorRule := rfl

example : article1529ActionEffect true = .retainsRemedyAgainstOthersAndDefendantMayImplead := rfl
example : Article1530Defense.personalToDebtorSued.availableToDebtorSued = true := rfl
example : Article1530Defense.commonToAllCoDebtors.availableToDebtorSued = true := rfl
example : Article1530Defense.purelyPersonalToOtherCoDebtors.availableToDebtorSued = false := rfl

example : article1531ReleaseInCents true 50000 12500 = 12500 := by decide
example : article1531ReleaseInCents true 50000 60000 = 50000 := by decide
example : article1531ReleaseInCents false 50000 12500 = 0 := rfl

example : article1532RetainedSolidaryClaimInCents true true 50000 = some 50000 := rfl
example : article1532RetainedSolidaryClaimInCents true false 50000 = none := rfl

end QuebecLaw.Obligations
