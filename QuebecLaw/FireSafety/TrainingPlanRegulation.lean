namespace QuebecLaw.FireSafety.TrainingPlanRegulation

/-- Verify the applicable regulatory edition and provision. -/
structure Context where
  sectionApplies : Nat → Prop

inductive Certificate
  | pompierI
  | pompierII
  | officierNonUrbain
  | matieresDangereusesSensibilisation
  | matieresDangereusesOperation
  | autosauvetage
  | desincarceration
  | operateurVehiculeElevation
  | operateurAutopompe
  | officierI
  | officierII
  | rechercheCausesEtCirconstances
  deriving DecidableEq

def schoolOfferedCertificate : Certificate → Bool
  | .officierI | .officierII | .rechercheCausesEtCirconstances => false
  | _ => true

structure AdmissionFacts where
  schoolFormSubmitted : Prop
  certifiedPermittedIdentityDocument : Prop
  unemancipatedMinor : Prop
  requiredParentalOrCustodialConsent : Prop
  memberOfFireSafetyService : Prop
  qualifyingHealthCertificate : Prop
  applicableAcademicEvidence : Prop
  class4ADriverLicenceEvidenced : Prop
  statutoryFeesPaid : Prop
  tuitionPaid : Prop

structure PompierPrerequisites where
  modernPompierICompletedOrEquivalent : Prop
  oldPompierICompleted : Prop
  firstNineDVSModulesCompletedBySeptember1_2005 : Prop
  hazardousMaterialsOperationCompleted : Prop
  selfRescueCompleted : Prop

def basicAlternativePrerequisite (p : PompierPrerequisites) : Prop :=
  p.modernPompierICompletedOrEquivalent ∨ p.oldPompierICompleted ∨
    p.firstNineDVSModulesCompletedBySeptember1_2005

inductive ApprovalArea
  | serviceManagement
  | firePrevention
  | emergencyManagement
  | emergencyResponse
  | fireOriginCauseAndCircumstances

inductive EquivalenceDecision
  | full
  | partialRecognition
  | refused
  deriving DecidableEq


/-- Section 1. Twelve listed certificates issued by the school. -/
def certificateCanBeIssuedBySchool (c : Context) (_certificate : Certificate) : Prop :=
  c.sectionApplies 1

/-- Section 2. Chapter II or III training, Chapter IV equivalence alternative, fees and applicable tuition. -/
def certificateConditionsMet (c : Context) (certificate : Certificate) (completedSchoolOffered
    completedSchoolApproved recognizedEquivalent statutoryFeesPaid tuitionApplicable tuitionPaid :
    Prop) : Prop :=
  c.sectionApplies 2 ∧ ((if schoolOfferedCertificate certificate then completedSchoolOffered else
    completedSchoolApproved) ∨ recognizedEquivalent) ∧ statutoryFeesPaid ∧ (tuitionApplicable →
    tuitionPaid)

/-- Section 3. Admission form, identity, minor consent, health certificate, applicable academics, vehicle operator licence, fees and tuition. -/
def schoolAdmissionFormalitiesMet (c : Context) (certificate : Certificate) (facts :
    AdmissionFacts) : Prop :=
  c.sectionApplies 3 ∧ schoolOfferedCertificate certificate = true ∧ facts.schoolFormSubmitted ∧
    facts.certifiedPermittedIdentityDocument ∧ (facts.unemancipatedMinor →
    facts.requiredParentalOrCustodialConsent) ∧ (¬ facts.memberOfFireSafetyService →
    facts.qualifyingHealthCertificate) ∧ facts.applicableAcademicEvidence ∧ ((certificate =
    .operateurVehiculeElevation ∨ certificate = .operateurAutopompe) →
    facts.class4ADriverLicenceEvidenced) ∧ facts.statutoryFeesPaid ∧ facts.tuitionPaid

/-- Section 4. General prescribed purpose of Pompier I. -/
def pompierIProgramPurposeMet (c : Context)
    (verifiedFirefightingAndHazardousMaterialsTrainingPurpose : Prop) : Prop :=
  c.sectionApplies 4 ∧ verifiedFirefightingAndHazardousMaterialsTrainingPurpose

/-- Section 5. 255-hour minimum and verified curriculum. -/
def pompierIProgramMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours : Nat) :
    Prop :=
  c.sectionApplies 5 ∧ requiredSubjectMatterCovered ∧ 255 ≤ hours

/-- Section 6. Up to eight theoretical exams and three practical exams. -/
def pompierIExamCountsMet (c : Context) (theory practical : Nat) : Prop :=
  c.sectionApplies 6 ∧ theory ≤ 8 ∧ practical = 3

/-- Section 7. General prescribed leadership purpose of Pompier II. -/
def pompierIIProgramPurposeMet (c : Context) (verifiedFireSafetyLeadershipPurpose : Prop) : Prop
    :=
  c.sectionApplies 7 ∧ verifiedFireSafetyLeadershipPurpose

/-- Section 8. 120-hour minimum and verified curriculum. -/
def pompierIIProgramMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours : Nat) :
    Prop :=
  c.sectionApplies 8 ∧ requiredSubjectMatterCovered ∧ 120 ≤ hours

/-- Section 9. Three academic pathways, with additional activities for legacy pathways. -/
def pompierIIAcademicAdmissionMet (c : Context) (facts : PompierPrerequisites) : Prop :=
  c.sectionApplies 9 ∧ (facts.modernPompierICompletedOrEquivalent ∨ ((facts.oldPompierICompleted ∨
    facts.firstNineDVSModulesCompletedBySeptember1_2005) ∧
    facts.hazardousMaterialsOperationCompleted ∧ facts.selfRescueCompleted))

/-- Section 10. One theoretical and three practical exams. -/
def pompierIIExamCountsMet (c : Context) (theory practical : Nat) : Prop :=
  c.sectionApplies 10 ∧ theory = 1 ∧ practical = 3

/-- Section 11. General prescribed management purpose. -/
def officierNonUrbainProgramPurposeMet (c : Context) (verifiedFireSafetyManagementPurpose : Prop)
    : Prop :=
  c.sectionApplies 11 ∧ verifiedFireSafetyManagementPurpose

/-- Section 12. 90-hour minimum and verified curriculum. -/
def officierNonUrbainProgramMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours
    : Nat) : Prop :=
  c.sectionApplies 12 ∧ requiredSubjectMatterCovered ∧ 90 ≤ hours

/-- Section 13. Three academic pathways and extra hazardous-material activity for legacy pathways. -/
def officierNonUrbainAcademicAdmissionMet (c : Context) (facts : PompierPrerequisites) : Prop :=
  c.sectionApplies 13 ∧ (facts.modernPompierICompletedOrEquivalent ∨ ((facts.oldPompierICompleted
    ∨ facts.firstNineDVSModulesCompletedBySeptember1_2005) ∧
    facts.hazardousMaterialsOperationCompleted))

/-- Section 14. One theoretical and one practical exam. -/
def officierNonUrbainExamCountsMet (c : Context) (theory practical : Nat) : Prop :=
  c.sectionApplies 14 ∧ theory = 1 ∧ practical = 1

/-- Section 15. General prescribed awareness training purpose. -/
def hazardousMaterialsAwarenessPurposeMet (c : Context) (verifiedAwarenessTrainingPurpose : Prop)
    : Prop :=
  c.sectionApplies 15 ∧ verifiedAwarenessTrainingPurpose

/-- Section 16. Ten-hour minimum and verified curriculum. -/
def hazardousMaterialsAwarenessMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop)
    (hours : Nat) : Prop :=
  c.sectionApplies 16 ∧ requiredSubjectMatterCovered ∧ 10 ≤ hours

/-- Section 17. One theoretical exam. -/
def hazardousMaterialsAwarenessExamCountMet (c : Context) (theory : Nat) : Prop :=
  c.sectionApplies 17 ∧ theory = 1

/-- Section 18. General prescribed responder training purpose. -/
def hazardousMaterialsOperationPurposeMet (c : Context) (verifiedOperationalTrainingPurpose :
    Prop) : Prop :=
  c.sectionApplies 18 ∧ verifiedOperationalTrainingPurpose

/-- Section 19. 30-hour minimum and verified curriculum. -/
def hazardousMaterialsOperationMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop)
    (hours : Nat) : Prop :=
  c.sectionApplies 19 ∧ requiredSubjectMatterCovered ∧ 30 ≤ hours

/-- Section 20. Awareness activity or equivalent prerequisite. -/
def hazardousMaterialsOperationAcademicAdmissionMet (c : Context)
    (awarenessActivityCompletedOrEquivalent : Prop) : Prop :=
  c.sectionApplies 20 ∧ awarenessActivityCompletedOrEquivalent

/-- Section 21. One theoretical and one practical exam. -/
def hazardousMaterialsOperationExamCountsMet (c : Context) (theory practical : Nat) : Prop :=
  c.sectionApplies 21 ∧ theory = 1 ∧ practical = 1

/-- Section 22. General prescribed self-rescue purpose. -/
def selfRescuePurposeMet (c : Context) (verifiedSelfRescueTrainingPurpose : Prop) : Prop :=
  c.sectionApplies 22 ∧ verifiedSelfRescueTrainingPurpose

/-- Section 23. Eight-hour minimum and verified curriculum. -/
def selfRescueMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours : Nat) : Prop
    :=
  c.sectionApplies 23 ∧ requiredSubjectMatterCovered ∧ 8 ≤ hours

/-- Section 24. One practical exam. -/
def selfRescueExamCountMet (c : Context) (practical : Nat) : Prop :=
  c.sectionApplies 24 ∧ practical = 1

/-- Section 25. General prescribed vehicle-extrication purpose. -/
def extricationPurposeMet (c : Context) (verifiedExtricationTrainingPurpose : Prop) : Prop :=
  c.sectionApplies 25 ∧ verifiedExtricationTrainingPurpose

/-- Section 26. 30-hour minimum and verified curriculum. -/
def extricationMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours : Nat) : Prop
    :=
  c.sectionApplies 26 ∧ requiredSubjectMatterCovered ∧ 30 ≤ hours

/-- Section 27. Three alternative academic prerequisites. -/
def extricationAcademicAdmissionMet (c : Context) (facts : PompierPrerequisites) : Prop :=
  c.sectionApplies 27 ∧ basicAlternativePrerequisite facts

/-- Section 28. One practical exam. -/
def extricationExamCountMet (c : Context) (practical : Nat) : Prop :=
  c.sectionApplies 28 ∧ practical = 1

/-- Section 29. General prescribed vehicle operator training purpose. -/
def aerialVehicleTrainingPurposeMet (c : Context) (verifiedAerialVehicleTrainingPurpose : Prop) :
    Prop :=
  c.sectionApplies 29 ∧ verifiedAerialVehicleTrainingPurpose

/-- Section 30. 30-hour minimum and verified curriculum. -/
def aerialVehicleTrainingMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours :
    Nat) : Prop :=
  c.sectionApplies 30 ∧ requiredSubjectMatterCovered ∧ 30 ≤ hours

/-- Section 31. Three alternative academic prerequisites. -/
def aerialVehicleAcademicAdmissionMet (c : Context) (facts : PompierPrerequisites) : Prop :=
  c.sectionApplies 31 ∧ basicAlternativePrerequisite facts

/-- Section 32. One practical exam. -/
def aerialVehicleExamCountMet (c : Context) (practical : Nat) : Prop :=
  c.sectionApplies 32 ∧ practical = 1

/-- Section 33. General prescribed pumper operator training purpose. -/
def pumperTrainingPurposeMet (c : Context) (verifiedPumpTrainingPurpose : Prop) : Prop :=
  c.sectionApplies 33 ∧ verifiedPumpTrainingPurpose

/-- Section 34. 30-hour minimum and verified curriculum. -/
def pumperTrainingMinimumMet (c : Context) (requiredSubjectMatterCovered : Prop) (hours : Nat) :
    Prop :=
  c.sectionApplies 34 ∧ requiredSubjectMatterCovered ∧ 30 ≤ hours

/-- Section 35. Modern Pompier I or equivalence, or old Pompier I. -/
def pumperAcademicAdmissionMet (c : Context) (facts : PompierPrerequisites) : Prop :=
  c.sectionApplies 35 ∧ (facts.modernPompierICompletedOrEquivalent ∨ facts.oldPompierICompleted)

/-- Section 36. One practical exam. -/
def pumperExamCountMet (c : Context) (practical : Nat) : Prop :=
  c.sectionApplies 36 ∧ practical = 1

/-- Section 37. Per-exam passing marks, self-rescue exception and review deadlines. -/
def schoolCoursePassingRequirementsMet (c : Context) (certificate : Certificate)
    (prescribedExamSetVerified allSelfRescueSkillsPerformedSuccessfully : Prop) (theoryMarks
    practicalMarks : List Nat) : Prop :=
  c.sectionApplies 37 ∧ schoolOfferedCertificate certificate = true ∧ prescribedExamSetVerified ∧
    (if certificate = .autosauvetage then allSelfRescueSkillsPerformedSuccessfully else (∀ mark ∈
    theoryMarks, 60 ≤ mark) ∧ (∀ mark ∈ practicalMarks, 80 ≤ mark))

/-- Section 38. School approval power across five listed areas. -/
def schoolMayApproveTrainingArea (c : Context) (_area : ApprovalArea) (fireSafetyProgramOrActivity
    : Prop) : Prop :=
  c.sectionApplies 38 ∧ fireSafetyProgramOrActivity

/-- Section 39. Required consideration of approval factors. -/
def schoolApprovalFactorsConsidered (c : Context) (verifiedStatutoryApprovalFactors : Prop) : Prop
    :=
  c.sectionApplies 39 ∧ verifiedStatutoryApprovalFactors

/-- Section 40. Additional approval factors for an internship. -/
def internshipApprovalFactorsConsidered (c : Context) (internshipIncluded
    lengthSettingAndTeachingSupportConsidered : Prop) : Prop :=
  c.sectionApplies 40 ∧ (internshipIncluded → lengthSettingAndTeachingSupportConsidered)

/-- Section 41. Approval form, fees, training plan and required information. -/
def approvalApplicationFormalitiesMet (c : Context) (schoolForm applicationFeesPaid
    trainingPlanAndRequiredInformationProvided : Prop) : Prop :=
  c.sectionApplies 41 ∧ schoolForm ∧ applicationFeesPaid ∧
    trainingPlanAndRequiredInformationProvided

/-- Section 42. Written approval decision notice within 120 days. -/
def approvalDecisionNotificationTimely (c : Context) (writtenDecisionNotified : Prop)
    (daysAfterApplicationReceipt : Nat) : Prop :=
  c.sectionApplies 42 ∧ writtenDecisionNotified ∧ daysAfterApplicationReceipt ≤ 120

/-- Section 43. Review request and decision deadlines, finality and new-application waiting rule. -/
def approvalRefusalReviewTimely (c : Context) (writtenReviewWithFeesAfterRefusal : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies 43 ∧ writtenReviewWithFeesAfterRefusal ∧ daysFromApplicableTrigger ≤ 30

/-- Section 44. Four-year approval or shorter when advisable. -/
def approvalDurationComplies (c : Context) (schoolDeemsShorterAdvisable : Prop) (months : Nat) :
    Prop :=
  c.sectionApplies 44 ∧ (months = 48 ∨ (0 < months ∧ months < 48 ∧ schoolDeemsShorterAdvisable))

/-- Section 45. Holder cannot assign or transfer approval. -/
def approvalAssignmentOrTransferProhibited (c : Context) (approvalHolder
    assignsOrTransfersApproval : Prop) : Prop :=
  c.sectionApplies 45 ∧ approvalHolder ∧ assignsOrTransfersApproval

/-- Section 46. Two grounds for suspension or rescission and written observation opportunity. -/
def schoolMaySuspendOrRescindApproval (c : Context) (erroneousOrFalseInformation
    significantChangeNecessity writtenObservationsOpportunity : Prop) : Prop :=
  c.sectionApplies 46 ∧ (erroneousOrFalseInformation ∨ significantChangeNecessity) ∧
    writtenObservationsOpportunity

/-- Section 47. Written notice of decision to holder. -/
def suspensionOrRescissionNoticeMet (c : Context) (writtenDecisionNoticeToApprovalHolder : Prop) :
    Prop :=
  c.sectionApplies 47 ∧ writtenDecisionNoticeToApprovalHolder

/-- Section 48. Written review request and response periods, and finality. -/
def suspensionOrRescissionReviewTimely (c : Context) (writtenReviewWithFeesAfterDecision : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies 48 ∧ writtenReviewWithFeesAfterDecision ∧ daysFromApplicableTrigger ≤ 30

/-- Section 49. Equivalence based on same skills and relevant training or experience. -/
def equivalenceMayBeGranted (c : Context) (verifiedSameSkillsAcquiredThroughSchoolingOrWork
    requiredFactorsConsidered : Prop) : Prop :=
  c.sectionApplies 49 ∧ verifiedSameSkillsAcquiredThroughSchoolingOrWork ∧
    requiredFactorsConsidered

/-- Section 50. Application form, fees and supporting equivalence documents. -/
def equivalenceApplicationFormalitiesMet (c : Context) (schoolForm applicationFeesPaid
    certificatesAndFullAcademicRecord relevantWorkEvidenceIfApplicable otherRequestedInformation :
    Prop) : Prop :=
  c.sectionApplies 50 ∧ schoolForm ∧ applicationFeesPaid ∧ certificatesAndFullAcademicRecord ∧
    relevantWorkEvidenceIfApplicable ∧ otherRequestedInformation

/-- Section 51. School committee evaluates and recommends. -/
def equivalenceCommitteeProcedureMet (c : Context) (schoolFormedCommittee
    applicationStudiedAndRecommendationMade : Prop) : Prop :=
  c.sectionApplies 51 ∧ schoolFormedCommittee ∧ applicationStudiedAndRecommendationMade

/-- Section 52. Full, partial or refused equivalence following recommendation. -/
def equivalenceDecisionAvailable (c : Context) (_decision : EquivalenceDecision)
    (committeeRecommendationReceived : Prop) : Prop :=
  c.sectionApplies 52 ∧ committeeRecommendationReceived

/-- Section 53. Written decision and partial-recognition particulars within 90 days. -/
def equivalenceDecisionNoticeTimely (c : Context) (writtenDecisionNotified partialRecognition
    requiredTrainingAndTimeNotified : Prop) (daysAfterApplicationReceipt : Nat) : Prop :=
  c.sectionApplies 53 ∧ writtenDecisionNotified ∧ (partialRecognition →
    requiredTrainingAndTimeNotified) ∧ daysAfterApplicationReceipt ≤ 90

/-- Section 54. Review of partial or refused equivalence, with separate decision deadline and finality. -/
def equivalenceReviewRequestTimely (c : Context) (decision : EquivalenceDecision)
    (writtenReviewWithFees : Prop) (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies 54 ∧ decision ≠ .full ∧ writtenReviewWithFees ∧ daysFromApplicableTrigger ≤ 30

/-- Section 37. Independently verify the applicable result notification or receipt date. -/
def examinationReviewApplicationTimely (c : Context)
    (failedExam writtenRequestWithStatutoryFees : Prop) (daysFromApplicableTrigger : Nat) : Prop :=
  c.sectionApplies 37 ∧ failedExam ∧ writtenRequestWithStatutoryFees ∧
    daysFromApplicableTrigger ≤ 60

inductive ReviewKind
  | examination
  | approvalRefusal
  | suspensionOrRescission
  | equivalence

private def reviewSection : ReviewKind → Nat
  | .examination => 37
  | .approvalRefusal => 43
  | .suspensionOrRescission => 48
  | .equivalence => 54

/-- The review decision is final and must be communicated within 30 days of receipt. -/
def reviewDecisionMeetsRequirements (c : Context) (kind : ReviewKind)
    (decisionCommunicatedToRequiredRecipient : Prop) (daysFromReviewRequestReceipt : Nat) : Prop :=
  c.sectionApplies (reviewSection kind) ∧ decisionCommunicatedToRequiredRecipient ∧
    daysFromReviewRequestReceipt ≤ 30

/-- Section 43. Verify calendar years prospectively from the refusal decision. -/
def renewedApprovalApplicationAllowed (c : Context)
    (earlierApprovalRefused newFactsCouldChangeDecision : Prop) (elapsedYears : Nat) : Prop :=
  c.sectionApplies 43 ∧ earlierApprovalRefused ∧
    (3 ≤ elapsedYears ∨ newFactsCouldChangeDecision)

end QuebecLaw.FireSafety.TrainingPlanRegulation
