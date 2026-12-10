import QuebecLaw.PublicTransitAuthorities.Provisions286To344

namespace QuebecLaw.PublicTransitAuthorities.Provisions286To344

example : dissolvedAuthorities.length = 9 := rfl

example : formerAuthorityDissolved ⟨True⟩ .desForges :=
  ⟨trivial, by decide⟩

example : successorAcquiresRightsAndObligations ⟨True⟩ True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ successorSubstitutedInProceeding ⟨True⟩ False True True :=
  fun h => h.2.1

example : transitionCommitteeBudgetJurisdiction ⟨True⟩ True True 2001 :=
  ⟨trivial, trivial, Or.inr ⟨rfl, trivial⟩⟩

example : ¬ transitionCommitteeBudgetJurisdiction ⟨True⟩ True False 2001 :=
  fun h => h.2.2.elim (by decide) (fun right => right.2)

example : ¬ formerTerritoryChargeLimitedToOperatingCost ⟨True⟩ True True True True :=
  fun h => h.2.2.2.2 trivial

example : listedRulesApplyWithAdaptations ⟨True⟩ True True 160 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ contributionRefundApplicationRequirements ⟨True⟩ True True True False :=
  fun h => h.2.2.2.2

example : ¬ ministerOfTransportHasResidualResponsibility ⟨False⟩ False :=
  fun h => h.1

end QuebecLaw.PublicTransitAuthorities.Provisions286To344
