import QuebecLaw.ConstructionLabour.IndustrialActionAndGrievances

namespace QuebecLaw.ConstructionLabour

example : ¬ employeeSideIndustrialConductProhibited True True True True True := by
  simp [employeeSideIndustrialConductProhibited]

example : expiredEmploymentTermsContinue True True False False False True := by
  simp [expiredEmploymentTermsContinue]

example : ¬ specialAgreementRepresentativeness .frenchStrict 50 100 := by
  simp [specialAgreementRepresentativeness]

example : specialAgreementRepresentativeness .englishInclusive 50 100 := by
  simp [specialAgreementRepresentativeness]

example : specialAgreementStatus false true = .scheduleToSectorAgreement := rfl

example : ¬ singleArbitratorSelection True False True := by
  simp [singleArbitratorSelection]

example : ¬ interpretationGrievanceSuspendsPrescription True True 10 20 (some 20) := by
  simp [interpretationGrievanceSuspendsPrescription]

example : ¬ recusalMotionNoticeComplies True True 2 := by
  simp [recusalMotionNoticeComplies, recusalNoticeDays]

example : meritsInquirySuspended True False := by simp [meritsInquirySuspended]

example : ¬ witnessIndemnitiesAndAllowancesPayable True True := by
  simp [witnessIndemnitiesAndAllowancesPayable]

example : witnessExpenseReimbursement True True := by simp [witnessExpenseReimbursement]

example : ¬ grievanceVisitMayQuestionPersons True False := by
  simp [grievanceVisitMayQuestionPersons]

end QuebecLaw.ConstructionLabour
