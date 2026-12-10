/-! Partial model of D. 783-2024, sections 6–10, as originally published. -/
namespace QuebecLaw.PrivacyRegulations.AnonymizationProcess

/-- Section 6. The choice of techniques depends on the preliminary risk analysis. -/
def techniqueAndSafeguardSelectionCompliant
    (techniquesBasedOnPreliminaryRisks conformToGenerallyRecognizedBestPractices
      reasonableProtectionAndSecurityMeasuresEstablishedToReduceRisk : Prop) : Prop :=
  techniquesBasedOnPreliminaryRisks ∧ conformToGenerallyRecognizedBestPractices ∧
    reasonableProtectionAndSecurityMeasuresEstablishedToReduceRisk

structure RiskAssessmentFactors where
  circumstancesAndIntendedUses : Prop
  natureOfInformation : Prop
  individualizationCorrelationAndInferenceCriteria : Prop
  otherReasonablyAvailableInformation : Prop
  necessaryMeansEffortResourcesAndExpertise : Prop

def RiskAssessmentFactors.considered (factors : RiskAssessmentFactors) : Prop :=
  factors.circumstancesAndIntendedUses ∧ factors.natureOfInformation ∧
    factors.individualizationCorrelationAndInferenceCriteria ∧
    factors.otherReasonablyAvailableInformation ∧ factors.necessaryMeansEffortResourcesAndExpertise

/-- Section 7, paragraphs 2–3. The residual risk must be very low. No zero-risk
finding is required. -/
def assessmentOutcomeCompliant
    (reasonablyForeseeableAtAllTimesIrreversiblyNoDirectOrIndirectIdentification
      veryLowResidualRisk : Prop) (factors : RiskAssessmentFactors) : Prop :=
  reasonablyForeseeableAtAllTimesIrreversiblyNoDirectOrIndirectIdentification ∧
    veryLowResidualRisk ∧ factors.considered

/-- Section 7. The analysis follows implementation of the section 6 techniques
and safeguards. -/
def initialAssessmentCompliant
    (analysisPerformedAfterTechniquesAndSafeguardsImplemented
      reasonablyForeseeableAtAllTimesIrreversiblyNoDirectOrIndirectIdentification
      veryLowResidualRisk : Prop) (factors : RiskAssessmentFactors) : Prop :=
  analysisPerformedAfterTechniquesAndSafeguardsImplemented ∧
    assessmentOutcomeCompliant
      reasonablyForeseeableAtAllTimesIrreversiblyNoDirectOrIndirectIdentification
      veryLowResidualRisk factors

/-- Section 8. The organization updates its last analysis periodically and
considers technological advances. Frequency is governed by the last analysis's
residual risks and the section 7(3) factors. -/
def reassessmentProcessCompliant
    (latestAnalysisUpdatedOnPeriodicEvaluation relevantTechnologicalAdvancesConsidered
      frequencyBasedOnLastResidualRisksAndSection7Factors : Prop) : Prop :=
  latestAnalysisUpdatedOnPeriodicEvaluation ∧ relevantTechnologicalAdvancesConsidered ∧
    frequencyBasedOnLastResidualRisksAndSection7Factors

/-- Section 8(2) expressly refers to section 7(2) for the result of the update.
Other obligations of the initial and recurring analyses are modeled separately. -/
def remainsAnonymizedAfterReassessment
    (updatedResultMeetsIrreversibleNonIdentificationStandard : Prop) : Prop :=
  updatedResultMeetsIrreversibleNonIdentificationStandard

structure RegisterEntry where
  descriptionOfAnonymizedPersonalInformation : Prop
  intendedPurposes : Prop
  techniquesAndProtectionAndSecurityMeasures : Prop
  initialRiskAnalysisCompletionDate : Prop
  reassessmentCompleted : Prop
  reassessmentCompletionDate : Prop

/-- Section 9. The date of the completed update is required when applicable. -/
def registerEntryCompliant (entry : RegisterEntry) : Prop :=
  entry.descriptionOfAnonymizedPersonalInformation ∧ entry.intendedPurposes ∧
    entry.techniquesAndProtectionAndSecurityMeasures ∧
    entry.initialRiskAnalysisCompletionDate ∧
    (entry.reassessmentCompleted → entry.reassessmentCompletionDate)

inductive Provision
  | section6 | section7 | section8 | section9 | section10

/-- Section 10. Dates are valid civil dates encoded as YYYYMMDD. The fifteenth
day following publication on 2024-05-15 is 2024-05-30. -/
def commencementDate : Provision → Nat
  | .section9 => 20250101
  | _ => 20240530

def provisionInForceUnderOriginalText (provision : Provision) (date : Nat) : Prop :=
  commencementDate provision ≤ date

def registerDutyCompliant (date : Nat) (organizationAnonymizes : Prop)
    (entry : RegisterEntry) : Prop :=
  provisionInForceUnderOriginalText .section9 date ∧ organizationAnonymizes →
    registerEntryCompliant entry

end QuebecLaw.PrivacyRegulations.AnonymizationProcess
