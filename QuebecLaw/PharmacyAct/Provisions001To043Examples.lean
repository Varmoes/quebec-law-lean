import QuebecLaw.PharmacyAct.Provisions001To043

namespace QuebecLaw.PharmacyAct.Provisions001To043

example : ordinaryPermitEligibility True True False True True := by
  simp [ordinaryPermitEligibility]

example : ¬ ordinaryPermitEligibility True True False True False := by
  simp [ordinaryPermitEligibility]

example : ordinaryPharmacyOwnershipClass True False False True True True False False False := by
  simp [ordinaryPharmacyOwnershipClass]

example : ¬ ordinaryPharmacyOwnershipClass True False False True True False False False False := by
  simp [ordinaryPharmacyOwnershipClass]

example : publicAccessSupervisionGate True [(True, False), (False, True)] := by
  simp [publicAccessSupervisionGate]

example : ¬ publicAccessSupervisionGate True [(True, False), (False, False)] := by
  simp [publicAccessSupervisionGate]

example : openingClosingRelocationNoticeWindow True 90 := by
  simp [openingClosingRelocationNoticeWindow]

example : ¬ openingClosingRelocationNoticeWindow True 91 := by
  simp [openingClosingRelocationNoticeWindow]

end QuebecLaw.PharmacyAct.Provisions001To043
