import QuebecLaw.Obligations.ProtectiveActionsAndAssignment

namespace QuebecLaw.Obligations

example : article1629DefenseAvailable true = true := rfl
example : article1629DefenseAvailable false = false := rfl
example : article1630ObliqueRecoveryDestination = .debtorPatrimonyForBenefitOfAllCreditors := rfl

example : article1631HasGroundToSeekInopposability true true true = true := rfl
example : article1631HasGroundToSeekInopposability true true false = false := rfl
example : (Article1632OnerousFacts.mk true false true).deemedFraudulentIntent = true := rfl
example : (Article1632OnerousFacts.mk true false false).deemedFraudulentIntent = false := rfl
example : article1633DeemedFraudulentIntent true true = true := rfl

example : (Article1634ClaimFacts.mk true true true false true).satisfiesTimingAndStatus =
    true := rfl
example : (Article1634ClaimFacts.mk true true false true false).satisfiesTimingAndStatus =
    false := rfl
example : (Article1634ClaimFacts.mk true true true false false).satisfiesTimingAndStatus =
    false := rfl
example : article1635PeriodAnchor .creditor = .discoveryOfInjuryFromAct := rfl
example : article1635PeriodAnchor .bankruptcyTrusteeForCreditorsCollectively = .appointmentOfTrustee := rfl
example : article1636DeclarationExtendsToOtherCreditor true true false = false := rfl
example : article1636DeclarationExtendsToOtherCreditor true true true = true := rfl

example : article1636ProportionalPaymentInCents 21 2 4 = some ⟨12, 6⟩ :=
  by decide
example : article1636ProportionalPaymentInCents 5 2 4 = some ⟨10, 6⟩ := by decide
example : article1636ProportionalPaymentInCents 5 0 0 = none := by decide

example : article1637AssignmentAllowed false true = false := rfl
example : article1637AssignmentAllowed false false = true := rfl
example : article1638ClaimAssignmentIncludesAccessories = true := rfl
example : article1639WarrantsClaimExistsAndIsOwed true false false = true := rfl
example : article1639WarrantsClaimExistsAndIsOwed true true false = false := rfl
example : article1640SolvencyWarrantyCap true true true 50000 = some 50000 := rfl
example : article1640SolvencyWarrantyCap true true false 50000 = none := rfl

end QuebecLaw.Obligations
