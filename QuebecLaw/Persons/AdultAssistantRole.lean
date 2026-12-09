namespace QuebecLaw.Persons

def article297_10MayApplyForRecognition (adultWishesAssistanceBecauseOfDifficulty
    proposedAssistantAccepts : Bool) : Bool :=
  adultWishesAssistanceBecauseOfDifficulty && proposedAssistantAccepts

def article297_10PublicRegisterEntryRequired (publicCuratorRecognizedAssistant : Bool) : Bool :=
  publicCuratorRecognizedAssistant

inductive Article297_11IntermediaryAct where
  | actBetweenAdultAndThirdPerson
  | giveOrReceiveInformationInAdultsName
  | communicateAdultsOwnDecision
  | other
  deriving Repr, DecidableEq

/--
This authorization includes dealing with third persons bound to professional
secrecy. Information handling is subject to article 297.12.
-/
def Article297_11IntermediaryAct.withinRole (act : Article297_11IntermediaryAct) : Bool :=
  act != .other

def article297_11PresumedConsent (recognizedAssistantActingInRole : Bool) : Bool :=
  recognizedAssistantActingInRole

def article297_11ThirdPersonCannotRefuseIntermediary (recognizedAssistantActingInRole : Bool) :
    Bool :=
  recognizedAssistantActingInRole

def article297_12CareAndAdvocacyRequirementsMet (actedPrudentlyAndDiligently
    advocatedAdultsWishesAndPreferences : Bool) : Bool :=
  actedPrudentlyAndDiligently && advocatedAdultsWishesAndPreferences

/--
For collecting, using, or communicating information, supply actual consent.
A presumed intermediary authorization alone does not resolve this check.
-/
def article297_12InformationHandlingAllowed (adultConsented
    handlingNecessaryToDuties : Bool) : Bool :=
  adultConsented && handlingNecessaryToDuties

theorem article297_12_necessityAloneDoesNotAuthorizeHandling (necessary : Bool) :
    article297_12InformationHandlingAllowed false necessary = false := rfl

/-- Recognition of an assistant does not diminish the assisted adult's capacity. -/
def article297_13AdultRetainsCapacity : Bool :=
  true

def article297_13AssistantActsOutsideStatutoryRole
    (signsInAdultsName intervenesInActForWhichAssistanceGiven : Bool) : Bool :=
  signsInAdultsName || intervenesInActForWhichAssistanceGiven

def article297_14EligibleForRecognition (naturalPerson fullyCapableOfExercisingCivilRights
    ableToAssumeOffice : Bool) : Bool :=
  naturalPerson && fullyCapableOfExercisingCivilRights && ableToAssumeOffice

def article297_15AssistantBarredByConflict (personalInterestConflictsWithAdultsInterest : Bool) :
    Bool :=
  personalInterestConflictsWithAdultsInterest

def article297_16RequestedAssistantCountPermitted (count : Nat) : Bool :=
  decide (count = 1 ∨ count = 2)

def article297_16JointActionRequired (twoAssistants adultDecidedJointAction : Bool) : Bool :=
  twoAssistants && adultDecidedJointAction

def article297_17AssistantEntitledToRemuneration : Bool :=
  false

structure Article297_17Expense where
  amount : Nat
  incurredInPerformingDuties : Bool
  reasonable : Bool
  deriving Repr

def Article297_17Expense.reimbursableAmount (expense : Article297_17Expense) : Nat :=
  if expense.incurredInPerformingDuties && expense.reasonable then expense.amount else 0

def article297_18ActivityReportDue (publicCuratorRequested : Bool) : Bool :=
  publicCuratorRequested

end QuebecLaw.Persons
