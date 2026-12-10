namespace QuebecLaw.GuidedLandTransportSafety.RailSafetyRegulation

/-- The bilingual title inventory marks this regulation replaced. Supply independent
    verification that the archived rule governed the event. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 1. Scope of Chapter I. -/
def chapterOneApplies (context : ArchivedContext)
    (operatesOnIndustrialSite branchToNearestRailLine : Prop) : Prop :=
  context.applicableVersionVerified ∧ (operatesOnIndustrialSite ∨ branchToNearestRailLine)

/-- Section 8. The operator issues the qualification certificate. -/
def qualificationCertificateRequirementMet (context : ArchivedContext)
    (holdsOperatorIssuedCertificateForJob : Prop) : Prop :=
  context.applicableVersionVerified ∧ holdsOperatorIssuedCertificateForJob

/-- Section 9. The inputs represent findings about the training and examination,
    without specifying the technical curriculum. -/
def admissionRequirementsMet (context : ArchivedContext)
    (operatorTraining operatorApprenticeship requiredSiteKnowledge passedExam : Prop) : Prop :=
  context.applicableVersionVerified ∧ operatorTraining ∧ operatorApprenticeship ∧
    requiredSiteKnowledge ∧ passedExam

def appointmentAllowedUnderQualificationRule (context : ArchivedContext)
    (qualified apprenticeImmediatelySupervisedByRequiredCertificateHolder : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualified ∨ apprenticeImmediatelySupervisedByRequiredCertificateHolder)

def continuedAssignmentMeetsExamTiming (context : ArchivedContext)
    (lastPassedExamNoMoreThanFiveCalendarYearsAgo : Prop) : Prop :=
  context.applicableVersionVerified ∧ lastPassedExamNoMoreThanFiveCalendarYearsAgo

/-- Section 10. The contents of the document are outside this model. -/
def operatorMustPrepareHandbook (context : ArchivedContext) : Prop :=
  context.applicableVersionVerified

/-- Section 11. Each holder of a safety-essential position receives the current copy. -/
def currentHandbookMustBeProvided (context : ArchivedContext)
    (holdsSafetyEssentialPosition : Prop) : Prop :=
  context.applicableVersionVerified ∧ holdsSafetyEssentialPosition

/-- Section 12. The engineer carries the current handbook while performing duties. -/
def currentHandbookMustBeCarried (context : ArchivedContext)
    (engineerPerformingDuties : Prop) : Prop :=
  context.applicableVersionVerified ∧ engineerPerformingDuties

/-- Section 13 distinguishes the employee's duty from the operator's knowledge. -/
def safetyEssentialWorkProhibited (context : ArchivedContext)
    (performingSafetyEssentialDuties underInfluenceOfCoveredSubstance : Prop) : Prop :=
  context.applicableVersionVerified ∧ performingSafetyEssentialDuties ∧
    underInfluenceOfCoveredSubstance

def operatorCannotKnowinglyAllowWork (context : ArchivedContext)
    (safetyEssentialDuties knowsOfInfluenceOfCoveredSubstance : Prop) : Prop :=
  context.applicableVersionVerified ∧ safetyEssentialDuties ∧
    knowsOfInfluenceOfCoveredSubstance

/-- Section 106. Exception for works required for a shared transit infrastructure
    project covered by an agreement under Transport Act s. 88.10. -/
def worksAnnouncementRequired (context : ArchivedContext)
    (trackWorkRequiresLandAcquisition railwayWorkMayAffectAdjoiningDrainage
      requiredForProjectUnderSection88_10 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (trackWorkRequiresLandAcquisition ∨ railwayWorkMayAffectAdjoiningDrainage) ∧
    ¬ requiredForProjectUnderSection88_10

def worksNoticeMeetsPublicationRequirements (context : ArchivedContext)
    (publishedInDailyAndWeeklyDistributedInTerritory : Prop) (objectionDays : Nat) : Prop :=
  context.applicableVersionVerified ∧ publishedInDailyAndWeeklyDistributedInTerritory ∧
    60 ≤ objectionDays

/-- Section 107. Calendar computation and compliance with the Schedule V form
    and its prescribed units are supplied as facts. -/
def annualTrafficReportComplies (context : ArchivedContext)
    (submittedBeforeMarch1 usesScheduleVForPreviousYearOperations : Prop) : Prop :=
  context.applicableVersionVerified ∧ submittedBeforeMarch1 ∧
    usesScheduleVForPreviousYearOperations

/-- Section 108. Either condition exempts the operator from both steps. -/
def accidentNotificationAndReportExempt (context : ArchivedContext)
    (noEquipmentInvolved happenedInWorkshop : Prop) : Prop :=
  context.applicableVersionVerified ∧ (noEquipmentInvolved ∨ happenedInWorkshop)

end QuebecLaw.GuidedLandTransportSafety.RailSafetyRegulation
