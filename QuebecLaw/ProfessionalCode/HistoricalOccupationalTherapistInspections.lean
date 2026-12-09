namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistInspections

/-- Verify applicability of the particular historical rule. Both archives
identify replacement effective 1 December 2011; the date uses YYYYMMDD. -/
def HistoricalScope (applicableArchivedRule : Prop) (substantiveDate : Nat) : Prop :=
  applicableArchivedRule ∧ substantiveDate < 20111201

inductive InspectionTrack where
  | generalInspection | specialInquiry
  deriving DecidableEq

/-- Sections 1–5. Scope, committee appointment and conduct of meetings. -/
def inspectionSubjectCovered (historical practiceRecordsOrEquipment collaborativeProfessionalDocument :
    Prop) : Prop :=
  historical ∧ (practiceRecordsOrEquipment ∨ collaborativeProfessionalDocument)

def committeeSize : Nat := 7

def committeeAppointmentComplies (historical appointedByBoard orderMember : Prop)
    (yearsInPractice : Nat) : Prop :=
  historical ∧ appointedByBoard ∧ orderMember ∧ 5 ≤ yearsInPractice

def committeeMemberMayAssumeOffice (historical scheduleIIOathTaken : Prop) : Prop :=
  historical ∧ scheduleIIOathTaken

def continuesInOffice (historical diedResignedReplacedOrStruckOff : Prop) : Prop :=
  historical ∧ ¬ diedResignedReplacedOrStruckOff

def meetingArrangementsComply (historical dateTimePlaceSetByCommitteeOrChair : Prop) : Prop :=
  historical ∧ dateTimePlaceSetByCommitteeOrChair

def secretaryDesignationComplies (historical designatedByBoard : Prop) : Prop :=
  historical ∧ designatedByBoard

/-- Sections 6–10. Committee records and access. -/
def committeeRecordsComply (historical storedAtOrderHeadOffice registerComplete : Prop) : Prop :=
  historical ∧ storedAtOrderHeadOffice ∧ registerComplete

def restrictedCommitteeAccessAllowed (historical enumeratedCommitteeOrOrderRole : Prop) : Prop :=
  historical ∧ enumeratedCommitteeOrOrderRole

def committeeStaffOathRequired (historical secretaryOrCommitteeOfficeStaff : Prop) : Prop :=
  historical ∧ secretaryOrCommitteeOfficeStaff

def professionalRecordRequired (historical therapistSubjectToInspectionOrInquiry : Prop) : Prop :=
  historical ∧ therapistSubjectToInspectionOrInquiry

def professionalRecordContentsComply (historical trainingAndExperienceSummary allRelevantDocuments :
    Prop) : Prop :=
  historical ∧ trainingAndExperienceSummary ∧ allRelevantDocuments

def professionalRecordAccessAllowed (historical ownRecord : Prop) : Prop := historical ∧ ownRecord

def inPersonConsultationComplies (historical atCommitteeOffice staffPresent : Prop) : Prop :=
  historical ∧ atCommitteeOffice ∧ staffPresent

/-- Sections 11–15. General inspection program and scheduling. -/
def inspectionProgramComplies (historical committeeEstablished boardApproved : Prop) : Prop :=
  historical ∧ committeeEstablished ∧ boardApproved

def annualProgramTransmissionComplies (historical boardSentToOrderMembers : Prop) : Prop :=
  historical ∧ boardSentToOrderMembers

def generalNoticeComplies (historical sentThroughSecretary scheduleIUsed registeredOrCertifiedMail :
    Prop) (noticeDay inspectionDay : Nat) : Prop :=
  historical ∧ sentThroughSecretary ∧ scheduleIUsed ∧ registeredOrCertifiedMail ∧
    noticeDay + 14 ≤ inspectionDay

def therapistMustArrangeNewDate (historical receivedNotice unableToReceiveInspection : Prop) : Prop :=
  historical ∧ receivedNotice ∧ unableToReceiveInspection

def committeeMustReschedule (historical determinedTherapistCouldNotReadNotice : Prop) : Prop :=
  historical ∧ determinedTherapistCouldNotReadNotice

/-- Sections 16–19 and 23–26. Powers and participation shared by the tracks.
A retained expert can exercise the special-inquiry powers only. -/
def requesterAuthorized (track : InspectionTrack) (committeeMemberOrInvestigator expert : Prop) :
    Prop :=
  committeeMemberOrInvestigator ∨ (track = .specialInquiry ∧ expert)

def accessOrderAllowed (historical requesterWithinTrack allowedRecipient subjectMatterCovered : Prop) :
    Prop :=
  historical ∧ requesterWithinTrack ∧ allowedRecipient ∧ subjectMatterCovered

def swornStatementMayBeRequested (historical requesterWithinTrack statementPertainsToTrack : Prop) :
    Prop :=
  historical ∧ requesterWithinTrack ∧ statementPertainsToTrack

def authorityCertificateRequired (historical namedIndividualRole askedToProduceCertificate : Prop) :
    Prop :=
  historical ∧ namedIndividualRole ∧ askedToProduceCertificate

def therapistParticipationAllowed (historical therapistSubjectToTrack presentOrRepresentedByMandatary :
    Prop) : Prop :=
  historical ∧ therapistSubjectToTrack ∧ presentOrRepresentedByMandatary

/-- Sections 20–22 and 27. A clear day excludes the days of sending and inquiry. -/
def reportDeadlineDays : InspectionTrack → Nat
  | .generalInspection => 60
  | .specialInquiry => 30

def reportTimely (historical : Prop) (track : InspectionTrack) (completedDay reportDay : Nat) :
    Prop :=
  historical ∧ completedDay ≤ reportDay ∧ reportDay ≤ completedDay + reportDeadlineDays track

def ownInitiativeInquiryReasonsRequired (historical committeeOrMemberInitiatedInquiry : Prop) : Prop :=
  historical ∧ committeeOrMemberInitiatedInquiry

def specialNoticeComplies (historical noticeCouldJeopardizeInquiry sentThroughSecretary
    scheduleIIUsed registeredOrCertifiedMail : Prop) (noticeDay inquiryDay : Nat) : Prop :=
  historical ∧ (noticeCouldJeopardizeInquiry ∨
    (sentThroughSecretary ∧ scheduleIIUsed ∧ registeredOrCertifiedMail ∧ noticeDay + 6 ≤ inquiryDay))

/-- Sections 28–30. Notification after special inquiry and hearing package. -/
def recommendationDecisionNoticeComplies (historical therapistNotified properBoardRecipientNotified :
    Prop) (decisionDay noticeDay : Nat) : Prop :=
  historical ∧ therapistNotified ∧ properBoardRecipientNotified ∧
    decisionDay ≤ noticeDay ∧ noticeDay ≤ decisionDay + 15

def positiveRecommendationHearingComplies (historical opportunityToBeHeard registeredOrCertifiedMail
    hearingDetails factsAndReasons reportCopy section113Copy : Prop) (noticeDay hearingDay : Nat) :
    Prop :=
  historical ∧ opportunityToBeHeard ∧ registeredOrCertifiedMail ∧ hearingDetails ∧ factsAndReasons ∧
    reportCopy ∧ section113Copy ∧ noticeDay + 21 ≤ hearingDay

/-- Sections 31–37. Committee hearing, costs and recommendations. -/
def advocateRepresentationAvailable (historical therapistOrWitness : Prop) : Prop :=
  historical ∧ therapistOrWitness

def oathProcedureComplies (historical commissionerForOathsInvolved : Prop) : Prop :=
  historical ∧ commissionerForOathsInvolved

def hearingMustBePrivate (historical therapistRequestedPublic committeeFindsPublicInterest : Prop) :
    Prop :=
  historical ∧ ¬ (therapistRequestedPublic ∧ committeeFindsPublicInterest)

def mayProceedByDefault (historical failedToAttendAsScheduled : Prop) : Prop :=
  historical ∧ failedToAttendAsScheduled

def requestingActorPaysRecording (historical therapistOrCommitteeRequestedRecording : Prop) : Prop :=
  historical ∧ therapistOrCommitteeRequestedRecording

def actorPaysOwnCosts (historical committeeOrTherapist : Prop) : Prop :=
  historical ∧ committeeOrTherapist

def finalRecommendationComplies (historical passedByMajority reasonsIncluded concurringMembersSigned
    sentWithoutDelayToBoardAndTherapist : Prop) (hearingEndDay recommendationDay : Nat) : Prop :=
  historical ∧ passedByMajority ∧ reasonsIncluded ∧ concurringMembersSigned ∧
    sentWithoutDelayToBoardAndTherapist ∧ hearingEndDay ≤ recommendationDay ∧
    recommendationDay ≤ hearingEndDay + 60

/-- Section 38 and the two historical notice forms. -/
def predecessorCitation : String := "R.R.Q., 1981, c. C-26, r. 84"

def scheduleNoticeCommonFields (historical eventDateAndTime attendeeNameAndCapacity attendanceLocation
    signaturePlaceAndDate secretarySignature : Prop) : Prop :=
  historical ∧ eventDateAndTime ∧ attendeeNameAndCapacity ∧ attendanceLocation ∧
    signaturePlaceAndDate ∧ secretarySignature

def scheduleIInspectionContextComplies (historical generalSupervisionAndListedSubjects : Prop) : Prop :=
  historical ∧ generalSupervisionAndListedSubjects

def scheduleIIInquiryContextComplies (historical professionalCompetenceInquiry boardRequested
    committeeOwnInitiative : Prop) : Prop :=
  historical ∧ professionalCompetenceInquiry ∧ (boardRequested ∨ committeeOwnInitiative)

end QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistInspections
