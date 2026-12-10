import QuebecLaw.PublicAdministration.SigningRegulation

open QuebecLaw.PublicAdministration.SigningRegulation

example : maySignAlone True True True False True False := by simp [maySignAlone]
example : ¬ maySignAlone False True True True False False := by simp [maySignAlone]
example : amountForThreshold [5000, 10000] = 15000 := rfl
example : riderWithinCeiling 1000 1000 := by simp [riderWithinCeiling]
example : associateSupplyAmountAuthorized .french False 25000 := by
  simp [associateSupplyAmountAuthorized]
example : ¬ associateSupplyAmountAuthorized .english False 25000 := by
  simp [associateSupplyAmountAuthorized]
example : associateSupplyAmountAuthorized .english True 25001 := by
  simp [associateSupplyAmountAuthorized]
example : materialResourcesSupplyCeiling true = 250000 := rfl
example : financialResourcesSupplyCeiling false = 20000 := rfl

example : ¬ archivedSigningVersionApplies True 20211112 := by
  simp [archivedSigningVersionApplies]
example : archivedSigningVersionApplies True 20211113 := by
  simp [archivedSigningVersionApplies]
example : ¬ archivedSigningVersionApplies True 20240522 := by
  simp [archivedSigningVersionApplies]

example : administrativeDirectorGeneralDocumentScope .french False (.construction 300000) := by
  simp [administrativeDirectorGeneralDocumentScope]

example : ¬ administrativeDirectorGeneralDocumentScope .french False (.retentionSchedule false) := by
  simp [administrativeDirectorGeneralDocumentScope]

example : ¬ materialResourcesDocumentScope True (.services .legal false true false 1) := by
  simp [materialResourcesDocumentScope]

example : ¬ financialResourcesDocumentScope (.services .other true false true 10000) := by
  simp [financialResourcesDocumentScope]

example : directorGeneralOrSeniorDirectorDocumentScope (.services .travel true false false 25000) := by
  simp [directorGeneralOrSeniorDirectorDocumentScope]

example : ¬ directorGeneralOrSeniorDirectorDocumentScope (.services .travel true false false 25001) := by
  simp [directorGeneralOrSeniorDirectorDocumentScope]

example : humanResourcesDirectorDocumentScope .debtorIncomeGarnishmentDeclaration := by
  simp [humanResourcesDirectorDocumentScope]

example : directorDocumentScope (.services .specifiedSpecialist false true false 10000) := by
  simp [directorDocumentScope]

example : ¬ financialResourcesDocumentScope (.services .specifiedSpecialist false true false 10000) := by
  simp [financialResourcesDocumentScope]

example : assistantDirectorDocumentScope (.services .specifiedSpecialist false true false 25000) := by
  simp [assistantDirectorDocumentScope]

example : ¬ assistantDirectorDocumentScope (.services .other false true false 1) := by
  simp [assistantDirectorDocumentScope]

example : replacesFormerSigningRegulation "A-6.01" 4 := by simp [replacesFormerSigningRegulation]
