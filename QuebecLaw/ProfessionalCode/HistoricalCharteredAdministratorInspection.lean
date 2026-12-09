namespace QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInspection

/-- Supply independently verified applicability. Dates use YYYYMMDD.
    The archive’s replacement notice supplies the upper bound. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20261102

/-- Section 1.01. Authority under Professional Code section 90. -/
def enablingAuthority (verified : Prop) (date : Nat)
    (professionalCodeSection90 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (professionalCodeSection90)

/-- Section 1.02. Roll entry defines administrator. -/
def isAdministrator (verified : Prop) (date : Nat)
    (enteredOnRoll : Prop) : Prop :=
  historicallyApplicable verified date ∧ (enteredOnRoll)

/-- Section 1.03. Application of the Interpretation Act. -/
def interpretationActApplies (verified : Prop) (date : Nat)
    (chapterI16 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (chapterI16)

/-- Section 2.01. Six board-appointed administrators each practising for more than three years. -/
def committeeComposition (verified : Prop) (date : Nat)
    (members : Nat) (boardAppointed allPractisedMoreThanThreeYears : Prop) : Prop :=
  historicallyApplicable verified date ∧ (members = 6 ∧ boardAppointed ∧ allPractisedMoreThanThreeYears)

/-- Section 2.02. Committee or chair sets sitting date and place. -/
def committeeSittingScheduled (verified : Prop) (date : Nat)
    (committeeSetDateAndPlace chairSetDateAndPlace : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeSetDateAndPlace ∨ chairSetDateAndPlace)

/-- Section 2.03. Board designates committee secretary. -/
def secretaryDesignationValid (verified : Prop) (date : Nat)
    (orderBoardDesignated : Prop) : Prop :=
  historicallyApplicable verified date ∧ (orderBoardDesignated)

/-- Section 2.04. Secretariat at Order headquarters, where committee documents are retained. -/
def secretariatAndCustodySatisfied (verified : Prop) (date : Nat)
    (atOrderHeadquarters documentsKeptThere : Prop) : Prop :=
  historicallyApplicable verified date ∧ (atOrderHeadquarters ∧ documentsKeptThere)

/-- Section 3.01. Inspected administrator requires a professional file. -/
def professionalFileRequired (verified : Prop) (date : Nat)
    (subjectOfInspection : Prop) : Prop :=
  historicallyApplicable verified date ∧ (subjectOfInspection)

/-- Section 3.02. Summary of qualifications and experience and all inspection documents. -/
def professionalFileContentsSatisfied (verified : Prop) (date : Nat)
    (qualificationsAndExperienceSummary allInspectionDocuments : Prop) : Prop :=
  historicallyApplicable verified date ∧ (qualificationsAndExperienceSummary ∧ allInspectionDocuments)

/-- Section 3.03. Administrator may consult and obtain a copy of their own file. -/
def professionalFileAccessRight (verified : Prop) (date : Nat)
    (ownFile : Prop) : Prop :=
  historicallyApplicable verified date ∧ (ownFile)

/-- Section 4.01. Committee supervises according to its programme. -/
def supervisionFollowsProgramme (verified : Prop) (date : Nat)
    (committeeDeterminedProgramme followedProgramme : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeDeterminedProgramme ∧ followedProgramme)

/-- Section 4.02. Annual publication of programme in Order bulletin. -/
def annualProgrammePublicationSatisfied (verified : Prop) (date : Nat)
    (boardCausedPublication inOrderBulletin : Prop) : Prop :=
  historicallyApplicable verified date ∧ (boardCausedPublication ∧ inOrderBulletin)

/-- Section 4.03. At least 15 days’ registered-mail notice using Schedule A. -/
def ordinaryNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBeforeVerification : Nat) (registeredMail scheduleA secretarySentToAdministrator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (15 ≤ daysBeforeVerification ∧ registeredMail ∧ scheduleA ∧ secretarySentToAdministrator)

/-- Section 4.04. Administrator unable to receive investigator after notice must inform secretary and agree a new date. -/
def mustArrangeNewDate (verified : Prop) (date : Nat)
    (noticeReceived unableToReceiveInvestigator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (noticeReceived ∧ unableToReceiveInvestigator)

/-- Section 4.05. Investigator reports inability to learn of notice and committee resets and notifies. -/
def mustResetAfterUnreadNotice (verified : Prop) (date : Nat)
    (investigatorFoundAdministratorUnableToReadNotice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (investigatorFoundAdministratorUnableToReadNotice)

/-- Section 4.06. Produce certificate on request. -/
def mustProduceInvestigatorCertificate (verified : Prop) (date : Nat)
    (requested : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requested)

/-- Section 4.07. Administrator may attend or be represented during verification. -/
def hasAttendanceOrRepresentationRight (verified : Prop) (date : Nat)
    (recordsUnderVerification : Prop) : Prop :=
  historicallyApplicable verified date ∧ (recordsUnderVerification)

/-- Section 4.08. Grounds for special inquiry trigger statement to committee within 15 days. -/
def verificationStatementSatisfied (verified : Prop) (date : Nat)
    (reasonForSpecialInquiry : Prop) (daysAfterVerification : Nat) (preparedAndSentForReview : Prop) : Prop :=
  historicallyApplicable verified date ∧ (reasonForSpecialInquiry → (daysAfterVerification ≤ 15 ∧ preparedAndSentForReview))

/-- Section 5.01. Board request or committee initiative for competence inquiry. -/
def specialCompetenceInquiryInitiated (verified : Prop) (date : Nat)
    (boardRequest committeeInitiative : Prop) : Prop :=
  historicallyApplicable verified date ∧ (boardRequest ∨ committeeInitiative)

/-- Section 5.02. Five clear days’ regular notice or authorized exception where notice could compromise inquiry. -/
def specialInquiryNoticeSatisfied (verified : Prop) (date : Nat)
    (clearDays : Nat) (regularNotice noticeCompromisesPurpose authorizedByCommittee : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((5 ≤ clearDays ∧ regularNotice) ∨ (noticeCompromisesPurpose ∧ authorizedByCommittee))

/-- Section 5.03. Investigator may order covered employers, representatives or agents to give records access. -/
def investigatorMayOrderAccess (verified : Prop) (date : Nat)
    (investigator coveredEmployerRepresentativeOrAgent administratorsRecords : Prop) : Prop :=
  historicallyApplicable verified date ∧ (investigator ∧ coveredEmployerRepresentativeOrAgent ∧ administratorsRecords)

/-- Section 5.04. Authorization to examine or copy third-party records on investigator request. -/
def administratorMustAuthorizeThirdPartyRecords (verified : Prop) (date : Nat)
    (thirdPartyHoldsRecords investigatorRequests : Prop) : Prop :=
  historicallyApplicable verified date ∧ (thirdPartyHoldsRecords ∧ investigatorRequests)

/-- Section 5.05. Investigator may request oath for inquiry-related statement. -/
def investigatorMayRequestSwornStatement (verified : Prop) (date : Nat)
    (investigator statementMadeToInvestigator concernsInquiry : Prop) : Prop :=
  historicallyApplicable verified date ∧ (investigator ∧ statementMadeToInvestigator ∧ concernsInquiry)

/-- Section 5.06. Immediate syndic notification on refusal to receive investigator. -/
def investigatorMustNotifySyndicImmediately (verified : Prop) (date : Nat)
    (administratorRefusesToReceiveInvestigator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (administratorRefusesToReceiveInvestigator)

/-- Section 5.07. Inquiry report prepared and transmitted within 30 days. -/
def inquiryReportSatisfied (verified : Prop) (date : Nat)
    (daysSinceInquiryEnded : Nat) (preparedAndSentToCommitteeForReview : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysSinceInquiryEnded ≤ 30 ∧ preparedAndSentToCommitteeForReview)

/-- Section 5.08. Sections 4.06 and 4.07 apply with necessary adaptations. -/
def specialInquiryCertificateAndAttendanceRulesApply (verified : Prop) (date : Nat)
    (specialInquiry : Prop) : Prop :=
  historicallyApplicable verified date ∧ (specialInquiry)

/-- Section 6.01. Notify board and administrator within 15 days of no-recommendation decision. -/
def noRecommendationNoticeSatisfied (verified : Prop) (date : Nat)
    (noRecommendationAfterReportStudy : Prop) (daysSinceDecision : Nat) (notifiedBoardAndAdministrator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (noRecommendationAfterReportStudy → (daysSinceDecision ≤ 15 ∧ notifiedBoardAndAdministrator))

/-- Section 6.02. Full defence on competence when committee sees grounds for recommendation. -/
def mustAllowFullDefence (verified : Prop) (date : Nat)
    (groundsForRecommendationAfterReportStudy : Prop) : Prop :=
  historicallyApplicable verified date ∧ (groundsForRecommendationAfterReportStudy)

/-- Section 6.03. 15-day registered-mail convocation and required documents. -/
def hearingNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBeforeHearing : Nat) (registeredMail containsTimeAndDate containsFactsAndReasons containsInvestigatorReport : Prop) : Prop :=
  historicallyApplicable verified date ∧ (15 ≤ daysBeforeHearing ∧ registeredMail ∧ containsTimeAndDate ∧ containsFactsAndReasons ∧ containsInvestigatorReport)

/-- Section 6.04. Counsel assistance for administrator or witness summoned before committee. -/
def assistanceOfCounselRight (verified : Prop) (date : Nat)
    (summonedAdministrator summonedWitness : Prop) : Prop :=
  historicallyApplicable verified date ∧ (summonedAdministrator ∨ summonedWitness)

/-- Section 6.05. Committee receives administrator and witness oaths through commissioner. -/
def oathProcedureSatisfied (verified : Prop) (date : Nat)
    (oathsReceivedThroughCommissioner : Prop) : Prop :=
  historicallyApplicable verified date ∧ (oathsReceivedThroughCommissioner)

/-- Section 6.06. Closed hearing unless administrator requests openness and committee finds public interest. -/
def hearingMustBeClosed (verified : Prop) (date : Nat)
    (administratorRequestsOpen committeeFindsPublicInterest : Prop) : Prop :=
  historicallyApplicable verified date ∧ (¬ (administratorRequestsOpen ∧ committeeFindsPublicInterest))

/-- Section 6.07. Default proceedings available on administrator nonappearance. -/
def committeeMayProceedByDefault (verified : Prop) (date : Nat)
    (absentAtScheduledDateAndTime : Prop) : Prop :=
  historicallyApplicable verified date ∧ (absentAtScheduledDateAndTime)

/-- Section 6.08. Record testimony on request by administrator or committee. -/
def mustRecordTestimony (verified : Prop) (date : Nat)
    (administratorRequests committeeRequests : Prop) : Prop :=
  historicallyApplicable verified date ∧ (administratorRequests ∨ committeeRequests)

/-- Section 6.09. Committee bears all recording costs when it requests recording and half when only administrator requests. -/
def committeeRecordingCostShare (verified : Prop) (date : Nat)
    (committeeRequests administratorRequests : Bool) (sharePercent : Nat) : Prop :=
  historicallyApplicable verified date ∧ ((committeeRequests = true ∧ sharePercent = 100) ∨ (committeeRequests = false ∧ administratorRequests = true ∧ sharePercent = 50))

/-- Section 6.10. Committee considers usual activity type in recommendations. -/
def recommendationConsidersUsualPractice (verified : Prop) (date : Nat)
    (consideredUsualProfessionalActivities : Prop) : Prop :=
  historicallyApplicable verified date ∧ (consideredUsualProfessionalActivities)

/-- Section 6.11. Majority, 90-day deadline, reasons, signatures and prompt dispatch. -/
def recommendationProcedureSatisfied (verified : Prop) (date : Nat)
    (daysAfterHearing supporters members : Nat) (reasoned signedBySupporters sentWithoutDelayToBoardAndAdministrator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysAfterHearing ≤ 90 ∧ 2 * supporters > members ∧ supporters ≤ members ∧ reasoned ∧ signedBySupporters ∧ sentWithoutDelayToBoardAndAdministrator)

/-- Section 6.12. Committee may recommend continuing education to board. -/
def continuingEducationRecommendationAvailable (verified : Prop) (date : Nat)
    (committeeRecommendationToBoard orderProgrammeForMembers : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeRecommendationToBoard ∧ orderProgrammeForMembers)

/-- Section 6.13. Committee advises syndic on grounds for possible section 116 complaint. -/
def syndicNotificationRequired (verified : Prop) (date : Nat)
    (groundsForPossibleSection116Complaint : Prop) : Prop :=
  historicallyApplicable verified date ∧ (groundsForPossibleSection116Complaint)

/-- Schedule A. General programme verification notice, scope, appointment details and secretary execution. -/
def verificationNoticeFormSatisfied (verified : Prop) (date : Nat)
    (committeeIdentified generalProgrammeStated recordsBooksRegistersStated appointmentDateTime signingPlaceDate secretarySigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeIdentified ∧ generalProgrammeStated ∧ recordsBooksRegistersStated ∧ appointmentDateTime ∧ signingPlaceDate ∧ secretarySigned)

/-- Schedule B. Special competence inquiry notice includes initiation basis, appointment details and secretary execution. -/
def specialInquiryNoticeFormSatisfied (verified : Prop) (date : Nat)
    (committeeIdentified boardRequestOrCommitteeInitiative statedInvestigatorDesignationAndCompetenceInquiry appointmentDateTime signingPlaceDate secretarySigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeIdentified ∧ boardRequestOrCommitteeInitiative ∧ statedInvestigatorDesignationAndCompetenceInquiry ∧ appointmentDateTime ∧ signingPlaceDate ∧ secretarySigned)

end QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInspection
