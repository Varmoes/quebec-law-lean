namespace QuebecLaw.Successions

inductive Article625SeisinTrigger where
  | deathOfDeceased
  | eventGivingEffectToLegacy
  deriving Repr, DecidableEq

/-- Seisin of the patrimony remains subject to the rules on liquidation. -/
def article625PatrimonySeisinTriggered (trigger : Option Article625SeisinTrigger) : Bool :=
  trigger.isSome

/-- A statutory exception prevents use of this general limitation without
determining the measure of liability under that exception. -/
def article625HeirLiabilityLimit
    (valueOfPropertyTaken : Nat) (statutoryExceptionApplies : Bool) : Option Nat :=
  if statutoryExceptionApplies then none else some valueOfPropertyTaken

def article625HeirMayDemandPaymentFromSuccession (heirHasClaimAgainstSuccession : Bool) :
    Bool :=
  heirHasClaimAgainstSuccession

/-- Applies to the deceased's personality-rights action against the author or
the author's representatives. -/
def article625HeirSeizedOfPersonalityRightsAction
    (qualifyingDeceasedsActionAgainstAuthorOrRepresentatives : Bool) : Bool :=
  qualifyingDeceasedsActionAgainstAuthorOrRepresentatives

inductive Article626HeirshipPeriodStart where
  | openingOfSuccession
  | dayClaimantsRightArose
  deriving Repr, DecidableEq

/-- The start and completed years are assessed using the applicable calendar rules. -/
def article626MaySeekRecognition (isSuccessor : Bool) (_start : Article626HeirshipPeriodStart)
    (withinTenYearsFromApplicableStart : Bool) : Bool :=
  isSuccessor && withinTenYearsFromApplicableStart

/-- Restitution is governed by the rules on restitution of prestations. -/
def article627ApparentHeirMustRestoreReceipt
    (successorsHeirshipRecognized apparentHeirReceivedSuccessionPropertyWithoutRight : Bool) :
    Bool :=
  successorsHeirshipRecognized && apparentHeirReceivedSuccessionPropertyWithoutRight

def article628DeemedApparentHeirInBadFaith
    (unworthyOfInheriting receivedPropertyFromSuccession : Bool) : Bool :=
  unworthyOfInheriting && receivedPropertyFromSuccession

def article629TrueHeirsMustReimburse
    (apparentHeirDischargedDeceasedsObligation usedAssetsOutsideSuccession : Bool) : Bool :=
  apparentHeirDischargedDeceasedsObligation && usedAssetsOutsideSuccession

inductive SuccessionOption where
  | accept
  | renounce
  deriving Repr, DecidableEq

/-- Each established calling supplies one indivisible option. Another calling
can be the subject of a different decision. -/
def article630NumberOfIndivisibleOptions (establishedSuccessionCallings : Nat) : Nat :=
  establishedSuccessionCallings

def article630WholeCallingChoicePermitted (isSuccessor optionConcernsWholeCalling : Bool)
    (_choice : SuccessionOption) : Bool :=
  isSuccessor && optionConcernsWholeCalling

inductive Article631PrematureAct where
  | exerciseOption
  | makeStipulationConcerningSuccession
  deriving Repr, DecidableEq

/-- Consent of the person whose succession is concerned does not lift this bar. -/
def article631PrematureActBarred (successionNotYetOpened : Bool) (_act : Article631PrematureAct) :
    Bool :=
  successionNotYetOpened

/-- The supplied deadlines use one common ordinal scale. The first is obtained
by adding six calendar months to the date the successor's right arose. The
second, when known, is obtained by computing 60 days from inventory closure. -/
def article632DeliberationDeadline
    (sixMonthDeadlineFromRightArose : Nat) (sixtyDayDeadlineFromInventoryClosure : Option Nat) :
    Nat :=
  match sixtyDayDeadlineFromInventoryClosure with
  | none => sixMonthDeadlineFromRightArose
  | some inventoryDeadline => max sixMonthDeadlineFromRightArose inventoryDeadline

def article632JudgmentAgainstSuccessorAsHeirBarred
    (periodForDeliberationOngoing successorAcceptedSuccession : Bool) : Bool :=
  periodForDeliberationOngoing && !successorAcceptedSuccession

def article633CourtMayCompelElection (successorUnawareOfHeirship : Bool) : Bool :=
  successorUnawareOfHeirship

inductive Article633PresumedOption where
  | acceptance
  | renunciation
  | noneUnderThisArticle
  deriving Repr, DecidableEq

/-- The ordinary expiry input takes any applicable extension into account.
An expired court-imposed period to compel an election takes precedence
for a successor who did not exercise an option. -/
def article633PresumedOption
    (awareOfHeirship deliberationExpiredAfterAnyExtension
      compulsoryCourtPeriodExpired : Bool) (optionExercised : Option SuccessionOption) :
    Article633PresumedOption :=
  if optionExercised.isSome then .noneUnderThisArticle
  else if compulsoryCourtPeriodExpired then .renunciation
  else if awareOfHeirship && deliberationExpiredAfterAnyExtension then .acceptance
  else .noneUnderThisArticle

def article634SuccessionBearsLawfulExpenses
    (renouncedWithinArticle632Period lawfulExpensesIncurredByTimeOfRenunciation : Bool) : Bool :=
  renouncedWithinArticle632Period && lawfulExpensesIncurredByTimeOfRenunciation

end QuebecLaw.Successions
