namespace QuebecLaw.CourtBailiffs.HistoricalBailiffProfessionalInspection

/-- Supply independently verified applicability. Dates use YYYYMMDD.
    The effective replacement date supplies the upper bound. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20180329

/-- Section 1. Inspection covers own practice records, collaborated records and entrusted proceedings and property. -/
def inspectionMaterialCovered (verified : Prop) (date : Nat)
    (memberPracticeRecord collaboratedOnEmployerOrColleagueRecord entrustedProceedingOrProperty : Prop) : Prop :=
  historicallyApplicable verified date ∧ (memberPracticeRecord ∨ collaboratedOnEmployerOrColleagueRecord ∨ entrustedProceedingOrProperty)

/-- Section 2. Five members appointed from Chamber members practising at least ten years. -/
def committeeComposition (verified : Prop) (date : Nat)
    (members : Nat) (boardAppointed allChamberMembersPractisingAtLeastTenYears : Prop) : Prop :=
  historicallyApplicable verified date ∧ (members = 5 ∧ boardAppointed ∧ allChamberMembersPractisingAtLeastTenYears)

/-- Section 3. Two-year renewable terms with oath before taking office. -/
def committeeTermAndEntry (verified : Prop) (date : Nat)
    (years : Nat) (scheduleTwoOathTaken : Prop) : Prop :=
  historicallyApplicable verified date ∧ (years = 2 ∧ scheduleTwoOathTaken)

/-- Section 4. Board designates committee secretary. -/
def secretaryDesignated (verified : Prop) (date : Nat)
    (boardDesignatedSecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (boardDesignatedSecretary)

/-- Section 5. Chair fixes date, time and place. -/
def committeeSittingScheduled (verified : Prop) (date : Nat)
    (chairSetDateTimeAndPlace : Prop) : Prop :=
  historicallyApplicable verified date ∧ (chairSetDateTimeAndPlace)

/-- Section 6. Secretariat and committee records at Chamber headquarters. -/
def secretariatCustodySatisfied (verified : Prop) (date : Nat)
    (atChamberHeadquarters allCommitteeMaterialKeptThere : Prop) : Prop :=
  historicallyApplicable verified date ∧ (atChamberHeadquarters ∧ allCommitteeMaterialKeptThere)

/-- Section 7. Four authorized access roles, subject to section 10. -/
def ordinaryCommitteeFileAccess (verified : Prop) (date : Nat)
    (member secretary secretariatStaff chamberPresident : Prop) : Prop :=
  historicallyApplicable verified date ∧ (member ∨ secretary ∨ secretariatStaff ∨ chamberPresident)

/-- Section 8. Maintain a professional file on each bailiff subject to verification or particular inquiry. -/
def professionalFileRequired (verified : Prop) (date : Nat)
    (verification particularInquiry : Prop) : Prop :=
  historicallyApplicable verified date ∧ (verification ∨ particularInquiry)

/-- Section 9. File includes training and experience summary and all related inspection documents. -/
def professionalFileContentsSatisfied (verified : Prop) (date : Nat)
    (trainingAndExperienceSummary allVerificationAndInquiryDocuments : Prop) : Prop :=
  historicallyApplicable verified date ∧ (trainingAndExperienceSummary ∧ allVerificationAndInquiryDocuments)

/-- Section 10. Own-file access at secretariat in presence of staff and right to copy. -/
def ownFileConsultationAvailable (verified : Prop) (date : Nat)
    (bailiffOwnFile atSecretariat staffMemberPresent : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffOwnFile ∧ atSecretariat ∧ staffMemberPresent)

/-- Section 11. Secretary keeps chronological register with named entries. -/
def chronologicalRegisterSatisfied (verified : Prop) (date : Nat)
    (chronological dates addresses bailiffNames applicableEmployers investigatorNames : Prop) : Prop :=
  historicallyApplicable verified date ∧ (chronological ∧ dates ∧ addresses ∧ bailiffNames ∧ applicableEmployers ∧ investigatorNames)

/-- Section 12. Committee operates under programme it determines and board approves. -/
def supervisionProgrammeSatisfied (verified : Prop) (date : Nat)
    (committeeDetermined boardApproved : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeDetermined ∧ boardApproved)

/-- Section 13. Annual programme and activity summary publication without identifying information on affected people. -/
def annualPublicationSatisfied (verified : Prop) (date : Nat)
    (boardPublishedProgrammeAndPriorYearSummary identifyingInformationOmitted : Prop) : Prop :=
  historicallyApplicable verified date ∧ (boardPublishedProgrammeAndPriorYearSummary ∧ identifyingInformationOmitted)

/-- Section 14. Schedule I verification notice by registered mail at least 15 clear days ahead. -/
def verificationNoticeSatisfied (verified : Prop) (date : Nat)
    (clearDaysBefore : Nat) (secretarySentByRegisteredMail scheduleOneForm : Prop) : Prop :=
  historicallyApplicable verified date ∧ (15 ≤ clearDaysBefore ∧ secretarySentByRegisteredMail ∧ scheduleOneForm)

/-- Section 15. Notify secretary in writing on receipt and agree date if unable to receive verifier. -/
def verificationReschedulingSatisfied (verified : Prop) (date : Nat)
    (cannotReceive writtenNoticeToSecretaryOnReceipt newDateAgreed : Prop) : Prop :=
  historicallyApplicable verified date ∧ (cannotReceive → (writtenNoticeToSecretaryOnReceipt ∧ newDateAgreed))

/-- Section 16. Committee resets date and notifies in section 14 manner if bailiff could not learn of notice. -/
def verificationMustBeReset (verified : Prop) (date : Nat)
    (verifierFoundBailiffUnableToReadNotice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (verifierFoundBailiffUnableToReadNotice)

/-- Section 17. Bailiff authorizes access and applicable copying of covered material in third-party custody. -/
def verificationThirdPartyAuthorizationRequired (verified : Prop) (date : Nat)
    (coveredMaterialHeldByThirdParty requested : Prop) : Prop :=
  historicallyApplicable verified date ∧ (coveredMaterialHeldByThirdParty ∧ requested)

/-- Section 18. Authorized verifier may require sworn confirmation of related declaration. -/
def verificationOathMayBeRequested (verified : Prop) (date : Nat)
    (authorizedVerifier statementConcernsVerification : Prop) : Prop :=
  historicallyApplicable verified date ∧ (authorizedVerifier ∧ statementConcernsVerification)

/-- Section 19. Member or investigator produces secretary-signed proof upon request. -/
def verificationCertificateSatisfied (verified : Prop) (date : Nat)
    (requested secretarySignedCertificateProduced : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requested → secretarySignedCertificateProduced)

/-- Section 20. Bailiff must attend verification and may choose an assistant. -/
def verificationAttendanceRequired (verified : Prop) (date : Nat)
    (bailiffUnderVerification : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffUnderVerification)

/-- Section 21. Send statement to secretary in 30 days, then committee approves with possible changes and sends copy. -/
def verificationStatementSatisfied (verified : Prop) (date : Nat)
    (daysSinceVerification : Nat) (statementSentToSecretary committeeApproved copySentToBailiff : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysSinceVerification ≤ 30 ∧ statementSentToSecretary ∧ committeeApproved ∧ copySentToBailiff)

/-- Section 22. Particular competence inquiry on board request or committee initiative, with reasons documented. -/
def competenceInquiryInitiated (verified : Prop) (date : Nat)
    (boardRequest committeeInitiative reasonsEnteredInProfessionalFile : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((boardRequest ∨ committeeInitiative) ∧ reasonsEnteredInProfessionalFile)

/-- Section 23. Schedule II notice 15 clear days ahead or exception if notice could compromise inquiry. -/
def inquiryNoticeSatisfied (verified : Prop) (date : Nat)
    (clearDaysBefore : Nat) (secretarySentByRegisteredMail scheduleTwoForm noticeWouldRiskPurpose : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((15 ≤ clearDaysBefore ∧ secretarySentByRegisteredMail ∧ scheduleTwoForm) ∨ noticeWouldRiskPurpose)

/-- Section 24. Written notice and new agreement where bailiff cannot receive inquiry personnel. -/
def inquiryReschedulingSatisfied (verified : Prop) (date : Nat)
    (cannotReceive writtenNoticeToSecretaryOnReceipt newDateAgreed : Prop) : Prop :=
  historicallyApplicable verified date ∧ (cannotReceive → (writtenNoticeToSecretaryOnReceipt ∧ newDateAgreed))

/-- Section 25. Committee resets particular inquiry and notifies under section 23. -/
def inquiryMustBeReset (verified : Prop) (date : Nat)
    (authorizedActorFoundBailiffUnableToReadNotice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (authorizedActorFoundBailiffUnableToReadNotice)

/-- Section 26. Bailiff authorizes inquiry access and applicable copying of covered third-party material. -/
def inquiryThirdPartyAuthorizationRequired (verified : Prop) (date : Nat)
    (coveredMaterialHeldByThirdParty requested : Prop) : Prop :=
  historicallyApplicable verified date ∧ (coveredMaterialHeldByThirdParty ∧ requested)

/-- Section 27. Authorized inquiry actor can request a sworn statement. -/
def inquiryOathMayBeRequested (verified : Prop) (date : Nat)
    (authorizedInquiryActor relatedStatement : Prop) : Prop :=
  historicallyApplicable verified date ∧ (authorizedInquiryActor ∧ relatedStatement)

/-- Section 28. Member, investigator or expert produces secretary-signed credentials if requested. -/
def inquiryCertificateSatisfied (verified : Prop) (date : Nat)
    (requested secretarySignedCertificateProduced : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requested → secretarySignedCertificateProduced)

/-- Section 29. Bailiff attends particular inquiry and may choose an assistant. -/
def inquiryAttendanceRequired (verified : Prop) (date : Nat)
    (bailiffUnderInquiry : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffUnderInquiry)

/-- Section 30. Investigator immediately notifies syndic of refusal. -/
def immediateSyndicNoticeRequired (verified : Prop) (date : Nat)
    (bailiffRefusesToReceiveInvestigator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffRefusesToReceiveInvestigator)

/-- Section 31. Particular inquiry report within 30 days, approval and copy to bailiff. -/
def inquiryReportSatisfied (verified : Prop) (date : Nat)
    (daysAfterEnd : Nat) (sentToSecretary committeeApproved copySentToBailiff : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysAfterEnd ≤ 30 ∧ sentToSecretary ∧ committeeApproved ∧ copySentToBailiff)

/-- Section 32. No recommendation decision communicated to board and bailiff within 15 days. -/
def noRecommendationNoticeSatisfied (verified : Prop) (date : Nat)
    (daysFromDecision : Nat) (boardNotified bailiffNotified : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromDecision ≤ 15 ∧ boardNotified ∧ bailiffNotified)

/-- Section 33. Recommendation route requires notice within 15 days and opportunity to be heard. -/
def intendedRecommendationNoticeSatisfied (verified : Prop) (date : Nat)
    (daysFromDecision : Nat) (boardSecretaryNotified bailiffNotified opportunityToBeHeard : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromDecision ≤ 15 ∧ boardSecretaryNotified ∧ bailiffNotified ∧ opportunityToBeHeard)

/-- Section 34. Registered hearing notice with required documents and default warning. -/
def recommendationHearingNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBeforeHearing : Nat) (registeredMail dateTimePlace factsReasonsAndDeficiencies reportOrStatement regulationAndDefaultWarning : Prop) : Prop :=
  historicallyApplicable verified date ∧ (15 ≤ daysBeforeHearing ∧ registeredMail ∧ dateTimePlace ∧ factsReasonsAndDeficiencies ∧ reportOrStatement ∧ regulationAndDefaultWarning)

/-- Section 35. Bailiff or witness can be represented by counsel. -/
def counselRepresentationRight (verified : Prop) (date : Nat)
    (bailiffOrWitness : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffOrWitness)

/-- Section 36. Committee receives bailiff or witness oath through commissioner. -/
def hearingOathSatisfied (verified : Prop) (date : Nat)
    (throughCommissionerForOaths : Prop) : Prop :=
  historicallyApplicable verified date ∧ (throughCommissionerForOaths)

/-- Section 37. Closed hearing unless bailiff requests otherwise and committee finds public interest. -/
def hearingMustBeClosed (verified : Prop) (date : Nat)
    (bailiffRequestsOpen committeeFindsPublicInterest : Prop) : Prop :=
  historicallyApplicable verified date ∧ (¬ (bailiffRequestsOpen ∧ committeeFindsPublicInterest))

/-- Section 38. May proceed by default if bailiff absent, with recommendations when applicable. -/
def defaultProceedingAvailable (verified : Prop) (date : Nat)
    (absentAtScheduledDateTimeAndPlace : Prop) : Prop :=
  historicallyApplicable verified date ∧ (absentAtScheduledDateTimeAndPlace)

/-- Section 39. Record depositions at request of bailiff or committee. -/
def testimonyRecordingRequired (verified : Prop) (date : Nat)
    (bailiffRequests committeeRequests : Prop) : Prop :=
  historicallyApplicable verified date ∧ (bailiffRequests ∨ committeeRequests)

/-- Section 40. Committee pays full recording cost on its request and half if only bailiff requests. -/
def committeeRecordingCostShare (verified : Prop) (date : Nat)
    (committeeRequests bailiffRequests : Bool) (committeePercent : Nat) : Prop :=
  historicallyApplicable verified date ∧ ((committeeRequests = true ∧ committeePercent = 100) ∨ (committeeRequests = false ∧ bailiffRequests = true ∧ committeePercent = 50))

/-- Section 41. Majority, 90-day deadline, reasons, signatures and prompt transmission to both recipients. -/
def recommendationProcedureSatisfied (verified : Prop) (date : Nat)
    (daysAfterHearing supporters members : Nat) (reasoned signedBySupporters sentPromptlyToBoardAndBailiff : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysAfterHearing ≤ 90 ∧ supporters ≤ members ∧ members < 2 * supporters ∧ reasoned ∧ signedBySupporters ∧ sentPromptlyToBoardAndBailiff)

/-- Section 42. Committee may recommend continuing education courses organized by Chamber. -/
def continuingEducationRecommendationAvailable (verified : Prop) (date : Nat)
    (chamberCoursesForMembers boardRecipient : Prop) : Prop :=
  historicallyApplicable verified date ∧ (chamberCoursesForMembers ∧ boardRecipient)

/-- Section 43. Notify syndic if grounds for possible section 116 complaint. -/
def syndicNotificationRequired (verified : Prop) (date : Nat)
    (groundsForPossibleSection116Complaint : Prop) : Prop :=
  historicallyApplicable verified date ∧ (groundsForPossibleSection116Complaint)

/-- Schedule I. Verification form with programme and scope, date and time, verifier and site, execution and signature. -/
def verificationNoticeFormComplete (verified : Prop) (date : Nat)
    (committeeIdentified generalProgramme inspectionScope dateTime verifierAddress signingDateAndPlace secretarySigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeIdentified ∧ generalProgramme ∧ inspectionScope ∧ dateTime ∧ verifierAddress ∧ signingDateAndPlace ∧ secretarySigned)

/-- Schedule II. Particular inquiry form with source and purpose, date and time, investigator and site, execution and signature. -/
def inquiryNoticeFormComplete (verified : Prop) (date : Nat)
    (committeeIdentified boardRequestOrOwnInitiative competenceInquiry dateTime investigatorAddress signingDateAndPlace secretarySigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeIdentified ∧ boardRequestOrOwnInitiative ∧ competenceInquiry ∧ dateTime ∧ investigatorAddress ∧ signingDateAndPlace ∧ secretarySigned)

end QuebecLaw.CourtBailiffs.HistoricalBailiffProfessionalInspection
