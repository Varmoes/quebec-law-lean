import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions931To960

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

/-- Section 350.0.2. The aggregate uses the last taxation year ending in the fiscal year, in cents. -/
def reportingInstitution (c : Context)
    (prescribedPersonOrClass financialInstitutionDuringYear registrantDuringYear : Prop)
    (qualifyingIncomeCents taxationYearDays : Nat) : Prop :=
  c.sectionApplies "350.0.2" ∧ ¬ prescribedPersonOrClass ∧ financialInstitutionDuringYear ∧
    registrantDuringYear ∧ 200000000 * taxationYearDays < 365 * qualifyingIncomeCents

def informationReturnOnTime (c : Context) (isReportingInstitution prescribedReturn : Prop)
    (filedOn sixMonthsAfterYearEnd : Nat) : Prop :=
  c.sectionApplies "350.0.3" ∧ isReportingInstitution ∧ prescribedReturn ∧ filedOn ≤ sixMonthsAfterYearEnd

def reportingEstimateRequired (c : Context)
    (reportingInstitution mustReportAmount actualAmount reasonablyAscertainableByDeadline : Prop) : Prop :=
  c.sectionApplies "350.0.4" ∧ reportingInstitution ∧ mustReportAmount ∧
    ¬ actualAmount ∧ ¬ reasonablyAscertainableByDeadline

def reportingReliefAvailable (c : Context)
    (reportingInstitutionOrClass prescribedInformationOrReportedActualAmount : Prop) : Prop :=
  c.sectionApplies "350.0.5" ∧ reportingInstitutionOrClass ∧ prescribedInformationOrReportedActualAmount

/-- Section 350.1, exact rational form of 9.975 / 109.975. -/
def couponTaxFraction : Rat := 9975 / 109975

def couponDefinition (c : Context) (ticketReceiptOrOtherDevice giftCertificate barterUnit : Prop) : Prop :=
  c.sectionApplies "350.1" ∧ ticketReceiptOrOtherDevice ∧ ¬ giftCertificate ∧ ¬ barterUnit

def reimbursableCouponTax (c : Context)
    (registrantAcceptedForNonZeroRatedTaxableSupply fixedDollarCoupon
      reasonablyExpectsThirdPartyPayment section425 : Prop)
    (couponValue taxWithoutCoupon collectible deemedCollected payable : Rat) : Prop :=
  c.sectionApplies "350.2" ∧ registrantAcceptedForNonZeroRatedTaxableSupply ∧
    fixedDollarCoupon ∧ reasonablyExpectsThirdPartyPayment ∧ ¬ section425 ∧
    collectible = taxWithoutCoupon ∧ deemedCollected = couponTaxFraction * couponValue ∧
    payable = collectible - deemedCollected

def nonReimbursableCouponRefund (c : Context)
    (qualifyingFixedDollarOrPercentCoupon noExpectedThirdPartyPayment treatedAsPartialCash : Prop)
    (couponValue refund : Rat) : Prop :=
  c.sectionApplies "350.3" ∧ qualifyingFixedDollarOrPercentCoupon ∧
    noExpectedThirdPartyPayment ∧ treatedAsPartialCash ∧ refund = couponTaxFraction * couponValue

def reducedCouponConsideration (c : Context)
    (registrantAcceptedCouponForSupply section350Point2RulesApply : Prop)
    (otherwiseDeterminedConsideration discountOrExchangeValue consideration : Rat) : Prop :=
  c.sectionApplies "350.4" ∧ registrantAcceptedCouponForSupply ∧
    ¬ section350Point2RulesApply ∧ consideration = otherwiseDeterminedConsideration - discountOrExchangeValue

def thirdPartyCouponRefund (c : Context)
    (qualifyingNonZeroRatedSupply fixedDollarCoupon payerRedeemsInCommercialActivity
      payerRegisteredAtPayment section449Applies prescribedRegistrantUnder279 : Prop)
    (couponValue refund : Rat) : Prop :=
  c.sectionApplies "350.5" ∧ qualifyingNonZeroRatedSupply ∧ fixedDollarCoupon ∧
    payerRedeemsInCommercialActivity ∧ payerRegisteredAtPayment ∧ ¬ section449Applies ∧
    ¬ prescribedRegistrantUnder279 ∧ refund = couponTaxFraction * couponValue

def supplierRebateRefund (c : Context)
    (qualifyingSupplyAndAcquisition rebatePaidWithWrittenTaxIndication section449Applies : Prop)
    (rebate refund : Rat) : Prop :=
  c.sectionApplies "350.6" ∧ qualifyingSupplyAndAcquisition ∧ rebatePaidWithWrittenTaxIndication ∧
    ¬ section449Applies ∧ refund = couponTaxFraction * rebate

/-- Section 350.6(2), for a recipient entitled to a refund or rebate on acquisition. -/
def recipientRebateTaxDeemedCollected (c : Context)
    (qualifyingRebateUnderSection350Point6 recipientRegistrant entitledToAcquisitionRefundOrRebate : Prop)
    (entitledAmount acquisitionTax rebatePaid deemedTax : Rat) : Prop :=
  c.sectionApplies "350.6" ∧ qualifyingRebateUnderSection350Point6 ∧ recipientRegistrant ∧
    entitledToAcquisitionRefundOrRebate ∧ 0 < acquisitionTax ∧
    deemedTax = couponTaxFraction * (entitledAmount / acquisitionTax) * rebatePaid

def giftCertificateIssueDeemedNotSupply (c : Context)
    (isGiftCertificate issuedOrSoldForConsideration : Prop) : Prop :=
  c.sectionApplies "350.7" ∧ isGiftCertificate ∧ issuedOrSoldForConsideration

def giftCertificateDeemedMoney (c : Context)
    (isGiftCertificate givenAsConsiderationForPropertyOrService : Prop) : Prop :=
  c.sectionApplies "350.7" ∧ isGiftCertificate ∧ givenAsConsiderationForPropertyOrService

def barterExchangeNetwork (c : Context)
    (eachMemberAgreesInWriting creditsUsableBetweenMembers singleAccountAdministrator : Prop) : Prop :=
  c.sectionApplies "350.7.1" ∧ eachMemberAgreesInWriting ∧ creditsUsableBetweenMembers ∧
    singleAccountAdministrator

def barterDesignationApplication (c : Context) (isAdministrator prescribedFormInformationAndFiling : Prop) : Prop :=
  c.sectionApplies "350.7.2" ∧ isAdministrator ∧ prescribedFormInformationAndFiling

def barterDesignationNoticeRequired (c : Context) (ministerReceivedApplication madeDesignation : Prop) : Prop :=
  c.sectionApplies "350.7.3" ∧ ministerReceivedApplication ∧ madeDesignation

def barterMemberNoticeRequired (c : Context) (administratorReceivedDesignation memberOfNetwork : Prop) : Prop :=
  c.sectionApplies "350.7.4" ∧ administratorReceivedDesignation ∧ memberOfNetwork

def designatedBarterUnitConsiderationNil (c : Context)
    (giverMemberOrAdministrator designationEffective gaveValueInExchangeForUnit : Prop)
    (consideration : Rat) : Prop :=
  c.sectionApplies "350.7.5" ∧ giverMemberOrAdministrator ∧ designationEffective ∧
    gaveValueInExchangeForUnit ∧ consideration = 0

inductive BarterActivity where
  | qualifyingAccountOperation | creditUnit | supplyReceiveOrRedeemUnit | arrangeQualifyingActivity | other
  deriving DecidableEq

def barterActivityNotFinancialService (c : Context) (activity : BarterActivity) : Prop :=
  c.sectionApplies "350.7.6" ∧ activity ≠ .other

def issuerDistributor (c : Context) (suppliesIssuerRightAsMandatary suppliesIssuerRightOnOwnBehalf
    acceptsBetForIssuer makesSpecifiedGamingMachineSupplyToIssuer : Prop) : Prop :=
  c.sectionApplies "350.8" ∧
    (suppliesIssuerRightAsMandatary ∨ suppliesIssuerRightOnOwnBehalf ∨
      acceptsBetForIssuer ∨ makesSpecifiedGamingMachineSupplyToIssuer)

def distributorTaxDeemedNotPayable (c : Context) (taxableIssuerRightSupplyToDistributor : Prop) : Prop :=
  c.sectionApplies "350.9" ∧ taxableIssuerRightSupplyToDistributor

def distributorSupplyAttributedToIssuer (c : Context)
    (distributorSuppliesIssuerRight recipientNeitherIssuerNorAnotherDistributor : Prop) : Prop :=
  c.sectionApplies "350.10" ∧ distributorSuppliesIssuerRight ∧ recipientNeitherIssuerNorAnotherDistributor

def qualifyingDistributorMachineSupplyDisregarded (c : Context)
    (specifiedGamingMachineSupply suppliedByDistributorToIssuer : Prop) : Prop :=
  c.sectionApplies "350.11" ∧ specifiedGamingMachineSupply ∧ suppliedByDistributorToIssuer

def gamingAmountNotConsideration (c : Context)
    (issuerBonusOrPrizeForDistributorRightsSupplies distributorPaysIssuerForPropertyDamage : Prop) : Prop :=
  c.sectionApplies "350.12" ∧
    (issuerBonusOrPrizeForDistributorRightsSupplies ∨ distributorPaysIssuerForPropertyDamage)

def cryptoassetDefinition (c : Context)
    (property prescribedProperty representsValueDigitally existsOnlyAtPublicLedgerAddress : Prop) : Prop :=
  c.sectionApplies "350.12.1" ∧ property ∧ ¬ prescribedProperty ∧ representsValueDigitally ∧
    existsOnlyAtPublicLedgerAddress

def miningAcquisitionDeemedNonCommercial (c : Context)
    (acquiredOrBroughtIntoQuebec forUseConsumptionOrSupplyConnectedWithMining exceptionApplies : Prop) : Prop :=
  c.sectionApplies "350.12.2" ∧ acquiredOrBroughtIntoQuebec ∧
    forUseConsumptionOrSupplyConnectedWithMining ∧ ¬ exceptionApplies

def miningUseDeemedNonCommercial (c : Context)
    (consumedUsedOrSuppliedConnectedWithMining exceptionApplies : Prop) : Prop :=
  c.sectionApplies "350.12.3" ∧ consumedUsedOrSuppliedConnectedWithMining ∧ ¬ exceptionApplies

def miningActivityAndPaymentDeemedNotSupplies (c : Context)
    (receivedPaymentForMining exceptionApplies : Prop) : Prop :=
  c.sectionApplies "350.12.4" ∧ receivedPaymentForMining ∧ ¬ exceptionApplies

def miningException (c : Context)
    (performedForOtherPerson otherPersonKnown groupIncludesMiner otherPersonIsOperator
      nonResidentNonArmsLength otherPersonDownstreamRequirementsMet : Prop) : Prop :=
  c.sectionApplies "350.12.5" ∧ performedForOtherPerson ∧ otherPersonKnown ∧
    (groupIncludesMiner → ¬ otherPersonIsOperator) ∧
    (nonResidentNonArmsLength → otherPersonDownstreamRequirementsMet)

def passThroughSupply (c : Context) (taxableSupplyOfCorporealMovablePropertyOrService : Prop)
    (consideration upstreamConsideration : Rat) : Prop :=
  c.sectionApplies "350.13" ∧ taxableSupplyOfCorporealMovablePropertyOrService ∧
    consideration = upstreamConsideration

def buyerDesignationApplication (c : Context)
    (prescribedFormInformationAndFiling allOrSubstantiallyAllOrdinarySuppliesPassThrough
      originalSupplierDeliversDirectlyForEverySupply ultimateRecipientPaysSupplierForEverySupply : Prop) : Prop :=
  c.sectionApplies "350.14" ∧ prescribedFormInformationAndFiling ∧
    allOrSubstantiallyAllOrdinarySuppliesPassThrough ∧ originalSupplierDeliversDirectlyForEverySupply ∧
    ultimateRecipientPaysSupplierForEverySupply

def buyerDesignationNoticeRequired (c : Context) (ministerReceivedApplication buyerDesignated : Prop) : Prop :=
  c.sectionApplies "350.15" ∧ ministerReceivedApplication ∧ buyerDesignated

end QuebecLaw.QuebecSalesTax.Provisions931To960
