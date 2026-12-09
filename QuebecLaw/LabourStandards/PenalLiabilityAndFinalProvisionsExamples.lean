import QuebecLaw.LabourStandards.PenalLiabilityAndFinalProvisions

namespace QuebecLaw.LabourStandards

example : section141UnderlyingPenaltyApplies .attempt false true = false := rfl
example : section141UnderlyingPenaltyApplies .attempt true true = true := rfl
example : section141UnderlyingPenaltyApplies .incite false true = true := rfl
example : section141_1CollectiveNoticeFine false true 5 = none := rfl
example : section141_1CollectiveNoticeFine true true 3 = some 1500 := rfl
example : section141_1CollectiveNoticeFine true false 3 = some 2000 := rfl
example : section141_1CollectedFineCreditedToLabourMarketDevelopmentFund true = true := rfl
example : section141_2AdjustedFineBounds .firstRepeat 500 2500 = (1000, 5000) := rfl
example : section141_2AdjustedFineBounds .furtherRepeat 500 2500 = (1500, 7500) := rfl
example : section142DirectorOrOfficerPresumedLiable .legalPerson true true true = false := rfl
example : section142DirectorOrOfficerPresumedLiable .legalPerson true true false = true := rfl
example : section142PartnerPresumedDirector true true false = false := rfl
example : section142PartnerPresumedDirector true false true = false := rfl
example : section144ProceedingsWithinLimitation true false = false := rfl
example : section144ProceedingsWithinLimitation false true = false := rfl
example : section144ProceedingsWithinLimitation true true = true := rfl
example : section145_1CommissionMayInstitutePenalProceedings true = true := rfl
example : section146EvidenceBarred false true = true := rfl
example : section147CommissionMayDesignate false = false := rfl
example : section149DeemedReference true true = some .equivalentProvisionOfThisAct := rfl
example : section149DeemedReference false true = none := rfl

end QuebecLaw.LabourStandards
