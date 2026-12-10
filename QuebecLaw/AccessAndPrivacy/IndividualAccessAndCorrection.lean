namespace QuebecLaw.AccessAndPrivacy.IndividualAccessAndCorrection

def ordinaryReleaseSufficient84 (onPremisesDuringRegularHours remoteAccess copyAvailable :
    Bool) : Bool :=
  (onPremisesDuringRegularHours || remoteAccess) && copyAvailable

def transcriptRequired84 (computerized transcriptRequested : Bool) : Bool :=
  computerized && transcriptRequested

def structuredReleaseRequired84 (requested computerized collectedFromApplicant
    createdOrInferred seriousPracticalDifficulties : Bool) : Bool :=
  requested && computerized && collectedFromApplicant && !createdOrInferred &&
    !seriousPracticalDifficulties

def authorizedRecipientReleaseRequired84 (requestedReleaseToRecipient computerized
    collectedFromApplicant createdOrInferred seriousPracticalDifficulties
    recipientAuthorizedByLawToCollect : Bool) : Bool :=
  structuredReleaseRequired84 requestedReleaseToRecipient computerized collectedFromApplicant
    createdOrInferred seriousPracticalDifficulties && recipientAuthorizedByLawToCollect

def accommodationRequired84 (applicantHasDisability requested : Bool) : Bool :=
  applicantHasDisability && requested

def professionalAssistanceRequired84_1 (listedBody providingApplicantsMedicalOrSocialInformation
    requested : Bool) : Bool :=
  listedBody && providingApplicantsMedicalOrSocialInformation && requested

def feeConditions85 (fee actualTranscriptionReproductionAndSendingCost : Nat)
    (regulatoryConditionsMet approximateAmountDisclosedBeforeWork : Bool) : Bool :=
  fee == 0 ||
    (fee <= actualTranscriptionReproductionAndSendingCost &&
      regulatoryConditionsMet && approximateAmountDisclosedBeforeWork)

def mayRefuseReleaseOrConfirmation86 (publicBody applicantsInformationInConfidentialFile :
    Bool) : Bool :=
  publicBody && applicantsInformationInConfidentialFile

inductive OpinionSource86_1 where
  | memberOrStaffActingInDuties
  | requestedConsultantOrAdviserWithinCompetence
  | other
  deriving DecidableEq

def mayRefuseRelease86_1 (publicBody applicantsInformationInOpinionOrRecommendation
    finalDecisionRendered : Bool) (source : OpinionSource86_1) : Bool :=
  publicBody && applicantsInformationInOpinionOrRecommendation &&
    !finalDecisionRendered && source != .other

def mayRefuseReleaseOrConfirmation87 (publicBody applicantsInformation
    caseUnder86_1 releaseWouldRevealInformationProtectedByListedProvisions : Bool) : Bool :=
  publicBody && applicantsInformation && !caseUnder86_1 &&
    releaseWouldRevealInformationProtectedByListedProvisions

def listedBodyMayTemporarilyWithhold87_1 (listedBody applicantsPersonalInformation
    attendingPhysicianFindsLikelySeriousHealthHarm : Bool) : Bool :=
  listedBody && applicantsPersonalInformation && attendingPhysicianFindsLikelySeriousHealthHarm

def anotherPublicBodyMayWithhold87_1 (publicBody notListed applicantsMedicalInformation
    likelySeriousHealthHarm offersReleaseToChosenHealthProfessional : Bool) : Bool :=
  publicBody && notListed && applicantsMedicalInformation && likelySeriousHealthHarm &&
    offersReleaseToChosenHealthProfessional

def mustRefuseRelease88 (publicBody applicantsInformation likelyRevealsThirdPersonInformationOrExistence
    couldSeriouslyHarmThirdPerson thirdPersonWrittenConsent exception59_4 : Bool) : Bool :=
  publicBody && applicantsInformation && likelyRevealsThirdPersonInformationOrExistence &&
    couldSeriouslyHarmThirdPerson && !thirdPersonWrittenConsent && !exception59_4

def bereavementReleasePermitted88_0_1 (publicBody holdsDeceasedsPersonalInformation
    applicantSpouseOrCloseRelative informationCouldHelpGrieving deceasedRecordedWrittenRefusal :
    Bool) : Bool :=
  publicBody && holdsDeceasedsPersonalInformation && applicantSpouseOrCloseRelative &&
    informationCouldHelpGrieving && !deceasedRecordedWrittenRefusal

def mustRefuseRelease88_1 (publicBody listedSuccessionOrBenefitRole
    informationAffectsRoleInterestsOrRights bereavementExceptionApplies : Bool) : Bool :=
  publicBody && listedSuccessionOrBenefitRole && !informationAffectsRoleInterestsOrRights &&
    !bereavementExceptionApplies

def mayRequestCorrection89 (confirmedOwnPersonalInformation inaccurate incomplete equivocal
    collectionReleaseOrKeepingUnauthorized : Bool) : Bool :=
  confirmedOwnPersonalInformation &&
    (inaccurate || incomplete || equivocal || collectionReleaseOrKeepingUnauthorized)

def mustRefuseCorrection89_1 (publicBody listedSuccessionOrBenefitRole
    correctionAffectsRoleInterestsOrRights : Bool) : Bool :=
  publicBody && listedSuccessionOrBenefitRole && !correctionAffectsRoleInterestsOrRights

def bodyMustProveNoCorrectionNeeded90 (contestedCorrection
    informationFromPersonOrWithConsent : Bool) : Bool :=
  contestedCorrection && !informationFromPersonOrWithConsent

def mayDemandRequestRecorded91 (personConcerned refusedInWholeOrPart : Bool) : Bool :=
  personConcerned && refusedInWholeOrPart

inductive CorrectionOutput92 where
  | copyOfAmendedOrAddedInformation
  | attestationOfDeletion
  deriving DecidableEq

def freeCorrectionOutput92 (accepted deleted : Bool) : Option CorrectionOutput92 :=
  if accepted then
    some (if deleted then .attestationOfDeletion else .copyOfAmendedOrAddedInformation)
  else none

def mayDemandTransmission93 (requestedCorrection applicableCopyOrRecord
    bodySuppliedInformation bodyMayHaveReceivedInformationByActAgreement : Bool) : Bool :=
  requestedCorrection && applicableCopyOrRecord &&
    (bodySuppliedInformation || bodyMayHaveReceivedInformationByActAgreement)

end QuebecLaw.AccessAndPrivacy.IndividualAccessAndCorrection
