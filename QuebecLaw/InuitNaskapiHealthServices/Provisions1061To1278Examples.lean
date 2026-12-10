import QuebecLaw.InuitNaskapiHealthServices.Provisions1061To1278

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions1061To1278

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : earlyBoardVacancyUsesOriginalSelection applies True 18 := by
  simp [earlyBoardVacancyUsesOriginalSelection, applies]

example : ¬ earlyBoardVacancyUsesOriginalSelection applies True 19 := by
  simp [earlyBoardVacancyUsesOriginalSelection, applies]

example : ¬ amalgamationRequiresCouncilConsent applies True True False := by
  simp [amalgamationRequiresCouncilConsent, applies]

example : sections92Or161ContraventionFineNaturalPerson applies True True 250 := by
  simp [sections92Or161ContraventionFineNaturalPerson, applies]

example : ¬ sections92Or161ContraventionFineNaturalPerson applies True True 1251 := by
  simp [sections92Or161ContraventionFineNaturalPerson, applies]

example : preOctober1992GiftExemptFromSection277 applies True True 19920930 := by
  simp [preOctober1992GiftExemptFromSection277, applies]

example : ¬ preOctober1992GiftExemptFromSection277 applies True True 19921001 := by
  simp [preOctober1992GiftExemptFromSection277, applies]

example : ¬ legacyEnglishLanguageAccessProgramDeemedNewProgram inapplicable True True := by
  simp [legacyEnglishLanguageAccessProgramDeemedNewProgram, inapplicable]

end QuebecLaw.InuitNaskapiHealthServices.Provisions1061To1278
