import QuebecLaw.HealthInformation.ConsentAndIndividualAccess

namespace QuebecLaw.HealthInformation.ConsentAndIndividualAccess

example : minorConsentSourceValid 13 True False False False := Or.inl ⟨by decide, trivial⟩

example : minorConsentSourceValid 14 False True False False :=
  Or.inr ⟨by decide, Or.inr ⟨id, trivial⟩⟩

example : ¬ restrictionMayBeDisregarded True True False := fun allowed => allowed.2.2

example : ¬ underFourteenSelfAccessBar True True 13 := fun barred => barred.2.2 trivial

example : ¬ thirdPartySourceAccessBar True True False True := fun barred => barred.2.2.2 trivial

example : ¬ youngerMinorRepresentativeAccessAvailable True True True True 13 :=
  fun allowed => allowed.2.2.2 ⟨trivial, trivial⟩

example : ¬ successionOrBenefitRectificationAvailable True False True True :=
  fun allowed => allowed.2.1

example : ¬ grievingAccessAvailable True True True := fun allowed => allowed.2.2 trivial

end QuebecLaw.HealthInformation.ConsentAndIndividualAccess
