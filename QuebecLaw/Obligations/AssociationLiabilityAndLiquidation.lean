namespace QuebecLaw.Obligations

inductive AssociationAdministratorLiability where
  | noneUnderArticle2274
  | joint
  | solidary
  deriving Repr, DecidableEq

structure AssociationAdministratorLiabilityFacts where
  associationPropertyInsufficient : Bool
  directorOrMemberActuallyAdministering : Bool
  obligationResultedFromDecisionApprovedDuringAdministration : Bool
  obligationForServiceOrOperationOfAssociationEnterprise : Bool
  deriving Repr

/-- The French text makes enterprise service or operation the criterion for
solidary rather than joint liability. -/
def AssociationAdministratorLiabilityFacts.article2274
    (facts : AssociationAdministratorLiabilityFacts) : AssociationAdministratorLiability :=
  if facts.associationPropertyInsufficient && facts.directorOrMemberActuallyAdministering &&
      facts.obligationResultedFromDecisionApprovedDuringAdministration then
    if facts.obligationForServiceOrOperationOfAssociationEnterprise then .solidary else .joint
  else .noneUnderArticle2274

/-- An eligible administrator's property is reached only after personal creditors are paid. -/
def article2274AdministratorPropertyApplicable
    (liability : AssociationAdministratorLiability) (personalCreditorsPaid : Bool) : Bool :=
  liability != .noneUnderArticle2274 && personalCreditorsPaid

def article2275NonAdministeringMemberLimit
    (memberAdministered : Bool) (promisedContribution membershipFeesDue : Nat) : Option Nat :=
  if memberAdministered then none else some (promisedContribution + membershipFeesDue)

def article2276WithdrawalPermitted (isMember : Bool) : Bool :=
  isMember

def article2276SumOwedOnWithdrawal
    (memberWithdrew : Bool) (promisedContribution membershipFeesDue : Nat) : Option Nat :=
  if memberWithdrew then some (promisedContribution + membershipFeesDue) else none

def article2276ExclusionAuthorized (decisionOfMembers : Bool) : Bool :=
  decisionOfMembers

inductive AssociationTerminationGround where
  | termExpired
  | attachedConditionFulfilled
  | objectAchieved
  | objectImpossible
  | decisionOfMembers
  deriving Repr, DecidableEq

def article2277AssociationTerminated (ground : Option AssociationTerminationGround) : Bool :=
  ground.isSome

inductive AssociationLiquidatorAppointer where
  | directors
  | court
  deriving Repr, DecidableEq

def article2278LiquidatorAppointer (associationContractTerminated directorsMadeAppointment : Bool) :
    Option AssociationLiquidatorAppointer :=
  if associationContractTerminated then
    some (if directorsMadeAppointment then .directors else .court)
  else none

inductive AssociationRemainingProperty where
  | ordinary (specialContractRules : Bool)
  | derivedFromThirdPersons (similarObjectivesRecipientPossible propertyOfLittleValue : Bool)
  deriving Repr, DecidableEq

inductive AssociationPropertyDevolution where
  | underAssociationContract
  | equalSharesToMembers
  | similarObjectivesRecipient
  | stateAdministeredAsOwnerlessProperty
  deriving Repr, DecidableEq

def article2279Devolution (debtsPaid : Bool) (property : AssociationRemainingProperty) :
    Option AssociationPropertyDevolution :=
  if !debtsPaid then none
  else
    some (match property with
    | .ordinary specialRules =>
      if specialRules then .underAssociationContract else .equalSharesToMembers
    | .derivedFromThirdPersons true _ => .similarObjectivesRecipient
    | .derivedFromThirdPersons false true => .equalSharesToMembers
    | .derivedFromThirdPersons false false => .stateAdministeredAsOwnerlessProperty)

end QuebecLaw.Obligations
