import QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082

namespace QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082Examples

open QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082

example : ¬ integratedEnergyPlanPlanningCycle False 6 25 :=
  fun plan => plan.1

example : integratedEnergyPlanPlanningCycle True 6 25 :=
  ⟨True.intro, rfl, rfl⟩

example : ¬ burdenReductionAmendmentGate True True True True False :=
  fun amendment => amendment.2.2.2.2

example : researchFundBoardQuorum True True 15 8 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : ¬ researchFundBoardQuorum True True 16 8 :=
  fun quorum => (by decide : ¬ 16 < 2 * 8) quorum.2.2.2

example : ethicsCommissionOrdinaryTermLimit True 3 1 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ formerMinistryReferenceSubstitutionGate True True False True :=
  fun substitution => substitution.2.2.2 True.intro

end QuebecLaw.EconomyInnovationEnergyMinistry.Provisions001To082Examples
