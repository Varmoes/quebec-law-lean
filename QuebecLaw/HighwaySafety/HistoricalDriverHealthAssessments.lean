namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthAssessments

/-- The archived chapter was replaced on October 18, 2015. The independently
verified version establishes the applicable historical start and amendments. -/
def formerStandardsApply (historicalVersionVerifiedOnDate : Prop) (date : Nat) : Prop :=
  historicalVersionVerifiedOnDate ∧ date < 20151018

inductive CompatibilityClassification where
  | essentiallyInconsistent | relativelyInconsistent
  deriving DecidableEq

/-- Section 44. The effect and amount are classified by the applicable historical standard. -/
def psychomotorSubstanceEssentiallyInconsistent (historical knownPsychomotorEffect
    doseConstitutesSafetyRisk : Prop) : Prop :=
  historical ∧ knownPsychomotorEffect ∧ doseConstitutesSafetyRisk

/-- Sections 45–46. Both dependencies share the section 73 report and plan exception. -/
def dependencyExceptionSatisfied (submittedQualifyingReportWithPlan objectivesAttained :
    Prop) : Prop :=
  submittedQualifyingReportWithPlan ∧ objectivesAttained

def dependencyEssentiallyInconsistent (historical statutoryDependency
    submittedQualifyingReportWithPlan objectivesAttained : Prop) : Prop :=
  historical ∧ statutoryDependency ∧
    ¬ dependencyExceptionSatisfied submittedQualifyingReportWithPlan objectivesAttained

inductive NeurologicalDisturbanceLevel where
  | serious | slight
  deriving DecidableEq

/-- Sections 47–48. Severity must be established under the historical standard. -/
def neurologicalClassification : NeurologicalDisturbanceLevel → CompatibilityClassification
  | .serious => .essentiallyInconsistent
  | .slight => .relativelyInconsistent

/-- Section 49. The precise medical scenario and historical interval are classified. -/
def commercialSeizureException (qualifyingFocalPattern threeYearsSinceFirst
    qualifyingTreatmentChange qualifyingIntercurrentEpisode noSeizureInPrecedingFiveYears
    sixMonthsSinceLast treatmentResumed : Prop) : Prop :=
  (qualifyingFocalPattern ∧ threeYearsSinceFirst) ∨
    (noSeizureInPrecedingFiveYears ∧ sixMonthsSinceLast ∧
      ((qualifyingTreatmentChange ∧ treatmentResumed) ∨ qualifyingIntercurrentEpisode))

def commercialEpilepsyEssentiallyInconsistent (historical coveredVehicle medicallyClassifiedEpilepsy
    lessThanFiveYearsSinceLast qualifyingException : Prop) : Prop :=
  historical ∧ coveredVehicle ∧ medicallyClassifiedEpilepsy ∧ lessThanFiveYearsSinceLast ∧
    ¬ qualifyingException

/-- Section 50. The two longer-term patterns and the two short-term scenarios are distinct. -/
def privateSeizureException (qualifyingSleepPattern qualifyingFocalPattern twelveMonthsSinceFirst
    qualifyingTreatmentChange qualifyingExceptionalEpisode threeMonthsSinceLast
    treatmentResumed : Prop) : Prop :=
  ((qualifyingSleepPattern ∨ qualifyingFocalPattern) ∧ twelveMonthsSinceFirst) ∨
    (threeMonthsSinceLast ∧
      ((qualifyingTreatmentChange ∧ treatmentResumed) ∨ qualifyingExceptionalEpisode))

def privateEpilepsyEssentiallyInconsistent (historical privateVehicle medicallyClassifiedEpilepsy
    lessThanTwelveMonthsSinceLast qualifyingException : Prop) : Prop :=
  historical ∧ privateVehicle ∧ medicallyClassifiedEpilepsy ∧
    lessThanTwelveMonthsSinceLast ∧ ¬ qualifyingException

/-- Sections 51–52. Substance-related exception and statutory scope exclusion. -/
def substanceProvokedEpisodeEssentiallyInconsistent (historical qualifyingProvokedEpisode
    sixMonthsSinceLast soberAndAbstinentThroughout : Prop) : Prop :=
  historical ∧ qualifyingProvokedEpisode ∧ ¬ (sixMonthsSinceLast ∧ soberAndAbstinentThroughout)

def isolatedEpisodeExcludedFromDivision (historical onlyOneEpisode
    unexplainedAfterNeurologistInvestigation noEpileptogenicActivityOnEEG : Prop) :
    Prop :=
  historical ∧ onlyOneEpisode ∧ unexplainedAfterNeurologistInvestigation ∧
    noEpileptogenicActivityOnEEG

/-- Sections 53–55. Individual medical assessments remain classified inputs. -/
def recurrentSyncopeRelativelyInconsistent (historical recurrentNonEpilepticSyncopeOrLoss :
    Prop) : Prop :=
  historical ∧ recurrentNonEpilepticSyncopeOrLoss

def recurrentSyncopeLicenceMayIssue (historical causeKnown successfullyTreated : Prop) : Prop :=
  historical ∧ causeKnown ∧ successfullyTreated

def diabetesRelativelyInconsistent (historical classifiedDiabetes : Prop) : Prop :=
  historical ∧ classifiedDiabetes

structure DiabetesAssessment where
  noEpisodeRequiringThirdPersonForSixMonths : Prop
  conditionUnderstood : Prop
  glycosylatedHaemoglobinBelowTwiceNormal : Prop
  selfMonitoringAdequate : Prop
  annualMedicalFollowUp : Prop

def insulinTreatedDiabetesException (facts : DiabetesAssessment) : Prop :=
  facts.noEpisodeRequiringThirdPersonForSixMonths ∧ facts.conditionUnderstood ∧
    facts.glycosylatedHaemoglobinBelowTwiceNormal ∧ facts.selfMonitoringAdequate ∧
    facts.annualMedicalFollowUp

def insulinTreatedDiabetesEssentiallyInconsistent (historical vehicleCoveredUnder55
    classifiedInsulinTreatedDiabetes : Prop) (facts : DiabetesAssessment) : Prop :=
  historical ∧ vehicleCoveredUnder55 ∧ classifiedInsulinTreatedDiabetes ∧
    ¬ insulinTreatedDiabetesException facts

/-- Sections 57–58.1. Legally classified medical findings remain separate alternatives. -/
def otherDiseaseEssentiallyInconsistent (historical pronouncedMetabolicEndocrineOrKidneyDeficiency
    pronouncedRespiratoryInsufficiency : Prop) : Prop :=
  historical ∧
    (pronouncedMetabolicEndocrineOrKidneyDeficiency ∨ pronouncedRespiratoryInsufficiency)

def otherDiseaseRelativelyInconsistent (historical slightMetabolicEndocrineOrKidneyDeficiency
    slightRespiratoryInsufficiency obesityWithSevereFunctionalLimitation : Prop) : Prop :=
  historical ∧
    (slightMetabolicEndocrineOrKidneyDeficiency ∨ slightRespiratoryInsufficiency ∨
      obesityWithSevereFunctionalLimitation)

def generalDeclineRelativelyInconsistent (historical classifiedSection58_1Signs : Prop) :
    Prop :=
  historical ∧ classifiedSection58_1Signs

/-- Section 58.2. Consider the overall effect of several impairments. -/
def combinedImpairmentsRelativelyInconsistent (historical severalImpairments
    combinedHighwaySafetyHazard : Prop) : Prop :=
  historical ∧ severalImpairments ∧ combinedHighwaySafetyHazard

/-- Section 59. Operative grounds in the archived text, excluding implicitly revoked paragraph 2. -/
def licenceConditionMayBeConsidered (historical coveredCondition
    reportsIndicateConditionNeededForSafety : Prop) : Prop :=
  historical ∧ (coveredCondition ∨ reportsIndicateConditionNeededForSafety)

inductive LicenceConditionPurpose where
  | adaptedEquipmentOrControls | timeDurationOrTerritory | classSubclassOrType
  | functionalCapacityViaRegulatoryRestrictions | immediateAssistance
  | periodicExaminationOrAssessment | approvedAlcoholDetectionInterlock
  deriving DecidableEq

/-- Section 60. Classify the condition under one listed purpose and verify its criteria. -/
def conditionPurposeAuthorized (historical criteriaForPurposeMet : Prop)
    (_purpose : LicenceConditionPurpose) : Prop :=
  historical ∧ criteriaForPurposeMet

/-- Section 61. The prior instrument was replaced by this former chapter. -/
def replacedFormerDriverHealthOrder : String := "O.C. 864-87"

end QuebecLaw.HighwaySafety.HistoricalDriverHealthAssessments
