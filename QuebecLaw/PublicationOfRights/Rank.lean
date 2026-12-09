namespace QuebecLaw.PublicationOfRights

inductive PublicationRankBasis where
  | memorialOfPresentationWithAppropriateRegistration (minuteStamp : Nat)
  | presentationInLandBookWithAppropriateRegistration (minuteStamp : Nat)
  | authorizedDelivery (deliveryTime : Nat)
  | noQualifyingPublication
  deriving Repr, DecidableEq

/-- Timestamps must use a common ordered scale before comparison.
Special ranking provisions can displace this default. -/
def article2945DefaultRankTime : PublicationRankBasis → Option Nat
  | .memorialOfPresentationWithAppropriateRegistration stamp
  | .presentationInLandBookWithAppropriateRegistration stamp
  | .authorizedDelivery stamp => some stamp
  | .noQualifyingPublication => none

def article2946AcquirerHasPriority (samePredecessorForImmovable : Bool)
    (acquirerPublication otherPublication : Nat) : Bool :=
  samePredecessorForImmovable && decide (acquirerPublication < otherPublication)

def article2947RankConcurrently
    (sameProperty rightsOfSameNature registrationsRequestedAtSameTime : Bool) : Bool :=
  sameProperty && rightsOfSameNature && registrationsRequestedAtSameTime

/-- Ranking time and the hypothec's own registration as tie-breaker among
hypothecs registered before the grantor's title. Seller priority is separate. -/
def article2948RankKey (hypothecRegistration : Nat) (grantorTitleRegistration : Option Nat) :
    Option (Nat × Nat) :=
  grantorTitleRegistration.map fun title => (max title hypothecRegistration, hypothecRegistration)

def article2948SellerHypothecHasPriority (createdInGrantorsActOfAcquisition : Bool) : Bool :=
  createdInGrantorsActOfAcquisition

inductive SubsequentImmovableHypothecFiling where
  | noticeDescribingAssetAndStatingActReferenceAndSecuredSum
  | constitutingActSummaryDescribingAsset
  deriving Repr, DecidableEq

def article2949FilingForSubsequentlyAcquiredImmovable
    (hypothecPublishedInRelevantLandDivision : Bool) : SubsequentImmovableHypothecFiling :=
  if hypothecPublishedInRelevantLandDivision then .noticeDescribingAssetAndStatingActReferenceAndSecuredSum
  else .constitutingActSummaryDescribingAsset

def article2949RankTime (registrationAgainstThisImmovable : Option Nat) : Option Nat :=
  registrationAgainstThisImmovable

def article2950RankTime (includedMovable grantorAndUniversalityIdentified : Bool)
    (registration : Option Nat) : Option Nat :=
  if includedMovable && grantorAndUniversalityIdentified then registration else none

structure IncorporatedMovableHypothecNotice where
  immovableDescribed : Bool
  constitutingActReferenced : Bool
  movableRegisterEntryReferenced : Bool
  specificSecuredSumStated : Bool
  deriving Repr

def IncorporatedMovableHypothecNotice.article2951RequirementsMet
    (notice : IncorporatedMovableHypothecNotice) : Bool :=
  notice.immovableDescribed && notice.constitutingActReferenced &&
    notice.movableRegisterEntryReferenced && notice.specificSecuredSumStated

def article2951Opposable (registeredInLandRegister : Bool) : Bool :=
  registeredInLandRegister

/-- Both entries must concern the same immovable and have effective land registration. -/
def article2951EarlierEntryHasPriority (entry competingEntry : Nat) : Bool :=
  decide (entry < competingEntry)

/-- Individual upper bound before allocating the aggregate increase among concurrent claims. -/
def article2952ConstructionPriorityCeiling
    (qualifyingConstructionLegalHypothec : Bool) (claim increaseInValue : Nat) : Nat :=
  if qualifyingConstructionLegalHypothec then min claim increaseInValue else 0

/-- Same-rank claims use their values as weights, within the increase in value. -/
def article2952ConcurrentWeight (claimValue : Nat) : Nat :=
  claimValue

/-- All renewed hypothecs use the same earliest publication across the component property. -/
def article2953TransformedMovableRankTime (renewedOnNewMovable : Bool)
    (earliestPublicationAcrossAllComponents : Option Nat) : Option Nat :=
  if renewedOnNewMovable then earliestPublicationAcrossAllComponents else none

/-- Concurrent renewed registrations are weighted by each component's value. -/
def article2953ConcurrentWeight (componentValue : Nat) : Nat :=
  componentValue

/-- For comparison with a hypothec acquired on another person’s movable or a future
movable. The elapsed days concern publication of the seller's hypothec. -/
def article2954SellerPriority (createdInGrantorsAcquisitionAct : Bool)
    (elapsedDaysAfterSaleToSellerHypothecPublication : Option Nat) : Bool :=
  createdInGrantorsAcquisitionAct &&
    (elapsedDaysAfterSaleToSellerHypothecPublication.any fun days => decide (days ≤ 15))

/-- Uses crystallization notice generally and original registration when
comparing floating hypothecs that have each crystallized. -/
def article2955RankTime (comparingCrystallizedFloatingHypothecs : Bool)
    (originalRegistration : Nat) (noticeRegistration : Option Nat) : Option Nat :=
  noticeRegistration.map fun notice =>
    if comparingCrystallizedFloatingHypothecs then originalRegistration else notice

def article2956RankCessionRequirementsMet (cessionPublished intermediateCreditorsUnprejudiced :
    Bool) : Bool :=
  cessionPublished && intermediateCreditorsUnprejudiced

def article2956MaximumRankExchange (firstClaim secondClaim : Nat) : Nat :=
  min firstClaim secondClaim

end QuebecLaw.PublicationOfRights
