import QuebecLaw.CivilProcedure.JudicialSaleAndDistribution

namespace QuebecLaw.CivilProcedure

example : article747BailiffMaySeekExpertAppraisal false = false := rfl
example : ExecutionSaleNoticeFacts.article748RequirementsMet ⟨true, true, true, false⟩ =
    false := rfl
example : article749PublicationLeadTimeMet 29 = false := rfl
example : article749RecipientMustBeNotifiedWithoutDelay (.creditor false true false) = false := rfl
example : article750MayApplyToCourt true 10 = true := rfl
example : article750ChallengeStaysSale false = false := rfl
example : article751ActionWhenStayLifted false = .publishNewSaleNotice := rfl
example : article752BailiffDeemedToRepresentOwnerForSale true = true := rfl
example : article753HighestTenderMustBeAccepted true true = false := rfl
example : ExecutionAuctionNoticeFacts.article754RequirementsMet ⟨true, true, true, true, false⟩ =
    false := rfl
example : article755MaySeekCourtAuthorizedSale true = true := rfl
example : article756Disposition true false = .mayOtherwiseDispose := rfl
example : article757PostSaleNoticeRequirementsMet true true false = false := rfl
example : article758MaySeekOrder true false = false := rfl
example : article759RealRightDischarged false .servitude = false := rfl
example : article759RealRightDischarged false (.emphyteusisSuperficiesOrUnopenedSubstitution true) =
    true := rfl
example : article760AnnulmentApplicationTimelyOnGround false 21
    .purchaserRisksEvictionDueToUndischargedRealRight = false := rfl
example : article760AnnulmentApplicationTimelyOnGround true 60
    .purchaserRisksEvictionDueToUndischargedRealRight = true := rfl
example : article761ImmovablePriceFloorMet 59 100 6 5 false = false := rfl
example : article761ImmovablePriceFloorMet 60 100 6 5 false = true := rfl
example : article762Distributor .periodicDebtorIncomeCollectedByClerk = .clerk := rfl
example : article763ReportFiledTimely 30 = true := rfl
example : ExecutionReportContents.article763RequirementsMet ⟨true, true, true, true, true, false⟩ =
    false := rfl
example : article764AdmissionEffectiveWithoutFurtherProcedure true = true := rfl

end QuebecLaw.CivilProcedure
