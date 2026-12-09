/-! Partial models for C-26, r. 100.3. -/

namespace QuebecLaw.ProfessionalCode.HistoricalDietitianInspection

structure HistoricalContext where
  date : Nat
  versionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20230622 ≤ c.date ∧ c.date < 20261102 ∧ c.versionApplies

def committeeMemberHoldsOver (c : HistoricalContext) (termExpired replaced reappointed : Prop) :
    Prop := c.applies ∧ termExpired ∧ ¬ replaced ∧ ¬ reappointed

def inspectionMandateEnds (c : HistoricalContext)
    (restrictiveDecisionNotified imposedTrainingNotified convictionNotified : Prop) : Prop :=
  c.applies ∧ (restrictiveDecisionNotified ∨ imposedTrainingNotified ∨ convictionNotified)

def inspectionRoleSuspended (c : HistoricalContext)
    (syndicComplaintFiled decisionFinal competencyNotice inspectionComplete : Prop) : Prop :=
  c.applies ∧ ((syndicComplaintFiled ∧ ¬ decisionFinal) ∨
    (competencyNotice ∧ ¬ inspectionComplete))

inductive AdditionalObligation where
  | improveProfessionalPracticeOrRecords | completeTutoringOrMentoring
  | participateInTrainingEventsWithAssessment | completeDirectedReadings
  deriving DecidableEq

def mayRecommendAdditionalObligation (c : HistoricalContext) (_ : AdditionalObligation) :
    Prop := c.applies

def committeeDecisionEffective (c : HistoricalContext) (receivedByDietitian : Prop) : Prop :=
  c.applies ∧ receivedByDietitian

/-- Five eligible committee members. -/
def committeeComposition (c : HistoricalContext) (members : Nat) (eachOnRollAtLeastFiveYears noneOnBoard : Prop) : Prop :=
  c.applies ∧ members = 5 ∧ eachOnRollAtLeastFiveYears ∧ noneOnBoard

/-- Alternate chair drawn from committee, secretary outside both bodies. -/
def committeeAppointments (c : HistoricalContext) (substituteFromCommittee secretaryOutsideCommitteeAndBoard : Prop) : Prop :=
  c.applies ∧ substituteFromCommittee ∧ secretaryOutsideCommitteeAndBoard

/-- Renewable four-year terms with holdover, termination and suspension. -/
def regularTermYears (c : HistoricalContext) (years : Nat) : Prop :=
  c.applies ∧ years = 4

/-- Remote vote by email or chair-approved way. -/
def remoteCommitteeVote (c : HistoricalContext) (email chairApprovedAlternate : Prop) : Prop :=
  c.applies ∧ (email ∨ chairApprovedAlternate)

/-- Secretariat and files at head office. -/
def committeeRecordsKept (c : HistoricalContext) (atHeadOffice allMaterialsKeptThere : Prop) : Prop :=
  c.applies ∧ atHeadOffice ∧ allMaterialsKeptThere

/-- Director appointed by board, appoints experts and designates inspectors under criteria. -/
def inspectionDirectorAppointed (c : HistoricalContext) (appointedByBoard criteriaApplied expertsAppointedByDirector : Prop) : Prop :=
  c.applies ∧ appointedByBoard ∧ criteriaApplied ∧ expertsAppointedByDirector

/-- Consultation right and preconsultation or copy redaction. -/
def inspectionFileConsultationCompliant (c : HistoricalContext) (subjectMayConsult identitiesRedacted fileCompleteAndCurrent : Prop) : Prop :=
  c.applies ∧ subjectMayConsult ∧ identitiesRedacted ∧ fileCompleteAndCurrent

/-- Annual program requires prior approval and public access. -/
def annualInspectionProgramCompliant (c : HistoricalContext) (directorDetermined boardPreviouslyApproved publiclyAvailableAnnually : Prop) : Prop :=
  c.applies ∧ directorDetermined ∧ boardPreviouslyApproved ∧ publiclyAvailableAnnually

/-- Notice precedes questionnaires and 21-day response window. -/
def inspectionQuestionnaireTimely (c : HistoricalContext) (daysFromDispatch : Nat) (noticeFirst completeWithRequiredDocuments : Prop) : Prop :=
  c.applies ∧ daysFromDispatch ≤ 21 ∧ noticeFirst ∧ completeWithRequiredDocuments

/-- Seven-day notice exception where notice threatens inspection. -/
def inspectionMeetingMayProceed (c : HistoricalContext) (noticeRisksPurpose contentsCompliant : Prop) (daysNotice : Nat) : Prop :=
  c.applies ∧ (noticeRisksPurpose ∨ (7 ≤ daysNotice ∧ contentsCompliant))

/-- Dietitian must attend at specified time and place. -/
def dietitianAttendanceCompliant (c : HistoricalContext) (presentAtRequiredTimeAndPlace : Prop) : Prop :=
  c.applies ∧ presentAtRequiredTimeAndPlace

/-- Serious inability triggers prompt notification and agreement on new date or time. -/
def inspectionReschedulingCompliant (c : HistoricalContext) (seriousReason preventsAttendanceOrDelivery timelyNotice newTimeAgreed : Prop) : Prop :=
  c.applies ∧ ((seriousReason ∧ preventsAttendanceOrDelivery) → timelyNotice ∧ newTimeAgreed)

/-- Proof of role on request, signed by director. -/
def inspectionCredentialCompliant (c : HistoricalContext) (requested signedCertificateShown : Prop) : Prop :=
  c.applies ∧ (requested → signedCertificateShown)

/-- Authorize review or free copies regardless of medium or third-party custody. -/
def professionalRecordsAuthorizationCompliant (c : HistoricalContext) (authorizedReviewOrFreeCopyOfRecords : Prop) : Prop :=
  c.applies ∧ authorizedReviewOrFreeCopyOfRecords

/-- Submit findings and conclusions to director within 30 days. -/
def inspectionReportTimely (c : HistoricalContext) (daysToSubmit : Nat) (sentToDirector containsFindingsAndConclusions : Prop) : Prop :=
  c.applies ∧ daysToSubmit ≤ 30 ∧ sentToDirector ∧ containsFindingsAndConclusions

/-- Sections 9–15 apply with adaptations, no prior ordinary inspection requisite. -/
def competencyInspectionIncorporates (c : HistoricalContext) (sectionNumber : Nat) : Prop :=
  c.applies ∧ 9 ≤ sectionNumber ∧ sectionNumber ≤ 15

/-- State reasons and attach report if following a program inspection. -/
def competencyInspectionNoticeCompliant (c : HistoricalContext) (programInspectionPreceded includesReasons reportAttached : Prop) : Prop :=
  c.applies ∧ includesReasons ∧ (programInspectionPreceded → reportAttached)

/-- 30-day notice and report when no recommendation, written committee report on request. -/
def noRecommendationNoticeCompliant (c : HistoricalContext) (days : Nat) (noMeasuresRecommended writingsToDietitian committeeRequested writtenConclusionsToCommittee : Prop) : Prop :=
  c.applies ∧ days ≤ 30 ∧ noMeasuresRecommended ∧ writingsToDietitian ∧ (committeeRequested → writtenConclusionsToCommittee)

/-- Ten days for written observations at recommendation stage. -/
def directorObservationsTimely (c : HistoricalContext) (daysSinceReceipt : Nat) : Prop :=
  c.applies ∧ daysSinceReceipt ≤ 10

/-- Notice and supporting documents to committee secretary. -/
def recommendedMeasuresReferralCompliant (c : HistoricalContext) (noticeToSecretary reportAttached reasonedRecommendationsAttached : Prop) : Prop :=
  c.applies ∧ noticeToSecretary ∧ reportAttached ∧ reasonedRecommendationsAttached

/-- Committee notice includes hearing option and 10-day written window. -/
def committeeHearingNoticeCompliant (c : HistoricalContext) (hearingRight writtenOption meetingDetails : Prop) (days : Nat) : Prop :=
  c.applies ∧ hearingRight ∧ writtenOption ∧ meetingDetails ∧ days = 10

/-- Reasoned majority determination within 30 days and prompt notice. -/
def committeeDecisionCompliant (c : HistoricalContext) (days present votes : Nat) (reasoned reviewed heardIfApplicable notifiedWithoutDelay : Prop) : Prop :=
  c.applies ∧ days ≤ 30 ∧ present < 2 * votes ∧ reasoned ∧ reviewed ∧ heardIfApplicable ∧ notifiedWithoutDelay

/-- Replaces r. 98. -/
def replacesCommitteeRegulation98 (c : HistoricalContext) : Prop :=
  c.applies

/-- Pending r. 98 inspection continues under new rules. -/
def pendingInspectionContinues (c : HistoricalContext) (begunUnderRegulation98 : Prop) : Prop :=
  c.applies ∧ begunUnderRegulation98

end QuebecLaw.ProfessionalCode.HistoricalDietitianInspection
