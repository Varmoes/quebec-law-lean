import QuebecLaw.HistoricalGreaterMontrealMinistry.Preamble

namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Preamble

example : archivedRecitals.length = 5 := rfl

example : preambleRecites .metropolitanProductionAndExchange True :=
  ⟨True.intro, by decide⟩

example : ¬ preambleRecites .ministryCoordinatesMetropolitanAction False :=
  fun h => h.1

end QuebecLaw.HistoricalGreaterMontrealMinistry.Preamble
