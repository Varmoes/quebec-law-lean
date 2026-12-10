import QuebecLaw.ExecutiveCouncil.Provisions001To041

namespace QuebecLaw.ExecutiveCouncil.Provisions001To041

example : ¬ agreementApprovalAndSignaturePrerequisitesMet ⟨True⟩ False True False False := by
  simp [agreementApprovalAndSignaturePrerequisitesMet]

example : agreementApprovalAndSignaturePrerequisitesMet ⟨True⟩ True False True True := by
  simp [agreementApprovalAndSignaturePrerequisitesMet]

example : ¬ otherStatutorySignatureRequired ⟨True⟩ True True := by
  simp [otherStatutorySignatureRequired]

example : ¬ departmentRecordCopyAuthenticated ⟨False⟩ True True := by
  simp [departmentRecordCopyAuthenticated]

end QuebecLaw.ExecutiveCouncil.Provisions001To041
