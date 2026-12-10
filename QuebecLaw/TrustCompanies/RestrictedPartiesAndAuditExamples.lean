import QuebecLaw.TrustCompanies.RestrictedPartiesAndAudit

namespace QuebecLaw.TrustCompanies.RestrictedPartiesAndAudit

example : ¬ contractApprovalRequired True True True True := fun h => h.2.2.2 trivial
example : auditorQualified False False True True True := Or.inr ⟨trivial, trivial, trivial⟩
example : dismissalNoticeCompliant True True True 5 := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ dismissalNoticeCompliant True True False 5 := by
  intro h
  rcases h.2.2 with days | permission
  · exact (by decide : ¬ 10 ≤ 5) days
  · exact permission
example : auditReportRequired False True := Or.inr trivial
example : qualifyingControlAcquisitionReportable True False False True :=
  ⟨trivial, Or.inl ⟨trivial, id⟩⟩
example : ¬ controlOrInterestNoticeRequired False False True := by
  intro h
  rcases h with noControl | interest
  · exact noControl
  · exact interest.1

end QuebecLaw.TrustCompanies.RestrictedPartiesAndAudit
