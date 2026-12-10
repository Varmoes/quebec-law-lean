import QuebecLaw.StateDomainLands.Provisions105To129

namespace QuebecLaw.StateDomainLands.Provisions105To129

example : ¬ formerLandRightContinues75 True True False False True := by
  simp [formerLandRightContinues75]
example : ¬ deemedSection22Approval77 True False True := by simp [deemedSection22Approval77]
example : priorityInstrumentApplies78 .jamesBayLandRegime True := by
  simp [priorityInstrumentApplies78, priorityInstruments78]
example : forestAmendmentEffective96 93 19870401 := by simp [forestAmendmentEffective96]
example : ¬ forestAmendmentEffective96 95 19870331 := by simp [forestAmendmentEffective96]
example : ¬ forestAmendmentEffective96 92 19870401 := by simp [forestAmendmentEffective96]
example : ¬ formerActReferenceRedirected97 True 4 := by simp [formerActReferenceRedirected97]
example : formerActReferenceRedirected97 True 65 := by simp [formerActReferenceRedirected97]
example : ministerNamedInArchive98 = .naturalResourcesAndWildlife := rfl

end QuebecLaw.StateDomainLands.Provisions105To129
