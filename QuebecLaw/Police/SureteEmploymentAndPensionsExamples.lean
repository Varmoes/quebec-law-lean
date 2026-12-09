import QuebecLaw.Police.SureteEmploymentAndPensions

namespace QuebecLaw.Police.SureteEmploymentAndPensions

example : ordinaryPayRoute .directorGeneral = false := by decide
example : membersOathRecipients .otherMember = [.directorGeneral, .deputyDirector] := by decide
example : departureRequirementsMet 29 true = false := by decide
example : suspensionPermitted true true true = false := by decide
example : priorPublicPensionParticipationMayContinue .otherMember true true = false := by decide
example : retirementRequired true 65 = true := by decide
example : officerElectionApplies true true 20070130 = true := by decide
example : officerElectionApplies true true 20070131 = false := by decide
example : contributionDestination false false true true = .consolidatedRevenue := by decide
example : paymentSource false false false true true = .consolidatedRevenue := by decide
example : paymentSource false false false false true = .memberContribution := by decide
example : paymentSource true true true true true = .ancillaryPlanRules := by decide

end QuebecLaw.Police.SureteEmploymentAndPensions
