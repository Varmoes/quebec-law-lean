import QuebecLaw.CreditAssessment.DesignationAndProtectionMeasures

namespace QuebecLaw.CreditAssessment.DesignationAndProtectionMeasures

example : ¬ designationOrRevocationRefusalNoticeCompliant True True 9 :=
  fun compliant => (by decide : ¬ 10 ≤ 9) (compliant trivial).2

example : contestationAvailable True True 30 := ⟨trivial, trivial, by decide⟩

example : dispositionAllowed .quash := Or.inr rfl

example : ¬ suspensionAvailableForMeasure .alert := by
  unfold suspensionAvailableForMeasure
  decide

example : freezeCommunicationBar True True .longTermLeaseOfGoods :=
  ⟨trivial, trivial, by decide⟩

example : ¬ freezeCommunicationBar True True .other := fun barred => barred.2.2 rfl

example : measureTerminates .statement False False True False :=
  Or.inr ⟨rfl, Or.inr (Or.inl trivial)⟩

example : ¬ rightsRequestCompliant True True True True :=
  fun compliant => compliant.2.2 trivial trivial

example : ¬ freezeFeeSubmissionCompliant True True False :=
  fun compliant => compliant ⟨trivial, trivial⟩

end QuebecLaw.CreditAssessment.DesignationAndProtectionMeasures
