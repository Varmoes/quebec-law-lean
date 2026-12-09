import QuebecLaw.ProfessionalCode.ArchivedCharteredAdministratorEthics

namespace QuebecLaw.ProfessionalCode.ArchivedCharteredAdministratorEthics

example : ¬ dutiesInScope False True := by
  unfold dutiesInScope archivedWordingApplies
  decide

example : ¬ serviceChangePermitted True True True False := by
  unfold serviceChangePermitted archivedWordingApplies
  decide

example : cessationProcedureSatisfied True True True True False := by
  unfold cessationProcedureSatisfied archivedWordingApplies
  decide

example : ¬ conflictDisclosureSatisfied True True True True True True False := by
  unfold conflictDisclosureSatisfied archivedWordingApplies
  decide

example : feeSharingPermitted True .french False True False True := by
  unfold feeSharingPermitted archivedWordingApplies
  decide

example : ¬ feeSharingPermitted True .english False True False True := by
  unfold feeSharingPermitted archivedWordingApplies
  decide

example : feeSharingPermitted True .english False False True True := by
  unfold feeSharingPermitted archivedWordingApplies
  decide

end QuebecLaw.ProfessionalCode.ArchivedCharteredAdministratorEthics
