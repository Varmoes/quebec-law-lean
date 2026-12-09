import QuebecLaw.CivilProcedure.SeizureCustodyOppositionAndSale

namespace QuebecLaw.CivilProcedure

example : Article729SafeSeizureFacts.requirementsMet ⟨true, true, true, false⟩ = false := rfl
example : article729CourtMayAuthorizeOpening true true = true := rfl
example : article729OpeningApplicationNotificationComplete true true = true := rfl
example : article729LessorBarredFromGrantingAccess true false = false := rfl
example : article729LessorBarredFromGrantingAccess true true = true := rfl
example : article730RegisteredVehicleNoticeRequirementsMet true true true true false = false := rfl
example : article730RegistrationTransferBarApplies true false = true := rfl
example : article730RegistrationTransferBarApplies true true = false := rfl
example : article731OrdinaryCustodian true = .officersOfLegalPersonDebtor := rfl
example : article731DebtorMustAcceptCustody true = true := rfl
example : Article731OtherCustodianFacts.allowed ⟨true, true, true, true, true, true, false⟩ =
    false := rfl
example : Article731OtherCustodianFacts.allowed ⟨true, true, true, true, true, true, true⟩ =
    true := rfl
example : article731CustodianMustDiscloseLossRiskToBailiff true = true := rfl
example : article732BailiffMaySeekSequestrator true = true := rfl
example : article732SequestratorRequirementsMet true false = false := rfl
example : article732NetReceiptsImmobilized 100 15 = 85 := rfl
example : article733CustodianMayMoveProperty false = false := rfl
example : article733CustodianMustProduceProperty true = true := rfl
example : article733CustodianEntitledToReceiptOrDischarge true = true := rfl
example : article733ReparationRequired (some .damagedProperty) false = false := rfl
example : article733ConductPotentiallyContempt (some .failedToProduce) = true := rfl
example : article734BailiffMayReplaceCustodian true true false = false := rfl
example : article734ConditionReportRequiredBeforeHandover true = true := rfl
example : article735MaySeekAnnulmentInWholeOrPart true .debtExtinguished = true := rfl
example : article735CourtMayAllowRemedyOfIrregularity true = true := rfl
example : article735DebtorCreditorMayOppose false true true = false := rfl
example : article735EncumbranceHolderMayOpposeSale true true false = false := rfl
example : article735MayOpposeSaleSubjectToAdvertisedEncumbrance true true = false := rfl
example : article736OppositionRequirementsMet .noticeOfSaleNotified 15 true true = true := rfl
example : article736OppositionRequirementsMet .noticeOfSaleNotified 16 true true = false := rfl
example : article737ExecutionEffect (.timelyPartialReductionOrWithdrawal false) =
    .executeUncontestedClaimOrRealizeUncontestedProperty := rfl
example : article737ExecutionEffect .timelyGeneralOpposition = .executionStayed := rfl
example : article737ExecutionEffect (.lateNotifiedBeforeSale true) = .saleStayedByCourt := rfl
example : article737ExecutionEffect (.lateNotifiedBeforeSale false) = .saleNotStayed := rfl
example : article738DistributionOfSeizedIncomeStayed true true false = false := rfl
example : article738DistributionOfSeizedIncomeStayed true true true = true := rfl
example : article739BailiffContinuesForOtherCreditors 2 true true false = false := rfl
example : article739BailiffContinuesForOtherCreditors 2 true true true = true := rfl
example : article740DismissedOpposerLiability true 30 15 = some 45 := rfl
example : article741RepeatOppositionStaysExecution true true false = false := rfl
example : article741StayApplicationNoticeRequirementMet false true 1 = false := rfl
example : article741StayApplicationNoticeRequirementMet true false 0 = true := rfl
example : article742JudicialSaleRegime .propertySurrenderedOrOrderedSurrenderedUnderHypothecaryRights =
    .civilCodeDesignatedPersonUnderCodeAndAdaptedTitle := rfl
example : Article743BailiffSaleDuties.requirementsMet ⟨true, true, true, false⟩ = false := rfl
example : article743BailiffMaySeekCourtInstructionsOrOrder true = true := rfl
example : article744SaleMethodRequirementsMet .tenders true true false true = false := rfl
example : article745ImmediateSaleWithoutFormalitiesPermitted false true = false := rfl
example : article746MultipleItemQuantityLimitMet true false false = false := rfl
example : article746MultipleItemQuantityLimitMet true false true = true := rfl
example : article746DebtorMaySetSaleOrder true = false := rfl

end QuebecLaw.CivilProcedure
