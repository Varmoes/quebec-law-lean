namespace QuebecLaw.HealthInformation.ConsentAndIndividualAccess

/-- Section 1. Statutory objectives on protection, optimized use and timely communication while excluding alienation. -/
def statutoryObject
    (protectsInformation enablesOptimizedUse enablesTimelyCommunication excludesSaleOrOtherAlienation : Prop) : Prop :=
  protectsInformation ∧ enablesOptimizedUse ∧ enablesTimelyCommunication ∧ excludesSaleOrOtherAlienation

/-- Section 2. Identifiability, five core classes, additional identifiers and human-resources exclusion. -/
def healthInformation
    (identifiable healthOrDeterminants materialOrAid services publicHealthActFunction prescribedCharacteristic identifierAlongsideCoreData identifierForRegistrationOrTakingInCharge coveredHumanResourcesInformation : Prop) : Prop :=
  identifiable ∧ ¬ coveredHumanResourcesInformation ∧ (healthOrDeterminants ∨ materialOrAid ∨ services ∨ publicHealthActFunction ∨ prescribedCharacteristic ∨ identifierAlongsideCoreData ∨ identifierForRegistrationOrTakingInCharge)

/-- Section 3. Incident definition covers unauthorized handling, loss and other protection breaches. -/
def confidentialityIncident
    (accessUseOrCommunicationNotAuthorized lossOrOtherProtectionBreach : Prop) : Prop :=
  accessUseOrCommunicationNotAuthorized ∨ lossOrOtherProtectionBreach

/-- Section 4. Statutory body routes, including limited service agreement and independent provider routes. -/
def bodyClassification
    (ministry scheduleOneOrTwoClass listedEntity providerAgreementScope prescribedBodyScope independentProviderWithinEligibleBody ownRecordsNotKeptByBody : Prop) : Prop :=
  ministry ∨ scheduleOneOrTwoClass ∨ listedEntity ∨ providerAgreementScope ∨ prescribedBodyScope ∨ (independentProviderWithinEligibleBody ∧ ownRecordsNotKeptByBody)

/-- Section 5. Confidentiality and authorized use or communication, with use of non-directly identifying form where possible. -/
def useOrCommunicationCompliant
    (heldByBody expressConsent authorizedByAct directIdentificationAvoidable usedNonDirectlyIdentifyingForm : Prop) : Prop :=
  heldByBody → (expressConsent ∨ authorizedByAct) ∧ (directIdentificationAvoidable → usedNonDirectlyIdentifyingForm)

/-- Section 6. Validity conditions, separateness for written requests, requested assistance, duration, and consent source. -/
def consentRequirementsMet
    (clearFreeInformed specificPurposes requestedSeparatelyPerPurposeInClearLanguage withinNecessaryDuration writtenRequest presentedSeparately helpRequested assistanceProvided properConsentGiver regulatoryTermsMet : Prop) : Prop :=
  clearFreeInformed ∧ specificPurposes ∧ requestedSeparatelyPerPurposeInClearLanguage ∧ withinNecessaryDuration ∧ (writtenRequest → presentedSeparately) ∧ (helpRequested → assistanceProvided) ∧ properConsentGiver ∧ regulatoryTermsMet

/-- Section 7. Only emergency override for applicable provider/item restriction. -/
def restrictionMayBeDisregarded
    (applicableRestriction couldEndangerLifeOrIntegrity consentImpossibleToObtainInTime : Prop) : Prop :=
  applicableRestriction ∧ couldEndangerLifeOrIntegrity ∧ consentImpossibleToObtainInTime

/-- Section 8. Four refusal categories and distinct refusal of gift-solicitation use. -/
def accessRefusalRoute
    (spouseOrCloseRelativeGrieving authorizedRelationshipCauseOfDeath researcherSolicitingParticipation researcherNotAttachedToQualifyingBody : Prop) : Prop :=
  spouseOrCloseRelativeGrieving ∨ authorizedRelationshipCauseOfDeath ∨ researcherSolicitingParticipation ∨ researcherNotAttachedToQualifyingBody

/-- Section 9. Express and regulation-compliant indication required for §§7–8 restrictions or refusals. -/
def refusalOrRestrictionEffective
    (expresslyIndicated conformsToGovernmentRegulation : Prop) : Prop :=
  expresslyIndicated ∧ conformsToGovernmentRegulation

/-- Section 10. Service entitlement cannot be compromised on those grounds. -/
def serviceCompromiseBar
    (compromisesServicesDueToRefusalRestrictionOrNonconsent : Prop) : Prop :=
  compromisesServicesDueToRefusalRestrictionOrNonconsent

/-- Section 11. Prohibits use, communication and confirmation for immigration status subject to compulsory release rule. -/
def immigrationPurposeUseBar
    (useCommunicationOrConfirmationForImmigrationStatus requiredUnderFirstParagraph : Prop) : Prop :=
  useCommunicationOrConfirmationForImmigrationStatus ∧ ¬ requiredUnderFirstParagraph

/-- Section 12. Adoption information use, communication and protection remain subject to Civil Code and other adoption legislation. -/
def adoptionInformationGovernedBySpecialLaw
    (informationConcernsAdoption : Prop) : Prop :=
  informationConcernsAdoption

/-- Section 13. Collection restricted to necessity for enumerated purposes or functions. -/
def collectionWithinNecessityLimit
    (necessaryForMissionPurposeFunctionsActivitiesOrManagedProgram : Prop) : Prop :=
  necessaryForMissionPurposeFunctionsActivitiesOrManagedProgram

/-- Section 14. Direct collection notice obligation and language and timing requirements. -/
def directCollectionNoticeCompliant
    (collectsFromSubject languageClearSimple requiredInformationAtCollectionAndOnRequest : Prop) : Prop :=
  collectsFromSubject → languageClearSimple ∧ requiredInformationAtCollectionAndOnRequest

/-- Section 15. Prior notice of technological functions and means to activate them. -/
def technologyNoticeCompliant
    (directCollectionWithIdentificationLocationOrProfiling priorNotice statesTechnologyUseAndMeansToActivate : Prop) : Prop :=
  directCollectionWithIdentificationLocationOrProfiling → priorNotice ∧ statesTechnologyUseAndMeansToActivate

/-- Section 16. No keeping beyond necessary purpose period absent applicable external preservation requirement. -/
def retentionLimitCompliant
    (keptBeyondPurposePeriod prescribedMinimumOrArchivesOrCodeRequiresRetention : Prop) : Prop :=
  keptBeyondPurposePeriod → prescribedMinimumOrArchivesOrCodeRequiresRetention

/-- Section 17. General self-access right subject to documented temporary refusal with access date set on professional advice. -/
def temporarySelfAccessRefusalAvailable
    (professionalForeseesLikelySeriousHarmToHealth reasonsDocumented returnDateSetOnProfessionalRecommendation : Prop) : Prop :=
  professionalForeseesLikelySeriousHarmToHealth ∧ reasonsDocumented ∧ returnDateSetOnProfessionalRecommendation

/-- Section 18. Right to actor identity and date/time of access, use or communication. -/
def accessHistoryDisclosureRight
    (heldInformationAboutRequester personOrGroupAccessedUsedOrReceived : Prop) : Prop :=
  heldInformationAboutRequester ∧ personOrGroupAccessedUsedOrReceived

/-- Section 19. Right to request rectification after notice of existence or access on statutory grounds. -/
def selfRectificationRequestAvailable
    (informationConcernsRequester heldByBody informedOfExistenceOrAccessed qualifyingRectificationGround : Prop) : Prop :=
  informationConcernsRequester ∧ heldByBody ∧ informedOfExistenceOrAccessed ∧ qualifyingRectificationGround

/-- Section 20. Source protection override subject to written consent or provider function exception. -/
def thirdPartySourceAccessBar
    (providedByThirdPerson disclosureWouldIdentifySource wroteConsentToDisclosureOfInformationAndSource providerActedInFunctions : Prop) : Prop :=
  providedByThirdPerson ∧ disclosureWouldIdentifySource ∧ ¬ wroteConsentToDisclosureOfInformationAndSource ∧ ¬ providerActedInFunctions

/-- Section 21. Under-14 restriction with lawyer and judicial proceeding exception; ordinary provider exchanges preserved. -/
def underFourteenSelfAccessBar
    (publicBodyHoldsOwnInformation lawyerInJudicialProceeding : Prop) (ageYears : Nat) : Prop :=
  publicBodyHoldsOwnInformation ∧ ageYears < 14 ∧ ¬ lawyerInJudicialProceeding

/-- Section 22. Necessary access by person empowered to consent to care for another. -/
def careConsentAccessAvailable
    (canConsentToCareForOther neededForExerciseOfPower informationAboutOtherHeldByBody : Prop) : Prop :=
  canConsentToCareForOther ∧ neededForExerciseOfPower ∧ informationAboutOtherHeldByBody

/-- Section 23. Parental or tutorial access under 14 with youth protection exception; rectification grounds modeled separately. -/
def youngerMinorRepresentativeAccessAvailable
    (parentalAuthorityOrTutor minorInformationHeld youthProtectionSituation directorFindsLikelyHarmToHealthOrSafety : Prop) (ageYears : Nat) : Prop :=
  parentalAuthorityOrTutor ∧ minorInformationHeld ∧ ageYears < 14 ∧ ¬ (youthProtectionSituation ∧ directorFindsLikelyHarmToHealthOrSafety)

/-- Section 24. Access for age 14 or above, minor consultation, harm finding, youth protection consultation or exclusions. -/
def olderMinorRepresentativeAccessAvailable
    (parentalAuthorityOrTutor minorInformationHeld consultedMinor bodyFindsHarmUnlikely youthProtectionSituation youthProtectionDirectorConsulted specificallyExcludedYouthProtectionInformation : Prop) (ageYears : Nat) : Prop :=
  parentalAuthorityOrTutor ∧ minorInformationHeld ∧ 14 ≤ ageYears ∧ ageYears < 18 ∧ consultedMinor ∧ bodyFindsHarmUnlikely ∧ (youthProtectionSituation → youthProtectionDirectorConsulted) ∧ ¬ specificallyExcludedYouthProtectionInformation

/-- Section 25. Access to medical and psychosocial assessments for sworn protective applications subject to required incapacity finding. -/
def assessmentReportAccessAvailable
    (qualifyingIntentAttestedUnderOath heldMedicalAndPsychosocialReports assessmentDeterminesRelevantIncapacity : Prop) : Prop :=
  qualifyingIntentAttestedUnderOath ∧ heldMedicalAndPsychosocialReports ∧ assessmentDeterminesRelevantIncapacity

/-- Section 26. Access and qualifying rectification for tutor or mandatary of incapable adult. -/
def incapableAdultRepresentativeAccessAvailable
    (tutorOrMandataryForIncapableAdult informationAboutAdultHeldByBody : Prop) : Prop :=
  tutorOrMandataryForIncapableAdult ∧ informationAboutAdultHeldByBody

/-- Section 27. Deceased information access for enumerated succession and benefit roles; qualifying rectification adds affected interest and role requirements. -/
def successionOrBenefitAccessAvailable
    (listedSuccessionOrBenefitCapacity necessaryToExerciseCapacityRightsOrObligations informationAboutDeceasedHeldByBody : Prop) : Prop :=
  listedSuccessionOrBenefitCapacity ∧ necessaryToExerciseCapacityRightsOrObligations ∧ informationAboutDeceasedHeldByBody

/-- Section 28. Grieving access for qualifying relationship absent deceased person's statutory refusal. -/
def grievingAccessAvailable
    (spouseOrCloseRelative informationCouldHelpGrieving deceasedRefusedUnderSection8Paragraph1 : Prop) : Prop :=
  spouseOrCloseRelative ∧ informationCouldHelpGrieving ∧ ¬ deceasedRefusedUnderSection8Paragraph1

/-- Section 29. Cause-of-death access for qualifying relationship absent deceased person's statutory refusal. -/
def deathCauseAccessAvailable
    (spouseOrDirectAscendantOrDescendant deathCauseInformationHeld deceasedRefusedUnderSection8Paragraph2 : Prop) : Prop :=
  spouseOrDirectAscendantOrDescendant ∧ deathCauseInformationHeld ∧ ¬ deceasedRefusedUnderSection8Paragraph2

/-- Section 6. The statutory authority source depends on the age of the minor. -/
def minorConsentSourceValid (ageYears : Nat) (parentOrTutorConsents minorConsents
    lawRequiresParentalAuthority parentalAuthorityConsents : Prop) : Prop :=
  (ageYears < 14 ∧ parentOrTutorConsents) ∨
    (14 ≤ ageYears ∧ ((lawRequiresParentalAuthority ∧ parentalAuthorityConsents) ∨
      (¬ lawRequiresParentalAuthority ∧ minorConsents)))

/-- Section 8. A person may separately refuse to allow solicitation using their contact details. -/
def giftSolicitationRefusalRoute (nameAndContactInformation usedToSolicitGift : Prop) : Prop :=
  nameAndContactInformation ∧ usedToSolicitGift

/-- Section 17. The right covers existence and access, subject to the Act's restrictions. -/
def generalSelfAccessRight (informationConcernsPerson heldByBody : Prop) : Prop :=
  informationConcernsPerson ∧ heldByBody

/-- Sections 19 and 23–27. Grounds shared by the statutory rectification routes. -/
def qualifyingRectificationGround (inaccurate incomplete equivocal unlawfullyCollectedOrKept :
    Prop) : Prop :=
  inaccurate ∨ incomplete ∨ equivocal ∨ unlawfullyCollectedOrKept

/-- Section 27. Rectification must affect the claimant's interest or rights in a named capacity. -/
def successionOrBenefitRectificationAvailable (hasAccessRight namedRectificationCapacity
    interestOrRightAffected qualifyingGround : Prop) : Prop :=
  hasAccessRight ∧ namedRectificationCapacity ∧ interestOrRightAffected ∧ qualifyingGround

end QuebecLaw.HealthInformation.ConsentAndIndividualAccess
