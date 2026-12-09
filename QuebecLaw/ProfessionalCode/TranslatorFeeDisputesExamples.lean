import QuebecLaw.ProfessionalCode.TranslatorFeeDisputes

namespace QuebecLaw.ProfessionalCode.TranslatorFeeDisputes

example : panelSize 1 199999 := by simp [panelSize, orderExpenseCap]

example : panelSize 3 200000 := by simp [panelSize, orderExpenseCap]

example : ¬ panelSize 1 200000 := by simp [panelSize, orderExpenseCap]

example : orderExpenseCap 100 1000 := by simp [panelSize, orderExpenseCap]

example : ¬ orderExpenseCap 101 1000 := by simp [panelSize, orderExpenseCap]

example : arbitrationApplication 30 True True := by simp [arbitrationApplication]

example : ¬ arbitrationApplication 31 True True := by simp [arbitrationApplication]

example : arbitrationForm True True True True True True True := by
  simp [arbitrationForm]

example : ¬ arbitratorOath True True True True True False := by
  simp [arbitratorOath]

end QuebecLaw.ProfessionalCode.TranslatorFeeDisputes
