/-! Partial historical models of C-26, r. 213. -/

namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistInspection

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20261102 ∧ c.archivedVersionApplies

inductive RecordAccessRole where
  | inspector | investigator | committeeMember | committeeSecretary | coordinator
  | secretariatStaff | orderPresident | boardDulyConvened | other
  deriving DecidableEq

def committeeMemberEligible (c : HistoricalContext) (practiceYears : Nat)
    (memberOnBoard onDisciplinaryCouncil : Prop) : Prop :=
  c.applies ∧ 8 ≤ practiceYears ∧ ¬ memberOnBoard ∧ ¬ onDisciplinaryCouncil

def committeeMandateEnds (c : HistoricalContext)
    (death resignation successorAppointed adverseDecision : Prop) : Prop :=
  c.applies ∧ (death ∨ resignation ∨ successorAppointed ∨ adverseDecision)

def completesPendingInspectionAfterTerm (c : HistoricalContext)
    (termExpired reviewStartedBeforeExpiry qualifyingAdverseDecision : Prop) : Prop :=
  c.applies ∧ termExpired ∧ reviewStartedBeforeExpiry ∧ ¬ qualifyingAdverseDecision

def supervisedConsultationCompliant (c : HistoricalContext)
    (atSecretariat secretariatStaffPresent : Prop) : Prop :=
  c.applies ∧ atSecretariat ∧ secretariatStaffPresent

/-- Section 12. The amended French text names G-1.021, amended S-4.2 and S-5.
The earlier placeholder instead refers to S-4.2 under its former general title and S-5. -/
def employerInstitutionReferenceVersion (c : HistoricalContext)
    (usingLaterFrenchInstitutionReferences : Prop) : Prop :=
  c.applies ∧ (usingLaterFrenchInstitutionReferences ↔ 20241201 ≤ c.date)

def expertReportTimely (c : HistoricalContext) (filedWithSecretaryBeforeHearing : Prop) : Prop :=
  c.applies ∧ filedWithSecretaryBeforeHearing

def writtenObservationsTimely (c : HistoricalContext) (receivedBeforeMeeting : Prop) : Prop :=
  c.applies ∧ receivedBeforeMeeting

inductive RecordingCostAllocation where
  | committeePays | sharedEqually
  deriving DecidableEq

/-- The committee pays when it requests recording. Otherwise the expense of
the requested recording is shared equally. -/
def recordingCostAllocation (committeeRequested : Bool) : RecordingCostAllocation :=
  if committeeRequested then .committeePays else .sharedEqually

/-- Section 1. Five board-appointed members with eight years’ practice and neither board nor disciplinary council membership, including replacements. -/
def committeeCompositionCompliant (c : HistoricalContext)
    (count : Nat) (boardAppointed allEligible : Prop) : Prop :=
  c.applies ∧ (count = 5 ∧ boardAppointed ∧ allEligible)

/-- Section 2. Renewable three-year terms, with early end and pending inspection predicates. -/
def committeeTermYears (c : HistoricalContext)
    (years : Nat) : Prop :=
  c.applies ∧ (years = 3)

/-- Section 3. Board designates secretary and coordinator, with secrecy oath for both and staff. -/
def secretariatAppointmentsCompliant (c : HistoricalContext)
    (boardDesignatedSecretaryAndCoordinator oathTakenByBothAndStaff : Prop) : Prop :=
  c.applies ∧ (boardDesignatedSecretaryAndCoordinator ∧ oathTakenByBothAndStaff)

/-- Section 4. Head office custody and register of dates, addresses, subjects and inspectors. -/
def secretariatCustodyCompliant (c : HistoricalContext)
    (atHeadOffice recordsKeptThere registerIdentifiesDateAddressSubjectAndInspector : Prop) : Prop :=
  c.applies ∧ (atHeadOffice ∧ recordsKeptThere ∧ registerIdentifiesDateAddressSubjectAndInspector)

/-- Section 5. Specified roles have access, with necessity gate for personal information. -/
def committeeRecordsAccessAllowed (c : HistoricalContext)
    (role : RecordAccessRole) (isPersonalInformation necessaryForFunctionOrMandate : Prop) : Prop :=
  c.applies ∧ (role ≠ .other ∧ (isPersonalInformation → necessaryForFunctionOrMandate))

/-- Section 6. Maintain file for each subject, with report, applicable recommendations and related materials. -/
def professionalFileCompliant (c : HistoricalContext)
    (reportIncluded recommendationsIfAnyIncluded otherMaterialsIncluded current : Prop) : Prop :=
  c.applies ∧ (reportIncluded ∧ recommendationsIfAnyIncluded ∧ otherMaterialsIncluded ∧ current)

/-- Section 7. Own-file access subject to serious harm exception with written third-party consent override. -/
def ownFileInformationAccessible (c : HistoricalContext)
    (ownFile seriousThirdPartyHarm writtenThirdPartyConsent : Prop) : Prop :=
  c.applies ∧ (ownFile ∧ (¬ seriousThirdPartyHarm ∨ writtenThirdPartyConsent))

/-- Section 8. Inspection programs determined by committee with prior board approval. -/
def inspectionProgramsCompliant (c : HistoricalContext)
    (committeeDetermines priorBoardApproval : Prop) : Prop :=
  c.applies ∧ (committeeDetermines ∧ priorBoardApproval)

/-- Section 9. Written notice ten days ahead unless notice may compromise verification or inquiry. -/
def inspectionNoticeCompliant (c : HistoricalContext)
    (daysBefore : Nat) (writtenBySecretary reasonToBelieveNoticeRisksPurpose : Prop) : Prop :=
  c.applies ∧ (reasonToBelieveNoticeRisksPurpose ∨ (10 ≤ daysBefore ∧ writtenBySecretary))

/-- Section 10. Psychologist unable to receive inspectors alerts secretary on receipt and agrees new date. -/
def reschedulingCompliant (c : HistoricalContext)
    (unableToReceive notifiedSecretaryOnReceipt newDateAgreed : Prop) : Prop :=
  c.applies ∧ (unableToReceive → notifiedSecretaryOnReceipt ∧ newDateAgreed)

/-- Section 11. Notify secretary to set new date and inform psychologist in writing. -/
def replacementNoticeRequired (c : HistoricalContext)
    (foundPsychologistUnableToReadNotice : Prop) : Prop :=
  c.applies ∧ (foundPsychologistUnableToReadNotice)

/-- Section 12. Employer receives copies of notices under ss. 9(1), 10 and 11. Later French employer institutional references differ. -/
def employerNoticeCopyCompliant (c : HistoricalContext)
    (coveredNotice employerApplicable copiedToEmployer : Prop) : Prop :=
  c.applies ∧ ((coveredNotice ∧ employerApplicable) → copiedToEmployer)

/-- Section 13. Immediate report to syndic and warning of possible complaint unless subject complies meanwhile. -/
def refusalResponseRequired (c : HistoricalContext)
    (refuses neglects intentionallyObstructs : Prop) : Prop :=
  c.applies ∧ (refuses ∨ neglects ∨ intentionallyObstructs)

/-- Section 14. Authorized actor may request oath on related statement. -/
def swornStatementMayBeRequested (c : HistoricalContext)
    (authorizedActor relatedStatement : Prop) : Prop :=
  c.applies ∧ (authorizedActor ∧ relatedStatement)

/-- Section 15. Credential on request signed by committee secretary. -/
def credentialPresentationCompliant (c : HistoricalContext)
    (requested committeeSecretarySignedCertificateProduced : Prop) : Prop :=
  c.applies ∧ (requested → committeeSecretarySignedCertificateProduced)

/-- Section 16. Subject must attend and may have person of choice assist. -/
def subjectAttendanceCompliant (c : HistoricalContext)
    (subjectPresent : Prop) : Prop :=
  c.applies ∧ (subjectPresent)

/-- Section 17. Transmit report to committee secretary within thirty days. -/
def inspectionReportTimely (c : HistoricalContext)
    (daysAfterCompletion : Nat) (sentToCommitteeSecretary : Prop) : Prop :=
  c.applies ∧ (daysAfterCompletion ≤ 30 ∧ sentToCommitteeSecretary)

/-- Section 18. Sections 10–17 apply with adaptations when expert joins inquiry. -/
def incorporatedExpertInquiryRule (c : HistoricalContext)
    (sectionNumber : Nat) : Prop :=
  c.applies ∧ (10 ≤ sectionNumber ∧ sectionNumber ≤ 17)

/-- Section 19. Prompt no-recommendation notice, with optional comments on practice. -/
def noRecommendationNoticeCompliant (c : HistoricalContext)
    (promptNoticeAfterReview : Prop) : Prop :=
  c.applies ∧ (promptNoticeAfterReview)

/-- Section 20. Written reasoned recommendation notice, report and opportunity for observations. -/
def recommendationNoticeCompliant (c : HistoricalContext)
    (written reasoned reportAttached opportunityForObservations : Prop) : Prop :=
  c.applies ∧ (written ∧ reasoned ∧ reportAttached ∧ opportunityForObservations)

/-- Section 21. Written request within ten days, with applicable witness details and separate expert report and written comment rules. -/
def attendanceRequestCompliant (c : HistoricalContext)
    (daysAfterReceipt : Nat) (writtenToSecretary witnessDetailsIfApplicable : Prop) : Prop :=
  c.applies ∧ (daysAfterReceipt ≤ 10 ∧ writtenToSecretary ∧ witnessDetailsIfApplicable)

/-- Section 22. Thirty-day notice and default warning. -/
def hearingNoticeCompliant (c : HistoricalContext)
    (daysAhead : Nat) (dateTimePlaceSpecified defaultWarningGiven : Prop) : Prop :=
  c.applies ∧ (30 ≤ daysAhead ∧ dateTimePlaceSpecified ∧ defaultWarningGiven)

/-- Section 23. Psychologist and witnesses swear through commissioner for oaths. -/
def oathReceivedProperly (c : HistoricalContext)
    (throughCommissionerForOaths : Prop) : Prop :=
  c.applies ∧ (throughCommissionerForOaths)

/-- Section 24. Psychologist or witness may be represented by counsel. -/
def mayBeRepresentedByCounsel (c : HistoricalContext)
    (psychologistOrWitness : Prop) : Prop :=
  c.applies ∧ (psychologistOrWitness)

/-- Section 25. Closed hearing unless psychologist requests and committee finds public interest. -/
def publicHearingPermitted (c : HistoricalContext)
    (psychologistRequests committeeFindsPublicInterest : Prop) : Prop :=
  c.applies ∧ (psychologistRequests ∧ committeeFindsPublicInterest)

/-- Section 26. Discretionary postponement to prevent denial of justice, including counsel rights. -/
def adjournmentMayBeGranted (c : HistoricalContext)
    (requested avoidsDenialOfJustice : Prop) : Prop :=
  c.applies ∧ (requested ∧ avoidsDenialOfJustice)

/-- Section 27. May proceed on default if psychologist does not attend as scheduled. -/
def mayProceedByDefault (c : HistoricalContext)
    (psychologistAbsentAtScheduledTimeAndPlace : Prop) : Prop :=
  c.applies ∧ (psychologistAbsentAtScheduledTimeAndPlace)

/-- Section 28. Recording request ten days before hearing, with expenses allocated by requester. -/
def recordingRequestTimely (c : HistoricalContext)
    (daysAhead : Nat) (sentToCommitteeSecretary : Prop) : Prop :=
  c.applies ∧ (10 ≤ daysAhead ∧ sentToCommitteeSecretary)

/-- Section 29. Secretary records minutes and recommendations in special register. -/
def specialRegisterMinutesCompliant (c : HistoricalContext)
    (secretaryEnteredMinutes recordedRecommendationsIfAny : Prop) : Prop :=
  c.applies ∧ (secretaryEnteredMinutes ∧ recordedRecommendationsIfAny)

/-- Section 30. Waiver noted and testimony summarized if waived. -/
def minutesReflectRecordingWaiver (c : HistoricalContext)
    (statesWhetherWaived waived summarizesTestimony : Prop) : Prop :=
  c.applies ∧ (statesWhetherWaived ∧ (waived → summarizesTestimony))

/-- Section 31. Inspecting member may attend but abstains from deliberation. -/
def inspectionMemberParticipationCompliant (c : HistoricalContext)
    (memberConductedReview memberDeliberated : Prop) : Prop :=
  c.applies ∧ (memberConductedReview → ¬ memberDeliberated)

/-- Section 32. Majority recommendation with chair tie-break and prompt transmissions. -/
def recommendationAdoptionCompliant (c : HistoricalContext)
    (present yesVotes noVotes : Nat) (chairBreaksTieFor promptlySentToPsychologist sentToBoardAtFirstMeetingIfApplicable : Prop) : Prop :=
  c.applies ∧ ((present < 2 * yesVotes ∨ (yesVotes = noVotes ∧ chairBreaksTieFor)) ∧ promptlySentToPsychologist ∧ sentToBoardAtFirstMeetingIfApplicable)

/-- Section 33. Replaces D. 1435-92. -/
def replacesPriorInspectionRegulation (c : HistoricalContext) : Prop :=
  c.applies

end QuebecLaw.ProfessionalCode.HistoricalPsychologistInspection
