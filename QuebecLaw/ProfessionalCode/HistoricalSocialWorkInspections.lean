namespace QuebecLaw.ProfessionalCode.HistoricalSocialWorkInspections

/-- Verify historical applicability separately. Dates for this cutoff use YYYYMMDD. -/
def HistoricalScope (archivedRuleApplicable : Prop) (substantiveDate : Nat) : Prop :=
  archivedRuleApplicable ∧ substantiveDate < 20240601

inductive InspectionTrack where
  | general | special
  deriving DecidableEq

/-- Sections 1–5. Inspection scope and committee organization. -/
def inspectionSubjectCovered (historical recordsOrEquipment relatedCollaboration
    generalInspectionQuestionnaire : Prop) : Prop :=
  historical ∧ (recordsOrEquipment ∨ relatedCollaboration ∨ generalInspectionQuestionnaire)

def committeeSize : Nat := 9
def renewableTermYears : Nat := 1

def committeeMemberEligible (historical socialWorkerOnRoll onBoard onDisciplinaryCouncil
    orderEmployee : Prop) (yearsOnRoll : Nat) : Prop :=
  historical ∧ socialWorkerOnRoll ∧ 3 ≤ yearsOnRoll ∧
    ¬ onBoard ∧ ¬ onDisciplinaryCouncil ∧ ¬ orderEmployee

def memberTakesOfficeComplies (historical section111OathTaken : Prop) : Prop :=
  historical ∧ section111OathTaken

def committeeSittingComplies (historical determinedByCommitteeOrPresident : Prop) : Prop :=
  historical ∧ determinedByCommitteeOrPresident

def secretariatOrganizationComplies (historical secretarySelectedFromCommitteeByBoard
    officeStaffSworeScheduleIIOath : Prop) : Prop :=
  historical ∧ secretarySelectedFromCommitteeByBoard ∧ officeStaffSworeScheduleIIOath

/-- Sections 6–10. Storage and separately classified record-access routes. -/
def secretariatRecordsComply (historical atHeadOffice recordsRetainedAtSecretariat : Prop) : Prop :=
  historical ∧ atHeadOffice ∧ recordsRetainedAtSecretariat

def committeeDocumentAccessAllowed (historical listedRole professionalRecordException : Prop) : Prop :=
  historical ∧ (listedRole ∨ professionalRecordException)

def professionalRecordRequired (historical subjectOfInspectionOrInquiry : Prop) : Prop :=
  historical ∧ subjectOfInspectionOrInquiry

def professionalRecordContentsComply (historical generalInformation trainingAndExperience
    reports recommendationsWhenApplicable relatedDocuments : Prop) : Prop :=
  historical ∧ generalInformation ∧ trainingAndExperience ∧ reports ∧
    recommendationsWhenApplicable ∧ relatedDocuments

def professionalRecordCopyAllowed (historical ownFile committeeMember boardOrExecutiveInSession :
    Prop) : Prop :=
  historical ∧ (ownFile ∨ committeeMember ∨ boardOrExecutiveInSession)

def investigatorOrExpertAccessAllowed (historical activeInvestigator expertInSpecialInquiry : Prop) :
    Prop :=
  historical ∧ (activeInvestigator ∨ expertInSpecialInquiry)

def ownFileConsultationComplies (historical atSecretariat staffPresent : Prop) : Prop :=
  historical ∧ atSecretariat ∧ staffPresent

/-- Sections 11–15 and 22–24. Program and notices. Day values are chronological ordinals. -/
def generalProgramComplies (historical establishedByCommittee approvedInAdvanceByBoard : Prop) : Prop :=
  historical ∧ establishedByCommittee ∧ approvedInAdvanceByBoard

def annualProgramNoticeComplies (historical notifiedAllSocialWorkers identifyingInformationOmitted : Prop) :
    Prop :=
  historical ∧ notifiedAllSocialWorkers ∧ identifyingInformationOmitted

def generalInspectionNoticeComplies (historical secretarySentScheduleI registeredMail
    questionnaireIncluded copiesSentWhenRequired : Prop) (noticeDay inspectionDay : Nat) : Prop :=
  historical ∧ secretarySentScheduleI ∧ registeredMail ∧ questionnaireIncluded ∧
    copiesSentWhenRequired ∧ noticeDay + 15 ≤ inspectionDay

def workerMustReschedule (historical noticeReceived unavailable : Prop) : Prop :=
  historical ∧ noticeReceived ∧ unavailable

def committeeMustReschedule (historical workerCouldNotReadNotice : Prop) : Prop :=
  historical ∧ workerCouldNotReadNotice

def specialInquiryNoticeComplies (historical noticeOrCopyCouldJeopardizeInquiry secretarySentScheduleII
    registeredMailOrBailiff copiesSentWhenRequired : Prop) (noticeDay inquiryDay : Nat) : Prop :=
  historical ∧ (noticeOrCopyCouldJeopardizeInquiry ∨
    (secretarySentScheduleII ∧ registeredMailOrBailiff ∧ copiesSentWhenRequired ∧
      noticeDay + 5 ≤ inquiryDay))

/-- Sections 16–19 and 25–28. Access, sworn statements, certificates and attendance. -/
def requesterAuthorized (track : InspectionTrack) (committeeMemberOrInvestigator expert : Prop) :
    Prop :=
  committeeMemberOrInvestigator ∨ (track = .special ∧ expert)

def accessOrderAllowed (historical requesterAuthorizedForTrack coveredHolder coveredRecords : Prop) :
    Prop :=
  historical ∧ requesterAuthorizedForTrack ∧ coveredHolder ∧ coveredRecords

def workerMustAuthorizeAccessFromOtherHolder (historical requestedByAuthorizedActor
    coveredRecordsHeldByOtherPerson : Prop) : Prop :=
  historical ∧ requestedByAuthorizedActor ∧ coveredRecordsHeldByOtherPerson

def mayRequestSwornStatement (historical requesterAuthorizedForTrack statementRelatesToTrack : Prop) :
    Prop :=
  historical ∧ requesterAuthorizedForTrack ∧ statementRelatesToTrack

def certificateRequiredOnRequest (historical individualInListedRole requested : Prop) : Prop :=
  historical ∧ individualInListedRole ∧ requested

def workerMustAttend (historical workerSubjectToTrack : Prop) : Prop :=
  historical ∧ workerSubjectToTrack

/-- Sections 20–21 and 29–30. Reporting clocks and own-initiative inquiry reasons. -/
def withinDaysAfter (startDay eventDay limit : Nat) : Prop :=
  startDay ≤ eventDay ∧ eventDay ≤ startDay + limit

def generalReportDeadlineDays (groundsForSpecialInquiry : Bool) : Nat :=
  if groundsForSpecialInquiry then 15 else 60

def generalReportTimely (historical : Prop) (groundsForSpecialInquiry : Bool)
    (endDay reportDay : Nat) : Prop :=
  historical ∧ withinDaysAfter endDay reportDay (generalReportDeadlineDays groundsForSpecialInquiry)

def specialReportTimely (historical : Prop) (endDay reportDay : Nat) : Prop :=
  historical ∧ withinDaysAfter endDay reportDay 30

def initiativeReasonsRequired (historical specialInquiryOnOwnInitiative : Prop) : Prop :=
  historical ∧ specialInquiryOnOwnInitiative

/-- Sections 31–34. Recommendation notice, statement of facts and hearing. -/
def recommendationNoticeComplies (historical workerNotified recommendsMeasure chanceToBeHeard : Prop)
    (decisionDay noticeDay : Nat) : Prop :=
  historical ∧ workerNotified ∧ withinDaysAfter decisionDay noticeDay 20 ∧
    (recommendsMeasure → chanceToBeHeard)

def factsPackageComplies (historical scheduleIII summaryOfShortcomings reportAttached
    section113AndRegulationAttached registeredMailOrBailiff : Prop) : Prop :=
  historical ∧ scheduleIII ∧ summaryOfShortcomings ∧ reportAttached ∧ section113AndRegulationAttached ∧
    registeredMailOrBailiff

def hearingRequestTimely (historical writtenToCommittee : Prop) (receiptDay requestDay : Nat) : Prop :=
  historical ∧ writtenToCommittee ∧ withinDaysAfter receiptDay requestDay 10

def mayProceedWithoutRequest (historical writtenHearingRequestAbsent : Prop) : Prop :=
  historical ∧ writtenHearingRequestAbsent

def hearingNoticeComplies (historical scheduleIVSignedBySecretary factsReasonsAndIssuesAttached
    absenceWarning registeredMailOrBailiff : Prop) (noticeDay hearingDay : Nat) : Prop :=
  historical ∧ scheduleIVSignedBySecretary ∧ factsReasonsAndIssuesAttached ∧ absenceWarning ∧
    registeredMailOrBailiff ∧ noticeDay + 15 ≤ hearingDay

/-- Sections 35–39. Hearing safeguards. The default is a public hearing. -/
def oathProcedureComplies (historical commissionerForOathsUsed : Prop) : Prop :=
  historical ∧ commissionerForOathsUsed

def representationAvailable (historical workerOrWitness : Prop) : Prop :=
  historical ∧ workerOrWitness

def closedHearingAllowed (historical committeeOrdered closureForMoralityOrPublicOrder : Prop) :
    Prop :=
  historical ∧ committeeOrdered ∧ closureForMoralityOrPublicOrder

def adjournmentMayBeGranted (historical requested neededToPreventDenialOfJustice : Prop) : Prop :=
  historical ∧ requested ∧ neededToPreventDenialOfJustice

def mayProceedInAbsence (historical workerAbsentAtScheduledHearing : Prop) : Prop :=
  historical ∧ workerAbsentAtScheduledHearing

/-- Sections 40–44. Costs, hearing record, impartiality and recommendations. -/
def recordingCostSplit (historical committeeRequested : Bool) : Option (Nat × Nat) :=
  if !historical then none else some (if committeeRequested then (0, 100) else (50, 50))

def recordingRequestTimely (historical sentToSecretariat : Prop) (requestDay hearingDay : Nat) : Prop :=
  historical ∧ sentToSecretariat ∧ requestDay + 10 ≤ hearingDay

def minutesAndRecommendationsRecorded (historical secretaryRecordedMinutes andRecommendationsIfAny :
    Prop) : Prop :=
  historical ∧ secretaryRecordedMinutes ∧ andRecommendationsIfAny

def minutesWaiverComplies (historical waiverStatusRecorded waived summarizedDepositions : Prop) :
    Prop :=
  historical ∧ waiverStatusRecorded ∧ (waived → summarizedDepositions)

def memberMayHearAndRecommend (historical investigatedOrInspected : Prop) : Prop :=
  historical ∧ ¬ investigatedOrInspected

def recommendationsComply (historical majorityOfMembersWhoHeard supportedByReasons
    signedByConcurringMembers atFirstBoardMeetingAfterAdoption : Prop)
    (endDay adoptionDay deliveryDay : Nat) : Prop :=
  historical ∧ majorityOfMembersWhoHeard ∧ supportedByReasons ∧ signedByConcurringMembers ∧
    atFirstBoardMeetingAfterAdoption ∧ withinDaysAfter endDay adoptionDay 60 ∧
    withinDaysAfter adoptionDay deliveryDay 15

/-- Section 45. -/
def predecessorCitation : String := "R.R.Q., 1981, c. C-26, r. 187"

/-- Schedules I–IV. Form fields and warnings, distinct from timing and service. -/
def scheduleINoticeFieldsComply (historical generalProgram visitParticulars personnelIdentified
    signedBySecretary attendanceAssistanceAndReschedulingNotice : Prop) : Prop :=
  historical ∧ generalProgram ∧ visitParticulars ∧ personnelIdentified ∧ signedBySecretary ∧
    attendanceAssistanceAndReschedulingNotice

def scheduleIINoticeFieldsComply (historical statutoryAuthority competenceInquiry visitParticulars
    personnelIdentified signedBySecretary attendanceAssistanceAndReschedulingNotice : Prop) : Prop :=
  historical ∧ statutoryAuthority ∧ competenceInquiry ∧ visitParticulars ∧ personnelIdentified ∧
    signedBySecretary ∧ attendanceAssistanceAndReschedulingNotice

def scheduleIIIFactsFieldsComply (historical earlierProceedingAndReportIdentified shortcomingsSpecified
    opportunityAndTenDayInstruction defaultWarning requiredAttachments signedBySecretary : Prop) :
    Prop :=
  historical ∧ earlierProceedingAndReportIdentified ∧ shortcomingsSpecified ∧
    opportunityAndTenDayInstruction ∧ defaultWarning ∧ requiredAttachments ∧ signedBySecretary

def scheduleIVHearingFieldsComply (historical addresseeAndHearingParticulars recordingRequestInstruction
    defaultWarning signedBySecretary : Prop) : Prop :=
  historical ∧ addresseeAndHearingParticulars ∧ recordingRequestInstruction ∧ defaultWarning ∧
    signedBySecretary

end QuebecLaw.ProfessionalCode.HistoricalSocialWorkInspections
