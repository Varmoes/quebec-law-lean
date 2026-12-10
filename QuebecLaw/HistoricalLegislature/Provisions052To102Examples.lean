import QuebecLaw.HistoricalLegislature.Provisions052To102

namespace QuebecLaw.HistoricalLegislature.Provisions052To102

private def historical : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : monthlyPensionDeduction historical 10000 800 True False := by
  simp [monthlyPensionDeduction, Applicability.verified, historical]
example : monthlyPensionDeduction historical 10000 1000 True True := by
  simp [monthlyPensionDeduction, Applicability.verified, historical]
example : ¬ monthlyPensionDeduction unverified 10000 1000 True True := by
  simp [monthlyPensionDeduction, Applicability.verified, unverified]
example : ordinaryPensionTable historical 60 2 12800 6000 True := by
  simp [ordinaryPensionTable, Applicability.verified, historical]
example : ordinaryPensionTable historical 96 2 12800 9600 True := by
  simp [ordinaryPensionTable, Applicability.verified, historical]
example : ¬ ordinaryPensionTable historical 60 1 12800 6000 True := by
  simp [ordinaryPensionTable, Applicability.verified, historical]
example : ¬ pensionSuspendedOnReturn historical 71 True := by
  simp [pensionSuspendedOnReturn, Applicability.verified, historical]
example : historicalIncrease1969 historical 1968 2 := by
  simp [historicalIncrease1969, Applicability.verified, historical]
example : annualPensionIndexation historical 1969 100 103 100 103 True True := by
  simp [annualPensionIndexation, Applicability.verified, historical]

end QuebecLaw.HistoricalLegislature.Provisions052To102
