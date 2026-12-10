namespace QuebecLaw.LandSurveyors.ContinuingEducation

/-- A-23, r. 8, s. 1. Framework purpose and illustrative objectives. -/
def trainingFrameworkPurposeCovered (orderDefinesFramework forAllMembersOrClass
    developsProfessionalKnowledgeAndSkills addressesGeneralInspectionOrDisciplineGaps : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (orderDefinesFramework ∧ forAllMembersOrClass ∧
    (developsProfessionalKnowledgeAndSkills ∨ addressesGeneralInspectionOrDisciplineGaps))

/-- A-23, r. 8, s. 2. 36-hour quota in three years for training directly related to professional
    practice. -/
def referencePeriodTrainingQuotaMet (creditedHours : Nat) (threeYearReferencePeriod
    directlyRelatedToProfessionalPractice : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (threeYearReferencePeriod ∧
    directlyRelatedToProfessionalPractice ∧ 36 ≤ creditedHours)

/-- A-23, r. 8, s. 3. Eligibility and exclusion of mandatory remedial training. -/
def recognizedActivityEligibleForCredit (relatedToPractice recognizedByOrder
    orderedRemedialCourseOrPlacementUnderC26Section55 : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (relatedToPractice ∧ recognizedByOrder ∧ ¬
    orderedRemedialCourseOrPlacementUnderC26Section55)

/-- A-23, r. 8, s. 4. Required skill and knowledge aims. -/
def trainingActivityHasRequiredDevelopmentPurpose
    (developsProfessionalLegalTechnologicalAndEthicalKnowledgeAndSkills : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (developsProfessionalLegalTechnologicalAndEthicalKnowledgeAndSkills)

/-- A-23, r. 8, s. 5. Board designation scope. -/
def boardMayDesignateMandatoryTraining (boardDeterminesNeed requiredForAllMembersOrSpecifiedMembers
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardDeterminesNeed ∧ requiredForAllMembersOrSpecifiedMembers)

/-- A-23, r. 8, s. 6. Choice of an unlisted activity. -/
def unlistedTrainingMayBeChosen (chosenActivityAbsentFromBoardList : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (chosenActivityAbsentFromBoardList)

/-- A-23, r. 8, s. 7. Written application at least 60 days before the activity. -/
def advanceRecognitionApplicationComplies (daysBeforeStart : Nat) (unlistedActivity
    writtenApplicationSentToSecretary : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (unlistedActivity ∧ writtenApplicationSentToSecretary ∧ 60 ≤
    daysBeforeStart)

/-- A-23, r. 8, s. 8. Retrospective application timing, contents and attachments. -/
def completedActivityRecognitionApplicationComplies (unlistedActivity completedDuringPreviousYear
    sentToSecretaryByApril30 includesDescriptionDurationAndProviderDetails registrationConfirmed
    attachedApplicableParticipationAchievementOrGradeRecord : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (unlistedActivity ∧ completedDuringPreviousYear ∧
    sentToSecretaryByApril30 ∧ includesDescriptionDurationAndProviderDetails ∧
    registrationConfirmed ∧ attachedApplicableParticipationAchievementOrGradeRecord)

/-- A-23, r. 8, s. 9. Decision and delivery deadlines, prior refusal safeguards and consideration
    of section 6 criteria. -/
def recognitionDecisionProcedureComplies (daysFromReceiptToDecision daysFromDecisionToTransmission
    : Nat) (recognitionCriteriaConsidered intendedRefusal
    writtenNoticeAnd15DayWrittenSubmissionRight registeredMailDecision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (recognitionCriteriaConsidered ∧ daysFromReceiptToDecision ≤ 60
    ∧ (intendedRefusal → writtenNoticeAnd15DayWrittenSubmissionRight) ∧ registeredMailDecision ∧
    daysFromDecisionToTransmission ≤ 15)

/-- A-23, r. 8, s. 10. No surplus transfer across reference periods. -/
def excessHoursCarryoverProhibited (excessHoursFromAnotherReferencePeriod : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (excessHoursFromAnotherReferencePeriod)

/-- A-23, r. 8, s. 11. Impossibility, recent enrolment and retirement. -/
def trainingExemptionGround (impossibilityDemonstrated excludedDisciplinaryBasis
    enrolledLessThanYearBeforeEnd noOtherEnrollmentInPeriod retired : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((impossibilityDemonstrated ∧ ¬ excludedDisciplinaryBasis) ∨
    (enrolledLessThanYearBeforeEnd ∧ noOtherEnrollmentInPeriod) ∨ retired)

/-- A-23, r. 8, s. 12. Written application, reasons and documentary support. -/
def exemptionApplicationComplies (writtenSubmittedToSecretary statesReasons
    submitsSupportingDocuments : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (writtenSubmittedToSecretary ∧ statesReasons ∧
    submitsSupportingDocuments)

/-- A-23, r. 8, s. 13. First meeting deadline and refusal safeguards. -/
def exemptionDecisionProcedureComplies (daysFromDecisionToTransmission : Nat)
    (decidedAtFirstMeetingAfterApplication intendedRefusal
    writtenNoticeAnd15DayWrittenSubmissionRight registeredMailDecision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (decidedAtFirstMeetingAfterApplication ∧ (intendedRefusal →
    writtenNoticeAnd15DayWrittenSubmissionRight) ∧ registeredMailDecision ∧
    daysFromDecisionToTransmission ≤ 15)

/-- A-23, r. 8, s. 14. Record completion, declaration and three-year retention. -/
def trainingRecordDutyComplies (daysAfterPeriodEnd : Nat) (attestedHoursOrApplicableExemption
    keptSupportingDocumentsThroughThreeYears : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (daysAfterPeriodEnd ≤ 30 ∧ attestedHoursOrApplicableExemption ∧
    keptSupportingDocumentsThroughThreeYears)

/-- A-23, r. 8, s. 15. Grounds and mandatory notice contents, sender and mode. -/
def initialDefaultNoticeComplies (failureToProduceRequiredDeclarationOrDocuments insufficientHours
    trainingNotRecognized secretarySentRegisteredMail
    statesUnfulfilledDutiesCureDeadlineAndRiskOfSanction : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((failureToProduceRequiredDeclarationOrDocuments ∨
    insufficientHours ∨ trainingNotRecognized) ∧ secretarySentRegisteredMail ∧
    statesUnfulfilledDutiesCureDeadlineAndRiskOfSanction)

/-- A-23, r. 8, s. 16. Registered final notice following missed initial deadline. -/
def finalDefaultNoticeDutyComplies (missedCureDeadlineInInitialNotice
    executiveCommitteeSentFinalNoticeByRegisteredMail : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (missedCureDeadlineInInitialNotice →
    executiveCommitteeSentFinalNoticeByRegisteredMail)

/-- A-23, r. 8, s. 17. Board strikes off after 180 days from receipt of final notice if unresolved.
    -/
def unremediedDefaultTriggersStrikingOff (receivedFinalNotice curePeriodOf180DaysExpired
    defaultStillUnremedied : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (receivedFinalNotice ∧ curePeriodOf180DaysExpired ∧
    defaultStillUnremedied)

/-- A-23, r. 8, s. 18. Continues until both proof to secretary and Board lifting. -/
def strikingOffRemainsInForce (struckOff proofOfCureSuppliedToSecretary boardLiftedSanction : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (struckOff ∧ ¬ (proofOfCureSuppliedToSecretary ∧
    boardLiftedSanction))

end QuebecLaw.LandSurveyors.ContinuingEducation
