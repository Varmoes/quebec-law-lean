import QuebecLaw.HydroQuebec.Provisions133To174

namespace QuebecLaw.HydroQuebec.Provisions133To174Examples

open QuebecLaw.HydroQuebec.Provisions133To174

example : ¬ subsidiaryBoardAppointmentLimits False True 9 2 :=
  fun limits => limits.1

example : subsidiaryBoardAppointmentLimits True True 9 2 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : immovableLocalTaxDuty True True True True False :=
  ⟨True.intro, fun obligation => obligation.2.2 True.intro⟩

example : incorporatedOlderStatuteProvision True .quebec1897To1898Chapter66 32 :=
  ⟨True.intro, Or.inr rfl⟩

example : preAcquisitionPensionCreditReductionGate True True True 4 6 :=
  ⟨True.intro, fun _ => ⟨by decide, by decide, by decide⟩⟩

example : ¬ preAcquisitionPensionCreditReductionGate True True True 3 6 :=
  fun gate => (by decide : ¬ 2 * 6 ≤ 3 * 3) (gate.2 ⟨True.intro, True.intro⟩).2.2

end QuebecLaw.HydroQuebec.Provisions133To174Examples
