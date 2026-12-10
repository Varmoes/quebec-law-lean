import QuebecLaw.ElectionAct1984.Provisions096To190

namespace QuebecLaw.ElectionAct1984.Provisions096To190

private def historical : Applicability := ⟨True, True⟩
private def notSaved : Applicability := ⟨True, False⟩

example : copiesToCandidate historical 20 True := by
  simp [copiesToCandidate, Applicability.verified, historical]
example : ¬ copiesToCandidate historical 19 True := by
  simp [copiesToCandidate, Applicability.verified, historical]
example : ¬ copiesToCandidate notSaved 20 True := by
  simp [copiesToCandidate, Applicability.verified, notSaved]
example : revisorQuorum historical 2 := by
  simp [revisorQuorum, Applicability.verified, historical]
example : ¬ revisorQuorum historical 1 := by
  simp [revisorQuorum, Applicability.verified, historical]
example : scheduledMonday historical 7 True True := by
  simp [scheduledMonday, Applicability.verified, historical]
example : scheduledMonday historical 8 True False := by
  simp [scheduledMonday, Applicability.verified, historical]
example : ¬ scheduledMonday historical 8 True True := by
  simp [scheduledMonday, Applicability.verified, historical]
example : nominationDeadline historical 16 840 True := by
  simp [nominationDeadline, Applicability.verified, historical]
example : ¬ nominationDeadline historical 16 841 True := by
  simp [nominationDeadline, Applicability.verified, historical]
example : nominationSignatureMinimum historical 60 True := by
  simp [nominationSignatureMinimum, Applicability.verified, historical]
example : ¬ nominationSignatureMinimum historical 60 False := by
  simp [nominationSignatureMinimum, Applicability.verified, historical]

end QuebecLaw.ElectionAct1984.Provisions096To190
