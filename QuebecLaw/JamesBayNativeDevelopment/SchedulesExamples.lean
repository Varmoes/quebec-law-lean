import QuebecLaw.JamesBayNativeDevelopment.Schedules

open QuebecLaw.JamesBayNativeDevelopment.Schedules

example : capitalPayments.length = 10 := by decide
example : (capitalPayments.map CapitalPayment.dollars).sum = 4000000 := by decide
example : (capitalPayments.map CapitalPayment.shares).sum = 4000 := by decide
example : CapitalPayment.mk 19870415 250000 250 ∈ capitalPayments := by decide
example : ¬ predecessorRepealed True False := by simp [predecessorRepealed]
