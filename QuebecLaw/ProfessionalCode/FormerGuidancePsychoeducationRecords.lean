namespace QuebecLaw.ProfessionalCode.FormerGuidancePsychoeducationRecords

/-- Historical applicability must be verified for the profession, date and case. -/
structure HistoricalContext where
  verifiedApplicableVersion : Prop

/-- Section 1. Digital records with confidentiality and access and correction rights. -/
def digitalRecords (history : HistoricalContext) (confidential accessRights correctionRights : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (confidential ∧ accessRights ∧ correctionRights)

/-- Section 2. Default individual client file duty subject to sections 10 and 11. -/
def separateFileDuty (history : HistoricalContext) (qualifiesEmployerFile qualifiesInstitutionFile : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (¬ qualifiesEmployerFile ∧ ¬ qualifiesInstitutionFile)

/-- Section 3. Core categories of information in each client record. -/
def requiredRecordContent (history : HistoricalContext) (openedDate clientIdentifiers consultationReasons consentNotes serviceHistory contextualAnalysis serviceDocuments : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (openedDate ∧ clientIdentifiers ∧ consultationReasons ∧ consentNotes ∧ serviceHistory ∧ contextualAnalysis ∧ serviceDocuments)

/-- Section 4. Applicable supplementary record entries. -/
def conditionalRecordContent (history : HistoricalContext) (applicable recorded : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (applicable → recorded)

/-- Section 5. Signature or initials plus date. -/
def entryAuthentication (history : HistoricalContext) (signed initialled dated : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ ((signed ∨ initialled) ∧ dated)

/-- Section 6. Electronic attribution, integrity and unalterability. -/
def digitalRecordIntegrity (history : HistoricalContext) (entriesMadeInMemberNameIdentified integrity unalterability : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (entriesMadeInMemberNameIdentified ∧ integrity ∧ unalterability)

/-- Section 7. Update duty until cessation of services to the client. -/
def recordUpdates (history : HistoricalContext) (serviceOngoing fileUpToDate : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (serviceOngoing → fileUpToDate)

/-- Section 8. Limited public access and securable storage. -/
def recordStorage (history : HistoricalContext) (publicHasFreeAccess canBeSecured : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (¬ publicHasFreeAccess ∧ canBeSecured)

/-- Section 9. Five-year minimum after last service and confidentiality in destruction. -/
def recordDestruction (history : HistoricalContext) (yearsAfterLastService : Nat) (privacyPreserved : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (5 ≤ yearsAfterLastService ∧ privacyPreserved)

/-- Section 10. Conditions for entries into an employer or partnership file. -/
def employerFileEntry (history : HistoricalContext) (coveredEmploymentOrPartnership confidential signed initialled : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (coveredEmploymentOrPartnership ∧ confidential ∧ (signed ∨ initialled))

/-- Section 11. Recognition of the institution user file as the client record. -/
def institutionFileRecognition (history : HistoricalContext) (coveredInstitution canRecordRequiredInformation confidential : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (coveredInstitution ∧ canRecordRequiredInformation ∧ confidential)

/-- Section 12. Thirty-day move notice and its retention or transfer details. -/
def officeMoveNotice (history : HistoricalContext) (daysAfterMove : Nat) (allClientsNotified newCoordinates retentionStated sameCategoryTransferAndCoordinatesStated : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterMove ≤ 30 ∧ allClientsNotified ∧ newCoordinates ∧ (retentionStated ∨ sameCategoryTransferAndCoordinatesStated))

/-- Section 13. Confidentiality escalation for members outside own-account or partnership practice. -/
def secretaryConfidentialityNoticeRequired (history : HistoricalContext) (confidentialityPossible selfEmployedOrPartnership : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (¬ confidentialityPossible ∧ ¬ selfEmployedOrPartnership)

/-- Section 14. Absence threshold for informing callers about duration and emergency procedure. -/
def absenceNoticeRequired (history : HistoricalContext) (consecutiveBusinessDays : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (5 < consecutiveBusinessDays)

/-- Section 15. Availability of reference copies with Order contact details. -/
def officeCopies (history : HistoricalContext) (ethicsWithOrderDetails collectsFees arbitrationWithOrderDetails : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ethicsWithOrderDetails ∧ (collectsFees → arbitrationWithOrderDetails))

/-- Section 16. Consulting office subsection scope. -/
def consultingOfficeScope (history : HistoricalContext) (selfEmployed sameCategoryMember partnership receivesInConsultingOffice : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ ((selfEmployed ∨ sameCategoryMember ∨ partnership) ∧ receivesInConsultingOffice)

/-- Section 17. Conversation privacy at consulting office. -/
def consultingOfficeConfidentiality (history : HistoricalContext) (audibleOutside : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (¬ audibleOutside)

/-- Section 18. Nearby waiting area. -/
def waitingArea (history : HistoricalContext) (areaProvided nearOffice : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (areaProvided ∧ nearOffice)

/-- Section 19. Public display of the permit. -/
def permitDisplay (history : HistoricalContext) (permitDisplayed visibleToPublic : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (permitDisplayed ∧ visibleToPublic)

/-- Section 20. Public access to both required copies and Order contact details. -/
def publicCopies (history : HistoricalContext) (ethicsVisibleWithOrderDetails collectsFees arbitrationVisibleWithOrderDetails : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ethicsVisibleWithOrderDetails ∧ (collectsFees → arbitrationVisibleWithOrderDetails))

/-- Section 21. Professional relevance of diplomas displayed. -/
def diplomaDisplay (history : HistoricalContext) (relatedToProfessionalPractice : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (relatedToProfessionalPractice)

/-- Section 22. Scope for another office. -/
def otherOfficeScope (history : HistoricalContext) (selfEmployed sameCategoryMember receivesInOtherOffice : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ ((selfEmployed ∨ sameCategoryMember) ∧ receivesInOtherOffice)

/-- Section 23. Client contact information. -/
def contactDisclosure (history : HistoricalContext) (clientKnowsContactDetails : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (clientKnowsContactDetails)

/-- Section 24. Notice of Order membership. -/
def orderMembershipDisclosure (history : HistoricalContext) (clientInformedOfMembership : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (clientInformedOfMembership)

/-- Section 25. Cessation section scope and employee exclusion. -/
def cessationDispositionScope (history : HistoricalContext) (ceasesPractice employedByListedEntity : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ceasesPractice ∧ ¬ employedByListedEntity)

/-- Section 26. Technology in retaining cessation materials subject to rights and confidentiality. -/
def digitalCustody (history : HistoricalContext) (confidential accessRights correctionRights : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (confidential ∧ accessRights ∧ correctionRights)

/-- Section 27. Permanent cessation notice and assignment alternatives. -/
def permanentCessationNotice (history : HistoricalContext) (withinStatutoryFifteenDays registeredMail cessationDateStated eligibleAssigneeDetailsAndAgreement possessionDateIfNoAssignment : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (withinStatutoryFifteenDays ∧ registeredMail ∧ cessationDateStated ∧ (eligibleAssigneeDetailsAndAgreement ∨ possessionDateIfNoAssignment))

/-- Section 28. Fifteen-day possession or assignment copy following death, permanent striking off or revocation. -/
def permanentPossessionDeadline (history : HistoricalContext) (daysAfterEvent : Nat) (secretaryTakesPossession previousAssignmentCopySent : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterEvent ≤ 15 ∧ (secretaryTakesPossession ∨ previousAssignmentCopySent))

/-- Section 29. Secretary takes possession when an agreed assignment fails. -/
def failedAssignment (history : HistoricalContext) (agreedAssignment cannotExecute : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (agreedAssignment ∧ cannotExecute)

/-- Section 30. Permanent cessation client notice timing, methods and copy to secretary. -/
def permanentPossessionNotice (history : HistoricalContext) (daysAfterPossession : Nat) (prescribedContents eachClientWritten publishedTwiceTenDaysApartInLocalPaper neededIndividualNotices byAssignee copySentToSecretary : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterPossession ≤ 30 ∧ prescribedContents ∧ (eachClientWritten ∨ (publishedTwiceTenDaysApartInLocalPaper ∧ neededIndividualNotices)) ∧ (byAssignee → copySentToSecretary))

/-- Section 31. Protective measures after possession. -/
def conservatoryMeasures (history : HistoricalContext) (requiredMeasuresTaken : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (requiredMeasuresTaken)

/-- Section 32. Access to and copies of documents concerning the person. -/
def custodyAccess (history : HistoricalContext) (allowsConsultation allowsCopies : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (allowsConsultation ∧ allowsCopies)

/-- Section 33. Five-year custody minimum on permanent cessation. -/
def permanentCustodyRetention (history : HistoricalContext) (yearsRetained : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (5 ≤ yearsRetained)

/-- Section 34. Temporary cessation notice and custody alternatives. -/
def temporaryCessationNotice (history : HistoricalContext) (withinStatutoryFifteenDays registeredMail cessationDateStated eligibleCustodianDetailsAndAgreement reportedNoCustodian : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (withinStatutoryFifteenDays ∧ registeredMail ∧ cessationDateStated ∧ (eligibleCustodianDetailsAndAgreement ∨ reportedNoCustodian))

/-- Section 35. Possession following temporary striking off or suspension, with custody alternatives. -/
def suspensionCustody (history : HistoricalContext) (daysAfterEvent : Nat) (secretaryTakesPossession agreedCustodyCopySent boardAppointedCustodian : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterEvent ≤ 15 ∧ (secretaryTakesPossession ∨ agreedCustodyCopySent ∨ boardAppointedCustodian))

/-- Section 36. Secretary takes possession when agreed temporary custody fails. -/
def failedTemporaryCustody (history : HistoricalContext) (custodyAgreed cannotExecute : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (custodyAgreed ∧ cannotExecute)

/-- Section 37. Sections 31 and 32 apply in temporary custody. -/
def temporaryCustodyDuties (history : HistoricalContext) (possessesUnderTemporaryRules safeguardsAndAccessRespected : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (possessesUnderTemporaryRules → safeguardsAndAccessRespected)

/-- Section 38. Section 30 applies when temporary striking off or suspension exceeds six months. -/
def longSuspensionNotice (history : HistoricalContext) (suspensionOrStrikingOffMonths : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (6 < suspensionOrStrikingOffMonths)

/-- Section 39. Fifteen days to find a custodian from restriction taking effect. -/
def restrictedPracticeCustody (history : HistoricalContext) (withinFifteenDays interimCustodianFound : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (withinFifteenDays ∧ interimCustodianFound)

/-- Section 40. Sections 31 and 32 apply in restricted-practice custody. -/
def restrictedCustodyDuties (history : HistoricalContext) (possessesUnderRestrictionRules safeguardsAndAccessRespected : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (possessesUnderRestrictionRules → safeguardsAndAccessRespected)

end QuebecLaw.ProfessionalCode.FormerGuidancePsychoeducationRecords
