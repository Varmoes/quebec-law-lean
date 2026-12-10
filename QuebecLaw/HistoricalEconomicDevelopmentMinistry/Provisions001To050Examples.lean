import QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions001To050

namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions001To050

private def verified : HistoricalContext := ⟨fun _ => True⟩

example : ¬ developmentSupportWithinAuthority verified True True True False := by
  simp [developmentSupportWithinAuthority]
example : developmentSupportWithinAuthority verified True True False False := by
  simp [developmentSupportWithinAuthority, verified]
example : annualManagementReportTabledOnTime verified True (.fiscalYearEnd 4) := by
  simp [annualManagementReportTabledOnTime, reportTriggerTimely, verified]
example : ¬ annualManagementReportTabledOnTime verified True (.assemblyResumption 16) := by
  simp [annualManagementReportTabledOnTime, reportTriggerTimely]
example : ¬ deputyMinisterSubdelegationComplies verified True False := by
  simp [deputyMinisterSubdelegationComplies]
example : ¬ documentMayBindMinister verified False True False := by
  simp [documentMayBindMinister]
example : ¬ signatureFacsimileAuthentic verified True True False := by
  simp [signatureFacsimileAuthentic]
example : ¬ digitalTranscriptionIsProofOfContents ⟨fun _ => False⟩ True True := by
  simp [digitalTranscriptionIsProofOfContents]

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Provisions001To050
