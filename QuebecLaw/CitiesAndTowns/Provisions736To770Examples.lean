import QuebecLaw.CitiesAndTowns.Provisions736To770

namespace QuebecLaw.CitiesAndTowns.Provisions736To770

example : ¬ municipalFringeBenefitsTransferAvailable True True True True :=
  fun h => h.2.2.2 trivial
example : municipalInsurerApplicationDocumentsComply True True 3 :=
  ⟨trivial, trivial, by decide⟩
example : ¬ insurerLettersPatentCorrectionAvailable True True := fun h => h.2 trivial
example : municipalInsurerInvestmentAvailable False True := Or.inr trivial
example : municipalInsurerMemberWithdrawalAuthorized True 5 := ⟨by decide, trivial⟩
example : ¬ municipalInsurerMemberWithdrawalAuthorized False 6 := fun h => h.2

end QuebecLaw.CitiesAndTowns.Provisions736To770
