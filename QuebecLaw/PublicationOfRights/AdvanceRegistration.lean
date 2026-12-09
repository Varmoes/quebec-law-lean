namespace QuebecLaw.PublicationOfRights

def article2957PublicationInterruptsPrescription : Bool := false

/-- The timestamps must concern the same immovable and be on a common chronological scale. -/
def article2958LaterRightInopposableToSeizingCreditor (creditorSeizedImmovable
    seizureFollowedBySaleUnderJudicialAuthority : Bool)
    (noticeOfExecutionOrSeizureMinutesRegistration : Option Nat) (rightPublication : Nat) :
    Bool :=
  creditorSeizedImmovable && seizureFollowedBySaleUnderJudicialAuthority &&
    noticeOfExecutionOrSeizureMinutesRegistration.any
      (fun registration => decide (registration < rightPublication))

inductive Article2959AmountKind where
  | dueHypothecInterest
  | annuityPeriodicPaymentOrArrears
  deriving Repr, DecidableEq

inductive Article2959BaseRank where
  | rankOfCapital
  | rankOfPrestation
  deriving Repr, DecidableEq

/-- Zero denotes the current year. The amount is classified before the year comparison. -/
def article2959PreservedRank (hypothecOrAnnuityRegistered : Bool)
    (amount : Article2959AmountKind) (yearsBeforeCurrent : Nat) : Option Article2959BaseRank :=
  if hypothecOrAnnuityRegistered && decide (yearsBeforeCurrent ≤ 3) then
    match amount with
    | .dueHypothecInterest => some .rankOfCapital
    | .annuityPeriodicPaymentOrArrears => some .rankOfPrestation
  else none

/--
For a surplus amount. An original registration qualifies here only when the
amount was due then and stated in its application. A registered surplus
notice qualifies when it sets forth the amount claimed.
-/
def article2960SurplusHypothecRankTime (qualifyingOriginalRegistration
    qualifyingSurplusNoticeRegistration : Option Nat) : Option Nat :=
  qualifyingOriginalRegistration.or qualifyingSurplusNoticeRegistration

def article2961SubstitutionEffectiveOnReplacement (propertyAcquiredInReplacement
    substitutionMentionedInAcquisitionAct substitutionPublished : Bool) : Bool :=
  propertyAcquiredInReplacement && substitutionMentionedInAcquisitionAct &&
    substitutionPublished

/-- “Institute” means the person charged with the substitution. -/
def article2961PriorThirdPersonRightProtected (derivedFromInstituteUnderOnerousAct : Bool)
    (thirdPersonRightPublication substitutionPublication : Nat) : Bool :=
  derivedFromInstituteUnderOnerousAct && decide (thirdPersonRightPublication < substitutionPublication)

inductive Article2961_1RightClass where
  | reservationOfOwnership
  | rightOfRedemption
  | transferOfReservationOrRedemption
  | ownershipUnderLeasingContract
  | transferOfLeasingOwnership
  | rightsUnderLease (termExceedsOneYear : Bool)
  | transferOfLeaseRights (termExceedsOneYear : Bool)
  | other
  deriving Repr, DecidableEq

def Article2961_1RightClass.coveredCategory (right : Article2961_1RightClass) : Bool :=
  match right with
  | .reservationOfOwnership | .rightOfRedemption | .transferOfReservationOrRedemption |
    .ownershipUnderLeasingContract | .transferOfLeasingOwnership => true
  | .rightsUnderLease exceeds | .transferOfLeaseRights exceeds => exceeds
  | .other => false

structure Article2961_1RegistrationFacts where
  registrationFiled : Bool
  concernsUniversalityOfMovablesOfSameKind : Bool
  qualifyingOrdinaryCourseDealingsBetweenEnterpriseOperators : Bool
  rightClass : Article2961_1RightClass
  deriving Repr

def Article2961_1RegistrationFacts.qualifies (facts : Article2961_1RegistrationFacts) : Bool :=
  facts.registrationFiled && facts.concernsUniversalityOfMovablesOfSameKind &&
    facts.qualifyingOrdinaryCourseDealingsBetweenEnterpriseOperators &&
    facts.rightClass.coveredCategory

def article2961_1InitialRegistrationYears : Nat := 10

def article2961_1RegistrationEffective (initialTenYearPeriodStillRunning
    renewalExtensionEffective : Bool) : Bool :=
  initialTenYearPeriodStillRunning || renewalExtensionEffective

inductive Article2961_1Property where
  | inOriginalUniversality
  | laterProperty (sameKind subsequentlyGrantedBetweenSamePersons
      subsequentGrantWithinRegisteredCategory : Bool)
  | other
  deriving Repr, DecidableEq

/-- A subsequent grant must be of the registered right category, between the same persons. -/
def Article2961_1RegistrationFacts.preservesRights (facts : Article2961_1RegistrationFacts)
    (registrationInForce : Bool) (property : Article2961_1Property) : Bool :=
  let included := match property with
    | .inOriginalUniversality => true
    | .laterProperty sameKind grantedBetweenSamePersons withinRegisteredCategory =>
      sameKind && grantedBetweenSamePersons && withinRegisteredCategory
    | .other => false
  facts.qualifies && registrationInForce && included

def Article2961_1RegistrationFacts.opposableToThirdPerson (facts : Article2961_1RegistrationFacts)
    (registrationInForce thirdPersonAcquiredInOrdinaryCourseOfSellersEnterprise : Bool)
    (property : Article2961_1Property) : Bool :=
  facts.preservesRights registrationInForce property &&
    !thirdPersonAcquiredInOrdinaryCourseOfSellersEnterprise

def article2963NoticeOrKnowledgeSuppliesMissingPublication : Bool := false

/-- Applies against any person, including persons with protected status and the State. -/
def article2964MaySetUpAbsenceOfPublication (interestedPerson absenceOfPublication : Bool) :
    Bool :=
  interestedPerson && absenceOfPublication

/-- This is standing to apply for correction or cancellation, rather than a grant of relief. -/
def article2965MayApplyForCorrectionOrCancellation (interestedPerson errorInRegisteredEntry : Bool) :
    Bool :=
  interestedPerson && errorInRegisteredEntry

inductive Article2966RealRight where
  | landRegisterRight (requiredOrAdmissibleForPublication : Bool)
  | movableRealRight (alreadyEnteredInRegisterOfPersonalAndMovableRealRights : Bool)
  | other
  deriving Repr, DecidableEq

def article2966MayAdvanceRegister (judicialApplicationConcernsRight : Bool)
    (right : Article2966RealRight) : Bool :=
  judicialApplicationConcernsRight &&
    match right with
    | .landRegisterRight qualifies | .movableRealRight qualifies => qualifies
    | .other => false

inductive Article2967Obstacle where
  | concealmentOfWill
  | destructionOfWill
  | contestationOfWill
  | otherObstacle
  | noneEstablished
  deriving Repr, DecidableEq

def article2967MayAdvanceRegisterClaimedWillRight (preventedFromPublishingWillRight
    claimantWithoutFault noticePresentedWithinYearAfterDeath : Bool)
    (obstacle : Article2967Obstacle) : Bool :=
  preventedFromPublishingWillRight && claimantWithoutFault &&
    noticePresentedWithinYearAfterDeath && (obstacle != .noneEstablished)

inductive Article2968WillPublicationAnchor where
  | obstacleCeased
  | willObtained
  | willProbated
  deriving Repr, DecidableEq

inductive Article2968PublicationEvent where
  | judgment (judgmentFinalAndTerminatedAction : Bool)
      (rightsPublishedDaysAfterFinality : Option Nat)
  | transaction (transactionTerminatedAction : Bool)
      (rightsPublishedDaysAfterTransaction : Option Nat)
  | will (publicationWasPrevented : Bool) (applicableAnchor : Article2968WillPublicationAnchor)
      (willPublishedDaysAfterAnchor : Option Nat) (willPublishedByThreeYearsAfterOpening : Bool)
  deriving Repr, DecidableEq

private def publishedWithinThirtyDays (publicationDays : Option Nat) : Bool :=
  publicationDays.any (fun days => decide (days ≤ 30))

/-- Calendar calculations and selection of the applicable testamentary event are supplied. -/
def Article2968PublicationEvent.preservesAdvancePublicationTime
    (event : Article2968PublicationEvent) : Bool :=
  match event with
  | .judgment terminates days | .transaction terminates days =>
    terminates && publishedWithinThirtyDays days
  | .will prevented _ days withinThreeYears =>
    prevented && publishedWithinThirtyDays days && withinThreeYears

def article2968DeemedPublicationTime (advanceRegistrationTime : Option Nat)
    (event : Article2968PublicationEvent) : Option Nat :=
  if event.preservesAdvancePublicationTime then advanceRegistrationTime else none

theorem article2968_noDeemedTimeWithoutAdvanceRegistration (event : Article2968PublicationEvent) :
    article2968DeemedPublicationTime none event = none := by
  unfold article2968DeemedPublicationTime
  split <;> rfl

end QuebecLaw.PublicationOfRights
