namespace QuebecLaw.Family

inductive FiliationRegisterMinister where
  | employmentAndSocialSolidarity
  | healthAndSocialServices
  deriving Repr, DecidableEq

inductive Article542_10RegisterContent where
  | entitledInformationAndDocuments
  | thirdPersonWishesAboutContact
  deriving Repr, DecidableEq

def article542_10RegisterCustodian : FiliationRegisterMinister :=
  .employmentAndSocialSolidarity

def article542_10RegisterContents : List Article542_10RegisterContent :=
  [.entitledInformationAndDocuments, .thirdPersonWishesAboutContact]

inductive FiliationRecordsProject where
  | thirdPersonReproductiveMaterial
  | surrogacyAllPartiesDomiciledInQuebec
  | surrogacyBirthParentDomiciledOutsideQuebec
  | other
  deriving Repr, DecidableEq

inductive FiliationRecordsRequester where
  | personBornOfProject
  | firstDegreeDescendant (applicable : Bool)
  | other
  deriving Repr, DecidableEq

def FiliationRecordsRequester.qualifies : FiliationRecordsRequester → Bool
  | .personBornOfProject => true
  | .firstDegreeDescendant applicable => applicable
  | .other => false

def article542_11EmploymentAuthorityFor (project : FiliationRecordsProject) : Bool :=
  project == .thirdPersonReproductiveMaterial || project == .surrogacyAllPartiesDomiciledInQuebec

def article542_11MustDiscloseToRequester (project : FiliationRecordsProject)
    (requester : FiliationRecordsRequester) (applied heldByMinister entitledUnderSubdivision : Bool) :
    Bool :=
  article542_11EmploymentAuthorityFor project && requester.qualifies && applied && heldByMinister &&
    entitledUnderSubdivision

def article542_11MustDiscloseToPhysician (project : FiliationRecordsProject)
    (physicianCertificateProvided heldByMinister entitledUnderArticle542_18 : Bool) : Bool :=
  article542_11EmploymentAuthorityFor project && physicianCertificateProvided && heldByMinister &&
    entitledUnderArticle542_18

def article542_11MayInvestigate (groundsToBelieveRecordsMissingOrIncomplete : Bool) : Bool :=
  groundsToBelieveRecordsMissingOrIncomplete

def article542_12MustDiscloseToRequester (project : FiliationRecordsProject)
    (requester : FiliationRecordsRequester) (applied inRegister entitledUnderSubdivision : Bool) :
    Bool :=
  project == .surrogacyBirthParentDomiciledOutsideQuebec &&
    requester.qualifies && applied && inRegister && entitledUnderSubdivision

def article542_12MustDiscloseToPhysician (project : FiliationRecordsProject)
    (physicianCertificateProvided inRegister entitledUnderArticle542_18 : Bool) : Bool :=
  project == .surrogacyBirthParentDomiciledOutsideQuebec &&
    physicianCertificateProvided && inRegister && entitledUnderArticle542_18

def article542_12RegistryDutiesDischarged (informationAndWishesCollectedEntered
    documentsReceivedDeposited : Bool) : Bool :=
  informationAndWishesCollectedEntered && documentsReceivedDeposited

def article542_13MayRequireFromPublicBody (_minister : FiliationRegisterMinister)
    (publicBodyHoldsRecords necessaryToLocateContributingThirdPerson : Bool) : Bool :=
  publicBodyHoldsRecords && necessaryToLocateContributingThirdPerson

def article542_13MayAccessJudicialFile (_minister : FiliationRegisterMinister)
    (filiationFileForSurrogacyProject accessApplicable : Bool) : Bool :=
  filiationFileForSurrogacyProject && accessApplicable

def article542_14RegistrarMustDepositAgreement (allPartiesDomiciledInQuebec
    filiationEstablishedByLaw authenticNotarialActEnMinuteCopyAccompaniesDeclaration : Bool) :
    Bool :=
  allPartiesDomiciledInQuebec && filiationEstablishedByLaw &&
    authenticNotarialActEnMinuteCopyAccompaniesDeclaration

def article542_14RegistrarEntriesCompliant (birthActAlreadyDrawnUp childName childBirthDate
    otherRegulatedInformationEntered : Bool) : Bool :=
  birthActAlreadyDrawnUp && childName && childBirthDate && otherRegulatedInformationEntered

inductive Article542_15Source where
  | artisanalInseminationOrSexualIntercourse
  | assistedCentreMaterialFromOutsideQuebec
  | assistedCentreMaterialFromQuebec
  deriving Repr, DecidableEq

inductive Article542_15InformationRequirement where
  | nameContactAndRegulatedProfile
  | nameContactAndRegulatedProfileToExtentKnown
  | centreAssignedIdentifier
  deriving Repr, DecidableEq

def article542_15InformationToCollect : Article542_15Source → Article542_15InformationRequirement
  | .artisanalInseminationOrSexualIntercourse => .nameContactAndRegulatedProfile
  | .assistedCentreMaterialFromOutsideQuebec => .nameContactAndRegulatedProfileToExtentKnown
  | .assistedCentreMaterialFromQuebec => .centreAssignedIdentifier

def article542_15TransmissionCompliant (byPersonOrSpousesWhoFormedProject
    sentToRegistrarAtBirthDeclaration : Bool) : Bool :=
  byPersonOrSpousesWhoFormedProject && sentToRegistrarAtBirthDeclaration

def article542_15RegistrarEntriesCompliant (collectedInformationEntered birthActAlreadyDrawnUp
    childName childBirthDate otherRegulatedInformationEntered : Bool) : Bool :=
  collectedInformationEntered &&
    article542_14RegistrarEntriesCompliant birthActAlreadyDrawnUp childName childBirthDate
      otherRegulatedInformationEntered

def article542_16HealthMinisterMustRegister (judgmentRecognizingExternalActOrForeignDecisionFinal :
    Bool) : Bool :=
  judgmentRecognizingExternalActOrForeignDecisionFinal

def article542_16RegistrationCompliant (judgmentAndAgreementFiled birthParentNameAndContactEntered
    regulatedProfileAccompanyingAgreementEntered : Bool) : Bool :=
  judgmentAndAgreementFiled && birthParentNameAndContactEntered &&
    regulatedProfileAccompanyingAgreementEntered

def article542_17DeemingApplies (childBornOfSurrogacy projectPartyProvidedOwnMaterial
    filiationWithThatPartyEstablished : Bool) : Bool :=
  childBornOfSurrogacy && projectPartyProvidedOwnMaterial && !filiationWithThatPartyEstablished

def article542_17BirthParentTransmissionCompliant (sentByBirthParentToRegistrarAtBirthDeclaration
    thirdPersonsNameContactAndRegulatedProfileProvided : Bool) : Bool :=
  sentByBirthParentToRegistrarAtBirthDeclaration &&
    thirdPersonsNameContactAndRegulatedProfileProvided

def article542_17RegistrarEntriesCompliant (transmittedInformationEntered birthActAlreadyDrawnUp
    childName childBirthDate otherRegulatedInformationEntered : Bool) : Bool :=
  article542_15RegistrarEntriesCompliant transmittedInformationEntered birthActAlreadyDrawnUp
    childName childBirthDate otherRegulatedInformationEntered

def article542_18MayObtainNecessaryMedicalInformation (physicianFindsQualifyingHealthNeed
    fromMedicalAuthoritiesConcerned personConsents courtAuthorizes : Bool) : Bool :=
  physicianFindsQualifyingHealthNeed && fromMedicalAuthoritiesConcerned &&
    (personConsents || courtAuthorizes)

def article542_18AuthorityMustDiscloseIdentificationAndContact (writtenQualifyingAttestation
    personConsents concernsSurrogacyBirthParentDomiciledOutsideQuebec domicileStateProhibits :
      Bool) : Bool :=
  writtenQualifyingAttestation && personConsents &&
    (!concernsSurrogacyBirthParentDomiciledOutsideQuebec || !domicileStateProhibits)

def article542_18PrivacyDutiesDischarged (anonymityPreserved physicianReceivedIdentifyingInformation
    appropriateConfidentialityMeasuresTaken : Bool) : Bool :=
  anonymityPreserved &&
    (!physicianReceivedIdentifyingInformation || appropriateConfidentialityMeasuresTaken)

end QuebecLaw.Family
