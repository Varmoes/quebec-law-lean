import QuebecLaw.ConstructionLabour.TribunalVisitsAndAssociationElections

namespace QuebecLaw.ConstructionLabour.TribunalVisitsAndAssociationElections

example : visitPermitted true true false = false := by decide
example : visitNoticeComplies true false = false := by decide
example : questionPersonPermitted true true = true := by decide
example : interferenceProhibited true false = false := by decide
example : positionDisqualified ⟨true, false, false, true⟩ .jobSiteSteward .subsection1Listed =
    false := by decide
example : positionDisqualified ⟨true, false, false, true⟩ .commissionDirector .subsection2Listed =
    true := by decide
example : positionDisqualified ⟨true, true, true, false⟩ .commissionDirector .subsection2Listed =
    false := by decide
example : authorizedReplacementElectionWithinTime true 30 = true := by decide
example : representativenessApplicationInTime .sqc 25 5 = true := by decide
example : representativenessApplicationInTime .sqc 25 6 = false := by decide
example : representativenessApplicationInTime .other 25 5 = false := by decide
example : voterEligibleForList true 299 = false := by decide
example : voterEligibleForList true 300 = true := by decide
example : membershipSolicitationPermitted true true false = false := by decide
example : priorChoiceCarriesForward true true true false = false := by decide
example : recordedElectoralChoices [(1, some 7), (2, none)] = [(1, 7)] := by decide

end QuebecLaw.ConstructionLabour.TribunalVisitsAndAssociationElections
