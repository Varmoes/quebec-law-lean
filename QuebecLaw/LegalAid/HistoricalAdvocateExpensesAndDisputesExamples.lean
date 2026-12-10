import QuebecLaw.LegalAid.HistoricalAdvocateExpensesAndDisputes

namespace QuebecLaw.LegalAid.HistoricalAdvocateExpensesAndDisputes

private def verified : HistoricalContext := ⟨True⟩
private def unverified : HistoricalContext := ⟨False⟩

example : ¬ canPayExpense verified 110 100 True := by
  simp [canPayExpense, verified]

example : ¬ meetsTravelRadius verified 25 := by
  simp [meetsTravelRadius, verified]

example : ¬ qualifiesForGouinParking unverified True := by
  simp [qualifiesForGouinParking, unverified]

example : interruptsDisputePrescription verified True := ⟨trivial, trivial⟩

example : maySubmitToArbitration verified True False True True True True := by
  simp [maySubmitToArbitration, verified]

example : hasPrintedSunsetDate verified 20150907 := ⟨trivial, rfl⟩

example : ¬ hasPrintedSunsetDate verified 20130327 := by
  simp [hasPrintedSunsetDate, verified]

end QuebecLaw.LegalAid.HistoricalAdvocateExpensesAndDisputes
