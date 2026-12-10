import QuebecLaw.PublicTransitAuthorities.Provisions115To171

namespace QuebecLaw.PublicTransitAuthorities.Provisions115To171

example : ¬ transitDirectorContractingMisconductGround True False False := by
  simp [transitDirectorContractingMisconductGround]

example : transitContractingSolidaryLiabilityGround True False True := by
  simp [transitContractingSolidaryLiabilityGround]

example : transitDirectorDisqualificationYears = 2 := by decide

example : ¬ transitContractingRatepayerRecourse True true False True := by
  simp [transitContractingRatepayerRecourse]

example : transitGrantFundedPropertyAlienationComplies 25000 True False := by
  simp [transitGrantFundedPropertyAlienationComplies]

example : ¬ transitGrantFundedPropertyAlienationComplies 25001 True False := by
  simp [transitGrantFundedPropertyAlienationComplies]

end QuebecLaw.PublicTransitAuthorities.Provisions115To171
