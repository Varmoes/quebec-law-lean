import QuebecLaw.HighwaySafety.HistoricalBicycleRacksAndPhotoRadar

namespace QuebecLaw.HighwaySafety.HistoricalBicycleRacksAndPhotoRadar

private def compliantRack : BicycleRackFacts := ⟨true, false, true, 2, 2, true, true, true⟩

example : (bicyclePilotPurposes true 20160728).length = 2 := by decide
example : historicalFrontRackTransportPermitted true 20160728 compliantRack = true := by decide
example : historicalFrontRackTransportPermitted true 20160729 compliantRack = false := by decide
example : historicalFrontRackTransportPermitted true 20160728
    { compliantRack with bicyclesCarried := 3 } = false := by decide
example : historicalFrontRackTransportPermitted true 20160728
    { compliantRack with withinSolarTimeWindow := false, compensatingAuxiliaryHeadlights := true } =
    true := by decide
example : idleRackMustBeStowed true true false = true := by decide
example : rackIncidentNoticeComplies true true 8 true = true := by decide
example : rackIncidentNoticeComplies true true 9 true = false := by decide
example : bicyclePilotRevoked 20160729 = true := by decide
example : equipmentApprovedUnderFormerOrder true 20130115 .mobileSpeed "ET002001" true = true :=
  by decide
example : equipmentApprovedUnderFormerOrder true 20130115 .fixedSpeed "ET001006" true = true :=
  by decide
example : equipmentApprovedUnderFormerOrder true 20130115 .redLight "ET001007" true = true :=
  by decide
example : equipmentApprovedUnderFormerOrder true 20130115 .fixedSpeed "ET001007" true = false :=
  by decide
example : equipmentApprovedUnderFormerOrder true 20130116 .redLight "ET001007" true = false :=
  by decide
example : replacedPriorPhotoRadarOrder true "2009-07" = true := by decide

end QuebecLaw.HighwaySafety.HistoricalBicycleRacksAndPhotoRadar
