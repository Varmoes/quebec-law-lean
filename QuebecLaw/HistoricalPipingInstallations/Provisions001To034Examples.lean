import QuebecLaw.HistoricalPipingInstallations.Provisions001To034

namespace QuebecLaw.HistoricalPipingInstallations.Provisions001To034Examples

open QuebecLaw.HistoricalPipingInstallations.Provisions001To034

example : historicalScope True 20020930 :=
  ⟨True.intro, by decide⟩

example : ¬ historicalScope True 20021001 :=
  fun scope => (by decide : ¬ 20021001 < 20021001) scope.2

example : ¬ historicalScope False 20020930 :=
  fun scope => scope.1

example : historicalPipingOffenceFineRange True 20020930 True True true 1 650 :=
  ⟨⟨True.intro, by decide⟩, True.intro, True.intro, by decide, by decide⟩

example : ¬ historicalPipingOffenceFineRange True 20020930 True True false 3 4201 :=
  fun fine => (by decide : ¬ 4201 ≤ 4200) fine.2.2.2.2

example : historicalPipingRegulationEffectiveDate True 20020930 19990401 (some 19990501) 19990501 :=
  ⟨⟨True.intro, by decide⟩, rfl⟩

end QuebecLaw.HistoricalPipingInstallations.Provisions001To034Examples
