import QuebecLaw.Police.IndependentInvestigationsBureau

namespace QuebecLaw.Police

example : investigationWithinBureauMission .ministerEntrustsUnder289_3 = true := by decide
example : bureauLeadershipSelectionProcessApplies true = false := by decide
example : bureauLeadershipShortlistRequirementsMet .assistantDirector true true false 3 =
    false := by decide
example : bureauLeadershipMinimumRequirementsMet false true true true 15 = true := by decide
example : bureauLeadershipMinimumRequirementsMet true false false true 0 = false := by decide
example : bureauInvestigationPersonnelMinimumRequirementsMet true false = true := by decide
example : bureauLeadershipHoldsOver true false = true := by decide
example : bureauMemberOathsCompliant .investigator .courtOfQuebecJudge true = false := by decide
example : bureauAssistantDirectorActsAsInterim (.officeVacant 18) = true := by decide
example : bureauAssistantDirectorActsAsInterim (.officeVacant 19) = false := by decide
example : bureauDocumentSignatureConditionMet .employee false = false := by decide
example : bureauDocumentSignatureConditionMet .assistantDirector false = true := by decide
example : bureauPrincipalInvestigatorDesignationCompliant true true = false := by decide
example : policeForceMustProvideRequestedBureauSupport true 4 = true := by decide
example : bureauPublicActivityUpdateScheduleCompliant 2 9 = false := by decide
example : bureauAnnualManagementReportTablingTimely 30 = true := by decide
example : policeForceBureauSupportCostReportRequired 5 = true := by decide

end QuebecLaw.Police
