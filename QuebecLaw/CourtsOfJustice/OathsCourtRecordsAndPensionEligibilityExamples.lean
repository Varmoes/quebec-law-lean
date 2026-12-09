import QuebecLaw.CourtsOfJustice.OathsCourtRecordsAndPensionEligibility

namespace QuebecLaw.CourtsOfJustice.OathsCourtRecordsAndPensionEligibility

example : oathFeeAllowed 500 := by simp [oathFeeAllowed]

example : ¬ oathFeeAllowed 501 := by simp [oathFeeAllowed]

example : ¬ digitalPilotTermsComply False 3 1 := by simp [digitalPilotTermsComply]

example : pensionEligible True 100 5500 500 500 500 := by simp [pensionEligible]

example : ¬ pensionEligible True 100 5499 500 500 500 := by simp [pensionEligible]

example : transferredServiceCreditComplies 200 200 100 := by
  simp [transferredServiceCreditComplies]

end QuebecLaw.CourtsOfJustice.OathsCourtRecordsAndPensionEligibility
