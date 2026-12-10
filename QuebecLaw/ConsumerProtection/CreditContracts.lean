namespace QuebecLaw.ConsumerProtection.CreditContracts

/-- Section 62. Cancellation by operation of law. -/
def itinerantContractCancelled (validReturnOfGoods validNoticeOrFormSent : Prop) : Prop :=
  validReturnOfGoods ∨ validNoticeOrFormSent

/-- Section 63. Refund and merchant restitution within 15 days. -/
def itinerantRefundDutiesComply (allSumsIncludingThirdPartyRefunded returnedTradeInOrPaidGreaterValue merchantAssumedRestitutionCosts : Prop) (daysAfterCancellation : Nat) : Prop :=
  allSumsIncludingThirdPartyRefunded ∧ returnedTradeInOrPaidGreaterValue ∧ merchantAssumedRestitutionCosts ∧ daysAfterCancellation ≤ 15

/-- Section 64. Risk allocation including superior force. -/
def itinerantMerchantBearsRisk (contractGoods withinSection63Period tradeInOrPaymentGoods notRestored : Prop) : Prop :=
  (contractGoods ∧ withinSection63Period) ∨ (tradeInOrPaymentGoods ∧ notRestored)

/-- Section 65. Limitation on cancellation due to consumer fault. -/
def itinerantCancellationBarApplies (cannotReturnInReceivedCondition dueToActOrFaultConsumerLiableFor : Prop) : Prop :=
  cannotReturnInReceivedCondition ∧ dueToActOrFaultConsumerLiableFor

/-- Section 66. Scope of credit division. -/
def creditDivisionApplies (creditContract : Prop) : Prop :=
  creditContract

/-- Section 67. Definition of credit period. -/
def creditPeriodComplies (days : Nat) : Prop :=
  days ≤ 35

/-- Section 68. Net capital calculation by contract type. -/
def netCapitalComplies (loanMoney : Bool) (actualAmountReceivedOrCredited amountActuallyExtendedExcludingCreditCharges netCapital : Nat) : Prop :=
  if loanMoney then netCapital = actualAmountReceivedOrCredited else netCapital = amountActuallyExtendedExcludingCreditCharges

/-- Section 69. Amount payable above net capital and, when relevant, down payment. -/
def creditChargeAmountComplies (contractInvolvingCredit : Bool) (contractAmount netCapital downPayment creditCharges : Nat) : Prop :=
  contractAmount = netCapital + creditCharges + (if contractInvolvingCredit then downPayment else 0)

/-- Section 70. Credit charge components and exclusions. -/
def creditChargeComponentIncluded (statutoryChargeComponent statutoryOrRegulatoryExclusion : Prop) : Prop :=
  statutoryChargeComponent ∧ ¬ statutoryOrRegulatoryExclusion

/-- Section 71. Credit charge disclosure by contract type. -/
def chargeDisclosureComplies (openCredit expressedInDollarsAndCents entireTermStated statementPeriodStated : Prop) : Prop :=
  expressedInDollarsAndCents ∧ (openCredit → statementPeriodStated) ∧ (¬ openCredit → entireTermStated)

/-- Section 72. Annual percentage and excluded components. -/
def creditRateDisclosureComplies (annualPercentage regulatoryCalculationAndDisclosure excludesPublicRegisterFees openCredit excludesAdditionalOpenCreditComponents : Prop) : Prop :=
  annualPercentage ∧ regulatoryCalculationAndDisclosure ∧ excludesPublicRegisterFees ∧ (openCredit → excludesAdditionalOpenCreditComponents)

/-- Section 73. Consumer cancellation without costs and applicable windows. -/
def creditCancellationTimely (loanOrContractInvolvingCredit highCostUnder103point4 bothHaveDuplicates : Prop) (daysAfterBothHadDuplicates : Nat) : Prop :=
  bothHaveDuplicates ∧ ((highCostUnder103point4 ∧ daysAfterBothHadDuplicates ≤ 10) ∨ (loanOrContractInvolvingCredit ∧ daysAfterBothHadDuplicates ≤ 2))

/-- Section 74. Exercise of money loan or open credit cancellation rights. -/
def loanOrOpenCreditCancellationMethodComplies (hasIndependentCancellationRight capitalReceivedWithDuplicates returnedNetCapitalOrUsedCredit writtenNoticeSent : Prop) : Prop :=
  hasIndependentCancellationRight ∧ (returnedNetCapitalOrUsedCredit ∨ (¬ capitalReceivedWithDuplicates ∧ writtenNoticeSent))

/-- Section 75. Exercise of cancellation involving goods. -/
def creditGoodsCancellationMethodComplies (hasIndependentCancellationRight goodsDeliveredWithDuplicates returnedGoods writtenNoticeSent : Prop) : Prop :=
  hasIndependentCancellationRight ∧ (returnedGoods ∨ (¬ goodsDeliveredWithDuplicates ∧ writtenNoticeSent))

/-- Section 76. Dissolution by operation of law. -/
def creditContractDissolved (qualifyingReturnOfGoodsCapitalOrUsedCredit qualifyingNoticeSent : Prop) : Prop :=
  qualifyingReturnOfGoodsCapitalOrUsedCredit ∨ qualifyingNoticeSent

/-- Section 77. Mutual restitution and merchant costs. -/
def creditRestitutionComplies (cancelledUnder73 promptlyReturnedMutualReceipts merchantBearsRestitutionCosts : Prop) : Prop :=
  cancelledUnder73 → promptlyReturnedMutualReceipts ∧ merchantBearsRestitutionCosts

/-- Section 78. Merchant bears loss and deterioration risk. -/
def creditMerchantBearsRisk (goodsFormObjectOfContract beforeExpiryOfSection73Period : Prop) : Prop :=
  goodsFormObjectOfContract ∧ beforeExpiryOfSection73Period

/-- Section 79. Bar on cancellation for consumer-caused inability to return. -/
def creditCancellationBarApplies (cannotReturnGoodsInOriginalCondition consumerLiableActOrFaultCausedInability : Prop) : Prop :=
  cannotReturnGoodsInOriginalCondition ∧ consumerLiableActOrFaultCausedInability

/-- Section 80. Written evidence and demand-loan exception. -/
def creditWritingComplies (loanPayableOnDemand evidencedInWriting : Prop) : Prop :=
  loanPayableOnDemand ∨ evidencedInWriting

/-- Section 81. One-rate requirement for non-open credit. -/
def creditRateCountComplies (openCredit : Prop) (rateCount : Nat) : Prop :=
  openCredit ∨ rateCount = 1

/-- Section 83. Rate cannot exceed the lesser limit. -/
def rateChargedWithinCeiling (actualRate statutoryRate contractRate : Nat) : Prop :=
  actualRate ≤ statutoryRate ∧ actualRate ≤ contractRate

/-- Section 84. One deferred payment in each period. -/
def deferredPaymentCountComplies (deferredPaymentsInPeriod : Nat) : Prop :=
  deferredPaymentsInPeriod ≤ 1

/-- Section 85. Accrual limitation for delayed first payment. -/
def earlyAccrualProhibited (beforeStartOfFirstPaymentPeriod : Prop) (firstPaymentDaysAfterFormation : Nat) : Prop :=
  35 < firstPaymentDaysAfterFormation ∧ beforeStartOfFirstPaymentPeriod

/-- Section 86. No accrual or demand before late principal performance. -/
def prePerformanceChargeOrDemandProhibited (beforePerformance : Prop) (daysToPrincipalPerformance : Nat) : Prop :=
  7 < daysToPrincipalPerformance ∧ beforePerformance

/-- Section 87. Equal deferred payments except final payment. -/
def deferredAmountsComply (openCredit allNonfinalPaymentsEqual finalNoGreaterThanOtherPayments : Prop) : Prop :=
  openCredit ∨ (allNonfinalPaymentsEqual ∧ finalNoGreaterThanOtherPayments)

/-- Section 88. Exemption from sections 84, 85 and 87. -/
def seasonalOrBusinessPaymentExemption (qualifyingSeasonalIncome seasonalClauseProperAndSpeciallySigned goodsNeededForTradeArtOrProfession tradeClauseProperAndSpeciallySigned : Prop) : Prop :=
  (qualifyingSeasonalIncome ∧ seasonalClauseProperAndSpeciallySigned) ∨ (goodsNeededForTradeArtOrProfession ∧ tradeClauseProperAndSpeciallySigned)


/-- Section 62. A linked contract falls with the itinerant contract. -/
def relatedItinerantContractCancelled
    (itinerantContractCancelled linkedContract resultsFromItinerantMerchantAction : Prop) : Prop :=
  itinerantContractCancelled ∧ linkedContract ∧ resultsFromItinerantMerchantAction

/-- Section 67. Total obligation is measured in the same monetary unit for both components. -/
def totalCreditObligation (netCapital creditCharges : Nat) : Nat := netCapital + creditCharges

/-- Section 88. A merchant may rely on a qualifying declaration unless known to be false. -/
def declarationRelianceAllowed (qualifyingDeclaration knowsFalse : Prop) : Prop :=
  qualifyingDeclaration ∧ ¬ knowsFalse

end QuebecLaw.ConsumerProtection.CreditContracts
