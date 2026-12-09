import QuebecLaw.DisclosureOfWrongdoings.LegalAdviceAndProtections

namespace QuebecLaw.DisclosureOfWrongdoings

example : inquiryIdentityProtected True True := by simp [inquiryIdentityProtected]

example : DisclosureLegalAdviceFacts.eligible
    ⟨False, True, True, False, False, True, True⟩ .ethicsCommissioner := by
  simp [DisclosureLegalAdviceFacts.eligible]

example : ¬ DisclosureLegalAdviceFacts.eligible
    ⟨True, False, False, True, False, False, False⟩ .publicProtector := by
  simp [DisclosureLegalAdviceFacts.eligible]

example : ¬ disclosureAdviceProvisionComplies True True False := by
  simp [disclosureAdviceProvisionComplies]

example : disclosureOfficialProceedingsBar .ethicsAndIntegrityOfficer True True := by
  simp [disclosureOfficialProceedingsBar]

example : ¬ disclosureRecourseBar .publicProtector .injunction True True := by
  simp [disclosureRecourseBar]

example : disclosureSummaryAnnulmentAllowed True True False True := by
  simp [disclosureSummaryAnnulmentAllowed]

example : disclosureInformationActionBar .publicProtectorEmployee .correctionAsOfRight True := by
  simp [disclosureInformationActionBar]

end QuebecLaw.DisclosureOfWrongdoings
