import QuebecLaw.PrivacyRegulations.CommissionEvidenceAndDecisions

namespace QuebecLaw.PrivacyRegulations.CommissionEvidenceAndDecisions

example : ¬ reopeningOrderAvailable True := fun available => available trivial

example : ¬ reopeningNoticeCompliant True False := fun compliant => compliant trivial

example : witnessMayBeSummonedAndCompelled True False := Or.inl trivial

example : reviewRecordingPermitted True True .stenotype :=
  ⟨trivial, trivial, by decide⟩

example : ¬ reviewRecordingPermitted True False .mechanical := fun allowed => allowed.2.1

example : ¬ reviewDecisionCompliant True True False := fun decision => decision.2.2

example : decisionCopyDeliveryMethodCompliant .registeredMail False := trivial

example : ¬ decisionCopyDeliveryMethodCompliant .other False := id

example : applicableGazetteVersion 19841013 True := ⟨by decide, trivial⟩

example : ¬ applicableGazetteVersion 19841012 True :=
  fun applicable => (by decide : ¬ commencementDate ≤ 19841012) applicable.1

end QuebecLaw.PrivacyRegulations.CommissionEvidenceAndDecisions
