import Std.Internal.Rat

namespace QuebecLaw.EnvironmentQuality.WaterAndForestOffsetSchedules

open Std.Internal (Rat)

def withdrawalReportCoversCoreFields
    (ownerAndLocation sameMeasurementUnits intendedUse permitAndLicence
      constructionDetails applicableFlowTestDetails : Prop) : Prop :=
  ownerAndLocation ∧ sameMeasurementUnits ∧ intendedUse ∧ permitAndLicence ∧
    constructionDetails ∧ applicableFlowTestDetails

def groundwaterMonitoringCoversRequiredCategories
    (requiredSampleAnalyses documentedOnSiteParameters : Prop) : Prop :=
  requiredSampleAnalyses ∧ documentedOnSiteParameters

inductive PhysicalVulnerability where
  | low | medium | high
  deriving DecidableEq

def physicalVulnerability (distinctEvents : Nat) (professionalCertifiesConcern : Bool) :
    PhysicalVulnerability :=
  if professionalCertifiesConcern || 1 < distinctEvents then .high
  else if distinctEvents = 1 then .medium
  else .low

def stratumAreaDeviationIsAccepted (deviationMagnitudePercent : Rat) : Prop :=
  deviationMagnitudePercent ≤ 5

inductive TreatmentFamily where
  | sitePreparation | planting | tending | commercialSoftwoodThinning
  | partialHardwoodCutting | finalHardwoodCutting | partialSoftwoodCutting | finalSoftwoodCutting

inductive Fuel where
  | diesel | gasoline
  deriving DecidableEq

def consumptionFactor : TreatmentFamily → Rat × Fuel
  | .sitePreparation => (1076 / 10, .diesel)
  | .planting => (285 / 10, .gasoline)
  | .tending => (343 / 10, .gasoline)
  | .commercialSoftwoodThinning => (5042 / 10, .diesel)
  | .partialHardwoodCutting => (4208 / 10, .diesel)
  | .finalHardwoodCutting => (7963 / 10, .diesel)
  | .partialSoftwoodCutting => (4915 / 10, .diesel)
  | .finalSoftwoodCutting => (10191 / 10, .diesel)

end QuebecLaw.EnvironmentQuality.WaterAndForestOffsetSchedules
