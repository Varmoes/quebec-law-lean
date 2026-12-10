namespace QuebecLaw.LandSurveyors.Provisions001To069

/-- A-23 s. 1. Roll-based status. -/
def landSurveyorUnderDefinition (enteredOnOrderRoll : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (enteredOnOrderRoll)

/-- A-23 s. 2. Constituency of the professional Order. -/
def orderConstituency (qualifiedToPractiseLandSurveyingInQuebec : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifiedToPractiseLandSurveyingInQuebec)

/-- A-23 s. 3. Exact inscription required on Order seal. -/
def orderSealInscriptionComplies (inscription : String) (isOrderSeal : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ isOrderSeal ∧
    inscription = "Ordre des arpenteurs-géomètres du Québec"

/-- A-23 s. 4. Professional Code governs subject to the special Act. -/
def professionalCodeGovernanceApplies (orderOrMember specialLandSurveyorsActRuleDisplaces : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (orderOrMember ∧ ¬ specialLandSurveyorsActRuleDisplaces)

/-- A-23 s. 5. Head-office location routes. -/
def headOfficeLocationComplies (withinVilleDeQuebec orAdjoiningMunicipality elsewhereInQuebec
    fixedByAuthorizedBoardRegulation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (withinVilleDeQuebec ∨ orAdjoiningMunicipality ∨
    (elsewhereInQuebec ∧ fixedByAuthorizedBoardRegulation))

/-- A-23 s. 6. Place and recipient of service. -/
def serviceAgainstOrderComplies (servedAtHeadOffice servedOnPresidentSecretaryOrAssistant : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (servedAtHeadOffice ∧ servedOnPresidentSecretaryOrAssistant)

/-- A-23 s. 7. Board governance and Professional Code composition. -/
def orderGovernanceComplies (boardOfDirectorsGoverns constitutedUnderProfessionalCode : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardOfDirectorsGoverns ∧ constitutedUnderProfessionalCode)

/-- A-23 s. 9. Designation of president and vice-president at first meeting after election. -/
def officerDesignationComplies (firstBoardMeetingAfterElection chosenAmongElectedDirectors
    secretBallot noPriorNominations : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (firstBoardMeetingAfterElection ∧ chosenAmongElectedDirectors ∧
    secretBallot ∧ noPriorNominations)

/-- A-23 s. 10. Substitution on absence or incapacity to act. -/
def vicePresidentSubstitutesForPresident (presidentAbsent presidentUnableToAct : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (presidentAbsent ∨ presidentUnableToAct)

/-- A-23 s. 13. Authority over enumerated matters. -/
def supplementalRegulationAuthority (boardRegulation subjectListedInSection13 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardRegulation ∧ subjectListedInSection13)

/-- A-23 s. 15. Ex officio officers and voting allocation between Office appointees and elected
    directors. -/
def executiveCommitteeCompositionComplies (officeAppointees electedMembersChosen : Nat)
    (committeeConstitutedUnderProfessionalCode96 presidentAndVicePresidentSitExOfficio
    selectionsMadeByBoardVote : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (committeeConstitutedUnderProfessionalCode96 ∧
    presidentAndVicePresidentSitExOfficio ∧ selectionsMadeByBoardVote ∧ officeAppointees = 1 ∧
    electedMembersChosen = 2)

/-- A-23 s. 17. Secretary serves the Order, board and executive committee. -/
def secretarialRolesApply (officeHolderIsOrderSecretary : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (officeHolderIsOrderSecretary)

/-- A-23 s. 18. Authenticity of certificate bearing secretary signature. -/
def secretaryCertificateAuthentic (certificateBearsSecretarySignature : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (certificateBearsSecretarySignature)

/-- A-23 s. 19. Validity of substitute act by president or board designee. -/
def substituteSecretaryActValid (secretaryAbsentOrUnable actRequiredOfSecretary
    presidentOrBoardDesignee : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (secretaryAbsentOrUnable ∧ actRequiredOfSecretary ∧
    presidentOrBoardDesignee)

/-- A-23 s. 34. Work classification under both paragraphs. -/
def surveyPracticeCore (listedBoundaryCadastralOrRelatedWork
    geodeticFrameworkOrPhotogrammetricControlsForListedWork : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedBoundaryCadastralOrRelatedWork ∨
    geodeticFrameworkOrPhotogrammetricControlsForListedWork)

/-- A-23 s. 35. Status and legal compliance conditions for validity. -/
def surveyOperationValidUnderSection35 (coveredOperation byLandSurveyor
    compliantWithLawAndOrderRegulations : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredOperation ∧ byLandSurveyor ∧
    compliantWithLawAndOrderRegulations)

/-- A-23 s. 36. Express attribution branch. -/
def anotherSurveyorDocumentMayBeUsedAsBasis (documentPreparedByAnotherLandSurveyor
    expresslyAcknowledgedInOwnDocument : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (documentPreparedByAnotherLandSurveyor ∧
    expresslyAcknowledgedInOwnDocument)

/-- A-23 s. 37. Legacy admission certificate and board conditions. -/
def legacyEntrantPermitEntitlement (preFebruary1_1974CertificateAuthorizingArticles
    meetsBoardConditionsUnder13i : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (preFebruary1_1974CertificateAuthorizingArticles ∧
    meetsBoardConditionsUnder13i)

/-- A-23 s. 38. Discretionary issue criteria. -/
def restrictivePermitAvailable (committeeSatisfiedWithCompetenceAndTrainingInRecognizedDiscipline
    duesPaid specimenSignatureFiledAtSecretaryOffice : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (committeeSatisfiedWithCompetenceAndTrainingInRecognizedDiscipline ∧ duesPaid ∧
    specimenSignatureFiledAtSecretaryOffice)

/-- A-23 s. 42. Reserved activities and express exceptions. -/
def unauthorizedSurveyPracticeProhibited (actUnder34 isLandSurveyor expressOtherProfessionalRight
    professionalCode94hRegulationApplies informationGatheredMerelyForOwnUse : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actUnder34 ∧ ¬ isLandSurveyor ∧ ¬ expressOtherProfessionalRight
    ∧ ¬ professionalCode94hRegulationApplies ∧ ¬ informationGatheredMerelyForOwnUse)

/-- A-23 s. 43. Professional Code section 188 penalties for each offence. -/
def reservedPracticePenaltyApplies (contraventionOf42 : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contraventionOf42)

/-- A-23 s. 44. Verification and authorized interval and method gates. -/
def precisionVerificationDutyComplies (newAngleOrLengthInstrument precisionVerifiedOnAcquisition
    repeatedAtBoardIntervals methodRecognizedAndApproved : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (newAngleOrLengthInstrument → precisionVerifiedOnAcquisition ∧
    repeatedAtBoardIntervals ∧ methodRecognizedAndApproved)

/-- A-23 s. 45. Two oath commitments before employment. -/
def surveyAssistantOathDutyComplies (employingForSurveyOperations
    preEmploymentOathCoversProperWorkAndFaithfulAccount : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (employingForSurveyOperations →
    preEmploymentOathCoversProperWorkAndFaithfulAccount)

/-- A-23 s. 46. Relationship disqualification through first-cousin degree. -/
def technicalAssistantEmploymentProhibited
    (spouseOrRelativeOrRelationByMarriageWithinDegreeOfFirstCousin
    ofPersonInterestedInRelevantSurvey : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (spouseOrRelativeOrRelationByMarriageWithinDegreeOfFirstCousin ∧
    ofPersonInterestedInRelevantSurvey)

/-- A-23 s. 47. Interference offence. -/
def interferenceOffenceApplies (surveyorPerformingDuties
    interruptsMolestsInterferesOrUndulyIntervenes : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (surveyorPerformingDuties ∧
    interruptsMolestsInterferesOrUndulyIntervenes)

/-- A-23 s. 48. Recourse against mandator despite repair duty. -/
def surveyorHasRecourseAgainstMandator (injuryCausedBySurveyorOrAssistantInDuties
    injuryResultsFromTheirFault : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (injuryCausedBySurveyorOrAssistantInDuties ∧ ¬
    injuryResultsFromTheirFault)

/-- A-23 s. 49. Professional practice compliance duty. -/
def standardsOfPracticeDutyComplies (practisingProfession followsApplicableBoardRegulations : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (practisingProfession → followsApplicableBoardRegulations)

/-- A-23 s. 50. Attendance contempt conditions. -/
def summonedWitnessContemptDeemed (dulySummonedUnderSection reasonableExpensesPaidOrTendered
    refusesOrNeglectsToAppear : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (dulySummonedUnderSection ∧ reasonableExpensesPaidOrTendered ∧
    refusesOrNeglectsToAppear)

/-- A-23 s. 51. Ordinary marking and fallback record. -/
def boundaryMarkingCoreComplies (agreedOrCourtOrderedBoundaryOperations
    localConditionsPreventCompliantMarker markerPlacedInAccordanceWithRegulation
    impossibilityAndReproducibleBoundaryRecorded : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (agreedOrCourtOrderedBoundaryOperations → ((¬
    localConditionsPreventCompliantMarker ∧ markerPlacedInAccordanceWithRegulation) ∨
    (localConditionsPreventCompliantMarker ∧ impossibilityAndReproducibleBoundaryRecorded)))

/-- A-23 s. 52. Required contents and substitute report route. -/
def boundaryMinuteContentsComply (allFieldsExceptExaminedDocumentsAndOperations
    recordedExaminedDocumentsAndOperations qualifyingArticle470ReportAnnexedAndReferenced : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (allFieldsExceptExaminedDocumentsAndOperations ∧
    (recordedExaminedDocumentsAndOperations ∨ qualifyingArticle470ReportAnnexedAndReferenced))

/-- A-23 s. 53. Registration duties of surveyor and registrar. -/
def minutesRegistrationDutiesComply (surveyorPreparedBoundaryMinutes soughtLandRegisterRegistration
    registrarEnteredMinutes : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (surveyorPreparedBoundaryMinutes →
    soughtLandRegisterRegistration ∧ registrarEnteredMinutes)

/-- A-23 s. 54. Voluntary illegal interference with a covered marker. -/
def surveyMarkInterferenceOffence (markPlacedBySurveyorInDuties
    voluntarilyAndIllegallyEffacedDisturbedOrRemoved : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (markPlacedBySurveyorInDuties ∧
    voluntarilyAndIllegallyEffacedDisturbedOrRemoved)

/-- A-23 s. 55. Record completeness and required contents. -/
def surveyOperationRecordComplies (recordCoversAllSurveyOperations dateAndNatureRecorded
    partiesAndLandDescriptionRecorded : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (recordCoversAllSurveyOperations ∧ dateAndNatureRecorded ∧
    partiesAndLandDescriptionRecorded)

/-- A-23 s. 56. Original minutes duties. -/
def originalSurveyMinutesPreservationComplies (surveyorPreparedCoveredSurveyDocument signedAsMinute
    preservedAsMinute protectedAgainstChange : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (surveyorPreparedCoveredSurveyDocument → signedAsMinute ∧
    preservedAsMinute ∧ protectedAgainstChange)

/-- A-23 s. 57. Joint-record custodian notice. -/
def jointRecordsCustodianNoticeTimely (daysElapsed : Nat) (designatedLandSurveyorCustodian
    secretaryNotified : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedLandSurveyorCustodian ∧ secretaryNotified ∧
    daysElapsed ≤ 7)

/-- A-23 s. 58. Thirty-day notice-based deadline or 90 days for death. -/
def recordsDepositTimely (daysAfterNotice : Nat) (deathCase : Bool) (coveredDepositRequired
    noticeGivenBySecretaryAtLastKnownAddress depositedWithCompetentSuperiorCourtClerk : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredDepositRequired ∧
    noticeGivenBySecretaryAtLastKnownAddress ∧ depositedWithCompetentSuperiorCourtClerk ∧ (if
    deathCase then daysAfterNotice ≤ 90 else daysAfterNotice ≤ 30))

/-- A-23 s. 59. Fine per month of delay after deadline. -/
def lateDepositFineAmount (monthsOfDelay dollars : Nat) (requiredPersonRefusedOrNeglectedToDeposit
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requiredPersonRefusedOrNeglectedToDeposit ∧ dollars = 500 *
    monthsOfDelay)

/-- A-23 s. 60. Retaking records with required secretary attestation. -/
def readmittedSurveyorMayRecoverRecords (readmittedToPractice secretarySignedAttestation
    entitledToResume duesAndAllCoveredExpensesPaid : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (readmittedToPractice ∧ secretarySignedAttestation ∧
    entitledToResume ∧ duesAndAllCoveredExpensesPaid)

/-- A-23 s. 61. Non-seizability of documents in records. -/
def surveyRecordDocumentUnseizable (documentWithinLandSurveyorRecords : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (documentWithinLandSurveyorRecords)

/-- A-23 s. 62. Mandatory disclosure for another interested person based on registration. -/
def differentInterestedRequesterMustReceiveDocument (otherInterestedRequester registeredDocument
    mentionedInRegisteredDocument : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (otherInterestedRequester ∧ (registeredDocument ∨
    mentionedInRegisteredDocument))

/-- A-23 s. 63. Certified copy or extract contents and identity of authorized certifier. -/
def certifiedRecordCopyCoreComplies (documentDateNatureAndSignatoryStated
    partiesIdentifiedWhenApplicable issuingSurveyorOrClerkCertifiedCopy : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (documentDateNatureAndSignatoryStated ∧
    partiesIdentifiedWhenApplicable ∧ issuingSurveyorOrClerkCertifiedCopy)

/-- A-23 s. 64. True certification requirement in acts respecting real rights. -/
def certificationForRealRightActRequired (recordCopyOrExtract usedInActRespectingRealRight : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (recordCopyOrExtract ∧ usedInActRespectingRealRight)

/-- A-23 s. 65. Issuer must cite authority for record copy or extract. -/
def recordCopyAuthorityCited (listedIssuerIssuesRecordCopyOrExtract authorityCited : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (listedIssuerIssuesRecordCopyOrExtract → authorityCited)

/-- A-23 s. 66. Written delegation to another land surveyor with copy to secretary. -/
def recordCopyDelegationAuthorized (delegatingSurveyorMayIssue recipientIsLandSurveyor
    authorizationInWriting copySentToSecretary : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (delegatingSurveyorMayIssue ∧ recipientIsLandSurveyor ∧
    authorizationInWriting ∧ copySentToSecretary)

/-- A-23 s. 67. Certified-copy duty on request and sufficient-cause safeguard. -/
def failureToIssueCopyToSurveyorGeneralSanctionable
    (surveyorGeneralRequires coveredPlansOrMinutes failedToIssueCertifiedCopy
      sufficientCauseShownBeforeBoard verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ surveyorGeneralRequires ∧ coveredPlansOrMinutes ∧
    failedToIssueCertifiedCopy ∧ ¬ sufficientCauseShownBeforeBoard

/-- A-23 s. 68. Stamp or seal on certified true copies. -/
def trueCopySealDutyComplies (landSurveyorCertifiedCopyTrue affixedBoardProvidedPrivateStampOrSeal
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (landSurveyorCertifiedCopyTrue →
    affixedBoardProvidedPrivateStampOrSeal)

end QuebecLaw.LandSurveyors.Provisions001To069
