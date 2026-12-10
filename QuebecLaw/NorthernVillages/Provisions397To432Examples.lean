import QuebecLaw.NorthernVillages.Provisions397To432

namespace QuebecLaw.NorthernVillages.Provisions397To432

example : ¬ quashingService344 True 0 := by simp [quashingService344]
example : ¬ delegateAct353 True True True True True := by simp [delegateAct353]
example : monthlyAlienationNoticeRequired356 False 1000001 := by simp [monthlyAlienationNoticeRequired356]
example : publicTenderRequired358 True False 10000000 := by simp [publicTenderRequired358]
example : ¬ invitationTenderRequired358_1 True False 2000000 := by simp [invitationTenderRequired358_1]
example : ¬ insuranceRenewalWithoutTender358_1_5 True True 48 13 := by
  simp [insuranceRenewalWithoutTender358_1_5]
example : soleSupplierNotice358_3_1 True True True True 15 5 := by simp [soleSupplierNotice358_3_1]
example : earliestContractDay358_3_2 20 18 = 25 := rfl
example : ¬ earlySigningMayProceed358_3_2 False True := by simp [earlySigningMayProceed358_3_2]

end QuebecLaw.NorthernVillages.Provisions397To432
