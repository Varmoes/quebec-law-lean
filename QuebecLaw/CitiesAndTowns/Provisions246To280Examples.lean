import QuebecLaw.CitiesAndTowns.Provisions246To280

namespace QuebecLaw.CitiesAndTowns.Provisions246To280

example : ¬ OfficeStaffAppointment114_4 .designatedCouncillor 50000 True False := by
  simp [OfficeStaffAppointment114_4]
example : OfficeStaffAppointment114_4 .montrealBoroughMayor 10000 True False := by
  simp [OfficeStaffAppointment114_4]
example : AuthorizedPartyMayDesignate114_5 True False False 20 100 := by
  simp [AuthorizedPartyMayDesignate114_5]
example : ¬ PriorityRehireRequest114_9 True True True 61 := by simp [PriorityRehireRequest114_9]
example : AppropriationWithinCeiling114_11 100 (some 80) (some 120) := by
  unfold AppropriationWithinCeiling114_11; decide
example : MayoralDefaultShare114_12 2 = (1, 2) := rfl
example : ¬ ContractDisqualification116 True False True := by simp [ContractDisqualification116]
example : ¬ GoodsContractException116_0_1 True True False False True True True := by
  simp [GoodsContractException116_0_1]
example : ConstructionMaterialsLimit116_0_1 True 500000 := by simp [ConstructionMaterialsLimit116_0_1]
example : ¬ CompetentActorMayAppointLate116_1 True False := by simp [CompetentActorMayAppointLate116_1]

end QuebecLaw.CitiesAndTowns.Provisions246To280
