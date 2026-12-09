namespace QuebecLaw.Property

inductive Article1011SuperficiesSubject where
  | construction
  | works
  | plantations
  | other
  deriving Repr, DecidableEq

def article1011SuperficiesRecognized (subject : Article1011SuperficiesSubject)
    (situatedOnImmovableOwnedByAnother : Bool) : Bool :=
  situatedOnImmovableOwnedByAnother && subject != .other

inductive Article1012IndivisionSource where
  | contract
  | succession
  | judgment
  | operationOfLaw
  deriving Repr, DecidableEq

def article1012IndivisionSourceRecognized (_source : Article1012IndivisionSource) : Bool :=
  true

/-- End dates use the same ordinal scale. The statutory limit input is the
legally computed date 30 years from the agreement's applicable start. -/
def article1013PostponementEndDate (agreedInWriting : Bool)
    (agreedEndDate thirtyYearLimitDate : Nat) : Option Nat :=
  if agreedInWriting then some (min agreedEndDate thirtyYearLimitDate) else none

def article1013AgreementRenewable (qualifyingPostponementAgreement : Bool) : Bool :=
  qualifyingPostponementAgreement

structure Article1014IndivisionPublicationFacts where
  publicationMade : Bool
  termMentioned : Bool
  sharesIdentified : Bool
  applicablePreemptiveRightsMentioned : Bool
  applicableUseOrExclusiveEnjoymentGrantMentioned : Bool
  deriving Repr

/-- Applies to conventional indivision of an immovable and addresses the
publication requirement for opposability to third persons. -/
def Article1014IndivisionPublicationFacts.requirementsMet
    (facts : Article1014IndivisionPublicationFacts) : Bool :=
  facts.publicationMade && facts.termMentioned && facts.sharesIdentified &&
    facts.applicablePreemptiveRightsMentioned && facts.applicableUseOrExclusiveEnjoymentGrantMentioned

structure IndivisionFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Each unrebutted equal share in a group of co-owners. -/
def article1015EqualSharePresumed (numberOfCoOwners : Nat) (equalityPresumptionRebutted : Bool) :
    Option IndivisionFraction :=
  if numberOfCoOwners < 2 || equalityPresumptionRebutted then none
  else some ⟨1, numberOfCoOwners⟩

inductive Article1015ShareAction where
  | alienationByCoOwner
  | hypothecationByCoOwner
  | seizureByCoOwnersCreditor
  deriving Repr, DecidableEq

/-- Applies to the undivided share, as distinct from the entire property. -/
def article1015ShareActionAllowed (_action : Article1015ShareAction) : Bool :=
  true

def article1016CoOwnerUsePermitted
    (doesNotAffectDestination doesNotAffectOtherCoOwnersRights : Bool) : Bool :=
  doesNotAffectDestination && doesNotAffectOtherCoOwnersRights

def article1016ExclusiveUseAndEnjoymentIndemnityDue (coOwnerHasUseAndExclusiveEnjoyment : Bool) :
    Bool :=
  coOwnerHasUseAndExclusiveEnjoyment

private def proportionalIndivisionAmount
    (totalAmount individualShareUnits totalShareUnits : Nat) : Option IndivisionFraction :=
  if totalShareUnits == 0 || totalShareUnits < individualShareUnits then none
  else some ⟨totalAmount * individualShareUnits, totalShareUnits⟩

def article1017AccessionShare (accessionAmount individualShareUnits totalShareUnits : Nat) :
    Option IndivisionFraction :=
  proportionalIndivisionAmount accessionAmount individualShareUnits totalShareUnits

inductive Article1017PortionRight where
  | use
  | exclusiveEnjoyment
  deriving Repr, DecidableEq

def article1017ExistingPortionRightExtends
    (somethingJoinedOrIncorporatedWithPortion : Bool)
    (existingRight : Option Article1017PortionRight) : Option Article1017PortionRight :=
  if somethingJoinedOrIncorporatedWithPortion then existingRight else none

def article1018FruitsAndRevenuesAccrueToIndivision
    (provisionalPartitionOrOtherPeriodicDistributionAgreement
      notClaimedWithinThreeYearsOfDueDate : Bool) : Bool :=
  !provisionalPartitionOrOtherPeriodicDistributionAgreement || notClaimedWithinThreeYearsOfDueDate

def article1019CommonChargesShare (totalCharges individualShareUnits totalShareUnits : Nat) :
    Option IndivisionFraction :=
  proportionalIndivisionAmount totalCharges individualShareUnits totalShareUnits

inductive Article1020CoOwnerDisbursement where
  | necessaryForPreservation (disbursedAmount : Nat)
  | otherAuthorized (propertyValueIncrease : Nat)
  | other
  deriving Repr, DecidableEq

def article1020ReimbursementOrIndemnity (disbursement : Article1020CoOwnerDisbursement)
    (atPartition : Bool) : Option Nat :=
  match disbursement with
  | .necessaryForPreservation amount => some amount
  | .otherAuthorized increase => if atPartition then some increase else none
  | .other => none

def article1020CoOwnerLiableForDiminution
    (lossDecreasingUndividedPropertyValueCausedByCoOwnersActOrOmission : Bool) : Bool :=
  lossDecreasingUndividedPropertyValueCausedByCoOwnersActOrOmission

def article1021EarlierPartitionInopposableToCreditor
    (partitionBeforeAgreedTime creditorHoldsHypothecOnUndividedShare creditorConsented
      debtorRetainsOwnershipOverSomePortion : Bool) : Bool :=
  partitionBeforeAgreedTime && creditorHoldsHypothecOnUndividedShare && !creditorConsented &&
    !debtorRetainsOwnershipOverSomePortion

def article1022PreemptiveRightsBarWithdrawal
    (preemptiveRightsStipulatedInIndivisionAgreement concernsImmovable rightsPublished : Bool) :
    Bool :=
  preemptiveRightsStipulatedInIndivisionAgreement && (!concernsImmovable || rightsPublished)

def article1022WithdrawalPermitted
    (acquirerOutsideIndivisionAcquiredShareByOnerousTitle withinYearFromAcquisition
      transferPriceAndPaidExpensesReimbursed preemptiveRightsBarWithdrawal : Bool)
    (daysFromKnowledgeOfAcquisition : Nat) : Bool :=
  acquirerOutsideIndivisionAcquiredShareByOnerousTitle && withinYearFromAcquisition &&
    transferPriceAndPaidExpensesReimbursed && !preemptiveRightsBarWithdrawal &&
    decide (daysFromKnowledgeOfAcquisition ≤ 60)

inductive Article1023CreditorNotice where
  | intendToCauseSaleOfShare
  | intendToTakeShareInPayment
  deriving Repr, DecidableEq

/-- Applies to a co-owner who pays the debt and costs to the creditor. -/
def article1023CoOwnerSubrogated (addressRegistered debtAndCostsPaid : Bool)
    (qualifyingNotice : Option Article1023CreditorNotice) (daysFromNotice : Nat) : Bool :=
  addressRegistered && debtAndCostsPaid && qualifyingNotice.isSome && decide (daysFromNotice ≤ 60)

def article1023WithdrawalInopposableToCreditorOrSuccessors (addressRegistered : Bool) : Bool :=
  !addressRegistered

/-- Rights of the participating co-owners are represented on one common scale. -/
def article1024MultipleExercisersShare
    (transferredShareAmount participants ownRightsUnits participantsTotalRightsUnits : Nat) :
    Option IndivisionFraction :=
  if participants < 2 then none
  else proportionalIndivisionAmount transferredShareAmount ownRightsUnits participantsTotalRightsUnits

def article1025JointAdministrationApplies (propertyHeldInIndivision : Bool) : Bool :=
  propertyHeldInIndivision

inductive Article1026IndivisionDecision where
  | administration
  | alienationOfUndividedProperty
  | partition
  | chargeWithRealRight
  | changeDestination
  | substantialAlterations
  deriving Repr, DecidableEq

/-- Voting shares are represented in a common unit. -/
def article1026DecisionApproved (decision : Article1026IndivisionDecision)
    (coOwnersInFavour totalCoOwners sharesInFavour totalShares : Nat) : Bool :=
  decide (0 < totalCoOwners) && decide (coOwnersInFavour ≤ totalCoOwners) &&
    decide (0 < totalShares) && decide (sharesInFavour ≤ totalShares) &&
    match decision with
    | .administration =>
      decide (totalCoOwners < 2 * coOwnersInFavour) && decide (totalShares < 2 * sharesInFavour)
    | .alienationOfUndividedProperty | .partition | .chargeWithRealRight | .changeDestination |
      .substantialAlterations => coOwnersInFavour == totalCoOwners && sharesInFavour == totalShares

inductive Article1027ManagerChoice where
  | coOwner
  | anotherPerson
  deriving Repr, DecidableEq

def article1027CoOwnersMayAppointManager (_choice : Article1027ManagerChoice) : Bool :=
  true

def article1027CourtMayAppointManagerAndSetTerms
    (coOwnerApplied majorityInNumberAndSharesCannotAgreeOnCandidate
      appointmentOrReplacementImpossible : Bool) : Bool :=
  coOwnerApplied &&
    (majorityInNumberAndSharesCannotAgreeOnCandidate || appointmentOrReplacementImpossible)

end QuebecLaw.Property
