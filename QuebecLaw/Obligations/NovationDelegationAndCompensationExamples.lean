import QuebecLaw.Obligations.NovationDelegationAndCompensation

namespace QuebecLaw.Obligations

example : article1665Effect .withSolidaryDebtor .notRequired =
    .otherSolidaryDebtorsReleasedAsToCreditor := rfl
example : article1665Effect .withPrincipalDebtor .requiredAndGranted = .suretiesReleased :=
  rfl
example : article1665Effect .withSolidaryDebtor .requiredAndRefused = .formerClaimSubsists :=
  rfl
example : article1665Effect .withPrincipalDebtor .requiredAndRefused = .formerClaimSubsists :=
  rfl
example : article1665Effect .withPrincipalDebtor .requiredAndUnresolved =
    .awaitingAccessionResult := rfl

example : article1666OpposabilityCap 500 200 = 200 := by decide
example : article1666OpposabilityCap 100 200 = 100 := by decide

example : article1667PaymentDesignation true = .delegationOfPayment := rfl
example : article1667PaymentDesignation false = .mereIndicationOfPayment := rfl
example : article1668Effect false = .rightsAgainstDelegatorRetained := rfl
example : article1668Effect true = .delegatorDischarged := rfl

example : article1669DefenseBarredAgainstDelegatee true true = true := rfl
example : article1669DefenseBarredAgainstDelegatee true false = false := rfl
example : article1670DelegateMayRaiseDefense true false = true := rfl
example : article1670DelegateMayRaiseDefense true true = false := rfl

example : article1671ObligationExtinguished (some .confusion) = true := rfl
example : article1671ObligationExtinguished none = false := rfl

example : article1672Offset 95 50 = ⟨50, 45, 0⟩ := by decide
example : article1672Offset 50 95 = ⟨50, 0, 45⟩ := by decide
example : Article1672CompensationDirection.invokedByState.allowedUnderStateRule = true := rfl
example : Article1672CompensationDirection.invokedAgainstState.allowedUnderStateRule = false :=
  rfl

example : article1673AutomaticCompensationConditions true ⟨true, true, true⟩
    ⟨true, true, true⟩ .sumsOfMoney = true := rfl
example : article1673AutomaticCompensationConditions true ⟨true, true, true⟩
    ⟨true, false, true⟩ .sumsOfMoney = false := rfl
example : article1673AutomaticCompensationConditions true ⟨true, true, true⟩
    ⟨true, true, true⟩ .quantifiedFungiblesIdenticalInKind = true := rfl
example : article1673AutomaticCompensationConditions true ⟨true, true, true⟩
    ⟨true, true, true⟩ .incompatible = false := rfl
example : article1673MaySeekJudicialLiquidation true = true := rfl

example : Article1674PaymentPlaces.samePlace.satisfyPlaceRule = true := rfl
example : (Article1674PaymentPlaces.differentPlaces true).satisfyPlaceRule = true := rfl
example : (Article1674PaymentPlaces.differentPlaces false).satisfyPlaceRule = false := rfl
example : article1675GraceDoesNotPreventCompensation true = true := rfl

example : article1676CompensationBarred true false = true := rfl
example : article1676CompensationBarred false true = true := rfl
example : article1676CompensationBarred false false = false := rfl

end QuebecLaw.Obligations
