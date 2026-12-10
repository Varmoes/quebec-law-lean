import QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006

namespace QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006Examples

open QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006

example : constructionAdministratorName True False 19870101 .commissionDeLaConstructionDuQuebec :=
  ⟨True.intro, id, rfl⟩

example : pensionAdministratorName True False 20160101 .retraiteQuebec :=
  ⟨True.intro, id, rfl⟩

example : ¬ pensionPlanAdministrationSubstitution True True 19751119 :=
  fun substitution => (by decide : ¬ 19751120 ≤ 19751119) substitution.2.2

example : pensionPlanAdministrationSubstitution True True 19751120 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ pendingPensionProceedingSubstitution False True 19751120 :=
  fun substitution => substitution.1

example : entrustedPlanContinuityDuty True True True :=
  ⟨True.intro, fun _ => True.intro⟩

end QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006Examples
