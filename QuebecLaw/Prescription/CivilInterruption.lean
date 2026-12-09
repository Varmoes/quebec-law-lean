namespace QuebecLaw.Prescription

inductive Article2892InitiatingAct where
  | judicialApplication
  | crossDemand
  | intervention
  | seizure
  | opposition
  | arbitrationNotice (describesDispute notifiedUnderApplicableRules : Bool)
  | other
  deriving Repr, DecidableEq

def Article2892InitiatingAct.qualifies (act : Article2892InitiatingAct) : Bool :=
  match act with
  | .judicialApplication | .crossDemand | .intervention | .seizure | .opposition => true
  | .arbitrationNotice describes notified => describes && notified
  | .other => false

inductive Article2892ServiceTiming where
  | byExpiryOfPrescriptivePeriod
  | afterExpiryOfPrescriptivePeriod (elapsedDays : Nat)
  | notServed
  deriving Repr, DecidableEq

def Article2892ServiceTiming.meetsDeadline (timing : Article2892ServiceTiming) : Bool :=
  match timing with
  | .byExpiryOfPrescriptivePeriod => true
  | .afterExpiryOfPrescriptivePeriod days => decide (days ≤ 60)
  | .notServed => false

/--
The initiating step must have been timely taken under the applicable rule.
That is filing before expiry in the judicial-application branch.
-/
def article2892EffectsCivilInterruption (act : Article2892InitiatingAct)
    (initiatingStepTimely servedOnPersonToBePreventedFromPrescribing : Bool)
    (timing : Article2892ServiceTiming) : Bool :=
  act.qualifies && initiatingStepTimely && servedOnPersonToBePreventedFromPrescribing &&
    timing.meetsDeadline

def article2893InterruptsPrescription (creditorRequestedParticipationInConcurrentDistribution :
    Bool) : Bool :=
  creditorRequestedParticipationInConcurrentDistribution

inductive Article2894Disposition where
  | demandDismissed
  | proceedingsDiscontinued
  | proceedingsPerempted
  | other
  deriving Repr, DecidableEq

def Article2894Disposition.preventsInterruption (disposition : Article2894Disposition) : Bool :=
  decide (disposition ≠ .other)

inductive Article2895PrescriptionStatus where
  | alreadyExpired
  | expiresInLessThanThreeMonths
  | expiresInThreeMonthsOrLater
  deriving Repr, DecidableEq

inductive Article2895AdditionalPeriodAnchor where
  | judgmentNotification
  | arbitrationAwardEvent
  | endOfArbitratorsMandate
  | notificationOfJudgmentAnnullingAward
  deriving Repr, DecidableEq

structure Article2895AdditionalPeriod where
  anchor : Article2895AdditionalPeriodAnchor
  months : Nat
  deriving Repr, DecidableEq

/--
Applies after a qualifying non-merits disposition, using prescriptive status
at the relevant decision date. The award event's precise date is not calculated.
-/
def article2895AdditionalPeriod (qualifyingDispositionWithoutDecisionOnMerits : Bool)
    (status : Article2895PrescriptionStatus) (anchor : Article2895AdditionalPeriodAnchor) :
    Option Article2895AdditionalPeriod :=
  if qualifyingDispositionWithoutDecisionOnMerits &&
    decide (status ≠ .expiresInThreeMonthsOrLater) then some ⟨anchor, 3⟩
  else none

inductive Article2896ProceedingEnd where
  | neitherFinalJudgmentNorTransaction
  | finalJudgment
  | transactionBetweenParties
  deriving Repr, DecidableEq

def article2896InterruptionContinues (interruptionValidlyResultedFromJudicialApplication : Bool)
    (proceedingEnd : Article2896ProceedingEnd) : Bool :=
  interruptionValidlyResultedFromJudicialApplication &&
    decide (proceedingEnd = .neitherFinalJudgmentNorTransaction)

def article2896JudicialInterruptionAffects (interruptionValidlyResultedFromJudicialApplication
    personIsParty rightArisesFromSameSource : Bool) : Bool :=
  interruptionValidlyResultedFromJudicialApplication && personIsParty && rightArisesFromSameSource

def article2897ClassInterruptionBenefitsMember (validClassActionInterruption personIsGroupMember
    memberRequestedExclusion : Bool) : Bool :=
  validClassActionInterruption && personIsGroupMember && !memberRequestedExclusion

def article2898InterruptsPrescription (rightAcknowledged benefitOfElapsedTimeRenounced :
    Bool) : Bool :=
  rightAcknowledged || benefitOfElapsedTimeRenounced

/-- A qualified interruption against either principal debtor or surety affects both. -/
def article2899InterruptionAffectsBoth (interruptiveActAgainstPrincipalDebtorOrSurety : Bool) :
    Bool :=
  interruptiveActAgainstPrincipalDebtorOrSurety

/-- The ordinary extension rule is subject to the special coheir case in art. 2902. -/
def article2900InterruptionExtendsToOthers (interruptionAffectsOneCreditorOrDebtor
    obligationSolidaryOrIndivisible : Bool) : Bool :=
  interruptionAffectsOneCreditorOrDebtor && obligationSolidaryOrIndivisible

def article2901BarsExtensionToOthers (interruptionAffectsOneJointCreditorOrDebtor
    obligationDivisible : Bool) : Bool :=
  interruptionAffectsOneJointCreditorOrDebtor && obligationDivisible

inductive Article2902ExtensionEffect where
  | limitedToCoheirsPortion
  | noConclusionUnderArticle2902
  deriving Repr, DecidableEq

def article2902ExtensionToOtherSolidaryParties (interruptionAffectsOneCoheirOfSolidaryParty
    obligationDivisible : Bool) : Article2902ExtensionEffect :=
  if interruptionAffectsOneCoheirOfSolidaryParty && obligationDivisible then
    .limitedToCoheirsPortion else .noConclusionUnderArticle2902

/-- Once the valid interruption has ended, the same prescriptive period begins anew. -/
def article2903RestartedPeriod {Period : Type} (interruptionEnded : Bool)
    (originalPeriod : Period) : Option Period :=
  if interruptionEnded then some originalPeriod else none

end QuebecLaw.Prescription
