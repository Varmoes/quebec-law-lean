import QuebecLaw.FinancialSector.AuthorityAndInvestigations

namespace QuebecLaw.FinancialSector.AuthorityAndInvestigations

example : authorityAssetsAnswerForAuthorityObligation True True := ⟨trivial, trivial⟩

example : annualOnlinePublicationCompliant True True True False 6 29 :=
  fun _ => ⟨Or.inr ⟨rfl, by decide⟩, trivial, fun notCreditAgent => notCreditAgent trivial⟩

example : ¬ annualOnlinePublicationCompliant True True True True 6 30 := by
  intro compliant
  rcases (compliant trivial).1 with earlierMonth | june
  · exact Nat.lt_irrefl 6 earlierMonth
  · exact Nat.lt_irrefl 30 june.2

example : ¬ inspectionDesignationAvailable True True True True True :=
  fun available => available.2.1 trivial

example : ¬ commissionerPowerAvailable True True True :=
  fun available => available.2.2 trivial

example : ¬ investigationCommunicationMayBeProhibited True True :=
  fun mayProhibit => mayProhibit.2 trivial

example : ¬ obtainedInformationUseCompliant True True False :=
  fun compliant => compliant ⟨trivial, trivial⟩

example : ¬ regulatoryRecipientSafeguardsMet True True True True :=
  fun compliant => compliant.2 trivial trivial

example : ¬ protectedDisclosureAvailable True True True True :=
  fun available => available.2.2.2 trivial

end QuebecLaw.FinancialSector.AuthorityAndInvestigations
