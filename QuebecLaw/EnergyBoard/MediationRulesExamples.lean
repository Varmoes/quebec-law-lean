import QuebecLaw.EnergyBoard.MediationRules

namespace QuebecLaw.EnergyBoard.MediationRules

example : ordinaryMediationStartComplies ⟨True⟩ True True True 15 := by
  simp [ordinaryMediationStartComplies]

example : ¬ ordinaryMediationStartComplies ⟨True⟩ True True True 16 := by
  simp [ordinaryMediationStartComplies]

example : ¬ evidentiaryConsentFormComplies ⟨True⟩ True False := by
  simp [evidentiaryConsentFormComplies]

example : proceduralDivisionRepealed ⟨True⟩ "R-6.01, r. 4.1" 3 1 := by
  simp [proceduralDivisionRepealed]

example : ¬ proceduralDivisionRepealed ⟨False⟩ "R-6.01, r. 4.1" 3 1 := by
  simp [proceduralDivisionRepealed]

end QuebecLaw.EnergyBoard.MediationRules
