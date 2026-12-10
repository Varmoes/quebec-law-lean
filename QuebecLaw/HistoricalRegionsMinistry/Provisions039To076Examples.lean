import QuebecLaw.HistoricalRegionsMinistry.Provisions039To076

namespace QuebecLaw.HistoricalRegionsMinistry.Provisions039To076

example : historicalApplicability True 20040322 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 20040323 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 20040323 True :=
  ⟨trivial, Or.inr trivial⟩

example : municipalAidProhibitionDisapplied True True :=
  ⟨trivial, trivial⟩

example : ¬ partialCoverageBylawAuthorized True True True True False :=
  fun h => h.2.2.2.2

example : ¬ subdelegationAuthorized True True True True False :=
  fun h => h.2.2.2.2

example : electronicTranscriptionProvesContents True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ interimDivisionIResponsibility True True True 19980401 :=
  fun h => (by decide : ¬ 19980401 < 19980401) h.2.2.2

end QuebecLaw.HistoricalRegionsMinistry.Provisions039To076
