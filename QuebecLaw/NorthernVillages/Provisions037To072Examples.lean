import QuebecLaw.NorthernVillages.Provisions037To072

namespace QuebecLaw.NorthernVillages.Provisions037To072

example : minimumCouncilRemunerationCents true 500 = 40000 := rfl
example : minimumCouncilRemunerationCents false 2000 = 40000 := rfl
example : mayoralTransitionAllowanceAvailable True True 24 := ⟨trivial, trivial, by decide⟩
example : ¬ mayorMayHearAsJustice True True True := fun h => h.2.2 trivial
example : municipalAnnualReturnTimely True True 60 := ⟨trivial, trivial, by decide⟩
example : ¬ listedElectorCanVote True True True := fun h => h.2 trivial trivial
example : ordinaryNaturalPersonListEligibility True True 12 := ⟨trivial, trivial, by decide⟩

end QuebecLaw.NorthernVillages.Provisions037To072
