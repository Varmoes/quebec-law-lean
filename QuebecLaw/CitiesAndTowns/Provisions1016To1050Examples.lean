import QuebecLaw.CitiesAndTowns.Provisions1016To1050

namespace QuebecLaw.CitiesAndTowns.Provisions1016To1050

example : ¬ thirdPartyRedemption True True True := by
  simp [thirdPartyRedemption]

example : repairInterestPercent 2 true = 30 := by decide

example : ¬ disasterLoanBidAllowed True True 1301 1000 300 := by
  simp [disasterLoanBidAllowed]

example : disasterPropertyAuctionTerms 20 True True := by
  simp [disasterPropertyAuctionTerms]

example : capitalLoanAbbreviatedContentsAllowed 30000 150000 10000000
    True False True := by
  simp [capitalLoanAbbreviatedContentsAllowed]

example : ¬ preCommencementExpenditureReserveAuthorized 15 100
    True True True False True := by
  simp [preCommencementExpenditureReserveAuthorized]

example : ¬ sinkingFundExemptionPayment True True True False := by
  simp [sinkingFundExemptionPayment]

example : municipalBondExecution True True False True True := by
  simp [municipalBondExecution]

end QuebecLaw.CitiesAndTowns.Provisions1016To1050
