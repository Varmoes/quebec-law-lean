import QuebecLaw.TerritorialVitality.Preamble

namespace QuebecLaw.TerritorialVitality.Preamble

example : archivedRecitals.length = 7 := rfl

example : preambleRecites .sustainableVitalityAndCommunityContributions True :=
  ⟨True.intro, by decide⟩

example : ¬ preambleRecites .populationAndSocioEconomicParticipation False :=
  fun h => h.1

end QuebecLaw.TerritorialVitality.Preamble
