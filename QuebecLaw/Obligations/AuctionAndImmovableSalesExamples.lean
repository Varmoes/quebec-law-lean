import QuebecLaw.Obligations.AuctionAndImmovableSales

namespace QuebecLaw.Obligations

example : article1761BidderMayWithdrawBid = false := rfl
example : article1762AuctionSalePerfected true = true := rfl
example : article1762AuctionSalePerfected false = false := rfl
example : article1762EvidenceRule true = .registerEntryProvesSale := rfl
example : article1762EvidenceRule false = .testimonyAdmissibleInAbsenceOfEntry := rfl

example : article1763ExecutionPeriodInDays true true = some 10 := rfl
example : article1763ExecutionPeriodInDays false true = none := rfl
example : article1763ActExecutedInTime true true 10 = true := by decide
example : article1763ActExecutedInTime true true 11 = false := by decide
example : article1763ActExecutedInTime true false 3 = false := rfl

example : article1765MayResellForFalseBidding true true true = true := rfl
example : article1765MayResellForFalseBidding true true false = false := rfl
example : article1765FalseBidderMayBidAtResale = false := rfl
example : article1765FalseBidderMayClaimExcess = false := rfl
example : article1765PriceShortfallInCents 20000 18000 = 2000 := by decide
example : article1765PriceShortfallInCents 20000 22000 = 0 := by decide
example : article1765ForcedSaleAdditionalLiability true true .creditorWithJudgment = true := by decide
example : article1765ForcedSaleAdditionalLiability false true .seller = false := by decide
example : article1765ForcedSaleAdditionalLiability true true .outsideDesignatedClaimants =
    false := by decide

example : article1766Claim true 12000 .seller = some (.pricePaidPlusInterestAndCosts 12000) := rfl
example : article1766Claim true 12000 (.sellerCreditorWhoReceivedPrice 7500) =
    some (.priceRemittedPlusInterestSubjectToBenefitOfDiscussion 7500) := rfl
example : article1766Claim true 12000 (.seizingCreditor true) = some .damagesFromIrregularity := rfl
example : article1766Claim true 12000 (.seizingCreditor false) = none := rfl
example : article1766Claim false 12000 .seller = none := rfl

end QuebecLaw.Obligations
