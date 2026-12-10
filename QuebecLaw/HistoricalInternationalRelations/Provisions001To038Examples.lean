import QuebecLaw.HistoricalInternationalRelations.Provisions001To038

namespace QuebecLaw.HistoricalInternationalRelations.Provisions001To038

example : historicalApplicability True 19881220 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19881221 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 19881221 True :=
  ⟨trivial, Or.inr trivial⟩

example : sessionReportTimely True True True 15 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ sessionReportTimely True True True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2.2

example : internationalAgreementMeetsSection17 True True False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ internationalAgreementMeetsSection17 True False True False False :=
  fun h => h.2.1

example : ¬ assignmentAbroadAuthorized True True True False :=
  fun h => h.2.2 trivial

example : mayTakePositionForGovernment True True True :=
  ⟨trivial, trivial, trivial⟩

end QuebecLaw.HistoricalInternationalRelations.Provisions001To038
