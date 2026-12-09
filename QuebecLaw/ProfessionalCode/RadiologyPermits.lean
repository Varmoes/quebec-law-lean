namespace QuebecLaw.ProfessionalCode.RadiologyPermits

inductive ProfessionalOrder where
  | chiropractors
  | podiatrists
  | other
  deriving DecidableEq, Repr

/-- Section 1 identifies the professional orders covered by the regulation. -/
def coveredOrder : ProfessionalOrder → Bool
  | .chiropractors | .podiatrists => true
  | .other => false

inductive Subject where
  | radiationProtection
  | radiologicalTechnique
  | diagnosticRadiology
  | radiobiology
  deriving DecidableEq, Repr

def minimumHours : Subject → Nat
  | .radiationProtection => 55
  | .radiologicalTechnique => 120
  | .diagnosticRadiology => 125
  | .radiobiology => 25

structure Applicant where
  order : ProfessionalOrder
  isMember : Prop
  writtenApplicationToSecretary : Prop
  qualifyingInstitutionOrRecognizedEquivalent : Prop
  hours : Subject → Nat
  trainingYear : Nat
  applicationYear : Nat

/-- Section 2 conditions shared by both issuance routes. -/
def Applicant.baseline (a : Applicant) : Prop :=
  coveredOrder a.order = true ∧ a.isMember ∧ a.writtenApplicationToSecretary ∧
    a.qualifyingInstitutionOrRecognizedEquivalent ∧
    ∀ subject, minimumHours subject ≤ a.hours subject

def recentTraining (trainingYear applicationYear : Nat) : Prop :=
  trainingYear < applicationYear ∧ applicationYear - trainingYear ≤ 5

def issueOnRecentTraining (a : Applicant) : Prop :=
  a.baseline ∧ recentTraining a.trainingYear a.applicationYear

/-- Section 3 preserves an examination route for older training. -/
def issueOnOlderTraining (a : Applicant) (passedOwnOrderExam : Prop) : Prop :=
  a.baseline ∧ a.trainingYear + 5 < a.applicationYear ∧ passedOwnOrderExam

/-- Section 4 requires the examination to test each subject. -/
def examSubjectCoverage (tested : Subject → Prop) : Prop :=
  ∀ subject, tested subject

/-- Section 5 permits these examination parts. -/
inductive ExamPart where
  | written
  | oral
  | practical
  deriving DecidableEq, Repr

/-- Section 6 requires a score of at least 60% in each included part.
    Scores are represented as earned and available points. -/
def examPassed (included : Subject → ExamPart → Prop)
    (earned available : Subject → ExamPart → Nat) : Prop :=
  ∀ subject part, included subject part →
    0 < available subject part ∧
    earned subject part ≤ available subject part ∧
    60 * available subject part ≤ 100 * earned subject part

/-- Section 7 requires a registration form analogous to Schedule 2. -/
def examRegistrationSatisfied (submittedAnalogousScheduleTwo : Prop) : Prop :=
  submittedAnalogousScheduleTwo

/-- Section 8 applies to each January 1 cycle opening in an even year. -/
def cycleStartsIn (year : Nat) : Prop :=
  year % 2 = 0

def continuingTrainingSatisfied (hours : Nat) (withinCycle : Prop)
    (covers : Subject → Prop) : Prop :=
  24 ≤ hours ∧ withinCycle ∧ ∀ subject, covers subject

/-- Section 9 permits retention on passing the Order exam after a training shortfall. -/
def keepsPermitViaExam (trainingShortfall passedOwnOrderExam : Prop) : Prop :=
  trainingShortfall ∧ passedOwnOrderExam

/-- Section 10 applies the issuance exam rules with necessary modifications. -/
def issuanceExamRulesApply (retentionExam : Prop) : Prop :=
  retentionExam

/-- Section 11 imposes suspension on failure and ends it on a later pass or required training. -/
def examSuspensionContinues (failed laterPassed completedRequiredTraining : Prop) : Prop :=
  failed ∧ ¬ laterPassed ∧ ¬ completedRequiredTraining

/-- Section 12 models the equipment compliance gate as a legal classification. -/
def operatorMeetsEquipmentRule (examinesPatients equipmentAppropriate legallyCompliant : Prop) : Prop :=
  examinesPatients → (equipmentAppropriate ∧ legallyCompliant)

inductive RollDisposition where
  | noRollBasedAction
  | suspend
  | revoke
  deriving DecidableEq, Repr

/-- Section 13 addresses departure from the roll and permit revocation. -/
def rollDisposition (stillEntered professionalPermitRevoked : Bool) : RollDisposition :=
  if stillEntered then .noRollBasedAction
  else if professionalPermitRevoked then .revoke
  else .suspend

/-- Section 14 identifies the earlier regulation replaced by this one. -/
def replacedInstrument : String := "O.C. 593-85, 1985-03-27"

structure CommonFormFields where
  identityAndResidence : Prop
  orderRollDeclaration : Prop
  consultingRoomAddress : Prop
  datedAndSigned : Prop

def CommonFormFields.complete (f : CommonFormFields) : Prop :=
  f.identityAndResidence ∧ f.orderRollDeclaration ∧ f.consultingRoomAddress ∧ f.datedAndSigned

/-- Schedule 1 models the applicant declaration and supporting documents. -/
def permitApplicationFormComplete (f : CommonFormFields) (photoCount : Nat)
    (photosWithinSixMonths photosSignedOnBack academicRecord requestedIssuance : Prop) : Prop :=
  f.complete ∧ photoCount = 4 ∧ photosWithinSixMonths ∧ photosSignedOnBack ∧
    academicRecord ∧ requestedIssuance

/-- Schedule 2 models common identification and the requested examination date. -/
def examinationFormComplete (f : CommonFormFields) (requestedExamDateProvided : Prop) : Prop :=
  f.complete ∧ requestedExamDateProvided

end QuebecLaw.ProfessionalCode.RadiologyPermits
