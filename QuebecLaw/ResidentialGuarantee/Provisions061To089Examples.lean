import QuebecLaw.ResidentialGuarantee.Provisions061To089

namespace QuebecLaw.ResidentialGuarantee.Provisions061To089

example : ¬ reserveDepositTermComplies 5 True True False :=
  fun h => h.1

example : reserveDepositTermComplies 5 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ reserveDepositTermComplies 6 True True True :=
  fun h => (by decide : ¬ 6 ≤ 5) h.2.2.2

example : fiscalYearEndReserveMeetsFloor 4 100 50 True :=
  ⟨True.intro, by decide⟩

example : ¬ fiscalYearEndReserveMeetsFloor 3 101 65 True :=
  fun h => (by decide : ¬ 100 * 65 ≥ 101 * minimumReservePercent 3) h.2

example : fiscalYearEndReserveMeetsFloor 6 100 0 True :=
  ⟨True.intro, by decide⟩

example : preFilingReserveTopUpComplies 65 60 5 True True :=
  ⟨True.intro, fun _ => ⟨True.intro, rfl⟩⟩

example : beneficiaryCompensationFundGround False False False True True True :=
  ⟨True.intro, Or.inr ⟨True.intro, True.intro⟩⟩

example : ¬ beneficiaryCompensationFundGround True True False True False True := by
  intro h
  rcases h.2 with majorClaim | provisionalManagement
  · exact majorClaim.2.2
  · exact provisionalManagement.2

end QuebecLaw.ResidentialGuarantee.Provisions061To089
