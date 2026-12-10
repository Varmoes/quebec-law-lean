import QuebecLaw.NorthernVillages.Provisions109To144

namespace QuebecLaw.NorthernVillages.Provisions109To144

example : ¬ NorthernSpecialSittingNoticeTimely True 23 := by
  simp [NorthernSpecialSittingNoticeTimely]

example : ¬ NorthernOrdinaryCouncilVoteCarries False 6 3 := by
  simp [NorthernOrdinaryCouncilVoteCarries]

example : NorthernSpecialSittingMatterMayBeConsidered False True True := by
  simp [NorthernSpecialSittingMatterMayBeConsidered]

end QuebecLaw.NorthernVillages.Provisions109To144
