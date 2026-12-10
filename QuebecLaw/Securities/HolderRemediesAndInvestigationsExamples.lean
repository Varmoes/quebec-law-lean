import QuebecLaw.Securities.HolderRemediesAndInvestigations

namespace QuebecLaw.Securities.HolderRemediesAndInvestigations

example : ¬ holderInterventionAvailable False True := fun available => available.1

example : holderAuthorizationFailureGround False True := Or.inr trivial

example : ¬ damagesPrescriptionSuspended True True False False :=
  fun suspended => suspended.2.1 trivial

example : ¬ outerLimitationSatisfied False False True True True False :=
  fun timely => timely.2.2 trivial

example : quebecLawAppliesToDistribution True True := ⟨trivial, trivial⟩

example : ¬ superiorCourtPowerAvailableInInvestigation True True True :=
  fun available => available.2.2 trivial

example : ¬ investigatorPowerAvailable True True True :=
  fun available => available.2.2 trivial

example : assetPreservationExtensionAvailable True False True := ⟨trivial, Or.inl id⟩

example : ¬ assetPreservationExtensionAvailable True True True := by
  intro available
  rcases available.2 with noAppearance | reasonsContinue
  · exact noAppearance trivial
  · exact reasonsContinue trivial

end QuebecLaw.Securities.HolderRemediesAndInvestigations
