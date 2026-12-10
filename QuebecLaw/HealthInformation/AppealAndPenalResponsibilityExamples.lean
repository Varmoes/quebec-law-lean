import QuebecLaw.HealthInformation.AppealAndPenalResponsibility

namespace QuebecLaw.HealthInformation.AppealAndPenalResponsibility

example : ¬ rectificationAuthorized True True True False False := by
  unfold rectificationAuthorized
  decide

example : enforceabilityDay 10 .prescribesAction = 40 := rfl
example : enforceabilityDay 10 .ordersRefraining = 10 := rfl

example : ¬ appealFilingStaysDecision True True True := by
  unfold appealFilingStaysDecision
  decide

example : ¬ finalAppealNoticeConforms True True 31 := by
  unfold finalAppealNoticeConforms
  decide

example : section159FineBounds true .failureToReportIncident = (1000, 10000) := rfl
example : section160FineBounds false .noncomplianceWithCommissionOrder = (15000, 150000) := rfl
example : repeatFineBounds (5000, 100000) .thirdOrLater = (15000, 300000) := rfl
example : directorOrOfficerFineBounds (1000, 10000) = (2000, 20000) := rfl

example : ¬ crossProvisionEscalationEligible True True 1000 5000 := by
  unfold crossProvisionEscalationEligible
  decide

example : ¬ offenceAttributedToParty True True := by
  unfold offenceAttributedToParty
  decide

example : ¬ partnerPresumedDirector True True False := by
  unfold partnerPresumedDirector
  decide

end QuebecLaw.HealthInformation.AppealAndPenalResponsibility
