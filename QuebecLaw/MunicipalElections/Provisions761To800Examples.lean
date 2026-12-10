import QuebecLaw.MunicipalElections.Provisions761To800

namespace QuebecLaw.MunicipalElections.Provisions761To800

example : ¬ referendumWaiverInducementOffence False True True := fun h => h.1
example : ¬ contestedElectionClaimPaymentOffence True True True True :=
  fun h => h.2.2 ⟨trivial, trivial⟩
example : ¬ authorizedPartyAuditorDefectiveReportOffence True True False := fun h => h.2.2
example : improperPartyApplicationSignatureOffence False True := .inr trivial
example : ¬ agentUnpaidElectionClaimOffence True True True True := fun h => h.2.2.2 trivial
example : ¬ authorizationWithdrawalAssetRemittanceOffence True True False False := fun h => h.2.2.1
example : ¬ electorImproperLargeContributionOffence True False 50 :=
  fun h => (by decide : ¬ 50 < 50) h.2.1
example : electorImproperLargeContributionOffence True False 51 := ⟨trivial, by decide, id⟩
example : ¬ unpaidOrdinaryAccountOffence True True True False True := fun h => h.2.2.2.2 trivial
example : ¬ electionExpensePaymentWithoutInvoiceOffence True True True := fun h => h.2.2 trivial

end QuebecLaw.MunicipalElections.Provisions761To800
