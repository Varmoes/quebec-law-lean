import QuebecLaw.OccupationalHealthAndSafety.LegacyRegulationsAndCommittees

namespace QuebecLaw.OccupationalHealthAndSafety

example : legacyWorkerSafetyRegulationContinuesUnderAct .orderInCouncil479ChapterXI true false =
    true := rfl
example : legacyWorkerSafetyRegulationContinuesUnderAct
    .environmentQualityActWorkerHealthSafetyOrPhysicalWellBeing true true = false := rfl
example : legacyWorkerSafetyCommitteeBecomesStatutory .collectiveAgreement 20
    true true true true = false := by decide
example : legacyWorkerSafetyCommitteeBecomesStatutory .industrialAndCommercialEstablishmentsAct 21
    true true true true = true := by decide
example : legacyWorkerSafetyCommitteeBecomesStatutory .collectiveAgreement 21
    false true true true = false := by decide
example : additionalCollectiveCommitteeTermPreserved true true false = false := rfl

end QuebecLaw.OccupationalHealthAndSafety
