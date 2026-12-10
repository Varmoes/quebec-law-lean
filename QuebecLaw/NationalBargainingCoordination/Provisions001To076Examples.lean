import QuebecLaw.NationalBargainingCoordination.Provisions001To076

namespace QuebecLaw.NationalBargainingCoordination.Provisions001To076

private def applicable : Applicability := ⟨True⟩

example : ¬ ramqInformationCommunicationGate applicable True False True True := by
  simp [ramqInformationCommunicationGate, applicable]

example : governmentBargainingReassignment applicable 180 True False True := by
  simp [governmentBargainingReassignment, applicable]

example : ¬ governmentBargainingReassignment applicable 179 True False True := by
  simp [governmentBargainingReassignment, applicable]

example : ¬ ordinaryBargainingProposalsTimely applicable 149 60 True := by
  simp [ordinaryBargainingProposalsTimely, applicable]

example : salaryScaleProposalsTimely applicable 30 30 True := by
  simp [salaryScaleProposalsTimely, applicable]

example : ¬ salaryScaleProposalsTimely applicable 30 31 True := by
  simp [salaryScaleProposalsTimely, applicable]

example : privateInstitutionBindingDate applicable True True none 365 365 := by
  simp [privateInstitutionBindingDate, applicable]

example : ¬ privateInstitutionBindingDate applicable True True (some 366) 365 366 := by
  simp [privateInstitutionBindingDate, applicable]

example : ¬ collectiveAgreementSignatureProof applicable false False True True True False := by
  simp [collectiveAgreementSignatureProof, applicable]

example : expiredAgreementTermsContinue applicable True False := by
  simp [expiredAgreementTermsContinue, applicable]

example : ¬ publicServiceBargainingImportedRules applicable 26 True := by
  simp [publicServiceBargainingImportedRules, applicable]

example : ¬ healthAgreementPreferenceTiming ⟨False⟩ 240 True := by
  simp [healthAgreementPreferenceTiming]

end QuebecLaw.NationalBargainingCoordination.Provisions001To076
