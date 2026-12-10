import QuebecLaw.ForestStandards2017.OutletCulvertSchedule

namespace QuebecLaw.ForestStandards2017.OutletCulvertSchedule

private def compliantSingleConduit : Schedule10Findings :=
  ⟨True, True, True, True, True, True, False, False, True⟩

example : outletConduitMeetsSection106ScheduleRoute
    ⟨True, 20180401⟩ True True True compliantSingleConduit := by
  simp [outletConduitMeetsSection106ScheduleRoute,
    Provisions141To167.OriginalScope.applies, Schedule10Findings.complies, compliantSingleConduit]

example : ¬ outletConduitMeetsSection106ScheduleRoute
    ⟨True, 20180401⟩ True False True compliantSingleConduit := by
  simp [outletConduitMeetsSection106ScheduleRoute,
    Provisions141To167.OriginalScope.applies, Schedule10Findings.complies, compliantSingleConduit]

example : ¬ outletConduitMeetsSection106ScheduleRoute
    ⟨False, 20180401⟩ True True True compliantSingleConduit := by
  simp [outletConduitMeetsSection106ScheduleRoute,
    Provisions141To167.OriginalScope.applies, Schedule10Findings.complies, compliantSingleConduit]

example : ¬ Schedule10Findings.complies
    { compliantSingleConduit with hasParallelConduits := True } := by
  simp [Schedule10Findings.complies, compliantSingleConduit]

example : ¬ Schedule10Findings.complies
    { compliantSingleConduit with prohibitedPracticesAvoided := False } := by
  simp [Schedule10Findings.complies, compliantSingleConduit]

end QuebecLaw.ForestStandards2017.OutletCulvertSchedule
