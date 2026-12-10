import QuebecLaw.FinancialSector.TribunalMemberEthics

namespace QuebecLaw.FinancialSector.TribunalMemberEthics

example : ¬ conflictDisclosureDutyMet True False := fun compliant => compliant trivial

example : ¬ outsideUnpaidRolePermitted True True True True False :=
  fun permitted => permitted.2.2.2.2

example : ¬ donationActivityIncompatible True True False := by
  intro incompatible
  rcases incompatible with outsideException | invokesStatus
  · exact outsideException.2 trivial
  · exact invokesStatus

example : donationActivityIncompatible True True True := Or.inr trivial

example : adviceExceptionApplies .french True True False := ⟨trivial, trivial⟩

example : ¬ adviceExceptionApplies .english True True False := fun applies => applies.2

example : partTimeMemberActivityBar True False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ enactedVersionApplies 20221214 True :=
  fun applies => (by decide : ¬ commencementDate ≤ 20221214) applies.1

example : enactedVersionApplies 20221215 True := ⟨by decide, trivial⟩

end QuebecLaw.FinancialSector.TribunalMemberEthics
