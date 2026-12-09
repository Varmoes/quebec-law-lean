import QuebecLaw.FrenchLanguage.SchoolInstructionEligibility

namespace QuebecLaw.FrenchLanguage

example : ¬ section74_mayRequest False True True := fun applicant =>
  applicant.elim id (fun custodian => custodian.2 trivial)

example : ¬ section75_designeesInformationRequirements True True True False :=
  fun requirements => (requirements trivial).2 trivial

example : section76_parentHistoricalEligibilityRoute True True False True :=
  ⟨trivial, Or.inl ⟨trivial, trivial⟩⟩

example : section76_1_deemedInstructionForSection73 .section86_1 True := trivial

example : section77_certificateAbsolutelyNull False True := Or.inr trivial

example : ¬ section78_ministerMayRevokeCertificate False := id

example : section78_1_permittingInstructionProhibited True True := ⟨trivial, trivial⟩

example : section78_2_circumventionProhibited False False True := Or.inr trivial

example : section78_3_conductProhibited False True := Or.inr trivial

example : ¬ section79_newEnglishInstructionAuthorization False False :=
  fun authority => authority.elim id id

example : section80_procedureMayBeRegulated .filingDeadline True := trivial

example : section81_learningDisabilityExemption True True True := ⟨trivial, trivial, trivial⟩

example : ¬ section83_4_mayContestBeforeAdministrativeTribunal .section84_1 61 :=
  fun contest => (by decide : ¬ 61 ≤ 60) contest

example : ¬ section84_secondaryCertificateFrenchCondition True False := fun condition => condition.2

example : section84_1_extendedEndDate 5 9 = 9 := rfl

example : ¬ section85_otherTemporaryStayExemption True True True True :=
  fun exemption => exemption.2.2.1 trivial

example : ¬ section85_1_humanitarianEligibilityGround True True True True 31 :=
  fun decision => (by decide : ¬ 31 ≤ 30) decision.2.2.2.2

example : section86_reciprocityRegulationPower True := trivial

example : section86_1_orderRoute True True False False True :=
  ⟨trivial, trivial, Or.inr (Or.inr trivial)⟩

example : section87_actDoesNotPreventIndigenousInstruction False True := Or.inr trivial

example : section88_languageRecognized .kativik .inuktitut := trivial

end QuebecLaw.FrenchLanguage
