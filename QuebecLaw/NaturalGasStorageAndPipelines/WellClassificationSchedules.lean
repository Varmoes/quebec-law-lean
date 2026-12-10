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

/-- Schedule 2 worksheet categories. Each input represents completion of the
    applicable entries in that part of the official form. -/
structure AnnualInspectionWorksheetFindings where
  receiptAndInspectionIdentifiersComplete : Prop
  wellClosureAndPartyInformationComplete : Prop
  siteSafetyConditionAndEnvironmentComplete : Prop
  wellheadIntegrityAndApplicablePressureMonitoringComplete : Prop
  preventiveMaintenanceAndApplicableChecksComplete : Prop
  supplementaryInformationAndInstrumentationComplete : Prop
  supportingRecordsAndDeclarationComplete : Prop

def annualInspectionWorksheetComplete (verifiedEditionApplies : Prop)
    (findings : AnnualInspectionWorksheetFindings) : Prop :=
  verifiedEditionApplies ∧ findings.receiptAndInspectionIdentifiersComplete ∧
    findings.wellClosureAndPartyInformationComplete ∧
    findings.siteSafetyConditionAndEnvironmentComplete ∧
    findings.wellheadIntegrityAndApplicablePressureMonitoringComplete ∧
    findings.preventiveMaintenanceAndApplicableChecksComplete ∧
    findings.supplementaryInformationAndInstrumentationComplete ∧
    findings.supportingRecordsAndDeclarationComplete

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
