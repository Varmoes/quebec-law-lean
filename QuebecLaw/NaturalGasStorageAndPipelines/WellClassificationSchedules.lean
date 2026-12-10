namespace QuebecLaw.NaturalGasStorageAndPipelines

/-- Schedule 1. Each applicable classification field must be recorded.
    The applicable fields and their factual contents are established separately. -/
structure WellClassificationFindings where
  fluidsRecordedIfApplicable : Prop
  wellTypeRecordedIfApplicable : Prop
  roleRecordedIfApplicable : Prop
  statusRecordedIfApplicable : Prop
  directionRecordedIfApplicable : Prop
  fluidAbundanceRecordedIfApplicable : Prop

def wellClassificationComplete (verifiedEditionApplies : Prop)
    (findings : WellClassificationFindings) : Prop :=
  verifiedEditionApplies ∧ findings.fluidsRecordedIfApplicable ∧
    findings.wellTypeRecordedIfApplicable ∧ findings.roleRecordedIfApplicable ∧
    findings.statusRecordedIfApplicable ∧ findings.directionRecordedIfApplicable ∧
    findings.fluidAbundanceRecordedIfApplicable

/-- Schedule 3 orders classified risks from low to high. The criteria for each
    risk category are verified separately under the applicable edition. -/
inductive WellRisk
  | low | moderate | high
  deriving DecidableEq

def wellRiskClassification (verifiedEditionApplies meetsLow meetsModerate meetsHigh : Prop)
    (classification : WellRisk) : Prop :=
  verifiedEditionApplies ∧
    match classification with
    | .low => meetsLow ∧ ¬ meetsModerate ∧ ¬ meetsHigh
    | .moderate => meetsModerate ∧ ¬ meetsHigh
    | .high => meetsHigh

end QuebecLaw.NaturalGasStorageAndPipelines
