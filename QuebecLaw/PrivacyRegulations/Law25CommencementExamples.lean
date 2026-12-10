import QuebecLaw.PrivacyRegulations.Law25Commencement

namespace QuebecLaw.PrivacyRegulations.Law25Commencement

example : commencement .privateSectorIncidentProvisions = .date 20220922 := rfl

example : commencement .privateSectorIncidentRegulationAuthority = .date 20220922 := rfl

example : ¬ effectiveOn (commencement .privateSectorDataPortability) 20240921 True := by
  unfold commencement effectiveOn
  decide

example : effectiveOn (commencement .privateSectorDataPortability) 20240922 False := by
  unfold commencement effectiveOn
  decide

example : ¬ effectiveOn (commencement .creditAssessmentOffence) 20240922 False := id

example : creditAssessmentOffenceEffectiveOn 20230201 := by
  apply Nat.le_refl

example : ¬ creditAssessmentOffenceEffectiveOn 20230131 := by
  unfold creditAssessmentOffenceEffectiveOn effectiveOn commencement
  decide

end QuebecLaw.PrivacyRegulations.Law25Commencement
