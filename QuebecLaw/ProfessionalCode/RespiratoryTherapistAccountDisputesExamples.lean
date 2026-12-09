import QuebecLaw.ProfessionalCode.RespiratoryTherapistAccountDisputes

namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistAccountDisputes

def exampleCase : VersionContext := ⟨20160101, True⟩

example : councilSizeCompliant exampleCase 100000 3 := by
  simp [councilSizeCompliant, VersionContext.applies, exampleCase]

example : councilSizeCompliant exampleCase 99999 1 := by
  simp [councilSizeCompliant, VersionContext.applies, exampleCase]

example : arbitrationExpensesWithinCap exampleCase 100 1000 := by
  simp [arbitrationExpensesWithinCap, VersionContext.applies, exampleCase]

example : ¬ arbitrationExpensesWithinCap exampleCase 101 1000 := by
  simp [arbitrationExpensesWithinCap]

example : (ArbitrationApplicationForm.mk True True True True True True True).compliant := by
  simp [ArbitrationApplicationForm.compliant]

example : ¬ (ArbitratorOathForm.mk True False True True True True).compliant := by
  simp [ArbitratorOathForm.compliant]

end QuebecLaw.ProfessionalCode.RespiratoryTherapistAccountDisputes
