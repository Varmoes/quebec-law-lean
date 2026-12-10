import QuebecLaw.SustainableForestDevelopment.Provisions139To207

namespace QuebecLaw.SustainableForestDevelopment.Provisions139To207

example : forestInfrastructureIndemnityEligibility True True False True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

example : ¬ forestTimberUnpaidBalanceBearsInterest 29 True True :=
  fun facts => (by decide : ¬ (30 ≤ 29)) facts.2.2

example : privateForestAgencyPlanDeemedConsistent False True :=
  Or.inr True.intro

example : ¬ privateForestAgencyWorkFundingPermitted True True False :=
  fun facts => facts.2.2

example : privateForestAgencyAnnualCommitmentsWithinFunds 100 100 :=
  Nat.le_refl 100

example : woodProcessingPlantControlChangeNoticeTimely 60 True True :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ woodProcessingPermitSuspensionProcessCore 9 True True True :=
  fun facts => (by decide : ¬ (10 ≤ 9)) facts.2.2.1

end QuebecLaw.SustainableForestDevelopment.Provisions139To207
