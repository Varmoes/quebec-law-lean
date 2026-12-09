namespace QuebecLaw.Persons

inductive Article200AppointmentInstrument where
  | will
  | protectionMandate
  | declarationFiledWithPublicCurator
  | other
  deriving Repr, DecidableEq

def Article200AppointmentInstrument.allowed (instrument : Article200AppointmentInstrument)
    (parentAppointsTutorForOwnMinorChild : Bool) : Bool :=
  parentAppointsTutorForOwnMinorChild && instrument != .other

/-- Retention of legal tutorship to the statutorily relevant death is a classified input. -/
def article201ExclusiveAppointmentRight (lastSurvivingOrLastAbleToExercise
    retainedLegalTutorshipToDeath : Bool) : Bool :=
  lastSurvivingOrLastAbleToExercise && retainedLegalTutorshipToDeath

def article201CourtChoosesBetweenAppointees (simultaneousDeathsOrLossOfAbilityInSameEvent
    parentsNamedDifferentPersons bothAppointeesAccepted : Bool) : Bool :=
  simultaneousDeathsOrLossOfAbilityInSameEvent && parentsNamedDifferentPersons &&
    bothAppointeesAccepted

inductive Article202Response where
  | accepted
  | noRefusalWithinThirtyDaysOfLearning
  | refused
  | responsePeriodStillOpen
  deriving Repr, DecidableEq

inductive Article202OfficeStatus where
  | assumesOfficeOnAcceptance
  | presumedAcceptance
  | contestedDesignation
  | noAcceptanceEstablished
  deriving Repr, DecidableEq

def article202OfficeStatus (response : Article202Response) (designationContested : Bool) :
    Article202OfficeStatus :=
  if designationContested then .contestedDesignation
  else
    match response with
    | .accepted => .assumesOfficeOnAcceptance
    | .noRefusalWithinThirtyDaysOfLearning => .presumedAcceptance
    | .refused | .responsePeriodStillOpen => .noAcceptanceEstablished

/-- Parent-appointed tutor must notify both the liquidator and the Public Curator of the response. -/
def article203ResponseNoticesComply (acceptedOrRefused liquidatorNotified publicCuratorNotified :
    Bool) : Bool :=
  !acceptedOrRefused || (liquidatorNotified && publicCuratorNotified)

def article204PromptNoticeToReplacementDue (appointeeRefused parentDesignatedReplacement : Bool) :
    Bool :=
  appointeeRefused && parentDesignatedReplacement

def article204CanRetractRefusal (appointeeRefused replacementAlreadyAccepted
    courtApplicationToInstituteAlreadyMade : Bool) : Bool :=
  appointeeRefused && !replacementAlreadyAccepted && !courtApplicationToInstituteAlreadyMade

inductive Article205CourtAppointmentCause where
  | appointTutorOrReplacement
  | appointTutorAdHoc
  | appointTutorToProperty
  | contestedParentAppointment
  deriving Repr, DecidableEq

def article205CourtMayConferTutorship (cause : Option Article205CourtAppointmentCause)
    (tutorshipCouncilAdviceObtained appliedForByDirectorOfYouthProtection : Bool) : Bool :=
  cause.isSome && (tutorshipCouncilAdviceObtained || appliedForByDirectorOfYouthProtection)

inductive Article206Applicant where
  | minor
  | parent
  | closeRelative
  | closelyConnectedByMarriageOrCivilUnion
  | otherInterestedPersonIncludingPublicCurator
  | other
  deriving Repr, DecidableEq

def Article206Applicant.mayApply (applicant : Article206Applicant) : Bool :=
  applicant != .other

def article206ProposedTutorQualifies (suitable willingToAccept : Bool) : Bool :=
  suitable && willingToAccept

inductive Article207Applicant where
  | directorOfYouthProtection
  | directorRecommendedAsTutor
  | other
  deriving Repr, DecidableEq

inductive Article207ChildGround where
  | minorOrphanWithoutTutor
  | neitherParentActuallyAssumesCareMaintenanceOrEducation
  | childLikelyInDangerIfReturnedToParents
  deriving Repr, DecidableEq

def Article207Applicant.mayApply (applicant : Article207Applicant)
    (ground : Option Article207ChildGround) : Bool :=
  applicant != .other && ground.isSome

inductive Article208AdministrationStandard where
  | simpleAdministration
  deriving Repr, DecidableEq

def article208TutorsPropertyAdministration : Article208AdministrationStandard :=
  .simpleAdministration

inductive Article209ParentalAdministrationDuty where
  | inventory
  | security
  | annualAccount
  | councilOrCourtAdviceOrAuthorization
  deriving Repr, DecidableEq

/--
Applies to parents administering their minor child's property. An order
must concern the indicated duty and be made on an interested person's application.
-/
def Article209ParentalAdministrationDuty.exceptionDoesNotExcuse
    (_duty : Article209ParentalAdministrationDuty) (propertyValueInCents : Nat)
    (courtOrderedDutyOnInterestedPersonsApplication : Bool) : Bool :=
  decide (4000000 < propertyValueInCents) || courtOrderedDutyOnInterestedPersonsApplication

def article210PropertyOutsideTutorsAdministration (giftOrBequestToMinor
    thirdPartyAdministrationCondition : Bool) : Bool :=
  giftOrBequestToMinor && thirdPartyAdministrationCondition

def article210ThirdPartyHasTutorToPropertyRightsAndDuties (qualifyingThirdPartyAdministration
    instrumentOmitsParticularAdministrationRegime : Bool) : Bool :=
  qualifyingThirdPartyAdministration && instrumentOmitsParticularAdministrationRegime

def article211TutorMayAcceptGift (giftHasCharge councilAuthorized : Bool) : Bool :=
  !giftHasCharge || councilAuthorized

inductive Article212TutorAction where
  | transact
  | bringAppeal
  deriving Repr, DecidableEq

def Article212TutorAction.allowed (_action : Article212TutorAction) (councilAuthorized : Bool) :
    Bool :=
  councilAuthorized

inductive Article213Action where
  | significantLoan
  | giveSecurity
  | alienateCoveredPropertyForValue
  | alienateCoveredPropertyGratuitously
  | definitivePartitionOfMinorUndividedImmovables
  deriving Repr, DecidableEq

inductive Article213RelevantValue where
  | amountInCents (value : Nat)
  | noRelevantPropertyOrSecurityValue
  | relevantValueNotEstablished
  deriving Repr, DecidableEq

inductive Article213Authority where
  | tutorshipCouncil
  | courtSeekingCouncilAdvice
  | valuationNeeded
  deriving Repr, DecidableEq

def Article213RelevantValue.requiredAuthority (valuation : Article213RelevantValue) :
    Article213Authority :=
  match valuation with
  | .amountInCents value =>
    if value > 4000000 then .courtSeekingCouncilAdvice else .tutorshipCouncil
  | .noRelevantPropertyOrSecurityValue => .tutorshipCouncil
  | .relevantValueNotEstablished => .valuationNeeded

inductive Article213NecessityGround where
  | educationAndMaintenance
  | payMinorsDebts
  | keepPropertyInGoodOrder
  | safeguardPatrimonyValue
  deriving Repr, DecidableEq

/--
The necessity restriction in the second paragraph is specific to loans,
onerous alienations and security. Authorization and its terms are separate.
-/
def Article213Action.necessityRequirementMet (action : Article213Action)
    (establishedNecessity : Option Article213NecessityGround) : Bool :=
  match action with
  | .significantLoan | .giveSecurity | .alienateCoveredPropertyForValue =>
    establishedNecessity.isSome
  | .alienateCoveredPropertyGratuitously | .definitivePartitionOfMinorUndividedImmovables => true

/--
For the second-paragraph transactions, the authorization specifies applicable
loan amounts and terms, property subject to alienation or security, and conditions.
-/
def article213AuthorizationCompletenessMet (applicableAmountPropertyAndConditionsStated : Bool) :
    Bool :=
  applicableAmountPropertyAndConditionsStated

end QuebecLaw.Persons
