namespace QuebecLaw.ProfessionalCode.HistoricalCriminologyPractice

/-- The archived regulation ceased to have effect on October 1, 2016 (§19).
    Confirm the independently applicable version and commencement. -/
def historicalRegulationApplies (verifiedVersion : Prop) (date : Nat) : Prop :=
  verifiedVersion ∧ date < 20161001

inductive ListedInstitution where
  | laval
  | montreal
  | ottawa
  deriving DecidableEq

inductive QualifyingDegree where
  | bachelors
  | masters
  deriving DecidableEq

def criminologyTrainingQualified (_institution : ListedInstitution) (_degree : QualifyingDegree)
    (degreeConferredInCriminology : Prop) : Prop :=
  degreeConferredInCriminology

inductive AuthorizedActivity where
  | attestedDisorderAssessment
  | youthProtectionAssessment
  | youthCriminalJusticeAssessment
  | restraintDecision
  | isolationDecision
  deriving DecidableEq

/-- §§1, 3–4. The activity-specific legal basis and statutory prerequisites are supplied. -/
def professionalActivityPermitted (_activity : AuthorizedActivity)
    (regulationApplies withinProfessionalCodeScope statutoryPrerequisites degreeQualified
    registeredWithOrder trainingCompliant : Prop) : Prop :=
  regulationApplies ∧ withinProfessionalCodeScope ∧ statutoryPrerequisites ∧ degreeQualified ∧
    registeredWithOrder ∧ trainingCompliant

def studentActivityInScope : AuthorizedActivity → Bool
  | .youthProtectionAssessment | .youthCriminalJusticeAssessment => true
  | _ => false

def supervisedStudentActivityPermitted (regulationApplies enrolledInQualifyingProgram
    activityRequiredForProgram qualifiedRegisteredSupervisor statutoryPrerequisites : Prop)
    (activity : AuthorizedActivity) : Prop :=
  regulationApplies ∧ enrolledInQualifyingProgram ∧ activityRequiredForProgram ∧
    qualifiedRegisteredSupervisor ∧ statutoryPrerequisites ∧
    studentActivityInScope activity = true

/-- §6. Apply separately to each activity exercised within the two-year period. -/
def perActivityTrainingMet (regulationApplies : Prop) (creditedMinutes : Nat) : Prop :=
  regulationApplies ∧ 360 ≤ creditedMinutes

def trainingCreditable (eligibleActivity relatedToProfessionalActivity programActivity
    individuallyRecognized : Prop) : Prop :=
  eligibleActivity ∧ relatedToProfessionalActivity ∧ (programActivity ∨ individuallyRecognized)

def trainingActivityEligible (listedFormat listedProvider atLeastOneListedSubject : Prop) : Prop :=
  listedFormat ∧ listedProvider ∧ atLeastOneListedSubject

def programActivitySelectionCompliant (orderEstablishedProgram consideredObjectives
    consideredInstructorQualification consideredFramework consideredMaterials
    consideredRecognitionOfAttendanceOrCompletion : Prop) : Prop :=
  orderEstablishedProgram ∧ consideredObjectives ∧ consideredInstructorQualification ∧
    consideredFramework ∧ consideredMaterials ∧ consideredRecognitionOfAttendanceOrCompletion

def recognitionApplicationTimely (attended : Prop) (activity application : Int) : Prop :=
  application + 60 ≤ activity ∨
    (activity < application ∧ application ≤ activity + 120 ∧ attended)

def withinDays (trigger action days : Int) : Prop :=
  trigger ≤ action ∧ action ≤ trigger + days

def recognitionDecisionTimely (received decision : Int) : Prop :=
  withinDays received decision 30

def refusalReviewApplicationTimely (writtenApplicationAndObservations : Prop)
    (noticeReceived application : Int) : Prop :=
  writtenApplicationAndObservations ∧ withinDays noticeReceived application 15

def exemptionApplicationSupported (impossibleToAttend prescribedForm reasonsAndProof : Prop) :
    Prop :=
  impossibleToAttend ∧ prescribedForm ∧ reasonsAndProof

def advanceNoticeForAdverseDecisionCompliant (noticeGiven advisedOfFifteenDayObservationRight :
    Prop) : Prop :=
  noticeGiven ∧ advisedOfFifteenDayObservationRight

def exemptionOrResumptionDecisionTimely (received decision : Int) : Prop :=
  withinDays received decision 60

def exemptionCessationReportingCompliant (exemptionNoLongerRequired
    promptlyNotifiedOrderInWriting : Prop) : Prop :=
  exemptionNoLongerRequired → promptlyNotifiedOrderInWriting

def declarationTimely (trainingActivitiesAndHoursDeclared : Prop)
    (submitted mayThirtyOneAfterPeriod : Int) : Prop :=
  trainingActivitiesAndHoursDeclared ∧ submitted ≤ mayThirtyOneAfterPeriod

def supportingDocumentResponseTimely (requestReceived sent : Int) : Prop :=
  withinDays requestReceived sent 10

def initialDefaultRemedyTimely (noticeReceived cured : Int) : Prop :=
  withinDays noticeReceived cured 90

def makeUpCreditAssignable (creditedToYearOfDefault : Prop) : Prop :=
  creditedToYearOfDefault

def minimumRecordRetentionMet (retainedUntil twoYearAnniversaryOfPeriodEnd : Int) : Prop :=
  twoYearAnniversaryOfPeriodEnd ≤ retainedUntil

def finalDefaultRemedyTimely (finalNoticeReceived cured : Int) : Prop :=
  withinDays finalNoticeReceived cured 15

def activityMustCease (affectedActivity curePeriodExpired proofOfComplianceProvided : Prop) :
    Prop :=
  affectedActivity ∧ curePeriodExpired ∧ ¬proofOfComplianceProvided

def firstReferencePeriodStart : Nat := 20140401

end QuebecLaw.ProfessionalCode.HistoricalCriminologyPractice
