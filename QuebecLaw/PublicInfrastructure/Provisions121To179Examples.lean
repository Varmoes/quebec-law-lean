import QuebecLaw.PublicInfrastructure.Provisions121To179

namespace QuebecLaw.PublicInfrastructure.Provisions121To179

example : temporaryEmployeeRightsApply 20151112 True True :=
  ⟨by decide, by decide, True.intro, True.intro⟩

example : ¬ temporaryEmployeeRightsApply 20151113 True True :=
  fun facts => (by decide : ¬ (20151113 ≤ 20151112)) facts.2.1

example : ¬ legacyBylawContinues True False False :=
  fun facts => facts.2.1

example : legacyProjectMayBeIncludedWithoutNewAuthorization False True True :=
  Or.inr ⟨True.intro, True.intro⟩

example : ¬ transitionalRegulationPower 20141113 True True :=
  fun facts => Nat.lt_irrefl _ facts.1

example : loiSurLesInfrastructuresPubliquesTitreAutorise
    "Loi sur les infrastructures publiques" := rfl

end QuebecLaw.PublicInfrastructure.Provisions121To179
