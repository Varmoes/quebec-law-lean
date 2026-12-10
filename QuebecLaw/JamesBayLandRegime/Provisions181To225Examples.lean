import QuebecLaw.JamesBayLandRegime.Provisions181To225

open QuebecLaw.JamesBayLandRegime.Provisions181To225

example : ¬ categoryIIAccessGate False True True := by
  unfold categoryIIAccessGate
  decide

example : section178IncludedInOtherArea .j = some .categoryIN := rfl

example : ¬ section186WaterLevelCondition True True False := by
  unfold section186WaterLevelCondition
  decide

example : categoryIBNAreaTenthsKm2 1000 = 2263 := rfl

example : ¬ categoryIANNonbeneficiaryRightsSubjectToProvincialLaws 5 True True := by
  unfold categoryIANNonbeneficiaryRightsSubjectToProvincialLaws
  decide

example : ¬ categoryINAreaChangePermitted 3264 False True False False := by
  unfold categoryINAreaChangePermitted categoryINAreaTenthsKm2
  decide

example : ¬ servitudeMoneyCompensationDue .pipelinesAndEnergyTransmission True := by
  unfold servitudeMoneyCompensationDue serviceCompensationGeneralRoute
  decide

example : fullTakingMoneyOnly True False True True := by
  unfold fullTakingMoneyOnly
  decide
