import QuebecLaw.FrenchLanguage.CollegeInstructionAndEnrolment

namespace QuebecLaw.FrenchLanguage

example : section88_0_1_languageCategory false = .french := rfl

example : section88_0_2_requiredCoursesCompleted 0 3 True True :=
  Or.inr ⟨trivial, trivial, Nat.le_refl _⟩

example : ¬ section88_0_2_requiredCoursesCompleted 0 3 True False := fun courses =>
  courses.elim (by decide : ¬ 3 ≤ 0) (fun substitution => substitution.2.1)

example : ¬ section88_0_3_courseRequirements 44 True :=
  fun requirements => (by decide : ¬ 45 ≤ 44) requirements.1

example : section88_0_4_otherLanguageInstructionPermitted True True := ⟨trivial, trivial⟩

example : section88_0_5_totalForEnglishInstitutionsWithinBounds ⟨175, 1000, 175, 1000⟩ :=
  ⟨by decide, by decide, by decide, by decide⟩

example : ¬ section88_0_5_totalForEnglishInstitutionsWithinBounds ⟨176, 1000, 176, 1000⟩ :=
  fun bounds => (by decide : ¬ 1000 * 176 ≤ 175 * 1000) bounds.2.2.1

example : section88_0_6_englishInstructionTotalAtFrenchInstitutionsWithinBounds 20 1000 := by
  change 100 * 20 ≤ 2 * 1000
  decide

example : ¬ section88_0_7_studentInDefinedTotal False True True := fun member => member.1

example : section88_0_8_maximumSubsidizedCount 11 9 = 9 := rfl

example : section88_0_9_totalSubsidyDeduction 11 9 100 = 200 := rfl

example : section88_0_10_attestationQuotaForEnglishInstitutionsWithinBounds ⟨117, 1000, 117, 1000⟩ :=
  ⟨by decide, by decide, by decide, by decide⟩

example : section88_0_11_englishAttestationQuotaAtFrenchInstitutionsWithinBounds ⟨187, 1000, 187, 1000⟩ :=
  ⟨by decide, by decide, by decide, by decide⟩

example : section88_0_12_studentInAttestationQuota True True := ⟨trivial, trivial⟩

example : ¬ section88_0_13_permitCondition True False := fun requirement => requirement trivial

example : ¬ section88_0_14_budgetaryRulesTransmittal True False := fun duty => duty trivial

example : ¬ section88_0_15_otherLanguageActivityAllowed .appliedResearch True False :=
  fun permission => permission trivial

example : ¬ section88_0_16_programAuthorizationDuty True True False :=
  fun duty => duty ⟨trivial, trivial⟩

example : section88_0_17_uniformExamException True True := ⟨trivial, trivial⟩

example : section88_0_18_attestationLanguageRequirement False True True :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ section88_0_19_frenchUniversityInstructionDuty True False := fun duty => duty trivial

example : ¬ section88_0_20_publicResearchFundingDuty True False := fun duty => duty trivial

end QuebecLaw.FrenchLanguage
