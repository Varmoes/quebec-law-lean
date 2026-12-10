import QuebecLaw.FinancialDistribution.RepresentativesAndClientDuties

namespace QuebecLaw.FinancialDistribution.DistributorProtectionAndOffences

/-- Section 438. Liability for resulting client injury when distributor sells after insurer’s notice terminating distribution. -/
def distributorLiableForWithdrawalSale
    (insurerNotifiedDistributorOfEndOfDistribution soldProductAfterNotice clientInjuryResulted : Prop) : Prop :=
  insurerNotifiedDistributorOfEndOfDistribution ∧ soldProductAfterNotice ∧ clientInjuryResulted

/-- Section 439. Bars specifically tied insurance, undue pressure and fraudulent tactics. -/
def distributorSalesProhibition
    (conditionsContractOnInsuranceWithSpecifiedInsurer appliesUnduePressure usesFraudulentInducement : Prop) : Prop :=
  conditionsContractOnInsuranceWithSpecifiedInsurer ∨ appliesUnduePressure ∨ usesFraudulentInducement

/-- Section 440. Distributor must give prescribed ten-day rescission notice subject to short-term exception in §441. -/
def distributorRescissionNoticeRequired
    (causesClientToEnterInsuranceWhenContractMade insuranceExpiresWithinTenDays : Prop) : Prop :=
  causesClientToEnterInsuranceWhenContractMade ∧ ¬ insuranceExpiresWithinTenDays

/-- Section 441. Registered-mail rescission within ten days, except for short-term insurance. First contract retains effects. -/
def rescindSimultaneousInsurance
    (daysSinceSigning : Nat) (simultaneousInsurance registeredMail expiresWithinTenDays : Prop) : Prop :=
  RepresentativesAndClientDuties.simultaneousInsuranceRescissionAvailable daysSinceSigning simultaneousInsurance registeredMail expiresWithinTenDays

/-- Section 442. Rescission or cancellation generally cannot alter first contract, except qualifying favourable bundle conditions for remaining term. -/
def simultaneousContractTermsCompliant
    (altersContractOnInsuranceRescissionOrCancellation onlyRemovesFavourableBundledTermsForRemainder : Prop) : Prop :=
  RepresentativesAndClientDuties.simultaneousContractClauseCompliant altersContractOnInsuranceRescissionOrCancellation onlyRemovesFavourableBundledTermsForRemainder

/-- Section 442.1. Premium payable at least annually for covered contracts over one year. -/
def annualPremiumTermsCompliant
    (section426Contract termExceedsOneYear premiumPayableAtLeastOncePerYear : Prop) : Prop :=
   (section426Contract ∧ termExceedsOneYear) → premiumPayableAtLeastOncePerYear

/-- Section 443. Prescribed notice of debtor’s choice of insurer and representative when insurance is required. -/
def distributorCreditInsuranceNoticeRequired
    (financesGoodsOrServices requiresRepaymentGuaranteeInsurance : Prop) : Prop :=
  financesGoodsOrServices ∧ requiresRepaymentGuaranteeInsurance

/-- Section 444. Insurer’s confirmation provided to client within thirty days of application for adhesion. -/
def adhesionConfirmationCompliant
    (loanGranted solicitsDebtorLifeHealthOrJobLossInsurance confirmationFromInsurerDelivered : Prop) (daysAfterApplication : Nat) : Prop :=
   (loanGranted ∧ solicitsDebtorLifeHealthOrJobLossInsurance) → (confirmationFromInsurerDelivered ∧ daysAfterApplication ≤ 30)

/-- Section 461. Unauthorized representative action or holding out, subject to statutory exceptions. -/
def unauthorizedRepresentativeOffence
    (actsOrUsesTitleOrPurportsToBeRepresentative authorityAuthorization publicityExceptionOrTitleEightApplies : Prop) : Prop :=
  actsOrUsesTitleOrPurportsToBeRepresentative ∧ ¬ authorityAuthorization ∧ ¬ publicityExceptionOrTitleEightApplies

/-- Section 462. Unregistered firm action or holding out. -/
def unregisteredFirmOffence
    (actsAsFirmInSectorOrPurportsRegisteredFirm registeredWithAuthority : Prop) : Prop :=
  actsAsFirmInSectorOrPurportsRegisteredFirm ∧ ¬ registeredWithAuthority

/-- Section 462.1. Direct-to-public sector offers without natural intermediary, subject to qualified-entity and distributor exceptions. -/
def unregisteredDirectOfferingOffence
    (directPublicOfferingInSector withoutNaturalPersonIntermediary registeredFirmOrIndependentPartnership distributor : Prop) : Prop :=
  directPublicOfferingInSector ∧ withoutNaturalPersonIntermediary ∧ ¬ (registeredFirmOrIndependentPartnership ∨ distributor)

/-- Section 463. Act-contravening tied insurance offence. -/
def tiedInsuranceOffence
    (conditionsContractOnInsurance contravenesAct : Prop) : Prop :=
  conditionsContractOnInsurance ∧ contravenesAct

/-- Section 464. Act-contravening pressure or fraudulent tactics to induce financial purchase. -/
def coercionOrFraudulentInducementOffence
    (unduePressureOrFraudulentTactics toInduceFinancialPurchase contravenesAct : Prop) : Prop :=
  unduePressureOrFraudulentTactics ∧ toInduceFinancialPurchase ∧ contravenesAct

/-- Section 465. Unauthorized use of regulated similar titles or abbreviations. -/
def restrictedSimilarTitleOffence
    (usesPrescribedSimilarClaimsAdjusterOrPlannerTitleOrAbbreviation authorized : Prop) : Prop :=
  usesPrescribedSimilarClaimsAdjusterOrPlannerTitleOrAbbreviation ∧ ¬ authorized

/-- Section 466. Unauthorised holding out with enumerated eligible categories. -/
def financialPlanningHoldingOutOffence
    (purportsToOfferPlanning isFinancialPlanner independentPartnershipOrFirmActingThroughPlanner firmForWhichPlannerExclusivelyPractises : Prop) : Prop :=
  purportsToOfferPlanning ∧ ¬ (isFinancialPlanner ∨ independentPartnershipOrFirmActingThroughPlanner ∨ firmForWhichPlannerExclusivelyPractises)

/-- Section 466.1. Payment in contravention of commission-sharing statutes. -/
def unlawfulCommissionPaymentOffence
    (paidCommissionOnFinancialSaleOrService contravenes100Or143 : Prop) : Prop :=
  paidCommissionOnFinancialSaleOrService ∧ contravenes100Or143

/-- Section 467. Non-eligible recipient receives commission from prescribed payer in connection with financial sale/service. -/
def unlawfulCommissionReceiptOffence
    (section100EligiblePerson receivesCommissionFromCoveredPayer onFinancialProductSaleOrService : Prop) : Prop :=
  ¬ section100EligiblePerson ∧ receivesCommissionFromCoveredPayer ∧ onFinancialProductSaleOrService

/-- Section 468. Five offence routes including obstruction, noncompliance and fraud participation or attempt. -/
def oversightOrFraudOffence
    (contravenesAuthorityOrTribunalDecision failsTimelyRequiredInformation failedSummonsOrRefusedTestimonyOrProductionDuringInvestigationOrInspection attemptedToHinderAuthorityRepresentativeInInvestigationOrInspection participatesOrAttemptsIncludingIndirectly knewOrOughtToKnowFraudOnPerson : Prop) : Prop :=
  contravenesAuthorityOrTribunalDecision ∨ failsTimelyRequiredInformation ∨ failedSummonsOrRefusedTestimonyOrProductionDuringInvestigationOrInspection ∨ attemptedToHinderAuthorityRepresentativeInInvestigationOrInspection ∨ (participatesOrAttemptsIncludingIndirectly ∧ knewOrOughtToKnowFraudOnPerson)

/-- Section 441. A valid rescission leaves the first contract effective. -/
def firstContractRetainsEffects (insuranceRescindedUnder441 : Prop) : Prop :=
  insuranceRescindedUnder441

/-- Section 443. The creditor requires reasonable grounds to refuse proposed insurance. -/
def refusalOfAlternativeInsuranceCompliant (creditorRefusesAlternative reasonableGrounds : Prop) :
    Prop :=
  creditorRefusesAlternative → reasonableGrounds

/-- Section 443. Credit cannot be tied to the specified insurer or continued specified policy. -/
def creditTermsCompliant (tiesCreditToSpecifiedInsurer requiresSpecifiedPolicyThroughTerm
    policyExpiryCausesForfeitureOfTermOrReductionOfRights : Prop) : Prop :=
  ¬ (tiesCreditToSpecifiedInsurer ∨ requiresSpecifiedPolicyThroughTerm ∨
    policyExpiryCausesForfeitureOfTermOrReductionOfRights)

def debtorRightsRetained (rescindedCancelledOrWithdrew tookOutSatisfactoryReplacementInsurance :
    Prop) : Prop :=
  rescindedCancelledOrWithdrew ∧ tookOutSatisfactoryReplacementInsurance

end QuebecLaw.FinancialDistribution.DistributorProtectionAndOffences
