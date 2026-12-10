namespace QuebecLaw.PrivateSectorPrivacy.IndividualInformationRequests

def ordinaryAccessRequired27 (enterprise holdsApplicantsPersonalInformation requested : Bool) :
    Bool :=
  enterprise && holdsApplicantsPersonalInformation && requested

def transcriptRequired27 (accessInScope computerized requested : Bool) : Bool :=
  accessInScope && computerized && requested

def structuredReleaseRequired27 (accessInScope computerized collectedFromApplicant
    createdOrInferred seriousPracticalDifficulties requested : Bool) : Bool :=
  accessInScope && computerized && collectedFromApplicant && !createdOrInferred &&
    !seriousPracticalDifficulties && requested

def accommodationRequired27 (accessInScope personWithDisability requested : Bool) : Bool :=
  accessInScope && personWithDisability && requested

def mayRequireRectification28 (ownPersonalInformation inaccurate incomplete equivocal
    collectionCommunicationOrRetentionUnauthorized : Bool) : Bool :=
  ownPersonalInformation && (inaccurate || incomplete || equivocal ||
    collectionCommunicationOrRetentionUnauthorized)

inductive DisseminationRemedy where
  | ceaseDissemination
  | deindex
  | reindex
  deriving DecidableEq

structure DisseminationFacts where
  requestByPersonConcernedToEnterprise : Bool
  hyperlinkQualifiesForRequestedRemedy : Bool
  disseminatesContraryToLawOrCourtOrder : Bool
  seriousReputationOrPrivacyInjury : Bool
  injuryClearlyOutweighsRelevantInterests : Bool
  remedyNoBroaderThanNecessary : Bool

def mayRequireDisseminationRemedy28_1 (remedy : DisseminationRemedy)
    (f : DisseminationFacts) : Bool :=
  f.requestByPersonConcernedToEnterprise &&
    (remedy == .ceaseDissemination || f.hyperlinkQualifiesForRequestedRemedy) &&
    ((remedy != .reindex && f.disseminatesContraryToLawOrCourtOrder) ||
      (f.seriousReputationOrPrivacyInjury && f.injuryClearlyOutweighsRelevantInterests &&
        f.remedyNoBroaderThanNecessary))

def accessInformationRequired29 (enterprise holdsOthersPersonalInformation : Bool) : Bool :=
  enterprise && holdsOthersPersonalInformation

inductive RequesterRole where
  | personConcerned
  | representative
  | heirOrSuccessor
  | liquidator
  | lifeInsuranceOrDeathBenefitBeneficiary
  | parentalAuthorityIncludingForDeceasedMinor
  | spouseOrCloseRelativeUnder40_1
  | other
  deriving DecidableEq

def formalRequestEligible30 (role : RequesterRole) (written statusProved
    addressedToPrivacyOfficer : Bool) : Bool :=
  role != .other && written && statusProved && addressedToPrivacyOfficer

def identificationAssistanceRequired30 (requestInsufficientlyPrecise assistanceRequested : Bool) :
    Bool :=
  requestInsufficientlyPrecise || assistanceRequested

def causeOfDeathDisclosureRequired31 (spouseOrDirectAscendantOrDescendant
    concernsCauseOfDeathInHealthRecord meetsSection30 recordedWrittenRefusalInFile : Bool) : Bool :=
  spouseOrDirectAscendantOrDescendant && concernsCauseOfDeathInHealthRecord &&
    meetsSection30 && !recordedWrittenRefusalInFile

def hereditaryConditionDisclosureRequired31 (bloodRelative
    disclosureFromHealthRecordNecessaryToDetermineGeneticOrFamilyDisease : Bool) : Bool :=
  bloodRelative && disclosureFromHealthRecordNecessaryToDetermineGeneticOrFamilyDisease

def responseSufficient32 (elapsedDays : Nat) (prompt written : Bool) : Bool :=
  elapsedDays <= 30 && prompt && written

def deemedRefusal32 (deadlineExpired responseWithinThirtyDays : Bool) : Bool :=
  deadlineExpired && !responseWithinThirtyDays

def feeConditions33 (feeCharged concernsTranscriptionReproductionOrTransmission reasonableFee
    approximateAmountDisclosedInAdvance : Bool) : Bool :=
  !feeCharged ||
    (concernsTranscriptionReproductionOrTransmission && reasonableFee &&
      approximateAmountDisclosedInAdvance)

def refusalNoticeSufficient34 (reasons provision remedies deadlines assistanceRequested
    assistanceProvided : Bool) : Bool :=
  reasons && provision && remedies && deadlines && (!assistanceRequested || assistanceProvided)

inductive RectificationOutput where
  | copyOfModifiedOrAddedInformation
  | deletionAttestation
  deriving DecidableEq

def requiredFreeRectificationOutput35 (granted deletion : Bool) : Option RectificationOutput :=
  if granted then some (if deletion then .deletionAttestation else .copyOfModifiedOrAddedInformation)
  else none

def mustRetain36 (holdsInformationSubjectToRequest didNotGrantRequest timeNeededToExhaustRecourses :
    Bool) : Bool :=
  holdsInformationSubjectToRequest && didNotGrantRequest && timeNeededToExhaustRecourses

def professionalHealthEnterpriseMayTemporarilyRefuse37 (healthEnterprise applicantsFile
    healthProfessionalFindsSeriousHealthHarm : Bool) : Bool :=
  healthEnterprise && applicantsFile && healthProfessionalFindsSeriousHealthHarm

def otherEnterpriseMayRefuse37 (otherEnterprise holdsApplicantsHealthInformation
    consultationWouldCauseSeriousHealthHarm offeredChoiceOfHealthProfessional
    providedInformationToChosenProfessional : Bool) : Bool :=
  otherEnterprise && holdsApplicantsHealthInformation &&
    consultationWouldCauseSeriousHealthHarm && offeredChoiceOfHealthProfessional &&
    providedInformationToChosenProfessional

def directDemandRestricted38 (age : Nat) (ownMedicalOrSocialInformationInFile
    throughAttorneyInJudicialProceedings : Bool) : Bool :=
  age < 14 && ownMedicalOrSocialInformationInFile && !throughAttorneyInJudicialProceedings

def mayRefuseDisclosure39 (enterprise ownPersonalInformation
    likelyHindersQualifyingInquiry likelyAffectsProceedingsInWhichEitherPersonHasInterest :
    Bool) : Bool :=
  enterprise && ownPersonalInformation &&
    (likelyHindersQualifyingInquiry || likelyAffectsProceedingsInWhichEitherPersonHasInterest)

def mustRefuseDisclosure40 (enterprise ownPersonalInformation
    likelyRevealsThirdPartyInformationOrExistence couldSeriouslyHarmThirdParty
    thirdPartyConsents emergencyThreatensApplicantsLifeHealthOrSafety : Bool) : Bool :=
  enterprise && ownPersonalInformation && likelyRevealsThirdPartyInformationOrExistence &&
    couldSeriouslyHarmThirdParty && !thirdPartyConsents &&
    !emergencyThreatensApplicantsLifeHealthOrSafety

def bereavementDisclosurePermitted40_1 (enterprise holdsDeceasedsInformation spouseOrCloseRelative
    helpfulForGrieving deceasedRecordedWrittenRefusal : Bool) : Bool :=
  enterprise && holdsDeceasedsInformation && spouseOrCloseRelative && helpfulForGrieving &&
    !deceasedRecordedWrittenRefusal

inductive ArchiveEdition where
  | french
  | english

def mustRefuseDisclosure41 (edition : ArchiveEdition) (enterprise listedSuccessionOrBenefitRole
    bereavementException appliesToRoleInterests appliesToRoleRights : Bool) : Bool :=
  enterprise && listedSuccessionOrBenefitRole && !bereavementException &&
    match edition with
    | .french => !(appliesToRoleInterests && appliesToRoleRights)
    | .english => !(appliesToRoleInterests || appliesToRoleRights)

def adjudicativeAuthority41_1 (chair memberAssignedToAdjudicativeDivision : Bool) : Bool :=
  chair || memberAssignedToAdjudicativeDivision

end QuebecLaw.PrivateSectorPrivacy.IndividualInformationRequests
