namespace QuebecLaw.Obligations

/-- An exercised right of retention is opposable to anyone under art. 1593. -/
def article1593RetentionOpposableToAnyone (rightOfRetentionExercised : Bool) : Bool :=
  rightOfRetentionExercised

/-- Involuntary dispossession preserves the right; recovery remains subject to prescription. -/
def article1593MayRevendicate (rightOfRetentionExercised involuntarilyDispossessed
    recoveryPermittedUnderPrescriptionRules : Bool) : Bool :=
  rightOfRetentionExercised && involuntarilyDispossessed &&
    recoveryPermittedUnderPrescriptionRules

inductive Article1594DefaultSource where
  | contractualLapse (contractStipulatesLapseSuffices performanceTimeElapsed : Bool)
  | qualifyingExtrajudicialDemand
  | qualifyingJudicialApplication
  | operationOfLaw
  deriving Repr, DecidableEq

/-- The qualified demand, application and statutory branches are assumed established. -/
def Article1594DefaultSource.establishesDefault (source : Article1594DefaultSource) : Bool :=
  match source with
  | .contractualLapse stipulates elapsed => stipulates && elapsed
  | .qualifyingExtrajudicialDemand | .qualifyingJudicialApplication | .operationOfLaw => true

inductive Article1595DemandEffect where
  | writingRequired
  | sufficientTimeAllowedByDemand
  | debtorMayPerformWithinReasonableTimeFromDemand
  deriving Repr, DecidableEq

def article1595ExtrajudicialDemandEffect (madeInWriting allowsSufficientTime : Bool) :
    Article1595DemandEffect :=
  if !madeInWriting then .writingRequired
  else if allowsSufficientTime then .sufficientTimeAllowedByDemand
  else .debtorMayPerformWithinReasonableTimeFromDemand

/-- This concerns a creditor's judicial application when the debtor was not already in default. -/
def article1596ReasonableTimeToPerform (debtorAlreadyInDefault : Bool) : Bool :=
  !debtorAlreadyInDefault

def article1596CreditorBearsApplicationCosts (debtorAlreadyInDefault
    performedWithinReasonableTimeFromDemand : Bool) : Bool :=
  article1596ReasonableTimeToPerform debtorAlreadyInDefault &&
    performedWithinReasonableTimeFromDemand

inductive Article1597DefaultGround where
  | usefulTimeForPerformanceExpired
  | urgentPerformanceNotImmediate
  | violatedObligationNotToDo
  | debtorFaultMadeSpecificPerformanceImpossible
  | clearlyCommunicatedIntentNotToPerformToCreditor
  | repeatedlyRefusedOrNeglectedSuccessivePerformance
  deriving Repr, DecidableEq

/--
A case of default by operation of law requires the creditor's proof even if
a statement or stipulation purports to displace that burden.
-/
def article1598EstablishesDefault (groundProvedByCreditor : Option Article1597DefaultGround) :
    Bool :=
  groundProvedByCreditor.isSome

structure Article1599DemandFacts where
  qualifyingExtrajudicialDemand : Bool
  putOneSolidaryDebtorInDefault : Bool
  madeByOneSolidaryCreditor : Bool
  deriving Repr

def Article1599DemandFacts.effectiveTowardOtherDebtors (facts : Article1599DemandFacts) : Bool :=
  facts.qualifyingExtrajudicialDemand && facts.putOneSolidaryDebtorInDefault

def Article1599DemandFacts.effectiveForOtherCreditors (facts : Article1599DemandFacts) : Bool :=
  facts.qualifyingExtrajudicialDemand && facts.madeByOneSolidaryCreditor

/-- For a monetary obligation, a grace period does not prevent this rule from applying. -/
def article1600LiableForDelayInjury (monetaryObligation debtorInDefault delayCausedInjury : Bool) :
    Bool :=
  monetaryObligation && debtorInDefault && delayCausedInjury

/-- This check is confined to a monetary obligation in default under art. 1600. -/
def article1600LiableForSuperiorForceLoss (monetaryObligation debtorInDefault
    superiorForceCausedLoss obligationDischargedBySuperiorForce : Bool) : Bool :=
  monetaryObligation && debtorInDefault && superiorForceCausedLoss &&
    !obligationDischargedBySuperiorForce

def article1601MayDemandSpecificPerformance (circumstancesAdmitSpecificPerformance : Bool) :
    Bool :=
  circumstancesAdmitSpecificPerformance

/--
The creditor may arrange performance at the debtor's expense. For a demand
or application, the creditor must have notified the debtor in that instrument.
-/
def article1602MayArrangePerformanceAtDebtorsExpense (source : Article1594DefaultSource)
    (notifiedDebtorInDemandOrApplication : Bool) : Bool :=
  source.establishesDefault &&
    match source with
    | .contractualLapse _ _ | .operationOfLaw => true
    | .qualifyingExtrajudicialDemand | .qualifyingJudicialApplication =>
      notifiedDebtorInDemandOrApplication

def article1603AuthorizedRemovalAtDebtorsExpense (debtorDidActInViolationOfObligationNotToDo
    authorizationObtained : Bool) : Bool :=
  debtorDidActInViolationOfObligationNotToDo && authorizationObtained

structure Article1603_1NotarialEnforcementFacts where
  monetaryClaimArisesFromNonperformanceOfObligationRecordedInNotarialActEnMinute : Bool
  procedureAndConditionsInApplicableRegulationSatisfied : Bool
  obligationOrPersonExcludedByRegulation : Bool
  deriving Repr

def Article1603_1NotarialEnforcementFacts.qualifies (facts : Article1603_1NotarialEnforcementFacts) :
    Bool :=
  facts.monetaryClaimArisesFromNonperformanceOfObligationRecordedInNotarialActEnMinute &&
    facts.procedureAndConditionsInApplicableRegulationSatisfied &&
    !facts.obligationOrPersonExcludedByRegulation

inductive Article1604Remedy where
  | unresolvedUnderArticle1604
  | resolution
  | resiliation
  | proportionalReduction
  | damagesOnly
  deriving Repr, DecidableEq

structure Article1604ContractualDefaultFacts where
  contractualDefaultEstablished : Bool
  creditorEnforcesSpecificPerformance : Bool
  successivePerformanceContract : Bool
  defaultMinor : Bool
  minorDefaultRepeatedInSuccessivePerformanceObligation : Bool
  correlativeObligationCanBeReduced : Bool
  deriving Repr

/-- An assessed reduction must account for all relevant circumstances. -/
def Article1604ContractualDefaultFacts.remedy (facts : Article1604ContractualDefaultFacts) :
    Article1604Remedy :=
  if !facts.contractualDefaultEstablished || facts.creditorEnforcesSpecificPerformance then
    .unresolvedUnderArticle1604
  else if !facts.defaultMinor ||
      (facts.successivePerformanceContract &&
        facts.minorDefaultRepeatedInSuccessivePerformanceObligation) then
    if facts.successivePerformanceContract then .resiliation else .resolution
  else if facts.correlativeObligationCanBeReduced then .proportionalReduction
  else .damagesOnly

end QuebecLaw.Obligations
