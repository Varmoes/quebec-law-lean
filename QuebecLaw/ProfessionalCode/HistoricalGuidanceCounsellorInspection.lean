/-! Partial historical models of C-26, r. 69.1. -/

namespace QuebecLaw.ProfessionalCode.HistoricalGuidanceCounsellorInspection

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20261102 ∧ c.archivedVersionApplies

inductive RecordRole where
  | committeeMember | committeeSecretary | secretariatStaff | orderSecretary | orderPresident
  | other
  deriving DecidableEq

def committeeMemberMayAssumeOffice (c : HistoricalContext) (codeScheduleIIOathTaken : Prop) :
    Prop := c.applies ∧ codeScheduleIIOathTaken

def committeeMandateEnds (c : HistoricalContext)
    (death resignation replacement removalFromRoll notifiedQualifyingDecision : Prop) : Prop :=
  c.applies ∧ (death ∨ resignation ∨ replacement ∨ removalFromRoll ∨ notifiedQualifyingDecision)

def completesPendingInspectionAfterTerm (c : HistoricalContext)
    (termExpired inspectionStartedBeforeExpiry qualifyingAdverseDecision : Prop) : Prop :=
  c.applies ∧ termExpired ∧ inspectionStartedBeforeExpiry ∧ ¬ qualifyingAdverseDecision

def supervisedConsultationCompliant (c : HistoricalContext)
    (atSecretariat secretariatStaffPresent : Prop) : Prop :=
  c.applies ∧ atSecretariat ∧ secretariatStaffPresent

def writtenObservationsTimely (c : HistoricalContext) (receivedBeforeMeeting : Prop) : Prop :=
  c.applies ∧ receivedBeforeMeeting

inductive RecordingCostAllocation where
  | committeePays | sharedEqually
  deriving DecidableEq

/-- The committee pays if it requested the recording, otherwise the expense of
the requested recording is shared. This rule applies only if someone requested it. -/
def recordingCostAllocation (committeeRequested : Bool) : RecordingCostAllocation :=
  if committeeRequested then .committeePays else .sharedEqually

/-- Section 1. Five board-appointed counsellors with seven years of experience. -/
def committeeCompositionCompliant (c : HistoricalContext)
    (members : Nat) (chosenByBoard allCounsellorsWithAtLeastSevenYears : Prop) : Prop :=
  c.applies ∧ (members = 5 ∧ chosenByBoard ∧ allCounsellorsWithAtLeastSevenYears)

/-- Section 2. Replacement member must be a counsellor with at least seven years of practice. -/
def replacementEligible (c : HistoricalContext)
    (yearsInPractice : Nat) (guidanceCounsellor appointedUnderCode110 : Prop) : Prop :=
  c.applies ∧ (7 ≤ yearsInPractice ∧ guidanceCounsellor ∧ appointedUnderCode110)

/-- Section 3. Renewable three-year chair and two-year other member terms. Separate predicates represent oath, premature end, and completion of pending inspections. -/
def committeeTermYears (c : HistoricalContext)
    (isPresident : Bool) (years : Nat) : Prop :=
  c.applies ∧ (years = (if isPresident then 3 else 2))

/-- Section 4. Board names chair and secretary and temporary replacement when secretary unable. -/
def boardDesignationsCompliant (c : HistoricalContext)
    (boardNamedChairAndSecretary secretaryUnable replacementNamedForIncapacity : Prop) : Prop :=
  c.applies ∧ (boardNamedChairAndSecretary ∧ (secretaryUnable → replacementNamedForIncapacity))

/-- Section 5. Remote participation counts as presence. -/
def memberPresent (c : HistoricalContext)
    (presentOnSite participatingByTelephoneOrTechnology : Prop) : Prop :=
  c.applies ∧ (presentOnSite ∨ participatingByTelephoneOrTechnology)

/-- Section 6. Chair directs, secretary assists and coordinates. -/
def committeeWorkRolesCompliant (c : HistoricalContext)
    (chairDirects secretaryAssistsAndCoordinates : Prop) : Prop :=
  c.applies ∧ (chairDirects ∧ secretaryAssistsAndCoordinates)

/-- Section 7. Secretariat and committee records at Order head office. -/
def secretariatCustodyCompliant (c : HistoricalContext)
    (locatedAtHeadOffice allCommitteeDocumentsKeptThere : Prop) : Prop :=
  c.applies ∧ (locatedAtHeadOffice ∧ allCommitteeDocumentsKeptThere)

/-- Section 8. Staff enter after secrecy oath analogous to Code Schedule II. -/
def staffMayAssumeDuties (c : HistoricalContext)
    (secrecyOathTaken : Prop) : Prop :=
  c.applies ∧ (secrecyOathTaken)

/-- Section 9. Access limited to five role categories subject to counsellor own-record right. -/
def committeeDocumentAccessAllowed (c : HistoricalContext)
    (role : RecordRole) (counsellorOwnFileAccessUnderSection11 : Prop) : Prop :=
  c.applies ∧ (role ≠ .other ∨ counsellorOwnFileAccessUnderSection11)

/-- Section 10. Maintain a current subject file including report, recommendations and other materials. -/
def professionalFileCompliant (c : HistoricalContext)
    (inspectionReportIncluded recommendationsIfAnyIncluded allOtherInspectionMaterialIncluded keptCurrent : Prop) : Prop :=
  c.applies ∧ (inspectionReportIncluded ∧ recommendationsIfAnyIncluded ∧ allOtherInspectionMaterialIncluded ∧ keptCurrent)

/-- Section 11. Own-file inspection and copies subject to serious third-party harm exception. -/
def ownFileAccessAllowed (c : HistoricalContext)
    (ownProfessionalFile mightSeriouslyHarmThirdParty : Prop) : Prop :=
  c.applies ∧ (ownProfessionalFile ∧ ¬ mightSeriouslyHarmThirdParty)

/-- Section 12. Committee monitors under program approved beforehand by board. -/
def programSupervisionCompliant (c : HistoricalContext)
    (programDeterminedByCommittee previouslyApprovedByBoard : Prop) : Prop :=
  c.applies ∧ (programDeterminedByCommittee ∧ previouslyApprovedByBoard)

/-- Section 13. Board makes general supervision program available to members annually. -/
def annualProgramAvailabilityCompliant (c : HistoricalContext)
    (madeAvailableAnnuallyToMembersByBoard : Prop) : Prop :=
  c.applies ∧ (madeAvailableAnnuallyToMembersByBoard)

/-- Section 14. Ten-day written notice unless committee has reason to believe notice risks frustrating inspection. -/
def inspectionNoticeCompliant (c : HistoricalContext)
    (daysNotice : Nat) (writtenNoticeBySecretary reasonsToBelieveNoticeWouldJeopardizePurpose : Prop) : Prop :=
  c.applies ∧ (reasonsToBelieveNoticeWouldJeopardizePurpose ∨ (10 ≤ daysNotice ∧ writtenNoticeBySecretary))

/-- Section 15. Receive inspector and attend, with assistance of choice that does not delay inspection. -/
def inspectionAttendanceCompliant (c : HistoricalContext)
    (receivedInspectorOrAuthorizedPerson present assistanceRequested delayedByAssistance : Prop) : Prop :=
  c.applies ∧ (receivedInspectorOrAuthorizedPerson ∧ present ∧ (assistanceRequested → ¬ delayedByAssistance))

/-- Section 16. If unable to receive inspector, tell secretary on receipt and agree new date. -/
def reschedulingCompliant (c : HistoricalContext)
    (cannotReceive noticeToSecretaryOnReceipt newDateAgreed : Prop) : Prop :=
  c.applies ∧ (cannotReceive → noticeToSecretaryOnReceipt ∧ newDateAgreed)

/-- Section 17. Committee reschedules and provides section 14 notice after establishing notice unavailable to member. -/
def unreadNoticeRequiresRescheduling (c : HistoricalContext)
    (committeeEstablishesCouldNotLearnOfNotice : Prop) : Prop :=
  c.applies ∧ (committeeEstablishesCouldNotLearnOfNotice)

/-- Section 18. Counsellor cannot refuse lawful unannounced inspection. -/
def mustSubmitToUnannouncedInspection (c : HistoricalContext)
    (lawfulInspectionWithoutNotice : Prop) : Prop :=
  c.applies ∧ (lawfulInspectionWithoutNotice)

/-- Section 19. Refusal triggers immediate reporting to syndic and warning about complaint unless counsellor submits meanwhile. -/
def refusalResponseRequired (c : HistoricalContext)
    (counsellorRefuses : Prop) : Prop :=
  c.applies ∧ (counsellorRefuses)

/-- Section 20. Inspector’s access and copying, including counsellor authorization if third party holds records. -/
def inspectionRecordsAccessCompliant (c : HistoricalContext)
    (authorizedRequester requested recordsHeldByThirdParty directAccessAndCopyPermitted thirdPartyAuthorizationGiven : Prop) : Prop :=
  c.applies ∧ ((authorizedRequester ∧ requested) → ((recordsHeldByThirdParty → thirdPartyAuthorizationGiven) ∧ (¬ recordsHeldByThirdParty → directAccessAndCopyPermitted)))

/-- Section 21. On request produce certificate signed by committee or Order secretary. -/
def credentialPresentationCompliant (c : HistoricalContext)
    (requested certificateSignedByEitherSecretaryProduced : Prop) : Prop :=
  c.applies ∧ (requested → certificateSignedByEitherSecretaryProduced)

/-- Section 22. Authorized visitor may request an oath for relevant statement. -/
def swornStatementMayBeRequested (c : HistoricalContext)
    (authorizedInspector statementRelatesToInspection : Prop) : Prop :=
  c.applies ∧ (authorizedInspector ∧ statementRelatesToInspection)

/-- Section 23. Report for committee review within 30 days of completion. -/
def inspectionReportTimely (c : HistoricalContext)
    (daysAfterCompletion : Nat) (reportPresentedForCommitteeReview : Prop) : Prop :=
  c.applies ∧ (daysAfterCompletion ≤ 30 ∧ reportPresentedForCommitteeReview)

/-- Section 24. Committee may seek supplementation or new inspection after review. -/
def furtherInspectionMayBeOrdered (c : HistoricalContext)
    (committeeReviewedReport : Prop) : Prop :=
  c.applies ∧ (committeeReviewedReport)

/-- Section 25. Written notice of no recommendation within 30 days and notice to requesting board or syndic. -/
def noRecommendationNoticeCompliant (c : HistoricalContext)
    (daysFromDecision : Nat) (writtenToCounsellor inspectionRequestedByBoardOrSyndic requestingActorInformed : Prop) : Prop :=
  c.applies ∧ (daysFromDecision ≤ 30 ∧ writtenToCounsellor ∧ (inspectionRequestedByBoardOrSyndic → requestingActorInformed))

/-- Section 26. Recommendation notice in writing within 30 days, with reasons, report and observations opportunity. -/
def recommendationNoticeCompliant (c : HistoricalContext)
    (daysFromDecision : Nat) (writtenNotice reasoned reportAttached opportunityToComment : Prop) : Prop :=
  c.applies ∧ (daysFromDecision ≤ 30 ∧ writtenNotice ∧ reasoned ∧ reportAttached ∧ opportunityToComment)

/-- Section 27. Written attendance request within 10 days, with separate option of written observations before meeting. -/
def attendanceRequestTimely (c : HistoricalContext)
    (daysFromReceipt : Nat) (writtenToCommitteeSecretary : Prop) : Prop :=
  c.applies ∧ (daysFromReceipt ≤ 10 ∧ writtenToCommitteeSecretary)

/-- Section 28. At least 30 days’ convocation notice specifying time, venue and default consequences. -/
def meetingNoticeCompliant (c : HistoricalContext)
    (daysBeforeMeeting : Nat) (requestedAttendance dateTimeVenueSpecified defaultConsequencesSpecified : Prop) : Prop :=
  c.applies ∧ (requestedAttendance ∧ 30 ≤ daysBeforeMeeting ∧ dateTimeVenueSpecified ∧ defaultConsequencesSpecified)

/-- Section 29. Closed meeting unless committee considers public access in public interest. -/
def publicMeetingPermitted (c : HistoricalContext)
    (committeeConsidersPublicInterest : Prop) : Prop :=
  c.applies ∧ (committeeConsidersPublicInterest)

/-- Section 30. Counsellor or witness can have counsel. -/
def mayHaveLegalAssistance (c : HistoricalContext)
    (isCounsellorOrWitness : Prop) : Prop :=
  c.applies ∧ (isCounsellorOrWitness)

/-- Section 31. Receive oath through commissioner or authorized person. -/
def oathReceivedProperly (c : HistoricalContext)
    (commissionerOrOtherAuthorizedPerson : Prop) : Prop :=
  c.applies ∧ (commissionerOrOtherAuthorizedPerson)

/-- Section 32. Committee may postpone or adjourn on request. -/
def adjournmentMayBeGranted (c : HistoricalContext)
    (requested : Prop) : Prop :=
  c.applies ∧ (requested)

/-- Section 33. Committee may proceed if counsellor fails to appear as scheduled. -/
def mayProceedByDefault (c : HistoricalContext)
    (counsellorAbsentAtScheduledTimeAndPlace : Prop) : Prop :=
  c.applies ∧ (counsellorAbsentAtScheduledTimeAndPlace)

/-- Section 34. Ten-day request for recording or stenography, with cost allocation by requester. -/
def recordingRequestTimely (c : HistoricalContext)
    (daysBeforeMeeting : Nat) (requestSentToSecretariat : Prop) : Prop :=
  c.applies ∧ (10 ≤ daysBeforeMeeting ∧ requestSentToSecretariat)

/-- Section 35. Secretary keeps minutes and records recommendations. -/
def meetingMinutesCompliant (c : HistoricalContext)
    (secretaryRecordedMinutes recordedRecommendationsIfAny : Prop) : Prop :=
  c.applies ∧ (secretaryRecordedMinutes ∧ recordedRecommendationsIfAny)

/-- Section 36. Note waiver of recording or stenography and summarize depositions if waived. -/
def minutesReflectWaiver (c : HistoricalContext)
    (minutesStateWhetherWaived depositionsWaived summariesIncluded : Prop) : Prop :=
  c.applies ∧ (minutesStateWhetherWaived ∧ (depositionsWaived → summariesIncluded))

/-- Section 37. Inspecting member may testify but cannot take part in meeting and resulting recommendations. -/
def inspectingMemberExcludedFromDeliberation (c : HistoricalContext)
    (memberConductedInspection : Prop) : Prop :=
  c.applies ∧ (memberConductedInspection)

/-- Section 38. Reasoned majority recommendation, chair tie-break, and prompt transmissions. -/
def recommendationAdoptionCompliant (c : HistoricalContext)
    (present yesVotes noVotes : Nat) (reasoned chairBreaksTieFor promptlySentToCounsellor sentToOrderSecretaryIfApplicable : Prop) : Prop :=
  c.applies ∧ (reasoned ∧ (present < 2 * yesVotes ∨ (yesVotes = noVotes ∧ chairBreaksTieFor)) ∧ promptlySentToCounsellor ∧ sentToOrderSecretaryIfApplicable)

/-- Section 39. Replaces C-26, r. 69. -/
def replacesPriorInspectionRegulation (c : HistoricalContext) : Prop :=
  c.applies

end QuebecLaw.ProfessionalCode.HistoricalGuidanceCounsellorInspection
