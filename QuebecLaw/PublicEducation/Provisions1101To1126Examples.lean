import QuebecLaw.PublicEducation.Provisions1101To1126

namespace QuebecLaw.PublicEducation.Provisions1101To1126

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : montrealCouncilHoldover verified True True False := by
  simp [montrealCouncilHoldover, verified]

example : ¬ montrealCouncilHoldover verified True False False := by
  simp [montrealCouncilHoldover, verified]

example : ¬ legacySchoolBoardInstrumentContinues verified True True False True := by
  simp [legacySchoolBoardInstrumentContinues, verified]

example : adultEducationDirectiveReference verified 1993 400 False True := by
  simp [adultEducationDirectiveReference, verified]

example : ¬ adultEducationDirectiveReference verified 1993 458 False True := by
  simp [adultEducationDirectiveReference, verified]

example : specificEducationBodiesGeneralExclusion verified 619 True False := by
  simp [specificEducationBodiesGeneralExclusion, verified]

example : ¬ specificEducationBodiesGeneralExclusion verified 620 True False := by
  simp [specificEducationBodiesGeneralExclusion, verified]

example : ¬ specificEducationBodiesGeneralExclusion verified 657 True True := by
  simp [specificEducationBodiesGeneralExclusion, verified]

example : montrealTransitionalStandardizedAssessment verified 2002 500 (3 / 2) 750 :=
  ⟨trivial, Or.inr rfl, by decide⟩

example : ¬ legacyTeachingCredential unverified True := by
  simp [legacyTeachingCredential, unverified]

end QuebecLaw.PublicEducation.Provisions1101To1126
