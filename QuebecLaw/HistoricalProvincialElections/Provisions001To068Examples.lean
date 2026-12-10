import QuebecLaw.HistoricalProvincialElections.Provisions001To068

namespace QuebecLaw.HistoricalProvincialElections.Provisions001To068

private def verifiedHistorical : Context := ⟨19840301, True, fun _ => True, fun _ => False⟩
private def withoutSaving : Context := ⟨19850313, True, fun _ => True, fun _ => False⟩
private def withSpecificSaving : Context := ⟨19850313, True, fun _ => True, fun p => p = "26"⟩

example : historicElectorQualification verifiedHistorical 18 12 True False := by
  simp [historicElectorQualification, Context.sectionApplies, verifiedHistorical]

example : ¬ historicElectorQualification verifiedHistorical 18 11 True False := by
  simp [historicElectorQualification, Context.sectionApplies, verifiedHistorical]

example : nominationSignatureMinimum verifiedHistorical 60 True True := by
  simp [nominationSignatureMinimum, Context.sectionApplies, verifiedHistorical]

example : ¬ nominationSignatureMinimum verifiedHistorical 59 True True := by
  simp [nominationSignatureMinimum, Context.sectionApplies, verifiedHistorical]

example : ¬ nominationSignatureMinimum withoutSaving 60 True True := by
  simp [nominationSignatureMinimum, Context.sectionApplies, withoutSaving]

example : nominationSignatureMinimum withSpecificSaving 60 True True := by
  simp [nominationSignatureMinimum, Context.sectionApplies, withSpecificSaving]

example : ¬ historicElectorQualification withSpecificSaving 18 12 True False := by
  simp [historicElectorQualification, Context.sectionApplies, withSpecificSaving]

example : nominationFilingDeadline verifiedHistorical True 16 840 := by
  simp [nominationFilingDeadline, Context.sectionApplies, verifiedHistorical]

example : ¬ nominationFilingDeadline verifiedHistorical True 16 841 := by
  simp [nominationFilingDeadline, Context.sectionApplies, verifiedHistorical]

end QuebecLaw.HistoricalProvincialElections.Provisions001To068
