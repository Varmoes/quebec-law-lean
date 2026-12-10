import QuebecLaw.EnergyBoard.Provisions139To184

namespace QuebecLaw.EnergyBoard.Provisions139To184Examples

open QuebecLaw.EnergyBoard.Provisions139To184

example : ¬ rateOrServiceComplaintsChapterScope False True :=
  fun complaint => complaint.1

example : reliabilityStandardObservationDuty True True True 20 :=
  ⟨True.intro, fun _ => ⟨by decide, True.intro⟩⟩

example : ¬ reliabilityStandardObservationDuty True True True 19 :=
  fun duty => (by decide : ¬ 20 ≤ 19) (duty.2 True.intro).1

example : reliabilityDailySanctionGate True True True True 500000 :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide⟩

example : ¬ reliabilityDailySanctionGate True True True True 500001 :=
  fun sanction => (by decide : ¬ 500001 ≤ 500000) sanction.2.2.2.2

example : distributorEfficiencySubmissionDuty True True True False :=
  ⟨True.intro, fun duty => duty.2 True.intro⟩

end QuebecLaw.EnergyBoard.Provisions139To184Examples
