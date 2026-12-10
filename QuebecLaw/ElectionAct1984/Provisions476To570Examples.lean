import QuebecLaw.ElectionAct1984.Provisions476To570

namespace QuebecLaw.ElectionAct1984.Provisions476To570

private def verified : HistoricalApplicability := ⟨True⟩

example : finalContestationAppeal verified True 15 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ finalContestationAppeal verified True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2

example : votesRemainingAfterSubtraction verified True True 100 5 95 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ votesRemainingAfterSubtraction verified True True 4 5 0 :=
  fun h => (by decide : ¬ 0 + 5 = 4) h.2.2.2

example : ineligibleNominationSupportOffence verified .fr True True False :=
  ⟨trivial, trivial, Or.inl trivial⟩

example : ¬ ineligibleNominationSupportOffence verified .en True True False :=
  fun h => h.2.2.2

example : enumerationAndAdministrationFine verified True false .againWithinFiveYears 600 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : historicalProsecutionEligibility verified True True False False True True :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩, Or.inr ⟨trivial, trivial⟩⟩

example : incumbentContinuance verified .fr False True := ⟨trivial, trivial⟩

example : incumbentContinuance verified .en True False := ⟨trivial, trivial⟩

example : ¬ incumbentContinuance verified .en False True := fun h => h.2

example : ¬ incumbentContinuance ⟨False⟩ .fr True True := fun h => h.1

end QuebecLaw.ElectionAct1984.Provisions476To570
