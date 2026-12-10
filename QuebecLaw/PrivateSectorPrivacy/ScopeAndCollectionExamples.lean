import QuebecLaw.PrivateSectorPrivacy.ScopeAndCollection

namespace QuebecLaw.PrivateSectorPrivacy.ScopeAndCollection

example : enterpriseInformationInScope False True False False :=
  ⟨Or.inr (Or.inl trivial), id⟩

example : ¬ enterpriseInformationInScope True False False True :=
  fun inScope => inScope.2 trivial

example : personalInformation True False True := ⟨trivial, Or.inr trivial⟩

example : informationAvailableByRequiredMeans False False True :=
  Or.inr ⟨id, trivial⟩

example : ¬ incidentRiskReductionDisclosureAvailable True True False := fun allowed => allowed.2.2

example : ¬ directMinorCollectionBar True False True 13 := fun barred => barred.2.2.2 trivial

example : sourcePermitted False False False True False False True :=
  Or.inr (Or.inr (Or.inr ⟨trivial, Or.inr trivial⟩))

example : ¬ sourceDisclosureRequired True True True := fun required => required.2.2 trivial

example : refusalForNondisclosureBar True True False False False := by
  refine ⟨trivial, ?_⟩
  intro exception
  rcases exception with necessity | law | unlawfulness
  · exact necessity.2
  · exact law
  · exact unlawfulness

example : ¬ highestPrivacyDefaultRequired True True True := fun required => required.2.2 trivial

end QuebecLaw.PrivateSectorPrivacy.ScopeAndCollection
