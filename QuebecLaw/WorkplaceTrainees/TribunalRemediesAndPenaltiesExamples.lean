import QuebecLaw.WorkplaceTrainees.TribunalRemediesAndPenalties

namespace QuebecLaw.WorkplaceTrainees

example : commissionMayRepresentTrainee true false = false := rfl
example : adaptedTraineeRecourseStatutes.length = 3 := rfl
example : traineeAdditionalTribunalMeasureAvailable .modifyRecord false true true = true := rfl
example : traineeAdditionalTribunalMeasureAvailable .reinstateWithRightsWithinPeriodSet
    true false false = false := rfl
example : traineeActExpensesPaidFromLabourStandardsChapterIII_1Contributions = true := rfl
example : traineeActFineRange false = (600, 1200) := rfl
example : ancillaryTraineeActOffenceFineRange .partyToBelowStandardTrainingAgreement
    false true false true = some (1200, 6000) := rfl
example : traineeActPartnerPresumedDirector true false = false := rfl
example : traineeActDirectorOffencePresumed true true true = false := rfl
example : traineeActProsecutionWithinLimits false true = false := rfl
example : commissionMayProsecuteTraineeActOffence true = true := rfl
example : traineeActInformerEvidenceBarred false true = true := rfl
example : traineeActAdministrationReportLatestDate = (2027, 8, 24) := rfl
example : traineeActReportTablingDeadlineDays = 30 := rfl
example : traineeActReportTablingUsesResumption true = true := rfl
example : ministerOfLabourAdministersTraineeAct = true := rfl

end QuebecLaw.WorkplaceTrainees
