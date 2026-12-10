import QuebecLaw.CitiesAndTowns.Provisions876To910

namespace QuebecLaw.CitiesAndTowns.Provisions876To910

example : ¬ dissolutionApplicationTimingCompliant True True 29 := by
  simp [dissolutionApplicationTimingCompliant]
example : ¬ exceptionalBoardContinuanceAvailable True True True 10 10 := by
  simp [exceptionalBoardContinuanceAvailable]
example : ¬ interboardAgreementCompliant True True True False 11 10 12 := by
  simp [interboardAgreementCompliant, Nat.min_def]
example : ¬ interboardAgreementCompliant True True False False 10 10 12 := by
  simp [interboardAgreementCompliant, Nat.min_def]
example : ¬ municipalityJoiningEffective True True True True True 29 := by
  simp [municipalityJoiningEffective]
example : essentialServiceRenewalOrderAvailable True True True := by
  simp [essentialServiceRenewalOrderAvailable]
example : ¬ capitalProgramAdoptionCompliant True True True True False False True := by
  simp [capitalProgramAdoptionCompliant]
example : municipalBudgetAdoptionCompliant True False False False False False 100 100 := by
  simp [municipalBudgetAdoptionCompliant]
example : interimBudgetAppropriationDeemedAdopted True True 120 10 := by
  simp [interimBudgetAppropriationDeemedAdopted]

end QuebecLaw.CitiesAndTowns.Provisions876To910
