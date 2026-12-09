import QuebecLaw.Obligations.GiftFormAndEffects

namespace QuebecLaw.Obligations

example : (Article1821GiftFacts.mk true true false true).nullUnderArticle1821 = true := by decide
example : (Article1821GiftFacts.mk true true true false).nullUnderArticle1821 = true := by decide
example : (Article1821GiftFacts.mk true true true true).nullUnderArticle1821 = false := by decide
example : (Article1821GiftFacts.mk true false false false).nullUnderArticle1821 = false := by decide

example : article1822GiftNull true true = true := rfl
example : article1822GiftNull true false = false := rfl
example : article1823GiftAbsolutelyNull true false = true := rfl
example : article1823GiftAbsolutelyNull true true = false := rfl

example : Article1824GiftFormFacts.assess ⟨.movable, true, true, true, false, false⟩ =
    ⟨.manualGiftException, .manualGiftException⟩ := by decide
example : Article1824GiftFormFacts.assess ⟨.movable, true, true, false, false, false⟩ =
    ⟨.absolutelyNullForLackOfNotarialAct, .publicationOutstanding⟩ := by decide
example : Article1824GiftFormFacts.assess ⟨.immovable, true, true, true, false, false⟩ =
    ⟨.absolutelyNullForLackOfNotarialAct, .publicationOutstanding⟩ := by decide
example : Article1824GiftFormFacts.assess ⟨.immovable, true, false, false, true, false⟩ =
    ⟨.notarialRequirementMet, .publicationOutstanding⟩ := by decide
example : Article1824GiftFormFacts.assess ⟨.immovable, true, false, false, true, true⟩ =
    ⟨.notarialRequirementMet, .published⟩ := by decide

example : article1825Delivery true false true = true := rfl
example : article1825Delivery false true true = true := rfl
example : article1825Delivery false true false = false := rfl
example : article1825Delivery false false true = false := rfl
example : article1826WithinRightsCeiling false = false := rfl

example : article1827PaymentRecoveryInCents .freesPropertyOfThirdPersonRight 900 500 =
    400 := by decide
example : article1827PaymentRecoveryInCents .executesCharge 400 500 = 0 := by decide
example : article1827PaymentRecoveryInCents .other 900 500 = 0 := rfl
example : Article1827EvictionFacts.expenseRecoveryInCents ⟨true, true, false⟩ 900 500 =
    400 := by decide
example : Article1827EvictionFacts.expenseRecoveryInCents ⟨true, true, true⟩ 900 500 =
    0 := by decide
example : Article1827EvictionFacts.expenseRecoveryInCents ⟨false, true, false⟩ 900 500 =
    0 := by decide

example : article1828LatentDefectAloneMakesDonorLiable = false := rfl
example : article1828DonorBoundToRepairInjury true true false = true := rfl
example : article1828DonorBoundToRepairInjury true false false = false := rfl
example : article1828DonorBoundToRepairInjury true true true = false := rfl

example : Article1829Expense.contract.paidBy = .donor := rfl
example : Article1829Expense.removalOfProperty.paidBy = .donee := rfl

example : article1830DebtRule true false = .doneeLiableUnderDefaultRule := rfl
example : article1830DebtRule false false = .outsideDefaultLiability := rfl
example : article1830DebtRule true true = .governedByContraryContractOrLaw := rfl

end QuebecLaw.Obligations
