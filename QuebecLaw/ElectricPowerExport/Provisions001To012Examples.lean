import QuebecLaw.ElectricPowerExport.Provisions001To012

namespace QuebecLaw.ElectricPowerExport.Provisions001To012

private def verified : Context := ⟨fun _ => True⟩

example : ¬ nullityConditionMet verified True True False := by
  simp [nullityConditionMet]

example : legacyInstrumentTransitionMet verified .lease True (some 19840101) 19840101 := by
  simp [legacyInstrumentTransitionMet, verified]

example : ¬ legacyInstrumentTransitionMet verified .lease True none 19840101 := by
  simp [legacyInstrumentTransitionMet]

example : ¬ legacyInstrumentTransitionMet verified .lease True (some 19840101) 19831231 := by
  simp [legacyInstrumentTransitionMet]

example : exportOrderTabledOnTime verified .nextSessionOpenedOrSittingResumed True 15 := by
  simp [exportOrderTabledOnTime, verified]

example : ¬ exportOrderTabledOnTime verified .orderPassedWhileAssemblyInSession True 16 := by
  simp [exportOrderTabledOnTime]

example : ¬ hydroExportContractSubmissionRequired ⟨fun _ => False⟩ True True := by
  simp [hydroExportContractSubmissionRequired]

end QuebecLaw.ElectricPowerExport.Provisions001To012
