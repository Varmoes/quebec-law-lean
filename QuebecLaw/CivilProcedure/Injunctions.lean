namespace QuebecLaw.CivilProcedure

inductive InjunctionDirection where
  | refrain
  | cease
  | performSpecifiedAct
  deriving DecidableEq, Repr

inductive InjunctionAddressee where
  | individual
  | officerOrRepresentativeOfCoveredOrganization
  deriving DecidableEq, Repr

structure Article509Injunction where
  superiorCourtOrder : Bool
  direction : InjunctionDirection
  addressee : InjunctionAddressee
  deriving DecidableEq, Repr

def article509JudgmentServiceCompliant (servedParties servedOtherIdentifiedPersons : Bool) :
    Bool :=
  servedParties && servedOtherIdentifiedPersons

def article510MayApplyForInterlocutoryInjunction
    (party proceedingUnderway cannotFileOriginatingApplicationInTime : Bool) : Bool :=
  party && (proceedingUnderway || cannotFileOriginatingApplicationInTime)

def article510MayGrantProvisionalBeforeService (urgent : Bool) : Bool :=
  urgent

def article510ProvisionalDurationPermitted (days : Nat) (partiesConsent : Bool) : Bool :=
  decide (days ≤ 10) || partiesConsent

def article511InterlocutoryGroundsMet
    (apparentRight necessaryToPreventSeriousOrIrreparablePrejudice
      necessaryToPreventIneffectiveMeritsJudgment : Bool) : Bool :=
  apparentRight &&
    (necessaryToPreventSeriousOrIrreparablePrejudice ||
      necessaryToPreventIneffectiveMeritsJudgment)

inductive OriginatingApplicationServiceRoute where
  | alreadyServed
  | serveWithInjunction
  | serveWithinCourtDeadline
  deriving DecidableEq, Repr

def article512OriginatingApplicationServiceRoute
    (filed alreadyServed : Bool) : OriginatingApplicationServiceRoute :=
  if !filed then .serveWithinCourtDeadline
  else if alreadyServed then .alreadyServed
  else .serveWithInjunction

inductive InjunctionTargetActivity where
  | judicialProceedings
  | exerciseOfOfficeInLegalPerson
  | other
  deriving DecidableEq, Repr

/-- The Civil Code exception concerns exercise of office within a legal person. -/
def article513BarApplies (activity : InjunctionTargetActivity)
    (civilCode329ExceptionApplies : Bool) : Bool :=
  match activity with
  | .judicialProceedings => true
  | .exerciseOfOfficeInLegalPerson => !civilCode329ExceptionApplies
  | .other => false

end QuebecLaw.CivilProcedure
