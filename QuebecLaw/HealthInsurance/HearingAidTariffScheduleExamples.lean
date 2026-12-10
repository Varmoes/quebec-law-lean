import QuebecLaw.HealthInsurance.HearingAidTariffSchedule

namespace QuebecLaw.HealthInsurance.HearingAidTariff

example : equipmentEntry 6620300 = some ⟨.hearingAidAndRelatedEquipment, .cents 25000⟩ :=
  rfl

example : equipmentEntry 6620327 = some ⟨.hearingAidAndRelatedEquipment, .noCharge⟩ :=
  rfl

example : equipmentEntry 6850020 =
    some ⟨.assistiveDeviceAndRelatedEquipment, .cents 138400⟩ :=
  rfl

example : equipmentEntry 6899249 =
    some ⟨.assistiveDeviceAndRelatedEquipment, .specialConsideration⟩ :=
  rfl

example : equipmentEntry 6501050 = none :=
  rfl

example : hearingAidServiceRate 6501050 = some (.flat 85847) :=
  rfl

example : hearingAidServiceRate 6500029 = some (.perStartedQuarterHour 2555 (some 37012)) :=
  rfl

example : hearingAidServiceRate 6501068 = some (.perStartedQuarterHour 2555 none) :=
  rfl

example : assistiveDeviceServiceRate .naturalOrLegalPerson 6502082 = some (.flat 31277) :=
  rfl

example : assistiveDeviceServiceRate .rehabilitationCentre 6502082 = some (.flat 0) :=
  rfl

example : assistiveDeviceServiceRate .naturalOrLegalPerson 6502173 =
    some (.perStartedQuarterHour 2628 none) :=
  rfl

example : assistiveDeviceServiceRate .rehabilitationCentre 6502173 =
    some (.perStartedQuarterHour 0 none) :=
  rfl

example : startedQuarterHours 0 = 0 ∧ startedQuarterHours 15 = 1 ∧ startedQuarterHours 16 = 2 :=
  ⟨rfl, rfl, rfl⟩

end QuebecLaw.HealthInsurance.HearingAidTariff
