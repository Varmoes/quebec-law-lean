import QuebecLaw.LandUsePlanning.Provisions496To540

namespace QuebecLaw.LandUsePlanning.Provisions496To540

example : ¬ registrationNotification145_41_3 True True True 21 := by simp [registrationNotification145_41_3]
example : acquisitionGate145_41_5 True True False True False 60 0 := by simp [acquisitionGate145_41_5]
example : ¬ housingProjectAuthorization145_45 True True False False True False 3 100 100 := by
  simp [housingProjectAuthorization145_45]
example : authorizationConditionFineDollars145_49 false true = 4000 := rfl
example : municipalMemberTraining147_1 True False 10 := by simp [municipalMemberTraining147_1]
example : ¬ publicNoticeWaiver148_0_2_1 True False := by simp [publicNoticeWaiver148_0_2_1]
example : ¬ tenantDeparture148_0_13 True True False := by simp [tenantDeparture148_0_13]
example : leaseExtends148_0_16 True True := by simp [leaseExtends148_0_16]

end QuebecLaw.LandUsePlanning.Provisions496To540
