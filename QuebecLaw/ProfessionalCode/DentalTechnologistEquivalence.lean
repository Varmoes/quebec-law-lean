namespace QuebecLaw.ProfessionalCode.DentalTechnologistEquivalence

/-- Section 1. The access diploma and the two paths to equivalence are distinct. -/
inductive EquivalenceKind where
  | diploma | training
  deriving DecidableEq

def accessDiplomaRecognized (diplomaDesignatedUnderSection12_0_1_1 : Prop) : Prop :=
  diplomaDesignatedUnderSection12_0_1_1

/-- Section 2. No internship hours count toward individual subject floors. -/
structure TrainingHours where
  totalSpecific : Nat
  anatomyAndPhysiology : Nat
  materialsScience : Nat
  removableProstheses : Nat
  fixedProstheses : Nat
  orthodonticAndSpecialized : Nat

def diplomaHoursMeetThresholds (hours : TrainingHours) : Prop :=
  2115 ≤ hours.totalSpecific ∧ 120 ≤ hours.anatomyAndPhysiology ∧
    105 ≤ hours.materialsScience ∧ 700 ≤ hours.removableProstheses ∧
    700 ≤ hours.fixedProstheses ∧ 150 ≤ hours.orthodonticAndSpecialized

def diplomaEquivalenceAvailable (outsideQuebec collegeEquivalentLevel hoursMeetThresholds
    outdatedDiplomaException : Prop) : Prop :=
  outsideQuebec ∧ collegeEquivalentLevel ∧ hoursMeetThresholds ∧ ¬ outdatedDiplomaException

/-- Sections 3–4. A diploma at least five years old is subject to an
exception only if its competency content no longer corresponds. -/
def outdatedDiplomaRouteApplies (diplomaAtLeastFiveYearsOld skillsNoLongerCorrespond : Prop) : Prop :=
  diplomaAtLeastFiveYearsOld ∧ skillsNoLongerCorrespond

def trainingEquivalenceAvailable (equivalentCompetenceDemonstrated : Prop) : Prop :=
  equivalentCompetenceDemonstrated

/-- Sections 5–7. Application, translations and independent committee. -/
def equivalenceApplicationComplies (orderForm prescribedFees relevantMaterials : Prop) : Prop :=
  orderForm ∧ prescribedFees ∧ relevantMaterials

def acceptedDocumentLanguage (originalInFrench originalInEnglish appropriatelyCertifiedFrenchTranslation
    appropriatelyCertifiedEnglishTranslation : Prop) : Prop :=
  originalInFrench ∨ originalInEnglish ∨ appropriatelyCertifiedFrenchTranslation ∨
    appropriatelyCertifiedEnglishTranslation

def committeeMemberEligible (onBoardOfDirectors : Prop) : Prop := ¬ onBoardOfDirectors

def internationalComparativeAssessmentMayBeRequired (diplomaObtainedOutsideCanada competentAgency :
    Prop) : Prop :=
  diplomaObtainedOutsideCanada ∧ competentAgency

/-- Sections 8–11. Dates are calendar ordinals. -/
def withinDaysAfter (startDay eventDay limit : Nat) : Prop :=
  startDay ≤ eventDay ∧ eventDay ≤ startDay + limit

def firstDecisionAndWrittenNoticeTimely (receivedDay decisionDay notificationDay : Nat) : Prop :=
  withinDaysAfter receivedDay decisionDay 90 ∧ withinDaysAfter decisionDay notificationDay 15

def partialRecognitionComplies (shortfallsIdentified requiredActivitiesAndDeadlineSpecified : Prop) : Prop :=
  shortfallsIdentified ∧ requiredActivitiesAndDeadlineSpecified

def mayReconsider (newCompetencyFacts : Prop) : Prop := newCompetencyFacts

def reconsiderationOrExtensionNoticeTimely (receivedDay noticeDay : Nat) : Prop :=
  withinDaysAfter receivedDay noticeDay 30

def reviewRequestComplies (writtenToSecretary briefReasons : Prop)
    (receiptDay requestDay : Nat) : Prop :=
  writtenToSecretary ∧ briefReasons ∧ withinDaysAfter receiptDay requestDay 30

def reviewProcedureTimely (noticeDay meetingDay receiptDay decisionDay transmissionDay : Nat) : Prop :=
  noticeDay + 10 ≤ meetingDay ∧ withinDaysAfter receiptDay decisionDay 60 ∧
    withinDaysAfter decisionDay transmissionDay 30

def oralObservationNoticeTimely (noticeDay meetingDay : Nat) : Prop :=
  noticeDay + 5 ≤ meetingDay

/-- Sections 12–13. The transition date uses YYYYMMDD. -/
def priorRegulationApplies (orderReceivedDate : Nat) : Prop := orderReceivedDate < 20230921
def replacedRegulation : String := "C-26, r. 231"

end QuebecLaw.ProfessionalCode.DentalTechnologistEquivalence
