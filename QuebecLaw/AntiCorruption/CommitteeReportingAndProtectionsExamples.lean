import QuebecLaw.AntiCorruption.CommitteeReportingAndProtections

namespace QuebecLaw.AntiCorruption

example : ministerMustDesignateInterimAntiCorruptionCommitteeChair false false true =
    true := by decide
example : antiCorruptionCommitteeOathCompliant .committeeMember .committeeChair true =
    false := by decide
example : antiCorruptionCommitteeOathCompliant .section35_6Designee .committeeChair true =
    true := by decide
example : antiCorruptionCommitteeReportTablingTimely (.receivedWhileAssemblySitting 30) =
    true := by decide
example : antiCorruptionCommitteeReportTablingTimely (.resumptionWhenAssemblyNotSitting 16) =
    false := by decide
example : antiCorruptionCommitteeReportTabler .implementation = .minister := by decide
example : antiCorruptionCommitteeReportConsultationCompliant true false = false := by decide
example : antiCorruptionCommitteePublicationCivilActionBar .opinionOrReportPublishedUnderAct =
    true := by decide
example : antiCorruptionCommitteePublicationCivilActionBar
    (.extractOrSummaryOfQualifyingOpinionOrReport false) = false := by decide
example : antiCorruptionCommitteeOfficialActJudicialProceedingBar .committee true false =
    false := by decide
example : antiCorruptionCommitteeDepositionOrProductionCannotBeCompelled .committee true true =
    false := by decide
example : antiCorruptionCommitteeDepositionOrProductionCannotBeCompelled .personnelMember true true =
    true := by decide
example : antiCorruptionCommitteeReviewOrInjunctionBar .section35_6Designee true true true =
    false := by decide

end QuebecLaw.AntiCorruption
