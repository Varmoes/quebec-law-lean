import QuebecLaw.CreeInuitNaskapiEducation.Provisions101To150

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions101To150

private def applicable : Applicability := ⟨True⟩

example : ¬ neighboringSchoolTaxPayable applicable True False := by
  simp [neighboringSchoolTaxPayable, applicable]

example : ¬ cessationNoticeQualifies applicable True False True True := by
  simp [cessationNoticeQualifies, applicable]

example : ¬ schoolTaxPayableAfterCessation applicable True True False := by
  simp [schoolTaxPayableAfterCessation, schoolBoardJurisdictionBegins, applicable]

example : schoolBoardNameChangeEffective applicable True True True True 8 := by
  simp [schoolBoardNameChangeEffective, applicable]

example : ¬ schoolBoardNameChangeEffective applicable True True True True 7 := by
  simp [schoolBoardNameChangeEffective, applicable]

example : executiveCommissionerCompositionComplies applicable 9 3 True True True := by
  simp [executiveCommissionerCompositionComplies, applicable]

example : ¬ executiveCommissionerCompositionComplies applicable 10 3 True True True := by
  simp [executiveCommissionerCompositionComplies, applicable]

example : ¬ interimBoardPowersAuthorized applicable .administrator True False False := by
  simp [interimBoardPowersAuthorized, applicable]

example : interimBoardPowersAuthorized applicable .minister True False False := by
  simp [interimBoardPowersAuthorized, applicable]

example : ¬ dissentientCommissionerRuleExtends applicable True True False True := by
  simp [dissentientCommissionerRuleExtends, applicable]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions101To150
