import QuebecLaw.Successions.LiquidatorAppointmentAndInventory

open QuebecLaw.Successions

example : article786DesignationsAllowed 2 = true := rfl
example : article786DesignationConfersOffice true = true := rfl
example : article787JointLiquidatorsMayActSeparately false true true false false false = false := rfl
example : article787JointLiquidatorsMayActSeparately false true false true false true = true := rfl
example : article788CourtMayAppointOrReplace true false true = true := rfl
example : article789ExpenseReimbursable false = false := rfl
example : article789RemunerationPermitted true false false = false := rfl
example : article789RemunerationSetter false true = .court := rfl
example : article790SecurityRequired false true false = true := rfl
example : article790OfficeForfeited true true true = false := rfl
example : article791MayApplyForReplacement true false true false = true := rfl
example : article791IncumbentContinuesDuringProceedings true = false := rfl
example : article792MayApplyForPreservation true false true false = true := rfl
example : article792ExpresslyChargesCostToSuccession .seals = true := rfl
example : article793ActsValidAndOpposable true = true := rfl
example : article794InventoryDutyMet false = false := rfl
example : article795InventoryClosurePublicationRequirementsMet true true true false = false := rfl
