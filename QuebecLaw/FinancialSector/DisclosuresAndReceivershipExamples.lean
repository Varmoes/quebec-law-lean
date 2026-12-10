import QuebecLaw.FinancialSector.DisclosuresAndReceivership

namespace QuebecLaw.FinancialSector.DisclosuresAndReceivership

example : ¬ reprisalProhibited True False False False := by simp [reprisalProhibited]
example : offenceFineBounds .inspectionObstruction .naturalPerson 2 = (15000, 150000) := by decide
example : ¬ inspectionJudicialRemedyBarApplies True True True := by
  simp [inspectionJudicialRemedyBarApplies]
example : ordinaryAppointmentHearingCompliant 10 2 .fr True True True False := by
  simp [ordinaryAppointmentHearingCompliant, Edition.hearingSchedulingCompliant]
example : ¬ ordinaryAppointmentHearingCompliant 10 2 .en True True True False := by
  simp [ordinaryAppointmentHearingCompliant, Edition.hearingSchedulingCompliant]
example : ¬ feeOppositionCompliant False True True 15 := by simp [feeOppositionCompliant]
example : ¬ authorityBoardCompliant 14 True True True := by simp [authorityBoardCompliant]

end QuebecLaw.FinancialSector.DisclosuresAndReceivership
