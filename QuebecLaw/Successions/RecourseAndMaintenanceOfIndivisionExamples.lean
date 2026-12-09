import QuebecLaw.Successions.RecourseAndMaintenanceOfIndivision

namespace QuebecLaw.Successions

example : article831ChargeBearer .usufructOnLegacy = .bareOwnershipLegateeWithoutRecourse := rfl
example : article831ChargeBearer .servitudeOnLegacy = .chargedPropertyLegateeWithoutRecourse := rfl
example : article832OverpaymentRecourse true true true true = some .consideredInCompositionOfShares :=
  rfl
example : article832OverpaymentRecourse true true false false = some .copartitionerWarrantyRules :=
  rfl
example : article832OverpaymentRecourse true true false true = some .contraryPartitionTerms := rfl
example : article833ModificationEffective .debtPaymentMannerOrProportion true false = false := rfl
example : article834PersonalPropertyExposed false true true = true := rfl
example : article835MayApplyForReductionOrLimit true false true = false := rfl
example : article836PartitionMayProceedOrBeSought false = false := rfl
example : article837TestatorMayDefer true false false = false := rfl
example : article837TestatorMayDefer false false true = true := rfl
example : article838MethodAvailable false (.chapterAndProcedureRoute true) = true := rfl
example : article838MethodAvailable false .unanimouslyChosenAlternative = false := rfl
example : article839IndivisionAvailable (.relatedSharesOrSecurities false) = false := rfl
example : article840IndivisionAvailable .familyResidence (some .ownership) = true := rfl
example : article841HeirMayApply true false true = true := rfl
example : article842DecisionConditions ⟨true, true, true, false⟩ = false := rfl
example : article843CourtMayStayToAvoidLoss true true = true := rfl
example : article844DurationPermitted true false false = false := rfl
example : article844DurationPermitted true false true = true := rfl
example : article844RenewalWithinEndpoint .majorityOfYoungestChild false = false := rfl
example : article845CourtMayOrderPartition false false true = true := rfl
example : article846ResidueMayBePartitioned true = true := rfl
example : article846ObjectorSatisfactionPermitted (.otherSuccessionPropertyGranted false) =
    false := rfl
example : article847EnjoymentOnlyHolderMayParticipate false = false := rfl

end QuebecLaw.Successions
