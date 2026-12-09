namespace QuebecLaw.Family

inductive HouseholdMovableKind where
  | furniture
  | decorationOrArtwork
  | collection
  | other
  deriving Repr, DecidableEq

def article401HouseholdMovable (item : HouseholdMovableKind)
    (intendedToFurnishOrDecorateFamilyResidence : Bool) : Bool :=
  intendedToFurnishOrDecorateFamilyResidence && (item == .furniture || item == .decorationOrArtwork)

def article401ActBarred (qualifyingMovable alienatedHypothecatedOrRemoved otherSpouseConsented :
    Bool) : Bool :=
  qualifyingMovable && alienatedHypothecatedOrRemoved && !otherSpouseConsented

def article402MaySeekAnnulment (actConcernsHouseholdMovable spouseConsented spouseRatified
    onerousTitle otherContractingPartyInGoodFaith : Bool) : Bool :=
  actConcernsHouseholdMovable && !spouseConsented && !spouseRatified &&
    !(onerousTitle && otherContractingPartyInGoodFaith)

def article403LesseeWrittenConsentRequired
    (lesseeSpouseDealingWithFamilyResidenceLease eitherSpouseNotifiedLessorOfFamilyUse
      subletTransferredOrTerminated : Bool) : Bool :=
  lesseeSpouseDealingWithFamilyResidenceLease && eitherSpouseNotifiedLessorOfFamilyUse &&
    subletTransferredOrTerminated

def article403MaySeekAnnulment (coveredLeaseAct spouseConsented spouseRatified : Bool) : Bool :=
  coveredLeaseAct && !spouseConsented && !spouseRatified

inductive FamilyResidenceImmovableAct where
  | alienation
  | chargeWithRealRight
  | leaseFamilyReservedPart
  | other
  deriving Repr, DecidableEq

/-- The immovable serves wholly or partly as the family residence.
Holders brought within this regime by article 406 are treated as qualifying holders. -/
def article404WrittenConsentRequired (qualifyingHolderWithFamilyResidence : Bool)
    (dwellings : Nat) (act : FamilyResidenceImmovableAct) : Bool :=
  qualifyingHolderWithFamilyResidence && decide (dwellings < 5) && act != .other

def article404MaySeekAnnulment (coveredAct declarationPreviouslyRegistered
    spouseConsented spouseRatified : Bool) : Bool :=
  coveredAct && declarationPreviouslyRegistered && !spouseConsented && !spouseRatified

def article405WrittenConsentRequired (qualifyingHolderWithFamilyResidence : Bool)
    (dwellings : Nat) (act : FamilyResidenceImmovableAct) : Bool :=
  qualifyingHolderWithFamilyResidence && decide (5 ≤ dwellings) &&
    (act == .alienation || act == .leaseFamilyReservedPart)

/-- The new lease is subject to the rules governing leases of dwellings. -/
def article405MayRequireLeaseFromAcquirer
    (qualifyingAlienation declarationPreviouslyRegistered spouseConsented
      premisesAlreadyOccupiedAsDwelling : Bool) : Bool :=
  qualifyingAlienation && declarationPreviouslyRegistered && !spouseConsented &&
    premisesAlreadyOccupiedAsDwelling

def article405MaySeekAnnulmentOfLease (qualifyingLease declarationPreviouslyRegistered
    spouseConsented spouseRatified : Bool) : Bool :=
  qualifyingLease && declarationPreviouslyRegistered && !spouseConsented && !spouseRatified

inductive FamilyResidenceTitle where
  | usufruct
  | emphyteusis
  | use
  | otherTitleConferringUse
  | other
  deriving Repr, DecidableEq

def article406ImmovableRulesApply : FamilyResidenceTitle → Bool
  | .usufruct | .emphyteusis | .use => true
  | _ => false

def article406OtherTitleDisposalBarred (title : FamilyResidenceTitle)
    (spouseConsented : Bool) : Bool :=
  title == .otherTitleConferringUse && !spouseConsented

def article407DeclarationRouteRecognized
    (declaredByEitherOrBothSpouses declarationInActIntendedForPublication : Bool) : Bool :=
  declaredByEitherOrBothSpouses || declarationInActIntendedForPublication

def article408DamagesRoute (requiredConsentAbsent qualifyingSpouseOrOtherFaultCausedInjury :
    Bool) : Bool :=
  requiredConsentAbsent && qualifyingSpouseOrOtherFaultCausedInjury

def article409CourtMayAwardLease
    (separationFromBedAndBoardDivorceOrNullity eitherSpouseApplied
      awardWouldTransferFamilyResidenceLeaseToLesseesSpouse : Bool) : Bool :=
  separationFromBedAndBoardDivorceOrNullity && eitherSpouseApplied &&
    awardWouldTransferFamilyResidenceLeaseToLesseesSpouse

def article409AwardBindsLessorAndReleasesOriginalLesseeProspectively
    (leaseAwarded lessorNotifiedOfJudgment : Bool) : Bool :=
  leaseAwarded && lessorNotifiedOfJudgment

/-- Ownership or use may be awarded to either spouse or the surviving spouse. -/
def article410CourtMayAwardHouseholdMovable (separationDissolutionOrNullity
    otherSpousesHouseholdMovable : Bool) : Bool :=
  separationDissolutionOrNullity && otherSpousesHouseholdMovable

def article410CourtMayAwardResidenceUse
    (separationDissolutionOrNullity courtAwardsChildCustodyToSpouse : Bool) : Bool :=
  separationDissolutionOrNullity && courtAwardsChildCustodyToSpouse

def article410UserExemptFromSecurityAndInventory (useAwarded courtOrderedOtherwise : Bool) :
    Bool :=
  useAwarded && !courtOrderedOtherwise

def article411CourtSetsAwardConditions (partiesAgreed : Bool) : Bool :=
  !partiesAgreed

def article411CourtSetsInstalmentSecurityAndTerms (equalizingSumPayableInInstalments : Bool) :
    Bool :=
  equalizingSumPayableInInstalments

def article412SaleRulesApply (judicialAwardOfOwnership : Bool) : Bool :=
  judicialAwardOfOwnership

def article413JudgmentEquivalentToTitle (judgmentAwardsUseOrOwnership : Bool) : Bool :=
  judgmentAwardsUseOrOwnership

end QuebecLaw.Family
