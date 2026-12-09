namespace QuebecLaw.ResidentialLease

inductive Article1960LeaseTerm where
  | fixedUpToSixMonths
  | fixedOverSixMonths
  | indeterminate
  deriving Repr, DecidableEq

inductive Article1960NoticeAnchor where
  | leaseExpiry
  | proposedRepossessionOrEviction
  deriving Repr, DecidableEq

structure Article1960NoticePeriod where
  anchor : Article1960NoticeAnchor
  months : Nat
  deriving Repr, DecidableEq

/-- The relative notice period under art. 1960. -/
def article1960NoticePeriod (term : Article1960LeaseTerm) : Article1960NoticePeriod :=
  match term with
  | .fixedUpToSixMonths => ⟨.leaseExpiry, 1⟩
  | .fixedOverSixMonths => ⟨.leaseExpiry, 6⟩
  | .indeterminate => ⟨.proposedRepossessionOrEviction, 6⟩

inductive Article1961NoticeDetails where
  | repossession (namesBeneficiary satisfiesRelationshipDisclosure : Bool)
  | eviction (statesReason concernsQualifyingSeniorsFacility reproducesArticle1955_1
      reproducesArticle1959_2 : Bool)
  deriving Repr

structure Article1961NoticeFacts where
  statesActionDate : Bool
  reproducesArticle1959_1 : Bool
  details : Article1961NoticeDetails
  deriving Repr

def Article1961NoticeFacts.checkContent (facts : Article1961NoticeFacts) : Bool :=
  let requiredDetails := match facts.details with
    | .repossession name relationship => name && relationship
    | .eviction reason seniors article1955_1 article1959_2 =>
      reason && (!seniors || (article1955_1 && article1959_2))
  facts.statesActionDate && facts.reproducesArticle1959_1 && requiredDetails

/-- A later action date under art. 1961 requires both the lessee's request and authorization. -/
def article1961MayPostpone (lesseeApplied courtAuthorized : Bool) : Bool :=
  lesseeApplied && courtAuthorized

inductive TimelyRepossessionOrEvictionResponse where
  | accepts
  | refuses
  | none
  deriving Repr, DecidableEq

inductive Article1962Effect where
  | accepted
  | refused
  | awaitingResponse
  | deemedRefusal
  deriving Repr, DecidableEq

/-- The caller establishes timeliness and expiry of the month from receipt. -/
def article1962Effect (response : TimelyRepossessionOrEvictionResponse)
    (responseWindowExpired : Bool) : Article1962Effect :=
  match response with
  | .accepts => .accepted
  | .refuses => .refused
  | .none => if responseWindowExpired then .deemedRefusal else .awaitingResponse

theorem article1962_deemedRefusal_iff (response : TimelyRepossessionOrEvictionResponse)
    (expired : Bool) :
    article1962Effect response expired = .deemedRefusal ↔
      response = .none ∧ expired = true := by
  cases response <;> cases expired <;> decide

inductive Article1963Action where
  | repossession
  | eviction (proposedWorkPermittedByLaw : Bool)
  deriving Repr, DecidableEq

structure Article1963ApplicationFacts where
  lesseeRefusedToVacate : Bool
  applicationWithinOneMonthOfRefusal : Bool
  provesGenuinePurposeStatedInNotice : Bool
  deriving Repr

/-- Checks classified art. 1963 application conditions. Court authorization is a separate fact. -/
def Article1963ApplicationFacts.checkConditions (facts : Article1963ApplicationFacts)
    (action : Article1963Action) : Bool :=
  let actionPermitted := match action with
    | .repossession => true
    | .eviction permitted => permitted
  facts.lesseeRefusedToVacate && facts.applicationWithinOneMonthOfRefusal &&
    facts.provesGenuinePurposeStatedInNotice && actionPermitted

def Article1963ApplicationFacts.mayProceedAfterRefusal (facts : Article1963ApplicationFacts)
    (action : Article1963Action) (courtAuthorized : Bool) : Bool :=
  facts.checkConditions action && courtAuthorized

theorem Article1963ApplicationFacts.cannotProceedWithoutAuthorization
    (facts : Article1963ApplicationFacts) (action : Article1963Action) :
    facts.mayProceedAfterRefusal action false = false := by
  simp [mayProceedAfterRefusal]

structure AlternativeDwellingFacts where
  ownedByLessor : Bool
  vacantOrOfferedForRentOnRepossessionDate : Bool
  sameType : Bool
  sameNeighbourhood : Bool
  equivalentRent : Bool
  deriving Repr

def AlternativeDwellingFacts.qualifiesUnderArticle1964 (facts : AlternativeDwellingFacts) :
    Bool :=
  facts.ownedByLessor && facts.vacantOrOfferedForRentOnRepossessionDate &&
    facts.sameType && facts.sameNeighbourhood && facts.equivalentRent

def article1964BarsRepossession (lesseeConsented : Bool)
    (alternativeDwellings : List AlternativeDwellingFacts) : Bool :=
  !lesseeConsented && alternativeDwellings.any AlternativeDwellingFacts.qualifiesUnderArticle1964

theorem article1964_noBarWithConsent (dwellings : List AlternativeDwellingFacts) :
    article1964BarsRepossession true dwellings = false := rfl

end QuebecLaw.ResidentialLease
