namespace QuebecLaw.ProfessionalCode.PhysiotherapistTrainingAttestation

/-- Section 1. The Order must issue an attestation on any of the three applicable routes. -/
def trainingAttestationRequired (isPhysiotherapist successfulCourseProvedToBoard listedInstructor
    scheduleObjectivesMet fullExemption completedImposedTraining : Prop)
    (hoursCompleted : Nat) : Prop :=
  isPhysiotherapist ∧
    ((successfulCourseProvedToBoard ∧ listedInstructor ∧ scheduleObjectivesMet ∧
      102 ≤ hoursCompleted) ∨ fullExemption ∨ completedImposedTraining)

/-- Section 2. Relevant prior training and the written exemption application requirements. -/
def trainingExemptionApplicationComplies (isPhysiotherapist successfulPriorTraining
    meetsObjectivesInWholeOrPart writtenApplicationToBoard supportingDocumentsIdentifyObjectives
    contentAndDuration trainerIdentified completionAttestation : Prop) : Prop :=
  isPhysiotherapist ∧ successfulPriorTraining ∧ meetsObjectivesInWholeOrPart ∧
    writtenApplicationToBoard ∧ supportingDocumentsIdentifyObjectives ∧ contentAndDuration ∧
    trainerIdentified ∧ completionAttestation

inductive ExemptionDecision where
  | refused
  | grantedInFull
  | grantedInPart

/-- Section 3, second paragraph. For a partial exemption, indicate the remaining training. -/
def exemptionNoticeContentsComply (decision : ExemptionDecision)
    (dispositionStated requiredFurtherTrainingStated : Prop) : Prop :=
  dispositionStated ∧
    (match decision with
     | .grantedInPart => requiredFurtherTrainingStated
     | .refused | .grantedInFull => True)

/-- Section 3. The secretary transmits written notice within 60 days of receipt. -/
def exemptionNoticeTimely (writtenNoticeTransmittedBySecretary : Prop)
    (daysFromApplicationReceipt : Nat) : Prop :=
  writtenNoticeTransmittedBySecretary ∧ daysFromApplicationReceipt ≤ 60

/-- Section 4. The applicant sends written grounds to the secretary within 30 days of notice. -/
def exemptionReviewRequestComplies (writtenGroundsSentToSecretary : Prop)
    (daysFromInitialNoticeReceipt : Nat) : Prop :=
  writtenGroundsSentToSecretary ∧ daysFromInitialNoticeReceipt ≤ 30

/-- Section 5. Review notice incorporates the content rule in section 3. -/
def reviewDecisionNoticeComplies (writtenNoticeTransmittedBySecretary : Prop)
    (decision : ExemptionDecision) (dispositionStated requiredFurtherTrainingStated : Prop)
    (daysFromReviewReceipt : Nat) : Prop :=
  writtenNoticeTransmittedBySecretary ∧
    exemptionNoticeContentsComply decision dispositionStated requiredFurtherTrainingStated ∧
    daysFromReviewReceipt ≤ 30

/-- Schedule I. The general objective and 13 separately numbered objectives, as findings
about a curriculum or attainment. The fields do not specify clinical techniques. -/
structure AnnexTrainingObjectives where
  generalClinicalAssessmentAndPlanningObjective : Prop
  legalCompliance : Prop
  inflammationKnowledge : Prop
  anatomyKnowledge : Prop
  caseAssessment : Prop
  indicationsPrecautionsAndContraindications : Prop
  evidenceBasedPractice : Prop
  treatmentPlanningRationale : Prop
  comparisonOfApproaches : Prop
  methodAndEquipmentSelection : Prop
  anatomicalSiteAssessment : Prop
  infectionPreventionAndWasteControl : Prop
  safeProfessionalUse : Prop
  safeHandling : Prop

def annexTrainingObjectivesMet (objectives : AnnexTrainingObjectives) : Prop :=
  objectives.generalClinicalAssessmentAndPlanningObjective ∧ objectives.legalCompliance ∧
    objectives.inflammationKnowledge ∧ objectives.anatomyKnowledge ∧ objectives.caseAssessment ∧
    objectives.indicationsPrecautionsAndContraindications ∧ objectives.evidenceBasedPractice ∧
    objectives.treatmentPlanningRationale ∧ objectives.comparisonOfApproaches ∧
    objectives.methodAndEquipmentSelection ∧ objectives.anatomicalSiteAssessment ∧
    objectives.infectionPreventionAndWasteControl ∧ objectives.safeProfessionalUse ∧
    objectives.safeHandling

end QuebecLaw.ProfessionalCode.PhysiotherapistTrainingAttestation
