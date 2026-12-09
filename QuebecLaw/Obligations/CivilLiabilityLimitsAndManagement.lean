namespace QuebecLaw.Obligations

structure Article1473SafetyDefectProof where
  provesVictimKnewOrCouldKnowDefect : Bool
  provesVictimCouldForeseeInjury : Bool
  provesDefectUnknowableAtManufactureDistributionOrSupply : Bool
  provesNoNegligenceInDutyToInformUponLearningOfDefect : Bool
  deriving Repr

/-- Either defense may excuse a manufacturer, distributor or supplier under art. 1473. -/
def Article1473SafetyDefectProof.establishesDefense (facts : Article1473SafetyDefectProof) :
    Bool :=
  facts.provesVictimKnewOrCouldKnowDefect || facts.provesVictimCouldForeseeInjury ||
    (facts.provesDefectUnknowableAtManufactureDistributionOrSupply &&
      facts.provesNoNegligenceInDutyToInformUponLearningOfDefect)

inductive Article1474InjuryKind where
  | material
  | bodily
  | moral
  deriving Repr, DecidableEq

inductive Article1474FaultKind where
  | intentional
  | gross
  | neitherIntentionalNorGross
  deriving Repr, DecidableEq

/-- Indicates that art. 1474 bars exclusion or limitation, without assessing other rules. -/
def article1474BarsLimitation (injury : Article1474InjuryKind)
    (fault : Article1474FaultKind) : Bool :=
  match injury, fault with
  | .material, .neitherIntentionalNorGross => false
  | _, _ => true

/-- A contractual exclusion notice must have been known at formation; other rules still apply. -/
def article1475NoticeKnowledgeCondition (partyInvokingNoticeProvedKnowledgeAtFormation : Bool) :
    Bool :=
  partyInvokingNoticeProvedKnowledgeAtFormation

inductive Article1476ThirdPersonNoticeEffect where
  | noExclusionOrLimitation
  | noExclusionOrLimitationButDisclosesDanger
  deriving Repr, DecidableEq

def article1476ThirdPersonNoticeEffect (noticeAdequatelyDisclosesDanger : Bool) :
    Article1476ThirdPersonNoticeEffect :=
  if noticeAdequatelyDisclosesDanger then .noExclusionOrLimitationButDisclosesDanger
  else .noExclusionOrLimitation

/-- Assumption of risk alone does not waive the victim's remedy, even if imprudent. -/
def article1477RiskAssumptionWaivesRecourse : Bool :=
  false

/-- An exact, unrounded share. These functions construct it with a positive denominator. -/
structure LiabilityFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/--
The participant's fraction under art. 1478. Supply comparative fault weights
for all other persons whose fault contributed, including the victim when
their fault partly caused the injury. A zero total yields no proportion.
-/
def article1478ProportionalShare (participantFaultWeight : Nat)
    (otherContributingFaultWeights : List Nat) : Option LiabilityFraction :=
  let total := participantFaultWeight + otherContributingFaultWeights.sum
  if total = 0 then none else some ⟨participantFaultWeight, total⟩

/-- Amount remaining after deducting the classified avoidable aggravation under art. 1479. -/
def article1479ReparableInjuryInCents (injuryInCents avoidableAggravationInCents : Nat) :
    Nat :=
  injuryInCents - avoidableAggravationInCents

inductive Article1480CausalSituation where
  | severalParticipantsInInjuriousCollectiveWrong
  | separateFaultsBySeveralPersonsEachPossiblyCausal
  | other
  deriving Repr, DecidableEq

/-- Art. 1480 requires inability to identify the actual cause in either qualifying situation. -/
def article1480SolidaryLiability (situation : Article1480CausalSituation)
    (impossibleToIdentifyWhoActuallyCausedInjury : Bool) : Bool :=
  match situation with
  | .severalParticipantsInInjuriousCollectiveWrong
  | .separateFaultsBySeveralPersonsEachPossiblyCausal =>
    impossibleToIdentifyWhoActuallyCausedInjury
  | .other => false

/--
The amount, in fractional cents, reallocated to each remaining liable person
where an express special Act fully exempts another person who caused the injury.
-/
def article1481ExtraShareInCents (exemptPersonsShareInCents remainingLiablePersons : Nat)
    (expressSpecialActFullyExemptsPerson : Bool) : Option LiabilityFraction :=
  if expressSpecialActFullyExemptsPerson && decide (0 < remainingLiablePersons) then
    some ⟨exemptPersonsShareInCents, remainingLiablePersons⟩
  else none

inductive Article1482PrincipalSituation where
  | unawareOfManagement
  | knewButUnableToAppointMandataryOrOtherwiseProvide
  | knewAndAbleToProvide
  deriving Repr, DecidableEq

structure Article1482ManagementFacts where
  managesAnotherPersonsBusiness : Bool
  actsSpontaneously : Bool
  hasNoObligationToAct : Bool
  actsVoluntarily : Bool
  actsOpportunely : Bool
  principalSituation : Article1482PrincipalSituation
  deriving Repr

def Article1482ManagementFacts.qualifies (facts : Article1482ManagementFacts) : Bool :=
  facts.managesAnotherPersonsBusiness && facts.actsSpontaneously &&
    facts.hasNoObligationToAct && facts.actsVoluntarily && facts.actsOpportunely &&
    decide (facts.principalSituation ≠ .knewAndAbleToProvide)

end QuebecLaw.Obligations
