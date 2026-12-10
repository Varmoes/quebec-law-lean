import QuebecLaw.HistoricalStatutesConsolidation.Provisions001To037

namespace QuebecLaw.HistoricalStatutesConsolidation.Provisions001To037

example : historicalApplicability True 20091231 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 20100101 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 20100101 True :=
  ⟨trivial, Or.inr trivial⟩

example : consolidationDuty True False False False True True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial, trivial⟩⟩

example : ¬ copyConstitutesOriginal True True True True True False :=
  fun h => h.2.2.2.2.2

example : revisedTextPrevails True True 19870101 19870101 :=
  ⟨trivial, trivial, by decide⟩

example : replacedTextPrevails True True 19861231 19870101 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ replacedTextPrevails True True 19870101 19870101 :=
  fun h => (by decide : ¬ 19870101 < 19870101) h.2.2

example : interimActTargetsCorrespondingFormerProvision True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

end QuebecLaw.HistoricalStatutesConsolidation.Provisions001To037
