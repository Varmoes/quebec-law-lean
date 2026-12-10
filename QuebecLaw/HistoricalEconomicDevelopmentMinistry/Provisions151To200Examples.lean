import QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200

namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200Examples

open QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200

example : section135ParagraphArchiveStatus 6 = some .integrated := by decide
example : section135ParagraphArchiveStatus 7 = some .markedNotInForce := by decide
example : section135ParagraphArchiveStatus 31 = some .expresslyInoperative := by decide
example : section135ParagraphArchiveStatus 38 = none := by decide

example : historicalReferenceSubstitution True 20040323 .regions .minister .minister
    "M-25.001" "M-30.01" True False False :=
  ⟨⟨True.intro, by decide, by decide⟩, True.intro, id, rfl, rfl, True.intro⟩

example : ¬ historicalReferenceSubstitution True 20040323 .regions (.provision "8")
    (.provision "9") "M-25.001" "M-30.01" True False False :=
  fun transition => transition.2.2.2.2.2

example : ¬ historicalScope True 20191211 :=
  fun scope => (by decide : ¬ 20191211 < 20191211) scope.2.2

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions151To200Examples
