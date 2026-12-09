import QuebecLaw.Prescription.CivilInterruption

namespace QuebecLaw.Prescription

/-- Both acting personally and acting through a representative must be factually impossible. -/
def article2904SuspendsPrescription (impossibleToActPersonally impossibleToActThroughRepresentative :
    Bool) : Bool :=
  impossibleToActPersonally && impossibleToActThroughRepresentative

theorem article2904_suspends_iff (personal represented : Bool) :
    article2904SuspendsPrescription personal represented = true ↔
      personal = true ∧ represented = true := by
  simp [article2904SuspendsPrescription]

inductive Article2905ProtectedPerson where
  | unbornChild
  | minor
  | adultUnderTutorship
  | adultUnderProtectionMandate
  | other
  deriving Repr, DecidableEq

inductive Article2905Recourse where
  | againstRepresentative
  | againstPersonEntrustedWithCustody
  | bodilyInjuryFromPotentialCriminalOffence
  | other
  deriving Repr, DecidableEq

def article2905SuspendsPrescription (person : Article2905ProtectedPerson)
    (recourse : Article2905Recourse) : Bool :=
  match person with
  | .unbornChild => true
  | .minor | .adultUnderTutorship | .adultUnderProtectionMandate => decide (recourse ≠ .other)
  | .other => false

inductive Article2906SpousalStatus where
  | married (communityOfLife : Bool)
  | civilUnion (communityOfLife : Bool)
  | parentalUnion
  | other
  deriving Repr, DecidableEq

/-- Parental union status is assessed under the applicable rules for that union. -/
def Article2906SpousalStatus.suspendsBetweenSpouses (status : Article2906SpousalStatus) : Bool :=
  match status with
  | .married communityOfLife | .civilUnion communityOfLife => communityOfLife
  | .parentalUnion => true
  | .other => false

def article2907SuspendsForHeirsClaimAgainstSuccession
    (claimantIsHeir claimAgainstSuccession : Bool) : Bool :=
  claimantIsHeir && claimAgainstSuccession

inductive Article2908EndingJudgment where
  | dismissesAuthorizationApplication
  | setsAsideJudgmentGrantingAuthorization
  | declaresAuthorizationLapsed
  | authorizationJudgmentDescribesGroupExcludingMember
  | judgmentDuringProceedingsExcludesMember
  | judgmentOnActionExcludesMember
  deriving Repr, DecidableEq

inductive Article2908EndingEvent where
  | memberRequestedExclusion
  | judgment (reason : Article2908EndingJudgment) (stillSusceptibleOfAppeal : Bool)
  deriving Repr, DecidableEq

def Article2908EndingEvent.endsMembersSuspension (event : Article2908EndingEvent) : Bool :=
  match event with
  | .memberRequestedExclusion => true
  | .judgment _ stillAppealable => !stillAppealable

/--
The group input reflects the application or the authorization judgment as
applicable, before considering the member's ending events. Supply only
classified ending events that concern this member or the authorization.
-/
def article2908SuspendsForMember (authorizationApplicationFiled
    memberWouldBeCoveredButForEndingEvents : Bool) (events : List Article2908EndingEvent) :
    Bool :=
  authorizationApplicationFiled && memberWouldBeCoveredButForEndingEvents &&
    !events.any Article2908EndingEvent.endsMembersSuspension

theorem Article2908EndingEvent.appealableJudgmentDoesNotEndSuspension
    (reason : Article2908EndingJudgment) :
    (Article2908EndingEvent.judgment reason true).endsMembersSuspension = false := rfl

inductive Article2909ClaimKind where
  | solidary
  | indivisible
  | other
  deriving Repr, DecidableEq

inductive Article2909InterruptionPropagation where
  | acrossRelevantCreditorsOrDebtors
  | affectedHeirPortionOnly
  | noExtension
  deriving Repr, DecidableEq

/--
Apply the interruption propagation rules to suspension of a solidary or
indivisible claim. This determines scope rather than restarting a period.
-/
def article2909SuspensionPropagation (kind : Article2909ClaimKind)
    (suspensionAffectsRelevantCreditorDebtorOrHeir suspensionAffectsOneCoheirOfSolidaryParty
      obligationDivisible : Bool) : Option Article2909InterruptionPropagation :=
  let ordinaryScope :=
    if article2900InterruptionExtendsToOthers suspensionAffectsRelevantCreditorDebtorOrHeir true then
      Article2909InterruptionPropagation.acrossRelevantCreditorsOrDebtors
    else .noExtension
  match kind with
  | .other => none
  | .indivisible => some ordinaryScope
  | .solidary =>
    if suspensionAffectsRelevantCreditorDebtorOrHeir then
      match article2902ExtensionToOtherSolidaryParties suspensionAffectsOneCoheirOfSolidaryParty
          obligationDivisible with
      | .limitedToCoheirsPortion => some .affectedHeirPortionOnly
      | .noConclusionUnderArticle2902 => some ordinaryScope
    else some .noExtension

end QuebecLaw.Prescription
