import Std

namespace QuebecLaw.DepositProtection.ResolutionIndemnityRegulation

/-- Section 1. The caller establishes the relevant resolution-order snapshot
and the legal status of the cooperative-group issuer. -/
def qualifiesAsLiability (qualifyingInstitutionOwedAtOrderSnapshot
    negotiableTransferableUnsecuredDebt subordinatedDebtObligation : Prop)
    (otherDebtAmountInCents : Nat) (tooUncertainForProof coveredContributedCapitalClaim : Prop) :
    Prop :=
  qualifyingInstitutionOwedAtOrderSnapshot ∧
    (negotiableTransferableUnsecuredDebt ∨ subordinatedDebtObligation ∨
      10000 ≤ otherDebtAmountInCents) ∧
    ¬ tooUncertainForProof ∧ ¬ coveredContributedCapitalClaim

def isIntermediary (holdsForAnotherInOrdinaryBusiness excludedVehicleOrManager : Prop) : Prop :=
  holdsForAnotherInOrdinaryBusiness ∧ ¬ excludedVehicleOrManager

def isSubordinatedDebt (owedByQualifyingInstitution ranksBelowDepositsAndOtherSeniorLiabilities :
    Prop) : Prop :=
  owedByQualifyingInstitution ∧ ranksBelowDepositsAndOtherSeniorLiabilities

/-- Sections 2–4. Each constructor encodes the applicable post-order treatment
and excludes transfers to third-party acquirers where the provision requires it. -/
inductive EligibleHolding where
  | share
  | qualifyingUnsecuredDebtConvertedOrWrittenOff
  | subordinatedDebtWithQualifyingTransferOrder
  | liabilityInQualifyingWindingUpAndNotAssumedOrTransferred
  | assumedOrTransferredLiabilityWithBridgeOrCompanyWoundUpAndNoThirdPartyTransfer

def section2HoldingEligible (_holding : EligibleHolding)
    (qualifyingIssuer heldDirectlyOrThroughIntermediaryImmediatelyBeforeOrder : Prop) : Prop :=
  qualifyingIssuer ∧ heldDirectlyOrThroughIntermediaryImmediatelyBeforeOrder

def successorEligible (succeedsEligiblePerson assigneeOfRights : Prop) : Prop :=
  succeedsEligiblePerson ∧ ¬ assigneeOfRights

def section4ExclusionApplies (liabilityPaidInFullUnderContract onlyHeldAsIntermediaryBeforeOrder :
    Prop) : Prop :=
  liabilityPaidInFullUnderContract ∨ onlyHeldAsIntermediaryBeforeOrder

/-- Section 5. Equal priority and substantially equivalent treatment are
both required. -/
def holdingsInSameClass (rankEquallyOnWindUp substantiallyEquivalentTreatmentConsideringValuation :
    Prop) : Prop :=
  rankEquallyOnWindUp ∧ substantiallyEquivalentTreatmentConsideringValuation

/-- Section 6. -/
def authorityValuationComplete (estimatedLiquidationValue estimatedResolutionValue : Prop) : Prop :=
  estimatedLiquidationValue ∧ estimatedResolutionValue

/-- Section 7. -/
def liquidationValueAssumptionsComply (hypotheticalWindUpImmediatelyBeforeOrder
    appliesInsolventEntityWindingUpLaw assumesNoOrder disregardsLaterGovernmentOrAMFAssistance :
    Prop) : Prop :=
  hypotheticalWindUpImmediatelyBeforeOrder ∧ appliesInsolventEntityWindingUpLaw ∧
    assumesNoOrder ∧ disregardsLaterGovernmentOrAMFAssistance

/-- Section 8. Each supplied component is estimated in the same monetary unit.
The third and fourth components include only qualifying receipts or entitlements. -/
def resolutionValue (retainedUnconvertedHoldingValue convertedSecurityValue
    qualifyingDividendsAndInterest otherQualifyingConsideration : Int) : Int :=
  retainedUnconvertedHoldingValue + convertedSecurityValue + qualifyingDividendsAndInterest +
    otherQualifyingConsideration

/-- Section 9. Values must already reflect the required consideration of the
estimated receipt dates. No amount is payable if the result is non-positive. -/
def payableIndemnity (liquidationEstimate resolutionEstimate contractualConversionLoss : Int)
    (convertedAccordingToContract : Bool) : Option Int :=
  let deduction := if convertedAccordingToContract then contractualConversionLoss else 0
  let amount := liquidationEstimate - resolutionEstimate - deduction
  if amount > 0 then some amount else none

/-- Section 10. -/
def excludedThirdPartyValue (thirdPartyRightsReceivedOrRetainedThroughOrder
    thirdPartyContributedCapitalFromContractualConversion : Prop) : Prop :=
  thirdPartyRightsReceivedOrRetainedThroughOrder ∨
    thirdPartyContributedCapitalFromContractualConversion

/-- Section 11. Apply equal offer amounts for same-class holdings using the
appropriate comparison unit. -/
inductive IndemnityComparisonUnit where
  | shareSeries | dollarOfPrincipalAndAccruedUnpaidInterest

def equalTreatmentComplies (_unit : IndemnityComparisonUnit)
    (sameClass comparableUnits : Prop) (firstAmount secondAmount : Int) : Prop :=
  (sameClass ∧ comparableUnits) → firstAmount = secondAmount

/-- Section 12. Dates are comparable chronological indices. The first route
uses the earlier relevant date if a winding-up decision date exists. -/
inductive NoticeTrigger where
  | section2Paragraphs1To3 (closingDate : Nat) (earlierOrLaterWindUpDecisionDate : Option Nat)
  | section2Paragraphs4And5 (windUpDecisionDate : Nat)

def noticeTimingStartsAt : NoticeTrigger → Nat
  | .section2Paragraphs1To3 closingDate decisionDate =>
    min closingDate (decisionDate.getD closingDate)
  | .section2Paragraphs4And5 decisionDate => decisionDate

/-- Section 13. -/
def indemnityNoticeContentsComply (statesOrder describesEffectsAndIndemnityRule
    statesReviewRightAndDeadline statesConsequenceOfDefault : Prop) : Prop :=
  statesOrder ∧ describesEffectsAndIndemnityRule ∧ statesReviewRightAndDeadline ∧
    statesConsequenceOfDefault

/-- Section 14. -/
def noticeSummaryPublicationComplies (publishedInAuthorityBulletin
    publishedOnEligibleInstitutionWebsite : Prop) : Prop :=
  publishedInAuthorityBulletin ∧ publishedOnEligibleInstitutionWebsite

/-- Section 15. -/
def missingNoticeApplicationTimely (daysAfterSummaryPublication : Nat)
    (believesEligible didNotReceiveNotice sentApplicationToAuthority : Prop) : Prop :=
  daysAfterSummaryPublication ≤ 60 ∧ believesEligible ∧ didNotReceiveNotice ∧
    sentApplicationToAuthority

/-- Section 16. -/
def missingNoticeDecisionComplies (writtenDecisionSent applicantFoundEligible section12NoticeIncluded :
    Prop) : Prop :=
  writtenDecisionSent ∧ (applicantFoundEligible → section12NoticeIncluded)

/-- Section 17. The starting event must be the s. 14 publication or receipt
of the s. 16 documents, as applicable. -/
def reviewObservationsTimely (daysAfterApplicableEvent : Nat)
    (receivedQualifyingNoticeOrDecision requiredNoticeGivenAndObservationsPresented : Prop) : Prop :=
  daysAfterApplicableEvent ≤ 45 ∧ receivedQualifyingNoticeOrDecision ∧
    requiredNoticeGivenAndObservationsPresented

/-- Section 18. -/
def assessorMeetsBasicRequirements (yearsRelevantExperience : Nat)
    (delegatedByCEO impartial knowsApplicableLaw outsideAuthorityStaffAndSuperintendents : Prop) :
    Prop :=
  10 ≤ yearsRelevantExperience ∧ delegatedByCEO ∧ impartial ∧ knowsApplicableLaw ∧
    outsideAuthorityStaffAndSuperintendents

/-- Section 19. -/
def assessorDesignationNoticeTimely (daysAfterDesignation : Nat)
    (sentToEachEligibleReviewApplicant : Prop) : Prop :=
  daysAfterDesignation ≤ 45 ∧ sentToEachEligibleReviewApplicant

/-- Section 20. -/
def reviewDecisionComplies (clearConciseWrittenReasons applicantNotified amountStated
    ninetyDayRuleWithContestationExceptionStated copyToAuthority : Prop) : Prop :=
  clearConciseWrittenReasons ∧ applicantNotified ∧ amountStated ∧
    ninetyDayRuleWithContestationExceptionStated ∧ copyToAuthority

/-- Sections 20–21. Each interval runs from the applicable event, not from
the date a payment hold is lifted. -/
inductive PaymentRoute where
  | ordinarySection12Notice | ordinarySection14Summary | reviewDecision

def nominalPaymentDays : PaymentRoute → Nat
  | .ordinarySection12Notice | .reviewDecision => 90
  | .ordinarySection14Summary => 135

def paymentHeldPendingReview (reviewOfAmountSought amountStillContested : Prop) : Prop :=
  reviewOfAmountSought ∧ amountStillContested

/-- Section 23. Gregorian date encoded YYYYMMDD. -/
def originalCommencementDate : Nat := 20190331

/-- Section 22. Use the older Act title and registered institution terminology
from commencement through June 12, 2019. -/
def usesTransitionalTerminology (date : Nat) : Bool :=
  decide (originalCommencementDate ≤ date ∧ date ≤ 20190612)

end QuebecLaw.DepositProtection.ResolutionIndemnityRegulation
