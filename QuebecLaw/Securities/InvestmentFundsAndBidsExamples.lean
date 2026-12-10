import QuebecLaw.Securities.InvestmentFundsAndBids

namespace QuebecLaw.Securities.InvestmentFundsAndBids

example : ordinaryMailReceiptPresumed True True := ⟨trivial, trivial⟩
example : holderNoticePermitted .otherCase True False True False 2 :=
  ⟨trivial, id, trivial, by decide, id⟩
example : ¬ holderNoticePermitted .section109_7Dealer True False True False 2 :=
  fun h => h.2.2.2.2
example : ¬ holderNoticePermitted .otherCase True True True False 0 := fun h => h.2.1 trivial
example : purchaseOrRepurchasePayment 110 100 3 2 = 105 := rfl
example : purchaseOrRepurchasePayment 110 120 3 2 = 115 := rfl
example : ¬ isTakeOverBid True True True := fun h => h.2.1 trivial
example : isIssuerBid True True True := ⟨trivial, trivial, trivial⟩
example : ¬ boardResponseCompliant .makesNoRecommendation True True False True :=
  fun h => h.2.2
example : ¬ jointDisclosureCompliant True False True True := fun h => h.2.1

end QuebecLaw.Securities.InvestmentFundsAndBids
