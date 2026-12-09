namespace QuebecLaw.Persons

inductive Article226MeetingInvitee where
  | parentOfMinor
  | otherAscendant (knownQuebecResidence : Bool)
  | sibling (fullAge knownQuebecResidence : Bool)
  | otherRelativeConnectionOrFriend (fullAge : Bool)
  deriving Repr, DecidableEq

def Article226MeetingInvitee.mustBeCalled : Article226MeetingInvitee → Bool
  | .parentOfMinor => true
  | .otherAscendant knownQuebecResidence => knownQuebecResidence
  | .sibling fullAge knownQuebecResidence => fullAge && knownQuebecResidence
  | .otherRelativeConnectionOrFriend _ => false

/-- Adds a permitted invitee who is an adult and a qualifying relative,
connection by marriage or civil union, or friend. -/
def article226MayInviteOtherAdultRelativeConnectionOrFriend
    (qualifyingRelativeConnectionOrFriend fullAge : Bool) : Bool :=
  qualifyingRelativeConnectionOrFriend && fullAge

def article226CallRequirementsMet (numberCalled : Nat)
    (allMandatoryInviteesCalled linesRepresentedAsFarAsPossible : Bool) : Bool :=
  decide (5 ≤ numberCalled) && allMandatoryInviteesCalled && linesRepresentedAsFarAsPossible

/-- A meeting otherwise properly called proceeds regardless of attendance,
including by technological means. -/
def article226AttendanceDoesNotBarMeeting (_numberParticipating : Nat) : Bool :=
  true

/-- This entitlement applies even where the person was omitted from the calls. -/
def article227MayParticipateAndGiveAdvice (invitee : Article226MeetingInvitee) : Bool :=
  invitee.mustBeCalled

structure Article228CouncilAppointmentFacts where
  membersAppointed : Nat
  alternatesDesignated : Nat
  parentalLinesConsideredAsFarAsPossible : Bool
  secretaryAppointedToTakeAndKeepMinutes : Bool
  secretaryRemunerationFixedIfApplicable : Bool
  tutorAppointedAsMember : Bool
  deriving Repr

def Article228CouncilAppointmentFacts.requirementsMet
    (facts : Article228CouncilAppointmentFacts) : Bool :=
  facts.membersAppointed == 3 && facts.alternatesDesignated == 2 &&
    facts.parentalLinesConsideredAsFarAsPossible && facts.secretaryAppointedToTakeAndKeepMinutes &&
    facts.secretaryRemunerationFixedIfApplicable && !facts.tutorAppointedAsMember

inductive Article229VacancyChoice where
  | designatedAlternateOfSameLine
  | relativeOrConnectionOfSameLine
  | relativeOrConnectionOfOtherLineOrFriend
  deriving Repr, DecidableEq

def article229VacancySelection
    (sameLineAlternateAvailable sameLineRelativeOrConnectionAvailable
      otherLineRelativeOrConnectionOrFriendAvailable : Bool) : Option Article229VacancyChoice :=
  if sameLineAlternateAvailable then some .designatedAlternateOfSameLine
  else if sameLineRelativeOrConnectionAvailable then some .relativeOrConnectionOfSameLine
  else if otherLineRelativeOrConnectionOrFriendAvailable then
    some .relativeOrConnectionOfOtherLineOrFriend
  else none

/-- At each meeting, the tutor must be invited to give advice. The minor's
invitation is discretionary. -/
def article230TutorInvitationRequirementMet (tutorInvitedToGiveAdviceAtEachMeeting : Bool) :
    Bool :=
  tutorInvitedToGiveAdviceAtEachMeeting

inductive Article231OnePersonCouncilGround where
  | familyDistance
  | familyIndifference
  | majorFamilyImpediment
  | minorsPersonalOrFamilySituation
  deriving Repr, DecidableEq

def article231CourtMayConstituteOnePersonCouncil
    (qualifyingGround : Option Article231OnePersonCouncilGround)
    (constitutionOfThreePersonCouncilInadvisable : Bool) : Bool :=
  qualifyingGround.isSome && constitutionOfThreePersonCouncilInadvisable

inductive Article231CouncilDesignee where
  | personShowingSpecialInterest
  | directorOfYouthProtectionOrPublicCurator (alreadyTutor : Bool)
  deriving Repr, DecidableEq

def article231MayDesignateOnePersonCouncilMember
    (specialInterestPersonAvailable : Bool) : Article231CouncilDesignee → Bool
  | .personShowingSpecialInterest => true
  | .directorOfYouthProtectionOrPublicCurator alreadyTutor =>
    !specialInterestPersonAvailable && !alreadyTutor

def article231MayDispenseWithPriorMeeting
    (sufficientEffortsToCallMeetingProved effortsInVain : Bool) : Bool :=
  sufficientEffortsToCallMeetingProved && effortsInVain

def article232CompulsionBarApplies (directorOfYouthProtectionOrPublicCurator : Bool) : Bool :=
  !directorOfYouthProtectionOrPublicCurator

def article232MembershipTermsMet (officePersonal officeGratuitous : Bool) : Bool :=
  officePersonal && officeGratuitous

def article232ReleaseAvailable (acceptedMembership releaseAtInopportuneMoment : Bool) : Bool :=
  acceptedMembership && !releaseAtInopportuneMoment

def article233CouncilGivesAdviceOrDecides (lawProvidesForAdviceOrDecision : Bool) : Bool :=
  lawProvidesForAdviceOrDecision

inductive Article233BeneficiaryRole where
  | consent
  | receiveAdvice
  | beConsulted
  | other
  deriving Repr, DecidableEq

def article233CouncilActsForMinorBeneficiary
    (minorIsBeneficiary propertyAdministrationRulesProvideForRole : Bool)
    (role : Article233BeneficiaryRole) : Bool :=
  minorIsBeneficiary && propertyAdministrationRulesProvideForRole && role != .other

def article233_1CouncilMustFacilitate (tutorsAppointedForMinor : Nat)
    (disagreementBetweenTutors : Bool) : Bool :=
  decide (2 ≤ tutorsAppointedForMinor) && disagreementBetweenTutors

def article233_1CourtDecidesOnApplication (tutorsAppointedForMinor : Nat)
    (disagreementBetweenTutors noAgreementReached interestedPersonApplied : Bool) : Bool :=
  article233_1CouncilMustFacilitate tutorsAppointedForMinor disagreementBetweenTutors &&
    noAgreementReached && interestedPersonApplied

def article234AnnualMeetingDue (threeMemberCouncil : Bool) : Bool :=
  threeMemberCouncil

/-- A three-member council may deliberate when at least two attend or when all
members can participate by direct communication with each other. -/
def article234ThreeMemberCouncilCanDeliberate (membersAttending : Nat)
    (allCanExpressThemselvesAndCommunicateDirectly : Bool) : Bool :=
  decide (2 ≤ membersAttending) || allCanExpressThemselvesAndCommunicateDirectly

def article234DecisionOrAdviceVotingRequirementsMet (votesInFavour votesCast : Nat)
    (eachMemberGaveReasons : Bool) : Bool :=
  decide (votesInFavour ≤ votesCast) && decide (votesCast < 2 * votesInFavour) &&
    eachMemberGaveReasons

inductive Article234CompositionNoticeRecipient where
  | minor (ageInCompletedYears : Nat)
  | tutor
  | publicCurator
  deriving Repr, DecidableEq

def article234CompositionNoticeRequired (establishedOrCompositionChanged : Bool)
    (recipient : Article234CompositionNoticeRecipient) : Bool :=
  establishedOrCompositionChanged &&
    match recipient with
    | .minor age => decide (14 ≤ age)
    | .tutor | .publicCurator => true

def article235MustCauseTutorAdHocAppointment (minorHasInterestToDiscussJudiciallyWithTutor :
    Bool) : Bool :=
  minorHasInterestToDiscussJudiciallyWithTutor

structure Article236CouncilOversightFacts where
  verifiedMinorPropertyInventory : Bool
  verifiedSecurityFurnishedAndMaintained : Bool
  annualManagementAccountReceived : Bool
  deriving Repr

def Article236CouncilOversightFacts.requirementsMet (facts : Article236CouncilOversightFacts) :
    Bool :=
  facts.verifiedMinorPropertyInventory && facts.verifiedSecurityFurnishedAndMaintained &&
    facts.annualManagementAccountReceived

def article236CouncilMayInspectAndCopy (documentsOrVouchersSupportManagementAccount : Bool) :
    Bool :=
  documentsOrVouchersSupportManagementAccount

inductive Article237ApplicationKind where
  | revisionOfCouncilDecision
  | authorizationToInitiateNewCouncil
  deriving Repr, DecidableEq

/-- Both applications require an interested person and a grave reason.
The French wording expressly places the ten-day phrase with review.
Whether it also applies to the new-council route is supplied separately. -/
def article237ApplicationAvailable (kind : Article237ApplicationKind)
    (interestedPerson graveReason withinTenDays tenDayLimitAppliesToNewCouncilRequest : Bool) :
    Bool :=
  interestedPerson && graveReason &&
    (withinTenDays || (kind == .authorizationToInitiateNewCouncil &&
      !tenDayLimitAppliesToNewCouncilRequest))

/-- The secretary sends the minutes and record to the court office without delay. -/
def article237SecretaryMustSendRecord (reviewApplicationNotifiedToSecretary : Bool) : Bool :=
  reviewApplicationNotifiedToSecretary

def article237CouncilNotificationRequirementMet (servedOnCouncilSecretary : Bool) : Bool :=
  servedOnCouncilSecretary

def article238TutorMayDemandMeeting (isTutor : Bool) : Bool :=
  isTutor

def article238TutorMayApplyToActAlone (isTutor councilCannotBeConvened : Bool) : Bool :=
  isTutor && councilCannotBeConvened

def article239CouncilMustPreserveTutorshipRecords (recordsOfTutorship : Bool) : Bool :=
  recordsOfTutorship

/-- At the end of tutorship the recipient is the minor or the minor's heirs. -/
def article239CouncilMustTransferRecords (tutorshipEnded : Bool) : Bool :=
  tutorshipEnded

end QuebecLaw.Persons
