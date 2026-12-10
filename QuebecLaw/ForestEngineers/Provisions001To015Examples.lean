import QuebecLaw.ForestEngineers.Provisions001To015

namespace QuebecLaw.ForestEngineers.Provisions001To015

example : ¬ annualMeetingDeadlineSatisfied ⟨True⟩ 10 := by
  simp [annualMeetingDeadlineSatisfied]

example : ¬ reservedTitleUseProhibited ⟨True⟩ True True True := by
  simp [reservedTitleUseProhibited]

example : ¬ engineeringJurisdictionShared ⟨False⟩ True True := by
  simp [engineeringJurisdictionShared]

example : regulatedReservedActExceptionApplies ⟨True⟩ True True := by
  simp [regulatedReservedActExceptionApplies]

end QuebecLaw.ForestEngineers.Provisions001To015
