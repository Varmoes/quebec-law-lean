import QuebecLaw.EnvironmentQuality.Provisions406To450

open QuebecLaw.EnvironmentQuality.Provisions406To450

example : newTariffChangeBarred 11 ∧ ¬ newTariffChangeBarred 12 := by
  unfold newTariffChangeBarred
  decide

example : tariffCostRecipient false = .producer := rfl

example : residualMaterialsNeighbourNoticeRequired True False False True := by
  unfold residualMaterialsNeighbourNoticeRequired
  decide

example : ¬ unauthorizedResidualMaterialsDuty True False := by
  unfold unauthorizedResidualMaterialsDuty
  decide

example : ¬ accidentalReleaseNeighbourNoticeRequired True False False := by
  unfold accidentalReleaseNeighbourNoticeRequired
  decide

example : ¬ hazardousResidualRegisterRequired True True := by
  unfold hazardousResidualRegisterRequired
  decide

example : ¬ hazardousRetentionAuthorizationRequired 24 True ∧
    hazardousRetentionAuthorizationRequired 25 True := by
  unfold hazardousRetentionAuthorizationRequired
  decide

example : firstParagraphHazardousAuthorizationTermComplies 5 ∧
    ¬ firstParagraphHazardousAuthorizationTermComplies 6 := by
  unfold firstParagraphHazardousAuthorizationTermComplies
  decide
