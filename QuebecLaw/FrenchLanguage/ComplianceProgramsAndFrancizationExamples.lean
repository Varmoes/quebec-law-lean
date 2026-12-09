import QuebecLaw.FrenchLanguage.ComplianceProgramsAndFrancization

namespace QuebecLaw.FrenchLanguage

example : accountedForProgramContext true true false = false := by decide
example : administrativeProgramSubmissionTimely 3 = true := by decide
example : officeMayDevelopAdministrativeProgram true true true 14 = false := by decide
example : administrativeProgramDeemsCompliance true true false = false := by decide
example : administrativeProgramReportIntervalMonths = 12 := by decide
example : administrativeExtensionRequestTimely true 2 = false := by decide
example : administrativeComplianceOutcome true true true true = some .reportOpinionToMinister := by decide
example : qualifiedAdministrativeCertificate true .other = false := by decide
example : officeMaySuspendAdministrativeCertificate true false true true true false false = true := by decide
example : officeMaySuspendAdministrativeCertificate true false false false false true false = true := by decide
example : enterpriseFrancizationChapterApplies .publicUtility = true := by decide
example : francizationCommitteeRequirement true 100 none = some .atLeastSix := by decide
example : francizationCommitteeRequirement true 99 (some .four) = some (.officeOrdered .four) := by decide
example : francizationCommitteeRequirement true 99 none = none := by decide
example : workerRepresentativeSelection false true false = .enterpriseWideElectionAfterConsultation := by decide
example : francizationTimeCountsAsPaidWork true true = true := by decide
example : francizationEndorsementPenaltyProhibited .transfer true = true := by decide
example : francizationMeetingIntervalSatisfied 7 = false := by decide
example : enterpriseRegistrationRequired 25 6 = true := by decide
example : enterpriseRegistrationRequired 24 6 = false := by decide
example : enterpriseAnalysisTimely 3 = true := by decide
example : registeredEnterpriseRepresentativeAllowed false .designatedWorkerMemberOfCommittee = false := by decide
example : officeFrancizationAnalysisOutcome true false = some .notifyProgramMustBeAdopted := by decide
example : officeMayOrderFrancizationCommittee false .notifyProgramMustBeAdopted = false := by decide

end QuebecLaw.FrenchLanguage
