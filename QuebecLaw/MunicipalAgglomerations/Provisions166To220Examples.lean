import QuebecLaw.MunicipalAgglomerations.Provisions166To220

namespace QuebecLaw.MunicipalAgglomerations.Provisions166To220

example : ¬ ShareFinancingRegimeApplies True 2009 2008 := by simp [ShareFinancingRegimeApplies]
example : ProportionalShare118_28 20 100 10000 2000 := by simp [ProportionalShare118_28]
example : ¬ StatutoryExclusions118_36_38 True 90 := by simp [StatutoryExclusions118_36_38]
example : AuthenticatedCopyRequired118_39 True true "99.1" := by
  simp [AuthenticatedCopyRequired118_39]
example : OrderChangeFor118Suffix 70 =
    some ⟨"1072-2005", ["47.7"], .insertDelegatedArrearsRule⟩ := rfl
example : ¬ OrderChangeApplies False 44 ⟨"1062-2005", ["47.1", "47.2"],
    .repealFormerProvisions⟩ := by simp [OrderChangeApplies]
example : ¬ DelegatedArrearsProceedsUse True True True True False True := by
  simp [DelegatedArrearsProceedsUse]

end QuebecLaw.MunicipalAgglomerations.Provisions166To220
