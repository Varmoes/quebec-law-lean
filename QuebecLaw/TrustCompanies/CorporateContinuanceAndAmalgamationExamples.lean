import QuebecLaw.TrustCompanies.CorporateContinuanceAndAmalgamation

namespace QuebecLaw.TrustCompanies.CorporateContinuanceAndAmalgamation

example : ¬ depositCapacityInEdition .french True False := by simp [depositCapacityInEdition]
example : depositCapacityInEdition .english True False := by simp [depositCapacityInEdition]
example : ¬ mustSubmitConcurrentAuthorizationApplication True False True := by
  simp [mustSubmitConcurrentAuthorizationApplication]
example : ¬ mustSendInboundRecordToMinister True True := by simp [mustSendInboundRecordToMinister]
example : ¬ outboundAttestationComplies .french True False True := by
  simp [outboundAttestationComplies]
example : ¬ amalgamationApplicationComplies 2 True True True False := by
  simp [amalgamationApplicationComplies]
example : amalgamationAttachmentsComply True True True True False False True True True := by
  simp [amalgamationAttachmentsComply]
example : ¬ amalgamationAttachmentsComply True True False True False True False True True := by
  simp [amalgamationAttachmentsComply]

end QuebecLaw.TrustCompanies.CorporateContinuanceAndAmalgamation
