namespace QuebecLaw.Obligations

inductive UndeclaredPartnershipFormationBasis where
  | writtenContract
  | verbalContract
  | factsClearlyIndicatingIntent
  | mereIndivision
  | other
  deriving Repr, DecidableEq

def article2250RecognizedFormationBasis : UndeclaredPartnershipFormationBasis → Bool
  | .writtenContract | .verbalContract | .factsClearlyIndicatingIntent => true
  | .mereIndivision | .other => false

inductive UndeclaredPartnershipInternalRegime where
  | partnersSpecialAgreement
  | adaptedGeneralPartnershipRules
  deriving Repr, DecidableEq

def article2251InternalRegime (specialAgreementAppliesToIssue : Bool) :
    UndeclaredPartnershipInternalRegime :=
  if specialAgreementAppliesToIssue then .partnersSpecialAgreement else .adaptedGeneralPartnershipRules

def article2252ContributorRetainsOwnershipAgainstThirdPersons (contributedProperty : Bool) :
    Bool :=
  contributedProperty

def article2252IndivisionBetweenPartners
    (undividedBeforePooling indivisionAgreed acquiredDuringPartnershipUsingUndividedSums : Bool) :
    Bool :=
  undividedBeforePooling || indivisionAgreed || acquiredDuringPartnershipUsingUndividedSums

/-- Whether the partner whose liability is being assessed is bound by the obligation. -/
def article2253PartnerBoundToThirdPerson
    (assessedPartnerContracted otherPartnerActedInCapacityKnownToThirdPerson : Bool) : Bool :=
  assessedPartnerContracted || otherPartnerActedInCapacityKnownToThirdPerson

inductive UndeclaredPartnershipDebtAllocation where
  | noAllocationEstablished
  | equalShares
  | solidary
  deriving Repr, DecidableEq

def article2254DebtAllocation
    (debtInCourseOfActivity forServiceOrOperationOfCommonEnterprise : Bool) :
    UndeclaredPartnershipDebtAllocation :=
  if !debtInCourseOfActivity then .noAllocationEstablished
  else if forServiceOrOperationOfCommonEnterprise then .solidary
  else .equalShares

def article2255ClauseInopposableToThirdPersons (limitsPartnersObligation : Bool) : Bool :=
  limitsPartnersObligation

def article2256MayExerciseContractRight (rightArisesFromContractEnteredByAnotherPartner : Bool) :
    Bool :=
  rightArisesFromContractEnteredByAnotherPartner

/-- Concerns whether this article binds the third person toward a partner other
than the one with whom the third person contracted. -/
def article2256ThirdPersonBoundToAnotherPartner (contractingPartnerDeclaredCapacity : Bool) :
    Bool :=
  contractingPartnerDeclaredCapacity

def article2257MaySueSubset (actionAvailableAgainstAllPartners : Bool) : Bool :=
  actionAvailableAgainstAllPartners

def article2257MaySueRemainingOnSameCause (judgmentAgainstSuedPartners : Bool) : Bool :=
  judgmentAgainstSuedPartners

/-- Tests the writing condition for setting up the judgment against all named bound partners. -/
def article2257WritingDoesNotBarOpposability
    (obligationRecordedInWritingNamingAllBoundPartners allBoundPartnersParties : Bool) : Bool :=
  !obligationRecordedInWritingNamingAllBoundPartners || allBoundPartnersParties

end QuebecLaw.Obligations
