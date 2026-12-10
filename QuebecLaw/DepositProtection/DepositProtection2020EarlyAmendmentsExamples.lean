import QuebecLaw.DepositProtection.DepositProtection2020EarlyAmendments

namespace QuebecLaw.DepositProtection.DepositProtection2020EarlyAmendments

example : amendmentDestinations 8 = [.repealedSection "7", .repealedSection "8"] := rfl
example : amendmentDestinations 10 = [.section "9", .section "9.1", .section "9.2"] := rfl
example : ¬ separateDeposit .sameCoOwners True True False := fun h => h.2.2
example : separateDeposit .rrsp True True False := ⟨trivial, trivial, trivial⟩
example : ¬ administrationDepositSeparateFromBeneficiaryDeposit .trust True True :=
  fun h => h.2 trivial
example : premiumAccruedInterest 80 10 20 = some 40 := by decide
example : premiumAccruedInterest 80 10 0 = none := rfl
example : premiumFractionAt 20210429 = 1 / 25 := by decide
example : premiumFractionAt 20210430 = 1 / 20 := by decide
example : ¬ extraProvincialDepositInstitution True True := fun h => h.2 trivial

end QuebecLaw.DepositProtection.DepositProtection2020EarlyAmendments
