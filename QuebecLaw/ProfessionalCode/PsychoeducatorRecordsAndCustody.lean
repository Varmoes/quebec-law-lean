namespace QuebecLaw.ProfessionalCode.PsychoeducatorRecordsAndCustody

/-- Section 1. Technology use subject to confidentiality and access and correction rights. -/
def technicalRecordkeepingPermitted
    (confidential accessAndCorrectionAvailable : Prop) : Prop :=
  confidential ∧ accessAndCorrectionAvailable

/-- Section 2. Individual client files subject to alternate and group records. -/
def individualRecordRequired
    (servicesRendered qualifiesForSubstituteRecord targetedGroupIntervention : Prop) : Prop :=
  servicesRendered ∧ ¬ qualifiesForSubstituteRecord ∧ ¬ targetedGroupIntervention

/-- Section 3. Mandatory content groups, including client-type-specific data. -/
def baseRecordContentsComply
    (dateOpened applicableClientIdentification consultationReasons consentNotes
    contextualAssessment serviceDescriptionAndDates objectivesMeansAndReview
    progressAndClosingNotes correspondenceAndOtherServiceDocuments : Prop) : Prop :=
  dateOpened ∧ applicableClientIdentification ∧ consultationReasons ∧ consentNotes ∧
    contextualAssessment ∧ serviceDescriptionAndDates ∧ objectivesMeansAndReview ∧
    progressAndClosingNotes ∧ correspondenceAndOtherServiceDocuments

/-- Section 4. All eight information categories when applicable. -/
def applicableRecordContentsComply
    (assessmentDataConclusions multidisciplinaryPlanAndReviews thirdPartyDisclosureConsent
    otherProfessionalDocuments secrecyDisclosureReasons agreements feesAndCharges
    terminationReasons : Prop) : Prop :=
  assessmentDataConclusions ∧ multidisciplinaryPlanAndReviews ∧ thirdPartyDisclosureConsent ∧
    otherProfessionalDocuments ∧ secrecyDisclosureReasons ∧ agreements ∧ feesAndCharges ∧
    terminationReasons

/-- Section 5. One targeted group record with each member's identifying data and intervention assessment. -/
def targetedGroupRecordComplies
    (targetedGroup oneRecord memberIdentityAndContactData interventionDescriptionAndAssessment :
    Prop) : Prop :=
  targetedGroup → oneRecord ∧ memberIdentityAndContactData ∧
    interventionDescriptionAndAssessment

/-- Section 6. Supervision or clinical consultation record, including applicable client-file fields. -/
def supervisionRecordComplies
    (supervisorOrClinicalAdviser interventionRecord applicableSection3And4Contents : Prop) :
    Prop :=
  supervisorOrClinicalAdviser → interventionRecord ∧ applicableSection3And4Contents

/-- Section 7. Signature or initials, title and date for entries. -/
def recordEntryAuthenticated
    (signedOrInitialled titleIncluded dateIncluded : Prop) : Prop :=
  signedOrInitialled ∧ titleIncluded ∧ dateIncluded

/-- Section 8. Duty to keep client file current. -/
def recordUpdatingComplies
    (maintainedCurrent : Prop) : Prop :=
  maintainedCurrent

/-- Section 9. Nonpublic lockable storage. -/
def officeStorageComplies
    (notFreelyPublicAccessible lockable : Prop) : Prop :=
  notFreelyPublicAccessible ∧ lockable

/-- Section 10. Five-year minimum from last service and confidentiality upon destruction. -/
def recordDestructionPermitted
    (confidentialityPreserved : Prop) (yearsSinceLastService : Nat) : Prop :=
  5 ≤ yearsSinceLastService ∧ confidentialityPreserved

/-- Section 11. Confidential qualifying employer or organization record; fallback and entry authentication separately modeled. -/
def employerRecordPermitted
    (applicableVersionVerified coveredEmploymentOrOrganization confidentialityEnsured : Prop) : Prop :=
  applicableVersionVerified ∧ coveredEmploymentOrOrganization ∧ confidentialityEnsured

/-- Section 12. Confidential qualifying institution substitution and exemption from sections 9 and 10. -/
def institutionalRecordQualifies
    (applicableVersionVerified coveredInstitution canRecordSection3And4Information confidentialityEnsured : Prop) : Prop
    :=
  applicableVersionVerified ∧ coveredInstitution ∧ canRecordSection3And4Information ∧
    confidentialityEnsured

/-- Section 13. All clients notified of move, contact and ongoing custody within 30 days. -/
def ownPracticeMoveNoticeComplies
    (ownPracticeMoves notifiedAllClients newContactAndRecordCustodyStated : Prop) (daysFromMove
    : Nat) : Prop :=
  ownPracticeMoves → notifiedAllClients ∧ newContactAndRecordCustodyStated ∧ daysFromMove ≤ 30

/-- Section 14. Office confidentiality and prescribed notice sequence where confidentiality cannot be respected. -/
def officeConfidentialityEscalationComplies
    (confidentialityCannotBeEnsured coveredWorker employerInformedFirst secretaryInformed :
    Prop) : Prop :=
  confidentialityCannotBeEnsured ∧ coveredWorker → employerInformedFirst ∧ secretaryInformed

/-- Section 15. Notice of duration and emergency process after more than five consecutive working days. -/
def extendedAbsenceRequirements
    (durationAndEmergencyProcedureCommunicated : Prop) (consecutiveWorkingDays : Nat) : Prop :=
  5 < consecutiveWorkingDays → durationAndEmergencyProcedureCommunicated

/-- Section 16. Copies at practice location with Order contacts; fee arbitration copy conditional on fees. -/
def clientCopiesAvailable
    (ethicsCodeAvailableWithOrderContact collectsFees
    arbitrationRegulationAvailableWithOrderContact : Prop) : Prop :=
  ethicsCodeAvailableWithOrderContact ∧ (collectsFees →
    arbitrationRegulationAvailableWithOrderContact)

/-- Section 17. Subsection scope by practice relationship and consultation office. -/
def consultationOfficeRulesApply
    (coveredPracticeRelationship meetsClientsInConsultationOffice : Prop) : Prop :=
  coveredPracticeRelationship ∧ meetsClientsInConsultationOffice

/-- Section 18. Consultation office sound privacy. -/
def consultationConversationsPrivate
    (notPerceptibleOutsideOffice : Prop) : Prop :=
  notPerceptibleOutsideOffice

/-- Section 19. Waiting space near office. -/
def waitingSpaceComplies
    (waitingSpaceProvided nearConsultationOffice : Prop) : Prop :=
  waitingSpaceProvided ∧ nearConsultationOffice

/-- Section 20. Public permit display. -/
def permitDisplayComplies
    (permitVisibleToPublic : Prop) : Prop :=
  permitVisibleToPublic

/-- Section 21. Public display of both instruments with Order contacts. -/
def consultationOfficeCopiesDisplayed
    (ethicsCodeAndArbitrationRegulationPublic bothIncludeOrderContact : Prop) : Prop :=
  ethicsCodeAndArbitrationRegulationPublic ∧ bothIncludeOrderContact

/-- Section 22. Diploma display limited to professionally relevant qualifications. -/
def diplomaDisplayPermitted
    (relatedToProfessionalPractice : Prop) : Prop :=
  relatedToProfessionalPractice

/-- Section 23. Other-office scope by practice relationship. -/
def otherOfficeRulesApply
    (selfEmployedOrPractisingForAnotherPsychoeducator meetsClientOutsideConsultationOffice :
    Prop) : Prop :=
  selfEmployedOrPractisingForAnotherPsychoeducator ∧ meetsClientOutsideConsultationOffice

/-- Section 24. Client knows practitioner contact details. -/
def contactInformationDutyMet
    (clientKnowsHowToContact : Prop) : Prop :=
  clientKnowsHowToContact

/-- Section 25. Inform client of membership. -/
def membershipDisclosureComplies
    (clientInformedOfOrderMembership : Prop) : Prop :=
  clientInformedOfOrderMembership

/-- Section 26. Cessation scope includes software and psychometric material, subject to employment exception. -/
def cessationRecordsRulesApply
    (ceasesPractice holdsRecordsOrAssociatedMaterials excludedEmployment : Prop) : Prop :=
  ceasesPractice ∧ holdsRecordsOrAssociatedMaterials ∧ ¬ excludedEmployment

/-- Section 27. Technology for notification and preservation under appropriate protections. -/
def technicalCessationRecordsMeansPermitted
    (confidential accessAndCorrectionAvailable : Prop) : Prop :=
  confidential ∧ accessAndCorrectionAvailable

/-- Section 28. Permanent cessation notice, 15-day window and assignment versus secretary possession options. -/
def permanentCessationNoticeComplies
    (secretaryNotified cessationDateGiven agreementReached
    transfereeDetailsAndAgreementCopyGiven dateForSecretaryPossessionGiven : Prop)
    (daysWithinCessationWindow : Nat) : Prop :=
  secretaryNotified ∧ cessationDateGiven ∧ daysWithinCessationWindow ≤ 15 ∧ (agreementReached →
    transfereeDetailsAndAgreementCopyGiven) ∧ (¬ agreementReached →
    dateForSecretaryPossessionGiven)

/-- Section 29. Fifteen-day possession or agreement copy on death, permanent removal or revocation. -/
def permanentSanctionOrDeathDispositionComplies
    (coveredEvent agreedAssignment copySentToSecretary secretaryTakesPossession : Prop)
    (daysAfterEvent : Nat) : Prop :=
  coveredEvent → daysAfterEvent ≤ 15 ∧ (agreedAssignment → copySentToSecretary) ∧ (¬
    agreedAssignment → secretaryTakesPossession)

/-- Section 30. Secretary takes possession if agreed transfer fails. -/
def secretaryTakesPossessionAfterFailedAssignment
    (agreedAssignment cannotExecute : Prop) : Prop :=
  agreedAssignment ∧ cannotExecute

/-- Section 31. All clients notified within 30 days of possession and mandatory contents and copying. -/
def permanentPossessionClientNoticeComplies
    (allClientsNotified dateAndReasonGiven optionsDeadlineGiven contactAndOfficeHoursGiven
    sentByTransferee secretaryCopied : Prop) (daysAfterPossession : Nat) : Prop :=
  allClientsNotified ∧ dateAndReasonGiven ∧ optionsDeadlineGiven ∧ contactAndOfficeHoursGiven ∧
    daysAfterPossession ≤ 30 ∧ (sentByTransferee → secretaryCopied)

/-- Section 32. Necessary protective measures while in possession. -/
def custodianProtectiveMeasuresComply
    (possessesRecords necessaryMeasuresProtectClients : Prop) : Prop :=
  possessesRecords → necessaryMeasuresProtectClients

/-- Section 33. Consultation and copy rights respected. -/
def custodianAccessDutiesComply
    (respectsConsultationAndCopyRights : Prop) : Prop :=
  respectsConsultationAndCopyRights

/-- Section 34. Five-year possession retention and notice on onward transfer. -/
def assignedCustodianRetentionComplies
    (secretaryAssignsDuringPeriod transfereeSection31Complies : Prop) (yearsRetained : Nat) :
    Prop :=
  5 ≤ yearsRetained ∧ (secretaryAssignsDuringPeriod → transfereeSection31Complies)

/-- Section 35. Temporary cessation notice and provisional-custody agreement or notification without agreement. -/
def temporaryCessationNoticeComplies
    (secretaryInformed cessationDateGiven agreementReached custodianDetailsAndAgreementCopyGiven
    absenceOfAgreementStated : Prop) (daysWithinCessationWindow : Nat) : Prop :=
  secretaryInformed ∧ cessationDateGiven ∧ daysWithinCessationWindow ≤ 15 ∧ (agreementReached →
    custodianDetailsAndAgreementCopyGiven) ∧ (¬ agreementReached → absenceOfAgreementStated)

/-- Section 36. Provisional custody branches for temporary strike-off or suspension, with separate 15-day timing. -/
def temporarySanctionDispositionComplies
    (temporaryStrikeOffOrSuspension timelyPrivateAgreement copySentToSecretary
    boardCustodianAppointed secretaryTakesPossession : Prop) : Prop :=
  temporaryStrikeOffOrSuspension → (timelyPrivateAgreement → copySentToSecretary) ∧ (¬
    timelyPrivateAgreement → boardCustodianAppointed ∨ secretaryTakesPossession)

/-- Section 37. Secretary takes possession when provisional custody agreement fails. -/
def secretaryTakesPossessionAfterFailedCustody
    (agreedCustody cannotExecute : Prop) : Prop :=
  agreedCustody ∧ cannotExecute

/-- Section 38. Incorporates sections 32 and 33 for temporary cessation custody. -/
def temporaryCustodyDutiesComply
    (protectiveMeasures respectConsultationAndCopyRights : Prop) : Prop :=
  protectiveMeasures ∧ respectConsultationAndCopyRights

/-- Section 39. Section 31 duties for temporary strike-off or suspension exceeding six months. -/
def temporarySanctionClientNoticeRequired
    (temporaryStrikeOffOrSuspension : Prop) (monthsOfSanction : Nat) : Prop :=
  temporaryStrikeOffOrSuspension ∧ 6 < monthsOfSanction

/-- Section 40. Fifteen-day private custody search and fallback for restricted-activity records. -/
def restrictedPracticeCustodyComplies
    (limitationEffective privateCustodyWithin15Days
    boardCustodianOrSecretaryPossessesRestrictedActivityRecords : Prop) : Prop :=
  limitationEffective → privateCustodyWithin15Days ∨
    boardCustodianOrSecretaryPossessesRestrictedActivityRecords

/-- Section 41. Sections 32 and 33 for custody after practice restriction. -/
def limitedPracticeCustodyDutiesComply
    (protectiveMeasures respectConsultationAndCopyRights : Prop) : Prop :=
  protectiveMeasures ∧ respectConsultationAndCopyRights

/-- Section 42. Replacement of C-26, r. 71. -/
def formerRecordsRegulationReplaced
    (isChapterC26Regulation71 : Prop) : Prop :=
  isChapterC26Regulation71

/-- Sections 11 and 12. Applicable content must otherwise be kept in individual files. -/
def alternateRecordFallbackComplies (requiredContentsNotRecordedInAlternateFile
    individualFileMaintained : Prop) : Prop :=
  requiredContentsNotRecordedInAlternateFile → individualFileMaintained

/-- Sections 11 and 12. The psychoeducator authenticates and dates entries they make. -/
def alternateFileEntryComplies (enteredByPsychoeducator signedOrInitialled dated : Prop) : Prop :=
  enteredByPsychoeducator → signedOrInitialled ∧ dated

/-- Section 12. A qualifying institution record lifts the storage and retention duties. -/
def sections9And10Apply (qualifyingInstitutionRecord : Prop) : Prop :=
  ¬ qualifyingInstitutionRecord

/-- Section 14. Every place where clients are received must preserve confidentiality. -/
def clientReceptionOfficeComplies (arrangedForClientConfidentiality : Prop) : Prop :=
  arrangedForClientConfidentiality

/-- Section 26. Software and psychometric material are included with records. -/
inductive CessationMaterial where
  | clientRecords | software | psychometricMaterial

/-- Section 35. After notice with no agreement, the secretary indicates when possession is taken. -/
def temporaryCustodianCoordinationComplies (noAgreement secretaryInformed
    possessionDateCommunicated : Prop) : Prop :=
  noAgreement ∧ secretaryInformed → possessionDateCommunicated

/-- Section 36. The initial statutory period runs from the temporary sanction. -/
def temporarySanctionCustodyTimely (daysAfterSanction : Nat) : Prop :=
  daysAfterSanction ≤ 15

end QuebecLaw.ProfessionalCode.PsychoeducatorRecordsAndCustody
