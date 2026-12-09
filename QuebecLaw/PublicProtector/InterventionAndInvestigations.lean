namespace QuebecLaw.PublicProtector

inductive PublicBodyUnder14 where
  | department | executiveCouncil | treasuryBoard | humanRightsAndYouthRightsCommission
  | otherBody (staffAppointedUnderPublicServiceAct : Bool)
  deriving DecidableEq, Repr

/-- P-32, s. 14. -/
def isPublicBodyUnder14 : PublicBodyUnder14 → Bool
  | .department => true
  | .otherBody covered => covered
  | .executiveCouncil | .treasuryBoard | .humanRightsAndYouthRightsCommission => false

inductive DeemedPublicBodyUnder15 where
  | assemblyOfficeHolder (accountableToAssembly statutoryPublicServiceStaff excludedOffice : Bool)
  | specifiedAssemblyServices | treasuryBoardSecretariatStaff | publicCurator
  | financialMarketsAuthority | santeQuebec (publicInstitutionHealthAndSocialServicesMission : Bool)
  | hemaQuebec | nationalPublicHealthInstitute | designatedOrganOrTissueDonationCoordinator
  | nationalEducationExcellenceInstitute | nationalHealthAndSocialServicesExcellenceInstitute
  | revenueQuebec | sarpa | publicProcurementAuthority
  | mobiliteInfraQuebec (exercisesSection8Expropriation : Bool)
  | other
  deriving DecidableEq, Repr

/-- P-32, s. 15. The Treasury Board secretariat's staff are treated separately
from the Treasury Board itself. The excluded Assembly offices are the Chief
Electoral Officer and the Ethics Commissioner. -/
def deemedPublicBodyUnder15 : DeemedPublicBodyUnder15 → Bool
  | .assemblyOfficeHolder accountable statutoryStaff excluded =>
    accountable && statutoryStaff && !excluded
  | .santeQuebec excludedMission => !excludedMission
  | .mobiliteInfraQuebec exercisesExpropriation => exercisesExpropriation
  | .other => false
  | _ => true

/-- P-32, ss. 16–17. A delegate is deemed part of the principal only in the
exercise of the delegated functions. -/
def delegateDeemedPartOfCoveredPrincipal
    (principalCoveredUnder13 exercisingDelegatedFunctions : Bool) : Bool :=
  principalCoveredUnder13 && exercisingDelegatedFunctions

def memberAccountableToPublicBodyChiefExecutive (memberOfPublicBody : Bool) : Bool :=
  memberOfPublicBody

/-- P-32, s. 18. The alternative remedy must be legally available and capable
of adequately correcting the prejudice within a reasonable time. -/
structure PublicProtectorInterventionBarFacts where
  adequateTimelyLegalRemedyAvailable : Bool
  failedToPursueQualifyingRemedyInTime : Bool
  reasonableExcuseForMissingRemedy : Bool
  actorBoundToActJudiciallyInParticularCase : Bool
  listedPoliceActPersonActingAsPeaceOfficer : Bool
  actInLabourRelationsWithAffectedPersonOrGroup : Bool
  authorMemberOfMinistersOfficeStaff : Bool

def PublicProtectorInterventionBarFacts.interventionBarred
    (facts : PublicProtectorInterventionBarFacts) : Bool :=
  facts.adequateTimelyLegalRemedyAvailable ||
    (facts.failedToPursueQualifyingRemedyInTime && !facts.reasonableExcuseForMissingRemedy) ||
    facts.actorBoundToActJudiciallyInParticularCase || facts.listedPoliceActPersonActingAsPeaceOfficer ||
    facts.actInLabourRelationsWithAffectedPersonOrGroup || facts.authorMemberOfMinistersOfficeStaff

/-- P-32, s. 19. The one-year rule is about refusal; the judicial-remedy rule
applies both before and during an intervention. -/
def publicProtectorMustRefuseLateIntervention
    (moreThanYearSinceKnowledge exceptionalCircumstancesAccepted : Bool) : Bool :=
  moreThanYearSinceKnowledge && !exceptionalCircumstancesAccepted

def publicProtectorMustTerminateOrRefuseWhenJudicialRemedyPursued
    (affectedPersonOrGroupPursuesRemedyBeforeQualifyingCourt concernsSameUnderlyingFacts : Bool) :
    Bool :=
  affectedPersonOrGroupPursuesRemedyBeforeQualifyingCourt && concernsSameUnderlyingFacts

/-- P-32, s. 19.1. These are discretionary grounds, assessed by the Public Protector. -/
def publicProtectorMayTerminateOrRefuseIntervention
    (refusedOrNeglectedSection20InformationOrDocuments frivolousVexatiousOrBadFaith
      notExpedientInCircumstances : Bool) : Bool :=
  refusedOrNeglectedSection20InformationOrDocuments || frivolousVexatiousOrBadFaith ||
    notExpedientInCircumstances

/-- P-32, ss. 19.2–19.3. -/
def publicProtectorRefusalOrTerminationNoticeCompliant
    (notifiedInterestedPersonOrGroup gaveReasons refusalUnderSection18Ground1
      identifiedAvailableRemedy : Bool) : Bool :=
  notifiedInterestedPersonOrGroup && gaveReasons &&
    (!refusalUnderSection18Ground1 || identifiedAvailableRemedy)

def publicProtectorMayBePartyToSuperiorCourtApplication
    (applicationUnderCpc142And284 concernsPublicProtectorCompetenceAndPowers : Bool) : Bool :=
  applicationUnderCpc142And284 && concernsPublicProtectorCompetenceAndPowers

/-- P-32, s. 20. Only completeness facts are represented. -/
def publicProtectorApplicationInformationComplete
    (applicantNameAddressAndPhoneProvided affectedPersonsNameAddressPhoneAndSinProvided
      factsStated otherNecessaryInformationAndDocumentsProvided : Bool) : Bool :=
  applicantNameAddressAndPhoneProvided && affectedPersonsNameAddressPhoneAndSinProvided &&
    factsStated && otherNecessaryInformationAndDocumentsProvided

def publicProtectorMayRequireWrittenApplication (considersWritingNecessary : Bool) : Bool :=
  considersWritingNecessary

/-- P-32, s. 21. -/
def publicProtectorOfficeMustAssistWithApplication
    (protectorDeputyPublicServantOrEmployee assistanceRequested : Bool) : Bool :=
  protectorDeputyPublicServantOrEmployee && assistanceRequested

/-- P-32, s. 22. Outbound correspondence is transmitted immediately and unread. -/
def detainedPersonsCorrespondenceToPublicProtectorHandledCompliantly
    (transmittedImmediately withoutReading : Bool) : Bool :=
  transmittedImmediately && withoutReading

def detainedPersonsCorrespondenceFromPublicProtectorDelivered
    (writingIntendedForDetainedPersonHandedToThatPerson : Bool) : Bool :=
  writingIntendedForDetainedPersonHandedToThatPerson

inductive PublicProtectorHearingRecipient where
  | authorOfActOrOmission | publicBodyChiefExecutive
  deriving DecidableEq, Repr

/-- P-32, s. 23. -/
def initialPublicProtectorHearingRecipient (publicBodyIsAuthor : Bool) :
    PublicProtectorHearingRecipient :=
  if publicBodyIsAuthor then .publicBodyChiefExecutive else .authorOfActOrOmission

def publicProtectorHearingAndRemedyInvitationCompliant
    (opportunityToBeHeard remedyInvitationAppropriate invitedToRemedy : Bool) : Bool :=
  opportunityToBeHeard && (!remedyInvitationAppropriate || invitedToRemedy)

def publicProtectorMustHearChiefExecutiveAfterFailedIntervention
    (interventionWithAuthorFailedToRemedyAdequately : Bool) : Bool :=
  interventionWithAuthorFailedToRemedyAdequately

/-- P-32, s. 24. -/
def publicProtectorInterventionMustBePrivate : Bool := true

def publicProtectorMayInvestigateDuringIntervention (considersInvestigationExpedient : Bool) :
    Bool :=
  considersInvestigationExpedient

inductive PublicProtectorInvestigatingActor where
  | protector | deputy | officeEmployeeOrPublicServant (designatedInWriting : Bool) | other
  deriving DecidableEq, Repr

/-- P-32, s. 25. The powers and immunity are those under C-37 with imprisonment excluded. -/
def publicProtectorActorHasInquiryPowersExceptImprisonment
    (conductingInvestigation : Bool) (actor : PublicProtectorInvestigatingActor) : Bool :=
  conductingInvestigation &&
    match actor with
    | .protector | .deputy => true
    | .officeEmployeeOrPublicServant designated => designated
    | .other => false

def adaptedCpcInvestigationRuleAppliesUnder25 (article : Nat) : Bool :=
  [282, 283, 285].contains article

/-- P-32, s. 26. -/
def publicProtectorMustPromptlyNotifyInterestedParties
    (actedUnderDivisionV noPrejudicialSituationOrAdequatelyRemedied : Bool) : Bool :=
  actedUnderDivisionV && noPrejudicialSituationOrAdequatelyRemedied

inductive PublicProtectorAdverseFinding where
  | noncomplianceWithLaw | improperMannerUnderParagraph2 | breachOfDutyMisconductOrNegligence
  | errorOfLawOrFact | unjustPurposeIrrelevantMotivesOrMissingRequiredDiscretionaryReasons
  | other
  deriving DecidableEq, Repr

/-- P-32, s. 26.1. The Public Protector's opinion is represented by the finding. -/
def publicProtectorMustNotifyChiefExecutiveInWriting
    (publicBodyOrPersonAccountableToChiefExecutive : Bool) (finding : PublicProtectorAdverseFinding) :
    Bool :=
  publicBodyOrPersonAccountableToChiefExecutive && finding != .other

/-- P-32, s. 26.2. -/
def publicProtectorMayRecommendOrRequestRemedialMeasuresReport
    (noticeSentToPublicBodyChiefExecutive : Bool) : Bool :=
  noticeSentToPublicBodyChiefExecutive

end QuebecLaw.PublicProtector
