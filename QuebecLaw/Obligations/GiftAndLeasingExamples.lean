import QuebecLaw.Obligations.GiftAndLeasing

namespace QuebecLaw.Obligations

example : article1841DefaultMortisCausaRevocability false = true := rfl
example : article1841DefaultMortisCausaRevocability true = false := rfl
example : Article1841GratuitousDispositionFacts.allowedUnderArticle1841
    ⟨true, true, false, false⟩ = false := rfl
example : Article1841GratuitousDispositionFacts.allowedUnderArticle1841
    ⟨true, true, true, false⟩ = true := rfl
example : Article1841GratuitousDispositionFacts.allowedUnderArticle1841
    ⟨true, false, false, true⟩ = true := rfl
example : article1841OnerousDispositionUnaffected = true := rfl

example : (Article1842LeasingFacts.mk true true true true true true).classifiesAsLeasing =
    true := rfl
example : (Article1842LeasingFacts.mk true true true true true false).classifiesAsLeasing =
    false := rfl
example : (Article1842LeasingFacts.mk true true true false true true).classifiesAsLeasing =
    false := rfl

example : article1843RetainsMovableNature true true = true := rfl
example : article1843RetainsMovableNature true false = false := rfl
example : article1844DisclosureDutyMet false = false := rfl
example : Article1845WarrantySource.legalUnderSale.sellerDirectlyBound = true := rfl
example : Article1845WarrantySource.conventionalUnderSale.sellerDirectlyBound = true := rfl
example : Article1845WarrantySource.other.sellerDirectlyBound = false := rfl

example : article1846LesseeBearsRiskOfLoss true = true := rfl
example : article1846LesseeBearsRiskOfLoss false = false := rfl
example : article1846LesseeBearsMaintenanceOrRepairExpense true = true := rfl

example : article1847OwnershipOpposability none = .unpublishedNotOpposable := rfl
example : article1847OwnershipOpposability (some 7) = .opposableFromContractDate := by decide
example : article1847OwnershipOpposability (some 8) =
    .publishedWithoutRelationBackToContractDate := by decide
example : article1847OwnershipTransferOpposable false = false := rfl

example : article1848LesseeMayConsiderResolved true true false = true := rfl
example : article1848LesseeMayConsiderResolved true false true = true := rfl
example : article1848LesseeMayConsiderResolved false true true = false := rfl

example : article1849RestitutionAfterBenefitDeduction true true 100 20 = some 80 := by decide
example : article1849RestitutionAfterBenefitDeduction true false 100 20 = some 100 := rfl
example : article1849RestitutionAfterBenefitDeduction false true 100 20 = none := rfl
example : article1850PropertyReturnRequired true false = true := rfl
example : article1850PropertyReturnRequired true true = false := rfl
example : article1850PropertyReturnRequired false false = false := rfl

end QuebecLaw.Obligations
