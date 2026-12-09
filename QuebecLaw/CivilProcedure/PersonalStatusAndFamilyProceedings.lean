namespace QuebecLaw.CivilProcedure

def article391PersonalHearingRequired
    (subjectOfIntegrityStatusOrCapacityApplication competentToTestify impossibleToHear
      clearlyInexpedientDueToUrgencyOrHealth shownRiskToHealthOrSafety : Bool) : Bool :=
  subjectOfIntegrityStatusOrCapacityApplication && competentToTestify &&
    !(impossibleToHear || clearlyInexpedientDueToUrgencyOrHealth || shownRiskToHealthOrSafety)

inductive PersonalHearingCourtDelegate where
  | judgeInResidenceDistrict
  | clerkInResidenceDistrict
  | practisingNotaryInResidenceDistrict (atPartiesExpense : Bool)

def article392CourtDelegateEligible : PersonalHearingCourtDelegate → Bool
  | .judgeInResidenceDistrict | .clerkInResidenceDistrict => true
  | .practisingNotaryInResidenceDistrict atExpense => atExpense

def article392CourtDelegateMinutesComplete
    (answersRecorded sentToCourt sentToApplicant : Bool) : Bool :=
  answersRecorded && sentToCourt && sentToApplicant

def article392NotarialDelegationAvailable
    (remoteAdultAndAvoidsExcessTravelExpense principalNotaryLacksFluencyAndDelegateSpeaksLanguage :
      Bool) : Bool :=
  remoteAdultAndAvoidsExcessTravelExpense || principalNotaryLacksFluencyAndDelegateSpeaksLanguage

def article392InterpreterDocumentationComplete
    (answersRecordedInNotarysPresence fidelityAttested documentAttachedToMinutes : Bool) : Bool :=
  answersRecordedInNotarysPresence && fidelityAttested && documentAttachedToMinutes

def article392OmissionRecordingComplies (personExamined omissionAndReasonsRecorded : Bool) :
    Bool :=
  personExamined || omissionAndReasonsRecorded

inductive PersonalStatusSubject where
  | adult
  | minor (age : Nat)

def article393SubjectMustBeServed (subject : PersonalStatusSubject)
    (integrityStatusOrCapacityApplication suppletiveTutorshipApplication : Bool) : Bool :=
  match subject with
  | .adult => integrityStatusOrCapacityApplication
  | .minor age =>
    (integrityStatusOrCapacityApplication && decide (14 ≤ age)) ||
      (suppletiveTutorshipApplication && decide (10 ≤ age))

def article393AdditionalMinorServiceComplete
    (minorApplicationInScope holderOfParentalAuthorityServed tutorServed : Bool) : Bool :=
  !minorApplicationInScope || (holderOfParentalAuthorityServed && tutorServed)

def article393RightsNoticeRequirements
    (ministerModelNoticeAccompaniesApplication bailiffDrewPersonsAttentionToNotice : Bool) : Bool :=
  ministerModelNoticeAccompaniesApplication && bailiffDrewPersonsAttentionToNotice

inductive PublicCuratorNotificationApplication where
  | adultTutorship
  | absenteeTutorship
  | temporaryRepresentation
  | adultAssistance
  | protectionMandate (judicialAuthorizationApplication : Bool)
  | minorTutorship
  | suppletiveTutorship (minorPropertyValueDollars : Nat)
  | minorEmancipation

def article394NotifyPublicCuratorWithExhibits : PublicCuratorNotificationApplication → Bool
  | .protectionMandate authorization => !authorization
  | .suppletiveTutorship value => decide (40000 < value)
  | _ => true

def article394ProceedingStayed
    (applicationRequiresPublicCuratorNotification proofReceivedByCourtOffice : Bool) : Bool :=
  applicationRequiresPublicCuratorNotification && !proofReceivedByCourtOffice

def article394PublicCuratorMayParticipateWithoutNotice
    (applicationWithinNotificationRule : Bool) : Bool :=
  applicationWithinNotificationRule

inductive PersonalApplicationNotificationRoute where
  | ordinary (applicableRecipientsNotified : Bool)
  | publicCurator (noOrdinaryRecipients applicationAndExhibitsNotified : Bool)

private def applicablePersonalNotificationComplete : PersonalApplicationNotificationRoute → Bool
  | .ordinary notified => notified
  | .publicCurator noRecipients notified => noRecipients && notified

def article395CareOrAlienationPresentationAllowed (route : PersonalApplicationNotificationRoute)
    (daysSinceNotification : Nat) : Bool :=
  applicablePersonalNotificationComplete route && decide (5 ≤ daysSinceNotification)

def article396PsychiatricConfinementPresentationAllowed
    (route : PersonalApplicationNotificationRoute) (daysSinceNotification : Nat) : Bool :=
  applicablePersonalNotificationComplete route && decide (2 ≤ daysSinceNotification)

def articles395And396MayConsultOrCopyRecord (isNotifiedStatutoryRecipient : Bool) : Bool :=
  isNotifiedStatutoryRecipient

def article397ConfinementJudgmentImmediatelyExecutable
    (appellateJudgeSuspendedExecution : Bool) : Bool :=
  !appellateJudgeSuspendedExecution

def article397ConfinementJudgmentTransmissionComplete
    (clerkSentJudgmentAndRecordPromptlyWithoutCostToAdministrativeTribunal
      everyoneNotifiedOfApplicationNotifiedOfJudgment : Bool) : Bool :=
  clerkSentJudgmentAndRecordPromptlyWithoutCostToAdministrativeTribunal &&
    everyoneNotifiedOfApplicationNotifiedOfJudgment

def article397PeaceOfficerMayExecute (enforceableConfinementJudgment : Bool) : Bool :=
  enforceableConfinementJudgment

def article398HabeasCorpusApplicationAvailable
    (deprivedOfLiberty competentCourtOrderedDetention applicantIsDetaineeOrActsForThem : Bool) :
    Bool :=
  deprivedOfLiberty && !competentCourtOrderedDetention && applicantIsDetaineeOrActsForThem

def article398ReleaseRequiredOnMerits (detentionUnlawful : Bool) : Bool :=
  detentionUnlawful

def article398SummonsRequirements
    (directsDetainingAuthorityToAppearAtSpecifiedDateToExplainDetention : Bool) : Bool :=
  directsDetainingAuthorityToAppearAtSpecifiedDateToExplainDetention

def article398AttorneyGeneralNotificationRequired
    (detentionInQualifyingHealthSocialServicesOrCorrectionalInstitution : Bool) : Bool :=
  detentionInQualifyingHealthSocialServicesOrCorrectionalInstitution

def article399TrialOnPresentationDayRequired (courtFindsAttorneyGeneralSufficientInterest : Bool) :
    Bool :=
  !courtFindsAttorneyGeneralSufficientInterest

def article399PlaintiffMayProveByAffidavit : Bool := true

def article399AttorneyGeneralAdjournmentRequirements
    (courtFindsSufficientInterest notificationOrdered : Bool) (daysLater : Nat) : Bool :=
  courtFindsSufficientInterest && notificationOrdered && decide (daysLater ≤ 3)

def article400ImmediateReleaseMayBeAuthorized (trialCannotProceedOnPresentationDay : Bool) :
    Bool :=
  trialCannotProceedOnPresentationDay

def article400AttendanceAndComplianceConditionsAvailable
    (trialCannotProceedOnPresentationDay personInDetention : Bool) : Bool :=
  trialCannotProceedOnPresentationDay && personInDetention

def article401HabeasOrderNotificationValid
    (servedPersonally personalServicePrevented courtDirectedAlternativeUsed : Bool) : Bool :=
  servedPersonally || (personalServicePrevented && courtDirectedAlternativeUsed)

def article402DecisionExecutable
    (appealTimeExpired adversePartyDeclinesAppeal attorneyGeneralIsParty
      attorneyGeneralDeclinesAppeal : Bool) : Bool :=
  appealTimeExpired ||
    (adversePartyDeclinesAppeal && (!attorneyGeneralIsParty || attorneyGeneralDeclinesAppeal))

def article402ProvisionalReleaseAvailable
    (appealPending orderedByCourtOrCourtOfAppealJudge : Bool) : Bool :=
  appealPending && orderedByCourtOrCourtOfAppealJudge

def article403CivilStatusReviewWithinTime (daysAfterDecisionNotified : Nat) : Bool :=
  decide (daysAfterDecisionNotified ≤ 30)

def article403RegistrarMustSendRecordWithoutDelay (civilStatusDecisionReviewInstituted : Bool) :
    Bool :=
  civilStatusDecisionReviewInstituted

def article403_1YouthProtectionDirectorMustBeNotified
    (suppletiveTutorDesignationAuthorization minorSubjectToReport : Bool) : Bool :=
  suppletiveTutorDesignationAuthorization && minorSubjectToReport

def article403_1DirectorMayInterveneAsOfRight
    (qualifyingSuppletiveTutorDesignationApplication : Bool) : Bool :=
  qualifyingSuppletiveTutorDesignationApplication

def article404AdultTutorshipOrRepresentationNoticeComplete
    (applicableListedFamilyExists applicableListedFamilyNotified : Bool)
    (specialInterestRecipients : Nat) : Bool :=
  if applicableListedFamilyExists then applicableListedFamilyNotified
  else decide (2 ≤ specialInterestRecipients)

def article404ProtectionMandateNoticeComplete
    (applicableMandatorDesignatesNotified : Bool) (otherFamilyOrSpecialInterestRecipients : Nat) :
    Bool :=
  applicableMandatorDesignatesNotified && decide (2 ≤ otherFamilyOrSpecialInterestRecipients)

structure ProposedAdultRepresentativeDisclosure where
  policeIssuedNoRecordCertificateOrCompleteJudicialList : Bool
  swornCivilJudgmentDeclarationComplete : Bool
  priorBankruptcyDisclosed : Bool
  filedInRecord : Bool

def article404_1ProposedRepresentativeDisclosureComplete
    (disclosure : ProposedAdultRepresentativeDisclosure) : Bool :=
  disclosure.policeIssuedNoRecordCertificateOrCompleteJudicialList &&
    disclosure.swornCivilJudgmentDeclarationComplete && disclosure.priorBankruptcyDisclosed &&
    disclosure.filedInRecord

inductive RelativesMeetingApplicationRoute where
  | court
  | notary

inductive RelativesMeetingOfficer where
  | specialClerk
  | notary
  deriving DecidableEq

def article405MeetingOfficer : RelativesMeetingApplicationRoute → RelativesMeetingOfficer
  | .court => .specialClerk
  | .notary => .notary

def article405MeetingNoticeRequirements
    (participantsNotified objectDateAndTimeStated placeOrCommunicationMeansStated
      withinTwoMonthsOfNotice : Bool) (daysAfterNotice : Nat) : Bool :=
  participantsNotified && objectDateAndTimeStated && placeOrCommunicationMeansStated &&
    decide (10 ≤ daysAfterNotice) && withinTwoMonthsOfNotice

def article406PublicCuratorMayApplyAndPropose
    (recommendationFiled clerkReportsNoOtherApplicant : Bool)
    (daysAfterRecommendationFiled : Nat) : Bool :=
  recommendationFiled && clerkReportsNoOtherApplicant && decide (daysAfterRecommendationFiled ≤ 30)

inductive LegalPersonConstitutingActChallenge where
  | unlawfulFormation
  | personalityUnlawfullyOrFraudulentlyObtainedOrGrantedInIgnoranceOfEssentialFact
  | repeatedContraventionOrUnauthorizedPowers
  | actOrOmissionAmountingToWaiverOfRights

def article407ChallengeStanding
    (byAttorneyGeneral interestedPerson involvesAnnulmentOfLettersPatent
      expresslyAuthorizedByAttorneyGeneral : Bool) : Bool :=
  byAttorneyGeneral ||
    (interestedPerson && (!involvesAnnulmentOfLettersPatent || expresslyAuthorizedByAttorneyGeneral))

def article407ConstitutingActChallengeAvailable
    (_ground : LegalPersonConstitutingActChallenge) (standing : Bool) : Bool :=
  standing

def article407AmendingActChallengeAvailable
    (standing containsUnlawfulProvisionsOrFalseOrErroneousStatements : Bool) : Bool :=
  standing && containsUnlawfulProvisionsOrFalseOrErroneousStatements

def article408AnnulmentJudgmentRequirements
    (liquidatorDesignated enterpriseRegistrarNotified : Bool) : Bool :=
  liquidatorDesignated && enterpriseRegistrarNotified

inductive LegalPersonAnnulmentCosts where
  | legalPersonsPatrimony (directorsAndOfficersPersonallyCoverShortfall : Bool)
  | personalDebtOfPersonsFormingLegalPerson
  deriving DecidableEq

def article408CostsAllocation (unlawfullyFormedWithoutShareCapital patrimonyInsufficient : Bool) :
    LegalPersonAnnulmentCosts :=
  if unlawfullyFormedWithoutShareCapital then .personalDebtOfPersonsFormingLegalPerson
  else .legalPersonsPatrimony patrimonyInsufficient

def article409GeneralJudicialRulesApply
    (applicationUnderCivilCodeBookTwoOrDivorceAct chapterProvidesOtherwise : Bool) : Bool :=
  applicationUnderCivilCodeBookTwoOrDivorceAct && !chapterProvidesOtherwise

def article409_1ChiefFavoursSameJudgeForRecord : Bool := true

inductive FamilyLandRegistrationApplication where
  | marriageOrCivilUnionAnnulment
  | separationFromBedAndBoardOrAsToProperty
  | divorce
  | civilUnionDissolution
  | consequencesOfEndOfParentalUnion

def article410DeclarationPermitted (_application : FamilyLandRegistrationApplication)
    (byEitherSpouse : Bool) : Bool :=
  byEitherSpouse

def article410DeclarationRequired
    (spouseMayClaimImmovableRightUnderMatrimonialOrCivilUnionRegime
      familyResidenceOwnedBySpouse : Bool) : Bool :=
  spouseMayClaimImmovableRightUnderMatrimonialOrCivilUnionRegime || familyResidenceOwnedBySpouse

def article410DeclarationCompleted (noticePresentedToLandRegistrar enteredInLandRegister : Bool) :
    Bool :=
  noticePresentedToLandRegistrar && enteredInLandRegister

def article410CourtMayCancelEntry (spouseRequestedCancellation sufficientSuretyshipProvided : Bool) :
    Bool :=
  spouseRequestedCancellation && sufficientSuretyshipProvided

def article411ExclusiveApplicationMayBePresented (exclusivelySupportCustodyOrRelatedProvisional
    : Bool) (daysSinceService : Nat) : Bool :=
  exclusivelySupportCustodyOrRelatedProvisional && decide (10 ≤ daysSinceService)

def article411ExclusiveApplicationHeardByPreference
    (exclusivelySupportCustodyOrRelatedProvisional : Bool) : Bool :=
  exclusivelySupportCustodyOrRelatedProvisional

inductive FamilyIncidentalJoinder where
  | marriageOrCivilUnionAnnulment
  | separationFromBedAndBoard
  | divorce
  | civilUnionDissolution
  | parentalUnionPatrimonyPartition

def article411HeardAsInCourseOfProceeding (_joinedTo : FamilyIncidentalJoinder)
    (exclusivelySupportCustodyOrRelatedProvisional : Bool) : Bool :=
  exclusivelySupportCustodyOrRelatedProvisional

end QuebecLaw.CivilProcedure
