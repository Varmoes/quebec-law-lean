import QuebecLaw.ElectoralLists.Provisions078To154

namespace QuebecLaw.ElectoralLists.Provisions078To154

private def historical : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : sendPrintedLists historical 15 True True True True := by
  simp [sendPrintedLists, Applicability.verified, historical]
example : ¬ sendPrintedLists historical 16 True True True True := by
  simp [sendPrintedLists, Applicability.verified, historical]
example : ¬ sendPrintedLists unverified 15 True True True True := by
  simp [sendPrintedLists, Applicability.verified, unverified]
example : urbanQuorum historical 2 := by
  simp [urbanQuorum, Applicability.verified, historical]
example : ¬ urbanQuorum historical 1 := by
  simp [urbanQuorum, Applicability.verified, historical]
example : ruralPersonalEntryOrStriking historical True False False True True := by
  simp [ruralPersonalEntryOrStriking, Applicability.verified, historical]
example : ¬ urbanPersonalEntryOrStriking historical True False False True True := by
  simp [urbanPersonalEntryOrStriking, Applicability.verified, historical]
example : ruralRevisionSource historical True False True := by
  simp [ruralRevisionSource, Applicability.verified, historical]
example : ¬ residualEnumerationOffence historical True True True := by
  simp [residualEnumerationOffence, Applicability.verified, historical]

end QuebecLaw.ElectoralLists.Provisions078To154
