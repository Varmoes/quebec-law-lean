import QuebecLaw.Cooperatives.ScheduleOneFinancialStatements

namespace QuebecLaw.Cooperatives.ScheduleOneFinancialStatements

example : ¬ scheduleApplies 250000 := by unfold scheduleApplies; decide
example : memberEquityItem .futureRebatesReserve = false := rfl
example : futureRebatesReserveCompliant False False False False := False.elim
example : ¬ enhancementReserveCompliant True True True True True 100 101 := by
  intro h
  exact (by decide : ¬ 101 ≤ 100) (h trivial).2.2.2.2
example : ¬ exitedMemberShareValueDisclosureRequired 5 100 := by
  unfold exitedMemberShareValueDisclosureRequired
  decide
example : employingCompanyShareNoteRequired .french .workerShareholder = true := rfl
example : employingCompanyShareNoteRequired .english .workerShareholder = false := rfl
example : employingCompanyShareNoteRequired .english .producer = true := rfl

end QuebecLaw.Cooperatives.ScheduleOneFinancialStatements
