namespace QuebecLaw.Obligations

inductive Article2175MandateEvent where
  | commonCauseOfExtinction
  | revokedByMandator
  | renouncedByMandatary
  | conferredPowerExtinguished
  | deathOfEitherParty
  | bankruptcy (gratuitousProtectionMandate : Bool)
  | adultTutorshipOrProtectionMandateHomologation (qualifyingCase : Bool)
  deriving Repr, DecidableEq

def Article2175MandateEvent.terminatesMandate (event : Article2175MandateEvent) : Bool :=
  match event with
  | .commonCauseOfExtinction | .revokedByMandator | .renouncedByMandatary |
    .conferredPowerExtinguished | .deathOfEitherParty => true
  | .bankruptcy gratuitousProtectionMandate => !gratuitousProtectionMandate
  | .adultTutorshipOrProtectionMandateHomologation qualifyingCase => qualifyingCase

inductive Article2176MandatorNotationProcedure where
  | requireReturnOfPowerOfAttorneyAndMarkTermination
  | markCopyOfNotarialActEnMinute
  deriving Repr, DecidableEq

/-- A revoking mandator can require return for notation, or mark a copy of an act en minute. -/
def article2176MandatorNotationProcedure (powerOfAttorneyNotarialActEnMinute : Bool) :
    Article2176MandatorNotationProcedure :=
  if powerOfAttorneyNotarialActEnMinute then .markCopyOfNotarialActEnMinute
  else .requireReturnOfPowerOfAttorneyAndMarkTermination

inductive Article2176NotationLocation where
  | onMandate
  | onApplicableCopy
  | writingAttachedToMandate
  | writingAttachedToApplicableCopy
  | other
  deriving Repr, DecidableEq

/-- The permitted locations also allow a notation by reference. -/
def Article2176NotationLocation.allowed (location : Article2176NotationLocation) : Bool :=
  location != .other

/-- If noticed by the mandator, the depositary notes termination on the act and every copy issued. -/
def article2176DepositaryNotationDue (powerOfAttorneyNotarialActEnMinute
    depositaryReceivedNoticeFromMandator : Bool) : Bool :=
  powerOfAttorneyNotarialActEnMinute && depositaryReceivedNoticeFromMandator

/-- The mandatary may request a duplicate containing the notation of termination. -/
def article2176DuplicateDue (mandataryRequestedNotatedDuplicate : Bool) : Bool :=
  mandataryRequestedNotatedDuplicate

/-- Applies to a court request for revocation, accounting and adult tutorship. -/
def article2177MayApply (interestedPerson mandatorIncapable mandateNotFaithfullyExecuted
    otherSeriousReason : Bool) : Bool :=
  interestedPerson && mandatorIncapable && (mandateNotFaithfullyExecuted || otherSeriousReason)

def article2178RenunciationEffective (mandateAccepted notifiedMandator : Bool) : Bool :=
  mandateAccepted && notifiedMandator

/-- The remuneration must already have been earned by the day of effective renunciation. -/
def article2178EarnedRemunerationDue (renunciationEffective onerousMandate : Bool) : Bool :=
  renunciationEffective && onerousMandate

def article2178MandataryMustRepairInjury (injuryCausedByRenunciation seriousReason
    inopportuneMoment : Bool) : Bool :=
  injuryCausedByRenunciation && !seriousReason && inopportuneMoment

def article2179NoUnilateralEndingCommitmentAllowed (fixedTerm ensuresParticularObligation :
    Bool) : Bool :=
  fixedTerm || ensuresParticularObligation

/-- The terminating act still has effect even if it breaches the unilateral-ending commitment. -/
def article2179MandateEndsDespiteCommitment (unilateralRevocationOrRenunciation : Bool) :
    Bool :=
  unilateralRevocationOrRenunciation

/-- Effective on the date the former mandatary is notified of the appointment for the same matter. -/
def article2180ReplacementRevokesFirstMandate (newMandataryAppointedByMandatorForSameMatter
    firstMandataryNotified : Bool) : Bool :=
  newMandataryAppointedByMandatorForSameMatter && firstMandataryNotified

def article2181MandatorsObligationUnaffectedByRevocation (obligationTowardMandatary : Bool) :
    Bool :=
  obligationTowardMandatary

def article2181MandatorMustRepairInjury (injuryCausedByRevocation seriousReason
    inopportuneMoment : Bool) : Bool :=
  injuryCausedByRevocation && !seriousReason && inopportuneMoment

/-- The mandator's separate recourse against the mandatary is reserved. -/
def article2181ThirdPersonUnaffected (noticeOnlyToMandatary
    thirdPersonDealsUnawareOfRevocation : Bool) : Bool :=
  noticeOnlyToMandatary && thirdPersonDealsUnawareOfRevocation

def article2182MandataryMustActAfterTermination (mandateTerminated
    necessaryConsequenceOfPriorActs cannotBeDeferredWithoutRiskOfLoss : Bool) : Bool :=
  mandateTerminated &&
    (necessaryConsequenceOfPriorActs || cannotBeDeferredWithoutRiskOfLoss)

def article2182_1NoticeToPublicCuratorDue (protectionMandate mandatorDied : Bool) : Bool :=
  protectionMandate && mandatorDied

inductive Article2183MandataryEvent where
  | death
  | initiationOfAdultTutorship
  | protectionMandateHomologated
  deriving Repr, DecidableEq

/-- The acting liquidator, tutor or other representative is qualified for the particular event. -/
def article2183NoticeToMandatorDue (qualifyingEvent : Option Article2183MandataryEvent)
    (representativeAwareAndAbleToAct : Bool) : Bool :=
  qualifyingEvent.isSome && representativeAwareAndAbleToAct

def article2183RepresentativeMustAct (qualifyingEvent : Option Article2183MandataryEvent)
    (representativeAwareAndAbleToAct matterAlreadyBegun cannotBeDeferredWithoutRiskOfLoss :
      Bool) : Bool :=
  article2183NoticeToMandatorDue qualifyingEvent representativeAwareAndAbleToAct &&
    matterAlreadyBegun && cannotBeDeferredWithoutRiskOfLoss

/-- The mandatary's liquidator must give this notice under the same knowledge and ability conditions. -/
def article2183NoticeToPublicCuratorDue (protectionMandate mandataryDied
    liquidatorAwareAndAbleToAct : Bool) : Bool :=
  protectionMandate && mandataryDied && liquidatorAwareAndAbleToAct

def article2184AccountingDue (mandateTerminated : Bool) : Bool :=
  mandateTerminated

/-- Includes amounts or property received in performing the mandate even if not owed to the mandator. -/
def article2184ReceivedItemMustBeRemitted (mandateTerminated itemReceivedInPerformance : Bool) :
    Bool :=
  mandateTerminated && itemReceivedInPerformance

/-- Interest on the balance of sums received runs from default. -/
def article2184BalanceBearsInterest (receivedSumFormsAccountBalance mandataryInDefault : Bool) :
    Bool :=
  receivedSumFormsAccountBalance && mandataryInDefault

structure Article2185Remittance where
  deducted : Nat
  stillToRemit : Nat
  mandateDebtRemaining : Nat
  deriving Repr, DecidableEq

/-- Deduction concerns a sum owed by reason of the mandate; both inputs have the same unit. -/
def article2185DeductMandateDebt (requiredRemittance owedByReasonOfMandate : Nat) :
    Article2185Remittance :=
  let deduction := min requiredRemittance owedByReasonOfMandate
  ⟨deduction, requiredRemittance - deduction, owedByReasonOfMandate - deduction⟩

theorem article2185_cannotDeductMoreThanOwed (remittance owed : Nat) :
    (article2185DeductMandateDebt remittance owed).deducted ≤ owed :=
  Nat.min_le_right remittance owed

def article2185MayRetain (entrustedByMandatorForPerformance unpaidSumsDue : Bool) : Bool :=
  entrustedByMandatorForPerformance && unpaidSumsDue

end QuebecLaw.Obligations
