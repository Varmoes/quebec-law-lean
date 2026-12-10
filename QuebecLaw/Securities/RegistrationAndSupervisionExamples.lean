import QuebecLaw.Securities.RegistrationAndSupervision

namespace QuebecLaw.Securities.RegistrationAndSupervision

example : ¬ depositReceiptPermitted True True True True True :=
  fun allowed => allowed.2.2.2.2 trivial

example : ¬ depositRemittanceCompliant True False := fun compliant => compliant trivial

example : ¬ cooperativeShareDistributionPermitted True True True False True :=
  fun permitted => permitted.2.2.1 trivial

example : ¬ registrationGrantRequired True True True True False :=
  fun required => required.2.2.2 trivial

example : individualRegistrationInterventionAvailable True False False False True False :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inl trivial)))⟩

example : expandedInspectionAvailable False False True True := Or.inr ⟨trivial, trivial⟩

example : ¬ inspectionEntryAvailable True True False := fun permitted => permitted.2.2

example : ¬ businessRegistrationRevocationAvailable True False := fun permitted => permitted.2

example : ¬ insuranceRevocationAvailable True False := fun permitted => permitted.2

example : ¬ registrationChangeMayProceed True False := fun permitted => permitted trivial

end QuebecLaw.Securities.RegistrationAndSupervision
