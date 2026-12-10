import QuebecLaw.LegalAid.EligibilityServicesAndCosts

namespace QuebecLaw.LegalAid.EligibilityServicesAndCosts

example : hasGeneralGrantRoute False True True := by
  exact Or.inr trivial

example : minorReceivesFreeAid True True := by
  exact ⟨trivial, trivial⟩

example : ¬ coveredCriminalChallenge True False True False False True := by
  simp [coveredCriminalChallenge]

example : ¬ mayRefuseOrWithdrawCivilAid True True False False True True False False := by
  simp [mayRefuseOrWithdrawCivilAid]

example : ¬ mayGrantExceptionalService True True True True True := by
  simp [mayGrantExceptionalService]

example : ¬ costsTaxedAsWithoutAid True True := by
  simp [costsTaxedAsWithoutAid]

end QuebecLaw.LegalAid.EligibilityServicesAndCosts
