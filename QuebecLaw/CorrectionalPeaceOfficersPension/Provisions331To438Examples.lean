import QuebecLaw.CorrectionalPeaceOfficersPension.Provisions331To438

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions331To438

private def verified : Applicability := ⟨True⟩

example : earlyRegulationEffectAllowed verified .governmentEmployeesRetirement True
    19881231 19870101 :=
  ⟨trivial, trivial, by decide, 19870101, rfl, by decide⟩

example : ¬ earlyRegulationEffectAllowed verified .teachersPension True 19890101 19870101 :=
  fun h => (by decide : ¬ 19890101 < 19890101) h.2.2.1

example : ¬ earlyRegulationEffectAllowed verified .correctionalPeaceOfficersPension True
    19881231 19870101 := by
  simp [earlyRegulationEffectAllowed, verified, regulationEffectiveDateFloor]

example : section263Effective verified 205 .certainTeachersPlanReference 19860626 :=
  ⟨trivial, Or.inr ⟨by decide, rfl⟩, by decide⟩

example : ¬ section263Effective verified 205 .other 19860626 :=
  fun h => h.2.1.elim (by decide) (fun h => nomatch h.2)

example : ¬ section264Effective verified 163 none .correctionalPeaceOfficersPlanReference
    19870101 :=
  fun h => h.2.1 rfl

example : section264Effective verified 197 (some 2) .other 19870101 :=
  ⟨trivial, Or.inr rfl, by decide⟩

example : ¬ section264Effective verified 197 (some 3) .other 19870101 :=
  fun h => h.2.1.elim (by decide) (by decide)

example : section265Effective verified 256 19870623 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ section265Effective ⟨False⟩ 256 19870623 :=
  fun h => h.1

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions331To438
