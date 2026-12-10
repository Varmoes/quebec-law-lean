import QuebecLaw.MunicipalOfficerProtection.Provisions001To009

open QuebecLaw.MunicipalOfficerProtection.Provisions001To009

example : respectsStatutoryPurposes True True True True True := by simp [respectsStatutoryPurposes]
example : isElectedOfficer False True := by simp [isElectedOfficer]
example : ¬ mayApplyForInjunction True True True True False False := by
  simp [mayApplyForInjunction]
example : mayApplyForInjunction True True False True True False := by
  simp [mayApplyForInjunction]
example : ¬ mayApplyForInjunction True True True False False True := by
  simp [mayApplyForInjunction]
example : sittingDisorderFine True True 50 := by simp [sittingDisorderFine]
example : ¬ sittingDisorderFine True True 501 := by simp [sittingDisorderFine]
example : intimidationFine True True True 1500 := by simp [intimidationFine]
example : ¬ intimidationFine True True False 500 := by simp [intimidationFine]
example : municipalityMustCoverCosts True True True False := by
  simp [municipalityMustCoverCosts]
example : ¬ municipalityMustCoverCosts True True True True := by
  simp [municipalityMustCoverCosts]
example : ¬ territorialProsecutionRequirements True True False True := by
  simp [territorialProsecutionRequirements]
example : section4ProsecutionBarred True True := by simp [section4ProsecutionBarred]
example : ¬ section5ProsecutionBarred True False := by simp [section5ProsecutionBarred]
example : administeringMinister = .municipalAffairsRegionsAndLandOccupancy := rfl
