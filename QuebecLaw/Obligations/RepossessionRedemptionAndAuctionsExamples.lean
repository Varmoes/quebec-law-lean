import QuebecLaw.Obligations.RepossessionRedemptionAndAuctions

namespace QuebecLaw.Obligations

example : article1749Regime true = .consumerProtectionAct := rfl
example : article1749PublicationEffect .requiredButNotPublished =
    .immediateBuyerOnlySubjectToBuyerCreatedRightsAndCharges := rfl
example : article1749PublicationEffect (.publishedLate false) =
    .immediateBuyerOnlyWithLatePublicationCutoff := rfl
example : article1749PublicationEffect (.publishedLate true) =
    .subsequentAcquirersAlsoWithLatePublicationCutoff := rfl

example : article1750HasRedemptionSaleStructure true true = true := rfl
example : article1750RedemptionOpposability true none = .notOpposableBecauseUnpublished := rfl
example : article1750RedemptionOpposability true (some 7) = .opposableFromSale := by decide
example : article1750RedemptionOpposability true (some 8) =
    .publishedWithoutRelationBackToSale := by decide
example : article1750TransferredRightOpposable false = false := rfl

example : article1751Requirements true false .movable = ⟨true, true, true, some 20⟩ := rfl
example : article1751Requirements true true .movable = ⟨true, true, true, some 30⟩ := rfl
example : article1751Requirements true true .immovable = ⟨true, true, true, some 60⟩ := rfl
example : article1751Requirements false true .movable = ⟨true, false, false, none⟩ := rfl

example : article1752TakesFreeOfBuyerCharges true false = false := rfl
example : article1752TakesFreeOfBuyerCharges false false = true := rfl
example : article1753RedemptionTermMonths 59 = 59 := by decide
example : article1753RedemptionTermMonths 61 = 60 := by decide
example : article1754BuyerMayRequireWholeProperty true true true = true := rfl
example : article1754BuyerMayRequireWholeProperty true false true = false := rfl
example : article1755BuyerMayRequireWholeRedemption false true true = true := rfl
example : article1756Characterization true = ⟨true, true⟩ := rfl
example : article1756BarsLossOfRedemption true false = true := rfl

example : article1757HasAuctionSaleStructure true true false = false := rfl
example : article1758MustFollowCompatibleNoticeParticulars true false = false := rfl
example : article1759SaleConditionOpposable true = true := rfl
example : article1760AuctioneerPersonallyBound false = true := rfl
example : article1760AuctioneerPersonallyBound true = false := rfl

end QuebecLaw.Obligations
