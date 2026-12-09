import QuebecLaw.IndustrialAccidents.EmployerAssessmentAndAdjustment

namespace QuebecLaw.IndustrialAccidents

example : employerAssessmentClassificationCompliant 0 true = false := by decide
example : employerClassificationNoticeConstitutesDecision true = true := by decide
example : personalizedAssessmentRateRequired true false = false := by decide
example : annualIndustrialAssessmentRateBasis true = .personalizedRate := by decide
example : alternativeIndustrialAssessmentScheduleAuthorized true 1 = false := by decide
example : commissionMayDetermineAssessmentDiscretionarily false true = true := by decide
example : employerRemainsLiableForMissedAnnualAssessment true true = true := by decide
example : specialAssessmentBasis .independentOperatorUnder9 = .labourCostShareOfAgreedPrice :=
  by decide
example : specialAssessmentBasis .studentUnder10 = .commissionDeterminedLumpSum := by decide
example : specialAssessmentBasis .municipalFireSafetyAuthorityUnder12_0_1 =
    .minimumWageOnDecember31OfRelevantYear := by decide
example : disasterAssessmentMeasureAuthorized true false = false := by decide
example : assessmentReserveMeasureAuthorized .occupationalDisease true = true := by decide
example : sectorAssociationSubsidyRateIncreaseAuthorized true false true = false := by decide
example : retrospectiveAssessmentSettlement 700 = .commissionPaysEmployerLumpSum 700 := by decide
example : retrospectiveAssessmentSettlement (-300) = .employerPaysCommissionUnderDivisionV 300 :=
  by decide
example : retrospectiveAssessmentSettlement 0 = .noPayment := by decide
example : transactionExperienceAssessmentAuthorized true true true false = false := by decide

end QuebecLaw.IndustrialAccidents
