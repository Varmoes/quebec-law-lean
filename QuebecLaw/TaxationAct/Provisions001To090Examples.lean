import QuebecLaw.TaxationAct.Provisions001To090

namespace QuebecLaw.TaxationAct.Provisions001To090

example : soleRecipientDeathBenefitSubtraction True 2000 9000 1000 := by
  unfold soleRecipientDeathBenefitSubtraction
  decide

example : ¬ soleRecipientDeathBenefitSubtraction True 2000 9000 2000 := by
  unfold soleRecipientDeathBenefitSubtraction
  decide

example : ¬ soleRecipientDeathBenefitSubtraction False 2000 9000 1000 := by
  unfold soleRecipientDeathBenefitSubtraction
  decide

example : partitionRightProportionPreserved True 2 6 5 15 := by
  unfold partitionRightProportionPreserved
  decide

example : negativeFormulaFlooredAtZero True False (-10) 0 := by
  unfold negativeFormulaFlooredAtZero
  decide

example : giftAdvantageThresholdOrIntent True False 80 100 := by
  unfold giftAdvantageThresholdOrIntent
  decide

example : ¬ giftAdvantageThresholdOrIntent True False 81 100 := by
  unfold giftAdvantageThresholdOrIntent
  decide

example : giftAdvantageThresholdOrIntent True True 81 100 := by
  unfold giftAdvantageThresholdOrIntent
  decide

example : sojournerDeemedQuebecResident True True 183 := by
  unfold sojournerDeemedQuebecResident
  decide

example : ¬ sojournerDeemedQuebecResident True True 182 := by
  unfold sojournerDeemedQuebecResident
  decide

end QuebecLaw.TaxationAct.Provisions001To090
