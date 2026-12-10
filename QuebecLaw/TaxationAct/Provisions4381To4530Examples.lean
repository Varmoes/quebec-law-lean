import QuebecLaw.TaxationAct.Provisions4381To4530

namespace QuebecLaw.TaxationAct.Provisions4381To4530

example : rcaReceiptDeductionCap 80 70 = 70 := rfl

example : educationRevocationNoticeGate True True 31 := by
  simp [educationRevocationNoticeGate]

example : ¬ educationRevocationNoticeGate True True 30 := by
  simp [educationRevocationNoticeGate]

example : homeBuyerGraceYearGate 2026 2029 := by
  simp [homeBuyerGraceYearGate]

example : ¬ homeBuyerGraceYearGate 2023 2027 := by
  simp [homeBuyerGraceYearGate]

example : homeBuyerRepaymentIncomeRatio 50 1500 0 0 0 50 := by
  simp [homeBuyerRepaymentIncomeRatio]

example : ¬ inApplicableEdition False (noIncomeFromDisabilityTransferAlone True) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions4381To4530
