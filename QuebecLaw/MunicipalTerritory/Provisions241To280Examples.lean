import QuebecLaw.MunicipalTerritory.Provisions241To280

namespace QuebecLaw.MunicipalTerritory.Provisions241To280

example : ¬ mediationExtensionAllowed 10 True True := by
  simp [mediationExtensionAllowed]

example : defaultArbitrationAwardTimely 250 190 210 := by
  unfold defaultArbitrationAwardTimely
  decide

example : ¬ defaultArbitrationAwardTimely 251 190 210 := by
  unfold defaultArbitrationAwardTimely
  decide

example : ¬ policeFireJointNoticeTimely 20 21 10 True := by
  simp [policeFireJointNoticeTimely]

example : rectificationObjectionTimely 60 True := by
  simp [rectificationObjectionTimely]

example : ¬ territorialObjectionBarredAfterValidation True True True := by
  simp [territorialObjectionBarredAfterValidation]

end QuebecLaw.MunicipalTerritory.Provisions241To280
