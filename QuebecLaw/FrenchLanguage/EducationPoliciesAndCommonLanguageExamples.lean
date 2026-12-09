import QuebecLaw.FrenchLanguage.EducationPoliciesAndCommonLanguage

open QuebecLaw.FrenchLanguage

private def noEnglishInstruction : SharedEducationLanguagePolicyTopics :=
  ⟨True, True, True, False, False⟩

private def missingPriorityMeasures : SharedEducationLanguagePolicyTopics :=
  ⟨True, True, True, True, False⟩

example : section88_2_frenchInstitutionOrGovernmentBodyPolicy
    noEnglishInstruction True True True True True :=
  ⟨⟨trivial, trivial, trivial, False.elim⟩, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ section88_3_englishInstitutionPolicy missingPriorityMeasures True True True True :=
  fun h => h.1.2.2.2 trivial

example : ¬ section88_4_transmittalAndReview True False True True True :=
  fun h => h.1 trivial

example : ¬ section88_5_policyDissemination True False := And.right
example : ¬ section88_6_policyReporting True True False := fun h => h.2 trivial
example : ¬ section88_7_policyReview True True False := fun h => h.2 trivial
example : ¬ section88_8_participationInReviewAndReport True False True := fun h => h.2.1
example : section88_9_frenchHasListedCommonLanguageRole .distinctCultureParticipation := trivial
example : section88_10_immigrationPolicyRequirement True := trivial
example : ¬ section88_11_invitationToLearnFrench False True := And.left
example : ¬ section88_12_francisationQuebecServiceDuty True True False := fun h =>
  h ⟨trivial, trivial⟩
example : section88_12_workersIncluded True False 4 := ⟨trivial, Or.inr (by decide)⟩
example : ¬ section88_12_workersIncluded True False 5 := fun h =>
  h.2.elim id (by decide)
example : ¬ section88_13_frenchInstructionInEnglishEducationDuty True True False := fun h =>
  (h trivial).2
example : ¬ section88_14_governmentMeasures True False := And.right
example : section88_15_interpretationRespectsProtectiveLanguageRights True := trivial
example : section88_16_provisionsPrevail True True False :=
  ⟨trivial, trivial, False.elim⟩
example : ¬ section88_16_provisionsPrevail True True True := fun h => h.2.2 trivial
