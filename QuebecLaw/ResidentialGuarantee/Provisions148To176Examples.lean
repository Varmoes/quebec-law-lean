import QuebecLaw.ResidentialGuarantee.Provisions148To176

namespace QuebecLaw.ResidentialGuarantee.Provisions148To176

example : arbitrationAwardPublicationTimely ⟨True⟩ True 30 := by
  simp [arbitrationAwardPublicationTimely]

example : ¬ arbitrationAwardPublicationTimely ⟨True⟩ True 31 := by
  simp [arbitrationAwardPublicationTimely]

example : quarterlyCertificateFeesComply ⟨True⟩ True 2 12336 4934 := by
  simp [quarterlyCertificateFeesComply]

example : ¬ section140_4PenaltyWithinAuthority ⟨True⟩ True True True 25001 := by
  simp [section140_4PenaltyWithinAuthority]

example : ¬ contractorSignatureBindsManager ⟨False⟩ True := by
  simp [contractorSignatureBindsManager]

end QuebecLaw.ResidentialGuarantee.Provisions148To176
