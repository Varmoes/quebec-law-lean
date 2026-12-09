import QuebecLaw.CourtsOfJustice.SuperiorCourtLeadershipAndDistricts

namespace QuebecLaw.CourtsOfJustice.SuperiorCourtLeadershipAndDistricts

example : superiorCourtCompositionCompliant 164 111 True := by
  simp [superiorCourtCompositionCompliant]

example : ¬ superiorCourtCompositionCompliant 164 112 True := by
  simp [superiorCourtCompositionCompliant]

example : "Laval" ∈ montrealDivisionDistricts := by decide

example : appointmentAllocationCompliant .montreal 89 := by
  simp [appointmentAllocationCompliant, AppointmentGroup.numberOfJudges]

example : ¬ appointmentAllocationCompliant .quebec 30 := by
  simp [appointmentAllocationCompliant, AppointmentGroup.numberOfJudges]

example : ¬ judicialMatterRelistingAllowed .associate 6 := by
  simp [judicialMatterRelistingAllowed]

example : ¬ deceasedJudgesJudgmentMayBeSigned .seniorAssociate True False := by
  simp [deceasedJudgesJudgmentMayBeSigned]

end QuebecLaw.CourtsOfJustice.SuperiorCourtLeadershipAndDistricts
