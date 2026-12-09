import QuebecLaw.FrenchLanguage.DisclosuresInspectionsAndOrders

namespace QuebecLaw.FrenchLanguage

example : section165_20ClosureRequired ⟨false, false, true, false⟩ = true := rfl
example : section165_20ClosureCommunicationsComply true true true false = false := rfl
example : section165_21QuarterlyReportComplies true true true false = false := rfl
example : section165_22DisclosurePermissionApplies .imminentFailure true false false false =
    true := rfl
example : section165_22DisclosurePermissionApplies .existingFailure true true false false =
    false := rfl
example : section165_22DisclosurePermissionApplies .requestToFailToComply true false false true =
    false := rfl
example : section165_23IdentityProtectionComplies true false = false := rfl
example : section165_24ReprisalProhibited false false true = true := rfl
example : section165_25ReprisalPresumed .transfer = true := rfl
example : section165_25ReprisalPresumed (.otherMeasure false) = false := rfl
example : section165_26CivilImmunityApplies false true = true := rfl
example : section166OfficeInspectionOrInquiryPermitted true true true true true true = false := rfl
example : section166OfficeInspectionOrInquiryPermitted true false true false false true = true := rfl
example : section166OfficeInspectionOrInquiryPermitted true false true false false false = false := rfl
example : section167InspectionProgramRequired false = false := rfl
example : section171OfficeMayDesignateInspectorOrInquirer = true := rfl
example : section172CommissionerPowersAndImmunityAvailable true true true = false := rfl
example : section172ImprisonmentPowerAvailable = false := rfl
example : section173ProceedingsBarred true true false = false := rfl
example : section174EntryPermitted true true true true = false := rfl
example : section174ActPermitted .photographPlaceOrProperty true = true := rfl
example : section174IdentificationAndCertificateRequired true = true := rfl
example : section175ProductionNoticePermitted true true false true = false := rfl
example : section176ConductProhibited true false false true = true := rfl
example : section177OrderRemedy (.technologyEnterpriseOperator true true true false) =
    some .stopAllowingPersonsInQuebecToContractForGoodByDeadline := rfl
example : section177OrderRemedy (.technologyEnterpriseOperator true true true true) = none := rfl
example : section177PriorNoticeComplies true ⟨true, 14, true, true⟩ = false := rfl
example : section177PriorNoticeComplies true ⟨true, 15, true, true⟩ = true := rfl
example : section178EffectiveDate 10 (some 8) = 10 := rfl
example : section178EffectiveDate 10 (some 12) = 12 := rfl
example : section178BindingPeriodYears = 2 := rfl
example : section179ComplianceNoticeComplies true false true = false := rfl
example : section180RevocationOrAmendmentAvailable true = true := rfl
example : section181ContestAvailable true 30 = true := rfl
example : section181ContestAvailable true 31 = false := rfl
example : section181ReviewOutcomePermitted .other = false := rfl
example : section182OrderBarApplies .french true true false false false = false := rfl
example : section182OrderBarApplies .french false false false true false = true := rfl
example : section182OrderBarApplies .english false false false true false = false := rfl
example : section182OrderBarApplies .french false false false false true = true := rfl
example : section183OfficeInjunctionApplicationPermitted true true = false := rfl
example : section183OfficeSuretyshipMayBeRequired = false := rfl
example : section184RemovalOrDestructionMayBeOrdered true true .hadSignPlaced = true := rfl
example : section184RemovalOrDestructionMayBeOrdered true true .other = false := rfl
example : section184DeadlineAfterEffectiveDateDays = 8 := rfl

end QuebecLaw.FrenchLanguage
