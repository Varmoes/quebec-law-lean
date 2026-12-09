import QuebecLaw.PenalProcedure.ServiceAndWitnesses

namespace QuebecLaw.PenalProcedure.ServiceAndWitnesses

example : ¬ publicNoticeAuthority False True True := by simp [publicNoticeAuthority]

example : publicNoticeAuthority True False True := by simp [publicNoticeAuthority]

example : ¬ ordinaryWitnessServiceTimely .deputyMinister 9 := by
  simp [ordinaryWitnessServiceTimely, WitnessCategory.ordinaryNoticeDays]

example : ¬ urgentWitnessServiceReductionAllowed .judge 12 True True False True True := by
  simp [urgentWitnessServiceReductionAllowed, WitnessCategory.ordinaryNoticeDays]

example : ¬ urgentWitnessServiceReductionAllowed .other 11 True True True False True := by
  simp [urgentWitnessServiceReductionAllowed]

example : urgentWitnessServiceReductionAllowed .other 12 True True False True True := by
  simp [urgentWitnessServiceReductionAllowed, WitnessCategory.ordinaryNoticeDays]

example : ¬ minorWitnessCustodyCompliant 17 True True False := by
  simp [minorWitnessCustodyCompliant]

end QuebecLaw.PenalProcedure.ServiceAndWitnesses
