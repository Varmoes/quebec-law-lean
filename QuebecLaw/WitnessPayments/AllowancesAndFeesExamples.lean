import QuebecLaw.WitnessPayments.AllowancesAndFees

namespace QuebecLaw.WitnessPayments.AllowancesAndFees

example : certifiedAmountPayable 3000 1700 true = some 4700 := by decide

example : certifiedAmountPayable 3000 1700 false = none := by decide

example : ¬ defenceIssuanceFeesCovered False True True True := by
  simp [defenceIssuanceFeesCovered]

example : defenceServiceFeesPayableFromPublicFunds = false := by rfl

end QuebecLaw.WitnessPayments.AllowancesAndFees
