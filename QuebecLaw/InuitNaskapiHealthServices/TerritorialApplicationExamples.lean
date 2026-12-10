import QuebecLaw.InuitNaskapiHealthServices.TerritorialApplication

namespace QuebecLaw.InuitNaskapiHealthServices.TerritorialApplication

example : territoryExcludesSection True "417.16" := by
  unfold territoryExcludesSection excludedWholeSections
  decide

example : ¬ territoryExcludesSection True "346" := by
  unfold territoryExcludesSection excludedWholeSections
  decide

example : ("346", SectionPortion.subparagraph 1 4) ∈ excludedPortions := by
  unfold excludedPortions
  decide

end QuebecLaw.InuitNaskapiHealthServices.TerritorialApplication
