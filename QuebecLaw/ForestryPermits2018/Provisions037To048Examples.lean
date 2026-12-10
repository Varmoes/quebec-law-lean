import QuebecLaw.ForestryPermits2018.Provisions037To048

namespace QuebecLaw.ForestryPermits2018.Provisions037To048

private def ordinary : Context := ⟨20180816, True⟩
private def allClauses : Context := ⟨20180920, True⟩

example : ¬ effective ⟨20180815, True⟩ := by simp [effective]
example : duesPayable ordinary True False := by simp [duesPayable, effective, ordinary]
example : modificationBarredForUnpaidDues ordinary False := by
  simp [modificationBarredForUnpaidDues, effective, ordinary]
example : renewalEntitlementConditions ordinary True True True True 50 100 := by
  simp [renewalEntitlementConditions, effective, ordinary]
example : ¬ renewalEntitlementConditions ordinary True True True True 49 100 := by
  simp [renewalEntitlementConditions, effective, ordinary]
example : mayRefuseRenewalForCessation ordinary 5 6 := by
  simp [mayRefuseRenewalForCessation, effective, ordinary]
example : chapterIVApplies ordinary .mining True := by
  simp [chapterIVApplies, effective, ordinary]
example : ¬ chapterIVApplies ⟨20180919, True⟩ .petroleum True := by
  simp [chapterIVApplies, effective]
example : ¬ petroleumApplicationDetailsRequired ordinary .petroleum := by
  simp [petroleumApplicationDetailsRequired, petroleumClauseEffective, effective, ordinary]
example : petroleumApplicationDetailsRequired allClauses .petroleum := by
  simp [petroleumApplicationDetailsRequired, petroleumClauseEffective, effective, allClauses]
example : ¬ mayRefuseIssueForPriorPermit ordinary True False False True True := by
  simp [mayRefuseIssueForPriorPermit]
example : mayRefuseIssueForPriorPermit ordinary True True False True True := by
  simp [mayRefuseIssueForPriorPermit, effective, ordinary]

end QuebecLaw.ForestryPermits2018.Provisions037To048
