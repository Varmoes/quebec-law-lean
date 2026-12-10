import QuebecLaw.MontrealCharter.Provisions051To100
namespace QuebecLaw.MontrealCharter.Provisions051To100
example : boroughDistrictDivisionRequired 2 := by simp [boroughDistrictDivisionRequired]
example : ¬ mediatorArbitratorRulingRequestAvailable True True 59 := by
  simp [mediatorArbitratorRulingRequestAvailable]
example : inspectorGeneralAppointmentVoteSatisfied True True 6 9 := by
  simp [inspectorGeneralAppointmentVoteSatisfied]
example : ¬ inspectorGeneralSuspensionContinues 91 False := by
  simp [inspectorGeneralSuspensionContinues]
example : inspectorGeneralReprisalFineInDollars false true = (30000, 500000) := by decide
example : inspectorGeneralObstructionFineInDollars false true = (30000, 200000) := by decide
example : ¬ inspectorGeneralAppropriationMeetsMinimum 10 10000 := by
  simp [inspectorGeneralAppropriationMeetsMinimum]
example : inspectorGeneralAppropriationMeetsMinimum 11 10000 := by
  simp [inspectorGeneralAppropriationMeetsMinimum]
end QuebecLaw.MontrealCharter.Provisions051To100
