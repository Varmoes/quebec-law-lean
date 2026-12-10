namespace QuebecLaw.LandSurveyors.MarkersAndMonuments

/-- Verify case-specific regulatory applicability, including the applicable edition. -/
structure Context where
  sectionApplies : String → Prop

def landSurveyorStatus (c : Context) (enteredOnOrderRoll compatibleWithContext : Prop) : Prop :=
  c.sectionApplies "1.01" ∧ enteredOnOrderRoll ∧ compatibleWithContext

def interpretationActGoverns (c : Context) : Prop :=
  c.sectionApplies "1.02"

inductive MarkerTop
  | sleeve (widthMm : Nat)
  | cap (diameterMm : Nat)

def markerTopDimensionsMet : MarkerTop → Prop
  | .sleeve widthMm => 30 ≤ widthMm
  | .cap diameterMm => 50 ≤ diameterMm

structure StakingMarker where
  alignmentOrParcelBoundaryPurpose : Prop
  metallic : Prop
  squareOrCircularCrossSection : Prop
  hollow : Prop
  corrosionTreated : Prop
  lengthMm : Nat
  crossSectionWidthOrDiameterMm : Nat
  top : MarkerTop
  topPermanentlyFixed : Prop
  surveyorInitialsNameAndAGLettersEngraved : Prop
  protrudesAboveGround : Prop
  detectable : Prop
  documentedPhysicalReferenceAllowsRecovery : Prop

def markerRequirementsApartFromLength (marker : StakingMarker) : Prop :=
  marker.alignmentOrParcelBoundaryPurpose ∧ marker.metallic ∧
    marker.squareOrCircularCrossSection ∧ (marker.hollow → marker.corrosionTreated) ∧
    15 ≤ marker.crossSectionWidthOrDiameterMm ∧ markerTopDimensionsMet marker.top ∧
    marker.topPermanentlyFixed ∧ marker.surveyorInitialsNameAndAGLettersEngraved ∧
    (marker.protrudesAboveGround ∨ marker.detectable ∨
      marker.documentedPhysicalReferenceAllowsRecovery)

def ordinaryStakingMarkerComplies (c : Context) (marker : StakingMarker) : Prop :=
  c.sectionApplies "2.01" ∧ markerRequirementsApartFromLength marker ∧ 600 ≤ marker.lengthMm

def authorizedWoodenPostIsStakingMarker (c : Context)
    (ministerAuthorizedWork woodenPostInstalledBySurveyor accompaniesOrdinaryMarker : Prop) : Prop :=
  c.sectionApplies "2.02" ∧ ministerAuthorizedWork ∧ woodenPostInstalledBySurveyor ∧
    ¬ accompaniesOrdinaryMarker

def shortenedStakingMarkerComplies (c : Context) (marker : StakingMarker)
    (soilTexturePreventsOrdinaryMarker firmlyEmbedded : Prop) : Prop :=
  c.sectionApplies "2.03" ∧ markerRequirementsApartFromLength marker ∧
    soilTexturePreventsOrdinaryMarker ∧ firmlyEmbedded ∧
    150 ≤ marker.lengthMm ∧ marker.lengthMm < 600

def substitutedStakingMarkerDocumentationMet (c : Context)
    (localConditionsPreventPrescribedMarkers impossibilityStatedInStakingCertificate
     substituteDescribedForRecovery : Prop) : Prop :=
  c.sectionApplies "2.04" ∧ localConditionsPreventPrescribedMarkers ∧
    impossibilityStatedInStakingCertificate ∧ substituteDescribedForRecovery

def levellingMarkerQualifies (c : Context)
    (fixedInstallation definedElevationMark stabilityAndDurabilityFitPrecision : Prop) : Prop :=
  c.sectionApplies "3.01" ∧ fixedInstallation ∧ definedElevationMark ∧
    stabilityAndDurabilityFitPrecision

/-- Section 4.01. A qualifying staking marker obtains monument status through the
    signed boundary record or judicial homologation. -/
def markerHasMonumentStatus (c : Context)
    (compliesWithSection201Or203 placedDuringBoundaryDetermination
     recordSignedByParties surveyReportHomologatedByCourt : Prop) : Prop :=
  c.sectionApplies "4.01" ∧ compliesWithSection201Or203 ∧ placedDuringBoundaryDetermination ∧
    (recordSignedByParties ∨ surveyReportHomologatedByCourt)

def substitutedMonumentDocumentationMet (c : Context)
    (localConditionsPreventPrescribedMonument impossibilityInBoundaryRecord
     substituteAndPhysicalReferencesDescribedForRecovery : Prop) : Prop :=
  c.sectionApplies "4.02" ∧ localConditionsPreventPrescribedMonument ∧ impossibilityInBoundaryRecord ∧
    substituteAndPhysicalReferencesDescribedForRecovery

end QuebecLaw.LandSurveyors.MarkersAndMonuments
