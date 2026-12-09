import QuebecLaw.WorkplaceTrainees.AbsenceHarassmentAndComplaints

namespace QuebecLaw.WorkplaceTrainees

example : traineeAbsenceNoticeCompliant true true 6 = false := by decide
example : traineeAbsenceNoticeCompliant true false 7 = true := by decide
example : traineeMayBeAbsentForPregnancyExamination true false true = true := by decide
example : traineePsychologicalHarassment false true true false true = true := by decide
example : traineePsychologicalHarassment false true false false true = false := by decide
example : traineeHarassmentPreventionAndResponseDutiesMet true false false = true := by decide
example : traineeHarassmentPreventionAndResponseDutiesMet true true false = false := by decide
example : traineeSanctionProhibited .agentOfCoveredActor .reprisal
    (.adaptedLabourStandardsSection122FirstParagraph "20") = true := by decide
example : traineeSanctionProhibited .employer .reprisal
    (.adaptedLabourStandardsSection122FirstParagraph "9") = false := by decide
example : traineeProhibitedPracticeCommissionComplaintRequirementsMet
    true true .studentAssociation false 45 = false := by decide
example : timelyTribunalFilingPreventsCommissionFilingObjection true 45 = true := by decide
example : timelyTribunalFilingPreventsCommissionFilingObjection true 46 = false := by decide
example : traineeMediatorProtectedFromCompelledDisclosure true true true true = false := by decide
example : traineeMediatorProtectedFromCompelledDisclosure true true false true = true := by decide
example : commissionMayRepresentTraineeInProhibitedPracticeProceeding true true = false := by decide
example : traineeHarassmentCommissionComplaintRequirementsMet
    true true true false .trainee false true = true := by decide
example : traineeHarassmentCommissionComplaintRequirementsMet
    true true true true .trainee false true = false := by decide
example : traineeHarassmentComplaintMustBeReferredWithoutDelay true true false = false := by decide

end QuebecLaw.WorkplaceTrainees
