import QuebecLaw.MunicipalCommission.Provisions051To100

namespace QuebecLaw.MunicipalCommission.Provisions051To100

example : equipmentOrderCommencementDay 20260105 (some 20260120) = 20260120 := by decide
example : ¬ municipalityOrFabriquePossibleDefault False False True 30 := by
  simp [municipalityOrFabriquePossibleDefault]
example : municipalityOrFabriquePossibleDefault False False True 31 := by
  simp [municipalityOrFabriquePossibleDefault]
example : reorganizationCreditorObjectionReachesThreshold 100 300 := by
  simp [reorganizationCreditorObjectionReachesThreshold]
example : ¬ reorganizationCreditorObjectionReachesThreshold 0 0 := by
  simp [reorganizationCreditorObjectionReachesThreshold]
example : ¬ defaultMunicipalitySaleAfterWaitingPeriod 15 := by
  simp [defaultMunicipalitySaleAfterWaitingPeriod]

end QuebecLaw.MunicipalCommission.Provisions051To100
