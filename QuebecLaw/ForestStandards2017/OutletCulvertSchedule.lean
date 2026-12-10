import QuebecLaw.ForestStandards2017.Provisions141To167

namespace QuebecLaw.ForestStandards2017.OutletCulvertSchedule

open QuebecLaw.ForestStandards2017.Provisions141To167

/-- Engineering findings are inputs under the original Schedule 10. -/
structure Schedule10Findings where
  watercourseSlopeMeetsTable1 : Prop
  narrowingAndRequiredWideningComply : Prop
  conduitDimensionsComply : Prop
  outletDesignAndPlacementMeetTable2 : Prop
  outletNotchesMeetTable3 : Prop
  installationComplies : Prop
  hasParallelConduits : Prop
  parallelConduitInstallationComplies : Prop
  prohibitedPracticesAvoided : Prop

/-- Design and installation evidence for the original schedule, including the
    additional condition when the culvert has parallel conduits. -/
def Schedule10Findings.complies (findings : Schedule10Findings) : Prop :=
  findings.watercourseSlopeMeetsTable1 ∧ findings.narrowingAndRequiredWideningComply ∧
    findings.conduitDimensionsComply ∧ findings.outletDesignAndPlacementMeetTable2 ∧
    findings.outletNotchesMeetTable3 ∧ findings.installationComplies ∧
    (findings.hasParallelConduits → findings.parallelConduitInstallationComplies) ∧
    findings.prohibitedPracticesAvoided

/-- Section 106(1). The schedule governs the outlet-conduit option when the
    applicable Schedule 9 conditions cannot be met. -/
def outletConduitMeetsSection106ScheduleRoute
    (scope : OriginalScope) (crossingRequiresFreeFlowOfFish schedule9ConditionsCannotBeMet
      hasConduitWithOutlets : Prop) (findings : Schedule10Findings) : Prop :=
  scope.applies ∧ crossingRequiresFreeFlowOfFish ∧ schedule9ConditionsCannotBeMet ∧
    hasConduitWithOutlets ∧ findings.complies

end QuebecLaw.ForestStandards2017.OutletCulvertSchedule
