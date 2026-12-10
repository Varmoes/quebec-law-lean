import QuebecLaw.HistoricalOffHighwayVehicles.Provisions113To166

namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions113To166

example : ownerVehicleNoncomplianceFine ⟨True⟩ True 300 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ ownerVehicleNoncomplianceFine ⟨False⟩ True 300 := fun h => h.1

example : sections21_6Or21_7Fine ⟨True⟩ True 16 100 :=
  Or.inr ⟨by decide, by decide, trivial, trivial, by decide, by decide⟩

example : historicalSpeedingFine ⟨True⟩ 35 7 205 := ⟨trivial, 25, rfl, rfl⟩

example : repeatFineMatches ⟨True⟩ True True 450 900 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ nuisanceActionBarApplies ⟨True⟩ True True True True True :=
  fun h => h.2.2.2.2.2 trivial

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions113To166
