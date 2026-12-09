namespace QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyRecords

/-- Section 1. Client file duty and employer or partnership recognition. -/
def clientFileRequirement (fileAtPracticePlace eligibleEmployerOrPartnership canRecordSection3ItemsInItsFiles : Prop) : Prop :=
  fileAtPracticePlace ∨ (eligibleEmployerOrPartnership ∧ canRecordSection3ItemsInItsFiles)

/-- Section 2. Prescribed institutional-file entries. -/
def institutionFileEntries (coveredInstitution includesSection3Items4To7And10To12 : Prop) : Prop :=
  coveredInstitution → includesSection3Items4To7And10To12

/-- Section 3. Core and applicable record categories. -/
def clientRecordContents (openingDate applicableIdentification serviceAndConsultationNotes assessmentSummary progressNotes indirectServiceNotes underlyingDocumentation applicableClosingAndConsultationEntries correspondence requiredAccessAndConsentEntries : Prop) : Prop :=
  openingDate ∧ applicableIdentification ∧ serviceAndConsultationNotes ∧ assessmentSummary ∧ progressNotes ∧ indirectServiceNotes ∧ underlyingDocumentation ∧ applicableClosingAndConsultationEntries ∧ correspondence ∧ requiredAccessAndConsentEntries

/-- Section 4. File note about consultation or copy. -/
def recordAccessNote (clientConsultedOrObtainedCopy eventNoteFiled : Prop) : Prop :=
  clientConsultedOrObtainedCopy → eventNoteFiled

/-- Section 5. Signed and dated file note about third-party transmission request. -/
def thirdPartyCopyRequestNote (clientRequestedTransmission requestNoteFiled signedByClient datedByClient : Prop) : Prop :=
  clientRequestedTransmission → requestNoteFiled ∧ signedByClient ∧ datedByClient

/-- Section 6. Prior filed authorization for school intervention under age 14. -/
def schoolAuthorization (age : Nat) (schoolSetting parentalAuthoritySignedAuthorizationFiledBeforeIntervention : Prop) : Prop :=
  schoolSetting ∧ age < 14 → parentalAuthoritySignedAuthorizationFiledBeforeIntervention

/-- Section 7. Signature or initials on each entry. -/
def entryAuthentication (signed initialled : Prop) : Prop :=
  signed ∨ initialled

/-- Section 8. File updates through last professional service. -/
def fileUpdates (throughLastService upToDate : Prop) : Prop :=
  throughLastService → upToDate

/-- Section 9. Physical file storage and confidentiality. -/
def secureFileStorage (freePublicAccess canBeSecured confidential : Prop) : Prop :=
  ¬ freePublicAccess ∧ canBeSecured ∧ confidential

/-- Section 10. Five-year retention period measured from last service. -/
def minimumRetention (yearsSinceLastService : Nat) : Prop :=
  5 ≤ yearsSinceLastService

/-- Section 11. Destruction after five years when confidentiality is protected. -/
def recordDestruction (yearsSinceLastService : Nat) (confidentialDestruction : Prop) : Prop :=
  5 ≤ yearsSinceLastService ∧ confidentialDestruction

/-- Section 12. Electronic records gate. -/
def technologyUse (informationConfidential : Prop) : Prop :=
  informationConfidential

/-- Section 13. Office privacy for identities and conversations. -/
def officePrivacy (identityPerceptibleOutside conversationsPerceptibleOutside : Prop) : Prop :=
  ¬ identityPerceptibleOutside ∧ ¬ conversationsPerceptibleOutside

/-- Section 14. Continuous conformity duty under applicable ANSI Series S3. -/
def assessmentRoomStandards (roomEquipmentAccessoriesAlwaysMeetApplicableSeriesS3 : Prop) : Prop :=
  roomEquipmentAccessoriesAlwaysMeetApplicableSeriesS3

/-- Section 15. Annual calibration and five-year calibration data retention. -/
def calibrationRecords (yearsCalibrationDataRetained : Nat) (allInstrumentsCalibratedAtLeastAnnually : Prop) : Prop :=
  allInstrumentsCalibratedAtLeastAnnually ∧ 5 ≤ yearsCalibrationDataRetained

/-- Section 16. Visible permit. -/
def publicPermitDisplay (permitDisplayedAtPublicView : Prop) : Prop :=
  permitDisplayedAtPublicView

/-- Section 17. Relevant diplomas eligible for display. -/
def diplomaDisplay (relatedToProfessionalPractice : Prop) : Prop :=
  relatedToProfessionalPractice

/-- Section 18. Nearby client waiting room. -/
def waitingRoom (clientWaitingRoomNearOffice : Prop) : Prop :=
  clientWaitingRoomNearOffice

/-- Section 19. Threshold for informing clients about absence duration and emergency procedure. -/
def absenceNoticeRequired (consecutiveBusinessDays : Nat) : Prop :=
  5 < consecutiveBusinessDays

/-- Section 20. Scope of sections 16 through 19. -/
def officeRulesApply (ownAccount forOtherMember forPartnershipOfMembers : Prop) : Prop :=
  ownAccount ∨ forOtherMember ∨ forPartnershipOfMembers

/-- Section 21. Permanent cessation notice and assignment alternatives. -/
def permanentCessationNotice (withinStatutoryFifteenDays registeredMail cessationDateStated assigneeContactsAndAgreement possessionDateIfNoAssignment : Prop) : Prop :=
  withinStatutoryFifteenDays ∧ registeredMail ∧ cessationDateStated ∧ (assigneeContactsAndAgreement ∨ possessionDateIfNoAssignment)

/-- Section 22. Possession or assignment copy after death, permanent striking off or permit revocation. -/
def permanentPossessionDeadline (daysAfterEvent : Nat) (secretaryTakesPossession previousAssignmentCopySent : Prop) : Prop :=
  daysAfterEvent ≤ 15 ∧ (secretaryTakesPossession ∨ previousAssignmentCopySent)

/-- Section 23. Secretary takes possession when assignment fails. -/
def failedAssignment (agreedAssignment cannotExecute : Prop) : Prop :=
  agreedAssignment ∧ cannotExecute

/-- Section 24. Client notice timing, methods and copy to secretary. -/
def permanentPossessionNotice (daysAfterPossession : Nat) (prescribedContents eachClientWritten publishedTwiceTenDaysApartInLocalPaper neededIndividualNotices byAssignee copySentToSecretary : Prop) : Prop :=
  daysAfterPossession ≤ 30 ∧ prescribedContents ∧ (eachClientWritten ∨ (publishedTwiceTenDaysApartInLocalPaper ∧ neededIndividualNotices)) ∧ (byAssignee → copySentToSecretary)

/-- Section 25. Measures to protect client interests after possession. -/
def conservatoryMeasures (requiredMeasuresTaken : Prop) : Prop :=
  requiredMeasuresTaken

/-- Section 26. Access to and copies of personal documents, with costs borne by requester. -/
def custodyAccess (allowsConsultation allowsCopies copyCostsBorneByRequester : Prop) : Prop :=
  allowsConsultation ∧ allowsCopies ∧ copyCostsBorneByRequester

/-- Section 27. Five-year permanent custody minimum. -/
def permanentCustodyRetention (yearsRetained : Nat) : Prop :=
  5 ≤ yearsRetained

/-- Section 28. Temporary cessation notice and custody alternatives. -/
def temporaryCessationNotice (withinStatutoryFifteenDays registeredMail cessationDateStated custodianContactsAndAgreement reportedNoCustodian : Prop) : Prop :=
  withinStatutoryFifteenDays ∧ registeredMail ∧ cessationDateStated ∧ (custodianContactsAndAgreement ∨ reportedNoCustodian)

/-- Section 29. Possession following temporary striking off or suspension. -/
def suspensionCustody (daysAfterEvent : Nat) (secretaryTakesPossession agreedCustodyCopySent boardAppointedCustodian : Prop) : Prop :=
  daysAfterEvent ≤ 15 ∧ (secretaryTakesPossession ∨ agreedCustodyCopySent ∨ boardAppointedCustodian)

/-- Section 30. Secretary takes possession if agreement fails. -/
def failedTemporaryCustody (custodyAgreed cannotExecute : Prop) : Prop :=
  custodyAgreed ∧ cannotExecute

/-- Section 31. Sections 25 and 26 apply in temporary custody. -/
def temporaryCustodyDuties (possessesUnderTemporaryRules safeguardsAndAccessRespected : Prop) : Prop :=
  possessesUnderTemporaryRules → safeguardsAndAccessRespected

/-- Section 32. Immediate return when temporary cessation ends. -/
def temporaryCustodyReturn (immediatelyReturnedAfterPeriod : Prop) : Prop :=
  immediatelyReturnedAfterPeriod

/-- Section 33. Section 24 applies after more than six months of temporary striking off or suspension. -/
def longSuspensionNotice (suspensionOrStrikingOffMonths : Nat) : Prop :=
  6 < suspensionOrStrikingOffMonths

/-- Section 34. Deadline to find a custodian of files for restricted activities. -/
def restrictedPracticeCustody (withinFifteenDays interimCustodianFound : Prop) : Prop :=
  withinFifteenDays ∧ interimCustodianFound

/-- Section 35. Sections 25 and 26 apply to restricted-practice custody. -/
def restrictedCustodyDuties (possessesUnderRestrictionRules safeguardsAndAccessRespected : Prop) : Prop :=
  possessesUnderRestrictionRules → safeguardsAndAccessRespected

end QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyRecords
