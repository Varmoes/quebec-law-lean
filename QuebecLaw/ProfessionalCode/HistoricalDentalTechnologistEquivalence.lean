namespace QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistEquivalence

def historicalRegulationApplies (verifiedVersion : Prop) (date : Nat) : Prop :=
  verifiedVersion ∧ date < 20230921

def secretaryMustProvideRegulation (candidateSeeksEquivalence : Prop) : Prop :=
  candidateSeeksEquivalence

def applicationComplete (necessarySupportingDocuments feePaid certifiedFrenchTranslations :
    Prop) : Prop :=
  necessarySupportingDocuments ∧ feePaid ∧ certifiedFrenchTranslations

def decisionProcessCompliant (committeeReferral firstBoardMeetingAfterReport
    writtenDecisionToCandidate : Prop) : Prop :=
  committeeReferral ∧ firstBoardMeetingAfterReport ∧ writtenDecisionToCandidate

def refusalFollowupTimely (writtenQualifyingProgramTailoredToKnowledge : Prop)
    (decision notice : Int) : Prop :=
  writtenQualifyingProgramTailoredToKnowledge ∧ decision ≤ notice ∧ notice ≤ decision + 15

structure DentalCredits where
  ceramics : Nat
  dentalMaterials : Nat
  removableProstheses : Nat
  fixedProstheses : Nat
  removableFrameworks : Nat
  anatomy : Nat
  orthodontics : Nat

def creditDistributionMet (credits : DentalCredits) : Prop :=
  6 ≤ credits.ceramics ∧ 1 ≤ credits.dentalMaterials ∧ 20 ≤ credits.removableProstheses ∧
    18 ≤ credits.fixedProstheses ∧ 5 ≤ credits.removableFrameworks ∧ 4 ≤ credits.anatomy ∧
    2 ≤ credits.orthodontics

def hoursPerCredit : Nat := 45

def degreeThresholdMet (outsideQuebec collegeStudies : Prop) (credits : DentalCredits) : Prop :=
  outsideQuebec ∧ collegeStudies ∧ creditDistributionMet credits

/-- §6. Later work and training that meet the required knowledge override potential refusal. -/
def datedDegreeMayBeRefused (yearsSinceDegree : Nat)
    (knowledgeOutdated subsequentExperienceAndTrainingMetRequirement : Prop) : Prop :=
  5 ≤ yearsSinceDegree ∧ knowledgeOutdated ∧ ¬subsequentExperienceAndTrainingMetRequirement

def trainingEquivalenceRequired (equivalentKnowledgeDemonstrated : Prop) : Prop :=
  equivalentKnowledgeDemonstrated

def examinationMayBeRequired (allListedFactorsConsidered assessmentInconclusive : Prop) : Prop :=
  allListedFactorsConsidered ∧ assessmentInconclusive

inductive ExaminationSubject where
  | ceramics | dentalMaterials | removableProstheses | fixedProstheses
  | removableFrameworks | anatomy | orthodontics

def examinationSubjects : List ExaminationSubject :=
  [.ceramics, .dentalMaterials, .removableProstheses, .fixedProstheses,
    .removableFrameworks, .anatomy, .orthodontics]

def examinationPassed (percent : Nat) : Prop := 60 ≤ percent

def maySitExamination (feePaidInAdvance requiredEquipmentAndMaterialsProvided : Prop) : Prop :=
  feePaidInAdvance ∧ requiredEquipmentAndMaterialsProvided

def alloyRecoveryRequestTimely (writtenRequest : Prop) (exam request : Int) : Prop :=
  writtenRequest ∧ exam ≤ request ∧ request ≤ exam + 90

/-- The predecessor was R.R.Q., 1981, c. C-26, r. 160. -/
def predecessorReplaced (archivedRegulationApplies : Prop) : Prop := archivedRegulationApplies

end QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistEquivalence
