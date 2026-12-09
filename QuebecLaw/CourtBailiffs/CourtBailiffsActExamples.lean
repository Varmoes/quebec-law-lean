import QuebecLaw.CourtBailiffs.CourtBailiffsAct

namespace QuebecLaw.CourtBailiffs.CourtBailiffsAct

example : ¬ formerPartnerNameAllowed True True False := by simp [formerPartnerNameAllowed]

example : reservedActivityAuthorized True False True False := by
  simp [reservedActivityAuthorized]

example : ¬ municipalCourtBailiffEligible False := by simp [municipalCourtBailiffEligible]

example : ¬ legacyPermitDistrictComplies True False := by simp [legacyPermitDistrictComplies]

example : ¬ consolidationRepealApplies True True True := by simp [consolidationRepealApplies]

end QuebecLaw.CourtBailiffs.CourtBailiffsAct
