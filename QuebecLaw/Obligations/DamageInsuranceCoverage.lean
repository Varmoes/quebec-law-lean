import QuebecLaw.Obligations.InsuranceRepresentations

namespace QuebecLaw.Obligations

/-- For an insured loss, the assessed injury is valued at the time of loss. -/
def article2463RepairAmount (injuryAtTimeOfLoss coverageAmount : Nat) : Nat :=
  min injuryAtTimeOfLoss coverageAmount

inductive Article2464DamageCause where
  | superiorForce
  | insuredFault (intentional : Bool)
  | actOfOtherPersonForWhomInsuredMustMakeReparation
  deriving Repr, DecidableEq

/-- For an individual insured and otherwise applicable coverage. In the third
branch, the insurance already covers damage for which the insured must make
reparation by reason of another person's act. -/
def article2464CoverageRemains (cause : Article2464DamageCause)
    (expressRestrictiveExclusionApplies : Bool) : Bool :=
  match cause with
  | .insuredFault true => false
  | .insuredFault false | .superiorForce => !expressRestrictiveExclusionApplies
  | .actOfOtherPersonForWhomInsuredMustMakeReparation => true

/-- Whether another insured retains the coverage otherwise applicable to them. -/
def article2464CoInsuredRetainsCoverage (otherwiseCovered committedIntentionalFault : Bool) :
    Bool :=
  otherwiseCovered && !committedIntentionalFault

def article2465InsurerNotBound
    (injuryFromPropertyShrinkageDiminutionOrLoss aroseFromInherentDefectOrNature : Bool) : Bool :=
  injuryFromPropertyShrinkageDiminutionOrLoss && aroseFromInherentDefectOrNature

structure Article2466RiskChangeFacts where
  increasesRiskStipulatedInPolicy : Bool
  resultsFromEventsWithinInsuredControl : Bool
  materiallyInfluencesPremiumRiskAssessmentOrContinuation : Bool
  promptNoticeGiven : Bool
  deriving Repr

def Article2466RiskChangeFacts.notificationRequired (facts : Article2466RiskChangeFacts) : Bool :=
  facts.increasesRiskStipulatedInPolicy && facts.resultsFromEventsWithinInsuredControl &&
    facts.materiallyInfluencesPremiumRiskAssessmentOrContinuation

def Article2466RiskChangeFacts.article2411Applies (facts : Article2466RiskChangeFacts) : Bool :=
  facts.notificationRequired && !facts.promptNoticeGiven

/-- Inputs concerning bad faith, underwriting and premiums reflect the required
adaptation of article 2411 to the undisclosed aggravation of risk. -/
def Article2466RiskChangeFacts.proportionalIndemnity (facts : Article2466RiskChangeFacts)
    (badFaithEstablished insurerWouldHaveDeclinedEstablished : Bool)
    (fullIndemnity premiumCollected premiumThatShouldHaveBeenCollected : Nat) :
    Option DamageInsuranceIndemnityFraction :=
  if facts.article2411Applies then
    article2411ProportionalIndemnity badFaithEstablished insurerWouldHaveDeclinedEstablished
      fullIndemnity premiumCollected premiumThatShouldHaveBeenCollected
  else none

def article2467InsurerMayCancelOrProposeWrittenRate (notifiedOfNewCircumstances : Bool) : Bool :=
  notifiedOfNewCircumstances

/-- Timely acceptance and payment are assessed separately. This branch assumes
there is no superseding acquiescence and the legal response window has expired. -/
def article2467PolicyCeasesForFailureToAcceptOrPay
    (notifiedOfNewCircumstances newRateProposedInWriting responseWindowExpired
      acceptedWithinThirtyDays paidWithinThirtyDays : Bool) : Bool :=
  notifiedOfNewCircumstances && newRateProposedInWriting && responseWindowExpired &&
    !(acceptedWithinThirtyDays && paidWithinThirtyDays)

def article2467InsurerDeemedToAcquiesce
    (notifiedOfNewCircumstances continuedAcceptingPremiums paidIndemnityAfterLoss : Bool) :
    Bool :=
  notifiedOfNewCircumstances && (continuedAcceptingPremiums || paidIndemnityAfterLoss)

def article2468UnoccupancyDoesNotAggravate
    (designatedSecondaryResidence : Bool) (consecutiveDaysUnoccupied : Nat) : Bool :=
  designatedSecondaryResidence || decide (consecutiveDaysUnoccupied ≤ 30)

def article2468TradesDoNotAggravate
    (admittedForMaintenanceOrRepair : Bool) (daysOfWork : Nat) : Bool :=
  admittedForMaintenanceOrRepair && decide (daysOfWork ≤ 30)

/-- Entitlement at a time during the contract. The disappearance flag assumes the
risk has already disappeared completely because of an event outside coverage. -/
def article2469PremiumAccrues
    (atOrAfterRiskBegins riskAlreadyDisappearedCompletelyByUninsuredEvent : Bool) : Bool :=
  atOrAfterRiskBegins && !riskAlreadyDisappearedCompletelyByUninsuredEvent

def article2469PremiumActionAvailable (premiumOwed : Bool) : Bool :=
  premiumOwed

def article2469PremiumDeductionAvailable (premiumOwed indemnityPayable : Bool) : Bool :=
  premiumOwed && indemnityPayable

end QuebecLaw.Obligations
