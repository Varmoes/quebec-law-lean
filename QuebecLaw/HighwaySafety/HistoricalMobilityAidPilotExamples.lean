import QuebecLaw.HighwaySafety.HistoricalMobilityAidPilot

namespace QuebecLaw.HighwaySafety.HistoricalMobilityAidPilot

example : historicalPilotApplies True 20200531 := by
  unfold historicalPilotApplies
  decide

example : ¬ historicalPilotApplies True 20200601 := by
  unfold historicalPilotApplies
  decide

example : ¬ archivedSection11RuleSetApplies True 20180629 := by
  unfold archivedSection11RuleSetApplies
  decide

example : ¬ flagRequired True True 69 := by
  unfold flagRequired
  decide

example : flagRequired True True 70 := by
  unfold flagRequired
  decide

example : ¬ passengerExceptionApplies True True True 5 := by
  unfold passengerExceptionApplies
  decide

example : lowSpeedRoadTravelConforms True True True True False True True 50 := by
  unfold lowSpeedRoadTravelConforms
  decide

example : ¬ highSpeedRoadTravelConforms True True True True True True 50 := by
  unfold highSpeedRoadTravelConforms
  decide

example : singleFileRequired True True 2 := by
  unfold singleFileRequired
  decide

example : fineBounds false .dealerSections4Or5 = none := rfl
example : fineBounds true .dealerSections4Or5 = some (300, 360) := rfl
example : fineBounds true .driverSection20 = some (200, 300) := rfl
example : fineBounds true .mobilityAidUserOrCyclistSection20 = some (30, 60) := rfl

end QuebecLaw.HighwaySafety.HistoricalMobilityAidPilot
