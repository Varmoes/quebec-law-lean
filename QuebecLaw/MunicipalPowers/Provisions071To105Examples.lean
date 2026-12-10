import QuebecLaw.MunicipalPowers.Provisions071To105

open QuebecLaw.MunicipalPowers.Provisions071To105

example : ¬ alarmInterruptionEntryGate True True True False := by
  unfold alarmInterruptionEntryGate
  decide

example : secondRoadNoticeTiming 61 ∧ ¬ secondRoadNoticeTiming 60 := by
  unfold secondRoadNoticeTiming
  decide

example : indexedTonneDutyCents 70 1000000 1018320 = some 71 := rfl

example : indexedTonneDutyCents 70 100 99 = some 70 := rfl

example : cubicMetreDutyCents 71 false = 135 ∧ cubicMetreDutyCents 71 true = 192 := by decide

example : earliestQuarryDutyMonth .octoberThroughDecember = (1, 3) := rfl

example : ¬ quarryInformationDisclosureBarred True False False True := by
  unfold quarryInformationDisclosureBarred
  decide

example : ¬ multiMunicipalityDutyCollectionGate True False True := by
  unfold multiMunicipalityDutyCollectionGate
  decide
