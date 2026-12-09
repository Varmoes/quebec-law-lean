namespace QuebecLaw.Obligations

inductive AssociationContractForm where
  | writing
  | verbal
  | conductClearlyShowingIntent
  | ambiguousConduct
  deriving Repr, DecidableEq

/-- Classifies the form of a contract, assuming its other formation requirements. -/
def article2267FormRecognized (form : AssociationContractForm) : Bool :=
  form != .ambiguousConduct

inductive AssociationContractMatter where
  | object
  | operation
  | management
  | otherTerms
  deriving Repr, DecidableEq

def article2268ContractMatters : List AssociationContractMatter :=
  [.object, .operation, .management, .otherTerms]

/-- Concerns the presumption about admission of members other than founding members. -/
def article2268AdmissionPresumed (presumptionRebutted : Bool) : Bool :=
  !presumptionRebutted

/-- Applies the default eligibility rule when the contract has no special selection rules. -/
def article2269EligibleUnderDefaultSelection
    (contractProvidesSpecialRules candidateIsMember : Bool) : Bool :=
  !contractProvidesSpecialRules && candidateIsMember

def article2269FounderIsDirectorByDefault
    (contractProvidesSpecialRules isFounder alreadyReplaced : Bool) : Bool :=
  !contractProvidesSpecialRules && isFounder && !alreadyReplaced

def article2270DirectorActsAsMandatary (actsAsAssociationDirector : Bool) : Bool :=
  actsAsAssociationDirector

def article2270DirectorPowerConferred (fromContract fromLaw arisingFromMandate : Bool) : Bool :=
  fromContract || fromLaw || arisingFromMandate

inductive AssociationLitigationRole where
  | sues
  | isSued
  deriving Repr, DecidableEq

/-- Covers either litigation posture in the director's capacity for the association. -/
def article2271ProceedingCovered
    (_role : AssociationLitigationRole) (assertsAssociationRightsOrInterests : Bool) : Bool :=
  assertsAssociationRightsOrInterests

/-- Contractual terms cannot prevent a member from exercising this participation right. -/
def article2272MayParticipate (isMember : Bool) : Bool :=
  isMember

inductive AssociationDecisionRule where
  | contractRuleApplies
  | defaultMajorityMet
  | defaultMajorityNotMet
  deriving Repr, DecidableEq

/-- The relevant base is determined externally for the vote under review. -/
def article2272DecisionRule (contractProvidesDifferentVotingRule : Bool)
    (votesFor relevantVoteBase : Nat) : AssociationDecisionRule :=
  if contractProvidesDifferentVotingRule then .contractRuleApplies
  else if votesFor ≤ relevantVoteBase ∧ relevantVoteBase < 2 * votesFor then .defaultMajorityMet
  else .defaultMajorityNotMet

/-- Management exclusion and contrary stipulations do not remove members' information rights. -/
def article2273InformationRight (isMember : Bool) : Bool :=
  isMember

def article2273ExerciseMeetsModeledDuties
    (undulyHindersAssociationActivities preventsOtherMembersExercisingSameRight : Bool) : Bool :=
  !undulyHindersAssociationActivities && !preventsOtherMembersExercisingSameRight

end QuebecLaw.Obligations
