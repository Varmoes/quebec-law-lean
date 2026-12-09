import QuebecLaw.OccupationalHealthAndSafety.EnforcementProceedsAndFunding

namespace QuebecLaw.OccupationalHealthAndSafety

example : section246BelongToFund .fine .other = true := rfl
example : section246BelongToFund .fine .attorneyGeneral = false := rfl
example : section246BelongToFund .costsSentToCommissionWithDefendantsPlea
    .directorOfCriminalAndPenalProsecutions = false := rfl
example : section246BelongToFund .costsSentToCommissionWithDefendantsPlea .other = true := rfl
example : section247CommissionCollectsFromEmployers false = false := rfl
example : section247CompensationActCollectionPowersAndDutiesApply true = true := rfl
example : section248CommissionReimbursementToRAMQ true 120 = some 120 := rfl
example : section248CommissionReimbursementToRAMQ false 120 = none := rfl

end QuebecLaw.OccupationalHealthAndSafety
