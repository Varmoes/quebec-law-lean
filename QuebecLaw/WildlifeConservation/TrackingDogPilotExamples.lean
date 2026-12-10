import QuebecLaw.WildlifeConservation.TrackingDogPilot

namespace QuebecLaw.WildlifeConservation.TrackingDogPilot

example : ¬ HistoricalPilotApplies True 20220511 := by
  simp [HistoricalPilotApplies]

example : PilotAttestationPeriod 2 20231231 := by
  simp [PilotAttestationPeriod]

example : ¬ PilotAttestationPeriod 2 20240101 := by
  simp [PilotAttestationPeriod]

example : ¬ PilotPostEventNoticeTimely True 20230706 True True 6 := by
  simp [PilotPostEventNoticeTimely]

example : PilotOffenceFineSatisfied True 20220512 True 500 := by
  simp [PilotOffenceFineSatisfied, HistoricalPilotApplies]

end QuebecLaw.WildlifeConservation.TrackingDogPilot
