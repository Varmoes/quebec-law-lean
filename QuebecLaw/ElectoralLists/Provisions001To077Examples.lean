import QuebecLaw.ElectoralLists.Provisions001To077

namespace QuebecLaw.ElectoralLists.Provisions001To077

private def historical : Context := ⟨19830901, True, fun _ => True, fun _ => False⟩
private def replacement : Context := ⟨19850313, True, fun _ => True, fun _ => False⟩
private def saving : Context := ⟨19850313, True, fun _ => True, fun p => p = "53"⟩

example : ordinaryUrbanPollingSubdivision historical 2001 True False False := by
  simp [ordinaryUrbanPollingSubdivision, Context.sectionApplies, historical]

example : ¬ ordinaryUrbanPollingSubdivision historical 2000 True False False := by
  simp [ordinaryUrbanPollingSubdivision, Context.sectionApplies, historical]

example : ¬ ordinaryUrbanPollingSubdivision historical 2001 True False True := by
  simp [ordinaryUrbanPollingSubdivision, Context.sectionApplies, historical]

example : priorEnumeratorOath historical true 6 True True True := by
  simp [priorEnumeratorOath, Context.sectionApplies, historical]

example : ¬ priorEnumeratorOath replacement true 6 True True True := by
  simp [priorEnumeratorOath, Context.sectionApplies, replacement]

example : priorEnumeratorOath saving false 28 True True True := by
  simp [priorEnumeratorOath, Context.sectionApplies, saving]

example : ¬ enumeratorDomicile saving True := by
  simp [enumeratorDomicile, Context.sectionApplies, saving]

example : ¬ specialOralUrbanApplication historical True False True 2 := by
  simp [specialOralUrbanApplication, Context.sectionApplies, historical]

end QuebecLaw.ElectoralLists.Provisions001To077
