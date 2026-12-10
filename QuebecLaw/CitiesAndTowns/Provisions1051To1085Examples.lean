import QuebecLaw.CitiesAndTowns.Provisions1051To1085

namespace QuebecLaw.CitiesAndTowns.Provisions1051To1085

example : minimumLoanReferendumTurnout 101 = 11 := rfl
example : minimumLoanReferendumTurnout 400000 = 30000 := rfl
example : ¬ sectorLoanReferendumPasses 10 5 15 30 :=
  fun h => (by decide : ¬ 30 < 2 * 15) h.2
example : ¬ financeMinisterLoanConditionsApprovalRequired False True 99999 :=
  fun h => h.2 ⟨trivial, by decide⟩
example : sectorWorkingFundBylawTermComplies True True 10 := ⟨trivial, trivial, by decide⟩
example : ¬ sectorWorkingFundVoterApprovalRequired True 100000 :=
  fun h => h ⟨by decide, trivial⟩

end QuebecLaw.CitiesAndTowns.Provisions1051To1085
