import QuebecLaw.HistoricalElectoralDistricts.Schedules

namespace QuebecLaw.HistoricalElectoralDistricts.Schedules

example : magdalenReferenceLines = (2830, 2880, 3660, 3740) := rfl

example : islandIncluded True False True := ⟨trivial, Or.inr trivial⟩

example : municipalTerritoryIncluded True .ileEntree True := ⟨trivial, trivial⟩

example : ¬ originalConsolidationRepeals True True True 47 :=
  fun h => h.2.2.2 rfl

example : decemberUpdateRepeals True True True 45 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ decemberUpdateRepeals True True True 46 :=
  fun h => (by decide : ¬ 46 ≤ 45) h.2.2.2.2

end QuebecLaw.HistoricalElectoralDistricts.Schedules
