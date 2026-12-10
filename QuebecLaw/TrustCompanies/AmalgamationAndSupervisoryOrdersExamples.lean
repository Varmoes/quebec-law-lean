import QuebecLaw.TrustCompanies.AmalgamationAndSupervisoryOrders

namespace QuebecLaw.TrustCompanies.AmalgamationAndSupervisoryOrders

example : ¬ amalgamationReportMustBeSent True True := fun h => h.2 trivial
example : orderEffectiveDate 4 (some 9) = 9 := rfl
example : ¬ provisionalOrderCompliant True True True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2.2
example : tribunalMayRenew False True := Or.inl id
example : ¬ tribunalMayRenew True True := fun h => h.elim (fun x => x trivial) (fun x => x trivial)
example : ¬ namedInstitutionBranchCovered False := id
example : registerPublicationAvailable False True True := Or.inr ⟨trivial, trivial⟩
example : ¬ officerProhibitionAvailable True False 6 :=
  fun h => (by decide : ¬ 6 ≤ 5) h.2

end QuebecLaw.TrustCompanies.AmalgamationAndSupervisoryOrders
