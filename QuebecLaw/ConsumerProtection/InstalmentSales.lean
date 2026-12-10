/-! Partial P-40.1 model of instalment and related credit and lease rules. -/
namespace QuebecLaw.ConsumerProtection.InstalmentSales

structure CreditDisclosures where
  prescribedModelAndAdditionalItems : Prop
  goodsDescriptionWhenApplicable : Prop
  priceDownPaymentNetCapitalAsApplicable : Prop
  chargesAndTotalObligation : Prop
  termAndCreditRateAndCapitalizationConditions : Prop
  chargeStartDateOrMethodAndPaymentSchedule : Prop
  optionalContractDisclosures : Prop
  prepaymentNotice : Prop
  securityDisclosedWhenApplicable : Prop
  insuranceChoiceNoticeWhenRequired : Prop
  variableRate : Prop
  initialRateVariationAndReferenceIndex : Prop
  variationMechanicsAndPaymentEffects : Prop
  illustrativeTermsNotice : Prop
  insufficiencyThresholdOrAutoAdjustment : Prop

def CreditDisclosures.compliant (details : CreditDisclosures) : Prop :=
  details.prescribedModelAndAdditionalItems ∧ details.goodsDescriptionWhenApplicable ∧
    details.priceDownPaymentNetCapitalAsApplicable ∧ details.chargesAndTotalObligation ∧
    details.termAndCreditRateAndCapitalizationConditions ∧
    details.chargeStartDateOrMethodAndPaymentSchedule ∧ details.optionalContractDisclosures ∧
    details.prepaymentNotice ∧ details.securityDisclosedWhenApplicable ∧
    details.insuranceChoiceNoticeWhenRequired ∧
    (details.variableRate → details.initialRateVariationAndReferenceIndex ∧
      details.variationMechanicsAndPaymentEffects ∧ details.illustrativeTermsNotice ∧
      details.insufficiencyThresholdOrAutoAdjustment)

inductive DefaultRemedy where
  | dueInstalments | acceleration (termForfeiture sections105AndFollowing : Prop)
  | repossession (sections139AndFollowing : Prop)

def DefaultRemedy.conditionsSatisfied : DefaultRemedy → Prop
  | .dueInstalments => True
  | .acceleration clause process => clause ∧ process
  | .repossession process => process

def cureOrReturnWithinNoticePeriod (requiredNoticeReceived thirtyDaysExpired : Prop) : Prop :=
  requiredNoticeReceived ∧ ¬ thirtyDaysExpired

inductive SwitchableRemedy where
  | acceleration | repossession
  deriving DecidableEq

def secondNoticeReturnExtinguishesObligation
    (secondNoticeReceived returnOrRepossessionCompleted : Prop) : Prop :=
  secondNoticeReceived ∧ returnOrRepossessionCompleted

def capacityAssessmentDeemedCompliant
    (prescribedInformationUsed collectedAsPrescribed : Prop) : Prop :=
  prescribedInformationUsed ∧ collectedAsPrescribed

def transfereeBoundByCapacitySection (postFormationTransfer transfereeApproved : Prop) : Prop :=
  postFormationTransfer ∧ transfereeApproved

inductive UsageChargeEvent where
  | leaseEnded
  | surrenderOrRepossession (commencementVerified lossMitigationSale excessProratedUse : Prop)
      (salePrice residualValue amountClaimed : Nat)
  | disaster (lostOrDestroyed excessProratedUse : Prop)
  | superiorForce (lostOrDestroyed excessWholeTermUse : Prop)
  | other

/-- The surrender or repossession branch is deferred in both archived editions. -/
def UsageChargeEvent.eligible : UsageChargeEvent → Prop
  | .leaseEnded => True
  | .surrenderOrRepossession commencement mitigation excess price residual claimed =>
    commencement ∧ mitigation ∧ excess ∧ price < residual ∧ claimed ≤ residual - price
  | .disaster loss excess | .superiorForce loss excess => loss ∧ excess
  | .other => False

def rentPaymentTimingCompliant
    (payableBeforeExpiry guaranteedResidualObligation otherwiseExigibleUsageCharge : Prop) :
    Prop :=
  payableBeforeExpiry ∨ guaranteedResidualObligation ∨ otherwiseExigibleUsageCharge

def otherPostLeaseClaimPermitted
    (overdueUnreceivedInstalments nonNormalWearLoss section15017Point1Compliant : Prop) : Prop :=
  overdueUnreceivedInstalments ∨ (nonNormalWearLoss ∧ section15017Point1Compliant)

/-- Section 131. Instalment and other credit contracts in scope. -/
def creditSubdivisionApplies
    (instalmentSale otherCreditContract : Prop) : Prop :=
  instalmentSale ∨ otherCreditContract

/-- Section 132. Definition based on merchant's retention of title. -/
def isInstalmentSale
    (merchantSellsGoodsToConsumer creditContract retainsTitleUntilAllOrPartPerformed : Prop) : Prop :=
  merchantSellsGoodsToConsumer ∧ creditContract ∧ retainsTitleUntilAllOrPartPerformed

/-- Section 133. Merchant bears superior-force risk before title transfers. -/
def merchantBearsSuperiorForceRisk
    (titleTransferredToConsumer : Prop) : Prop :=
  ¬ titleTransferredToConsumer

/-- Section 134. Base and variable-rate disclosures plus exchange value, delivery and retained title. -/
def instalmentDisclosureCompliant
    (base : CreditDisclosures) (exchangeValue deliveryDate retentionOfTitle : Prop) : Prop :=
  base.compliant ∧ exchangeValue ∧ deliveryDate ∧ retentionOfTitle

/-- Section 135. Noncompliant sale with a term transfers ownership to consumer. -/
def titlePassesDespiteRetention
    (instalmentSale divisionIIICompliant : Prop) : Prop :=
  instalmentSale ∧ ¬ divisionIIICompliant

/-- Section 136. Prohibits specified movement or repossession restrictions. -/
def instalmentProvisionProhibited
    (restrictsMovingGoodsWithinQuebecWithoutMerchantPermission authorizesRetakingWithoutExpressConsumerOrCourtConsent : Prop) : Prop :=
  restrictsMovingGoodsWithinQuebecWithoutMerchantPermission ∨ authorizesRetakingWithoutExpressConsumerOrCourtConsent

/-- Section 137. Balance exigible on judicial sale or unauthorized transfer. -/
def balanceImmediatelyDue
    (judicialSale conveyedToThirdPerson merchantConsented : Prop) : Prop :=
  judicialSale ∨ (conveyedToThirdPerson ∧ ¬ merchantConsented)

/-- Section 138. Distinguishes due instalments, acceleration if prescribed and statutory repossession. -/
def defaultRemedyAvailable
    (consumerInDefault : Prop) (remedy : DefaultRemedy) : Prop :=
  consumerInDefault ∧ remedy.conditionsSatisfied

/-- Section 139. Written notice in prescribed form before repossession. -/
def repossessionNoticeCompliant
    (written sentToConsumer prescribedModel : Prop) : Prop :=
  written ∧ sentToConsumer ∧ prescribedModel

/-- Section 140. Thirty days after receipt for cure or return, then repossession may proceed subject to other gates. -/
def repossessionWaitingPeriodSatisfied
    (consumerReceivedSection139Notice thirtyDaysExpired : Prop) : Prop :=
  consumerReceivedSection139Notice ∧ thirtyDaysExpired

/-- Section 141. Obligation extinguished after return or repossession; payments retained by merchant. -/
def returnOrRepossessionExtinguishesDebt
    (section139Notice returnOrRepossessionCompleted : Prop) : Prop :=
  section139Notice ∧ returnOrRepossessionCompleted

/-- Section 142. Court permission required when amount already paid reaches half of obligation plus down payment. -/
def courtPermissionRequired
    (consumerInDefault : Prop) (paid totalObligation downPayment : Nat) : Prop :=
  consumerInDefault ∧ totalObligation + downPayment ≤ 2 * paid

/-- Section 143. Service, preferential hearing and section 109 factors. -/
def repossessionApplicationCompliant
    (applicationServedOnConsumer heardAndDecidedByPreference section109FactsTakenIntoAccount : Prop) : Prop :=
  applicationServedOnConsumer ∧ heardAndDecidedByPreference ∧ section109FactsTakenIntoAccount

/-- Section 144. Consumer retains goods on dismissal and court may reasonably revise terms. -/
def denialOrderCompliant
    (applicationDismissed consumerAllowedToKeepGoods courtChangedTerms revisedTermsReasonable : Prop) : Prop :=
  applicationDismissed → consumerAllowedToKeepGoods ∧ (courtChangedTerms → revisedTermsReasonable)

/-- Section 145. Risk shifts to consumer from judgment, including superior force. -/
def consumerBearsRiskFromJudgment
    (retainsGoodsUnderSection144 judgmentGiven : Prop) : Prop :=
  retainsGoodsUnderSection144 ∧ judgmentGiven

/-- Section 146. Switch between acceleration and repossession after first 30 days. Separate helpers capture second notice and extinguishment. -/
def remedySwitchAvailable
    (initialRemedy newRemedy : SwitchableRemedy) (firstThirtyDaysExpired : Prop) : Prop :=
  firstThirtyDaysExpired ∧ initialRemedy ≠ newRemedy

/-- Section 147. Open credit prohibited for instalment sale. -/
def instalmentOpenCreditCompliant
    (involvesOpenCredit : Prop) : Prop :=
  ¬ involvesOpenCredit

/-- Section 148. Same-day sales only. -/
def instalmentGoodsTimingCompliant
    (allGoodsSoldSameDay : Prop) : Prop :=
  allGoodsSoldSameDay

/-- Section 149. Sections 98 and 99 do not remove instalment sale rights. -/
def instalmentRightPreserved
    (sections98Or99Apply existingRightUnder132To148 : Prop) : Prop :=
  sections98Or99Apply ∧ existingRightUnder132To148

/-- Section 150. Prescribed disclosures for other credit contracts, including variable-rate clauses. -/
def otherCreditDisclosureCompliant
    (otherCreditContract natureAndObjectDescribed : Prop) (base : CreditDisclosures) : Prop :=
  otherCreditContract ∧ natureAndObjectDescribed ∧ base.compliant

/-- Section 150.1. Long-term leases of goods in scope. -/
def longTermLeaseDivisionApplies
    (isLongTermLeaseOfGoods : Prop) : Prop :=
  isLongTermLeaseOfGoods

/-- Section 150.2. Four-month threshold and deemed term when renewable or extendible. -/
def longTermGoodsLease
    (leaseOfGoods : Prop) (initialMonths : Nat) (canExtendToFourMonthsByAgreement : Prop) : Prop :=
  leaseOfGoods ∧ (4 ≤ initialMonths ∨ canExtendToFourMonthsByAgreement)

/-- Section 150.3. Lease begins when goods are put at disposal. -/
def leasePeriodStarted
    (goodsPutAtConsumerDisposal : Prop) : Prop :=
  goodsPutAtConsumerDisposal

/-- Section 150.3.1. Precontract capacity assessment and separate safe harbour and transferee rule. -/
def capacityAssessmentCompliant
    (longTermConsumerLease assessedBeforeContract : Prop) : Prop :=
  longTermConsumerLease → assessedBeforeContract

/-- Section 150.4. Writing required for option and guaranteed residual leases; Chapter II formation standards for a written lease in scope. -/
def leaseWritingAndFormationCompliant
    (purchaseOption guaranteedResidualLease written chapterIIFormationSatisfied : Prop) : Prop :=
  ((purchaseOption ∨ guaranteedResidualLease) → written) ∧ (written → chapterIIFormationSatisfied)

/-- Section 150.5. Option price or formula and other conditions disclosed. -/
def purchaseOptionDisclosureCompliant
    (containsConventionalPurchaseOption amountOrCalculationSpecified anyOtherConditionsGiven : Prop) : Prop :=
  containsConventionalPurchaseOption → amountOrCalculationSpecified ∧ anyOtherConditionsGiven

/-- Section 150.6. Meter and contract rate, enumerated timing gates, and guarded paragraph (3)(a) surrender/repossession branch. Separate helpers capture other timing and claim limits. -/
def usageChargeMayBeClaimed
    (meterInHoursOrKilometres specifiedUnitRate : Prop) (event : UsageChargeEvent) : Prop :=
  meterInHoursOrKilometres ∧ specifiedUnitRate ∧ event.eligible

end QuebecLaw.ConsumerProtection.InstalmentSales
