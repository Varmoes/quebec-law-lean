import QuebecLaw.HistoricalMunicipalElections.Provisions049To096

namespace QuebecLaw.HistoricalMunicipalElections.Provisions049To096

example : historicalApplicability True 19871231 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19880101 False :=
  fun h => h.2.elim (by decide) False.elim

example : leaveStartDate 19810102 19810105 = 19810105 := rfl

example : ¬ leaveRetaliationProhibited True True True True :=
  fun h => h.2.2.2 trivial

example : initialInterestsStatementTimely True True 60 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ loanMustBeDisclosed True True 2000 :=
  fun h => (by decide : ¬ 2000 < 2000) h.2.2

example : ¬ earlyVacancyElectionNoticeTimely True True True 12 8 :=
  fun h => (by decide : ¬ 12 < 12) h.2.2.2.1

example : frenchDirectorGeneralDefinitionApplies True True :=
  ⟨trivial, trivial⟩

example : independentContributionAuthority True True True False True True :=
  ⟨trivial, trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

end QuebecLaw.HistoricalMunicipalElections.Provisions049To096
