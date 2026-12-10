import QuebecLaw.LandUsePlanning.Provisions721To765

namespace QuebecLaw.LandUsePlanning.Provisions721To765

example : legacyPlanContinues True True False := by
  simp [legacyPlanContinues]

example : cadastralReferenceDate (some 19821129) = 19821130 := by decide
example : cadastralReferenceDate (some 19821201) = 19821201 := by decide

example : publicAcquisitionAcquiredRights True True True := by
  simp [publicAcquisitionAcquiredRights]

example : ¬ publicAcquisitionReinstatementPermissible True True True False True False := by
  simp [publicAcquisitionReinstatementPermissible]

example : ¬ reinstatementResponseCompliant True False True False := by
  simp [reinstatementResponseCompliant]

example : rcmCouncilCapacity .montreal = .agglomerationCouncil := rfl
example : excludedRcmProvisions .laval = .chapterTwoOneBylawsExcept79One := rfl

example : territorialApplicationExcluded False True := by
  simp [territorialApplicationExcluded]

example : ¬ combinedDocumentReplacementCompliant True True True False := by
  simp [combinedDocumentReplacementCompliant]

example : ¬ ministerialDelegationAuthorized True True False := by
  simp [ministerialDelegationAuthorized]

end QuebecLaw.LandUsePlanning.Provisions721To765
