import QuebecLaw.Obligations.SaleDeliveryAndTitle

namespace QuebecLaw.Obligations

example : Article1713SellerAuthorityFacts.annulmentGroundExists ⟨false, false, false, false⟩ =
    true := rfl
example : Article1713SellerAuthorityFacts.annulmentGroundExists ⟨true, false, false, false⟩ =
    false := rfl
example : Article1713SellerAuthorityFacts.annulmentGroundExists ⟨false, true, false, false⟩ =
    false := rfl
example : Article1713SellerAuthorityFacts.annulmentGroundExists ⟨false, false, true, false⟩ =
    false := rfl
example : Article1713SellerAuthorityFacts.annulmentGroundExists ⟨false, false, false, true⟩ =
    false := rfl

example : Article1714OwnerRecoveryFacts.maySeekAnnulmentAndRevendicate ⟨true, false, false⟩ =
    true := rfl
example : Article1714OwnerRecoveryFacts.maySeekAnnulmentAndRevendicate ⟨true, true, false⟩ =
    false := rfl
example : Article1714OwnerRecoveryFacts.maySeekAnnulmentAndRevendicate ⟨true, false, true⟩ =
    false := rfl
example : article1714ReimbursementPrice true true true 12000 = some 12000 := rfl
example : article1714ReimbursementPrice true true false 12000 = none := rfl
example : article1714ReimbursementPrice true false true 12000 = none := rfl

example : article1715BuyerMaySeekAnnulment true = true := rfl
example : article1715BuyerMaySeekAnnulment false = false := rfl

example : .deliverProperty ∈ article1716SellerDuties := by decide
example : .warrantOwnershipByOperationOfLaw ∈ article1716SellerDuties := by decide
example : .warrantQualityByOperationOfLaw ∈ article1716SellerDuties := by decide

example : article1717DeliveryFulfilled true false true = true := rfl
example : article1717DeliveryFulfilled false true true = true := rfl
example : article1717DeliveryFulfilled true true false = false := rfl
example : article1717DeliveryFulfilled false false true = false := rfl

example : article1718DeliveryContentsConform true true = true := rfl
example : article1718DeliveryContentsConform true false = false := rfl
example : article1718DeliveryContentsConform false true = false := rfl

example : Article1719TitleDeliveryFacts.complies ⟨true, false, false, false, false⟩ =
    true := rfl
example : Article1719TitleDeliveryFacts.complies ⟨true, true, true, true, true⟩ = true := rfl
example : Article1719TitleDeliveryFacts.complies ⟨true, true, false, true, true⟩ = false := rfl
example : Article1719TitleDeliveryFacts.complies ⟨true, true, true, true, false⟩ = false := rfl

example : article1720OwesContractMeasure true false = true := rfl
example : article1720OwesContractMeasure true true = false := rfl
example : article1720OwesContractMeasure false false = false := rfl

example : article1721ExcusedFromDelivery true true = true := rfl
example : article1721ExcusedFromDelivery false true = false := rfl
example : article1721ExcusedFromDelivery true false = false := rfl

example : Article1722ExpenseKind.delivery.bearer = .seller := rfl
example : Article1722ExpenseKind.removal.bearer = .buyer := rfl

example : article1723WarrantsAgainstRight false = true := rfl
example : article1723WarrantsAgainstRight true = false := rfl
example : article1723MustDischargeHypothec false = true := rfl
example : article1723MustDischargeHypothec true = false := rfl

example : Article1724Encroachment.coveredByWarranty (.bySeller false) = true := rfl
example : Article1724Encroachment.coveredByWarranty (.bySeller true) = false := rfl
example : Article1724Encroachment.coveredByWarranty (.byThirdPerson true true) = true := rfl
example : Article1724Encroachment.coveredByWarranty (.byThirdPerson false true) = false := rfl
example : Article1724Encroachment.coveredByWarranty (.byThirdPerson true false) = false := rfl

end QuebecLaw.Obligations
