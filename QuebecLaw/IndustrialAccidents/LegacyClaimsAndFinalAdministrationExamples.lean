import QuebecLaw.IndustrialAccidents.LegacyClaimsAndFinalAdministration

namespace QuebecLaw.IndustrialAccidents

example : section571PendingMatterContinuesWithoutRenewal true false = false := rfl
example : section572PenalProceedingMayBeInstitutedOrContinued .regulationUnderFormerAct true =
    true := rfl
example : section573EmployerMayElectChapterTen true false true = false := rfl
example : section574CommissionMayPayAndSeekReimbursement true true = true := rfl
example : section574_1FavourableFinalJudgmentPreserved false true = false := rfl
example : section574_1PersonalLiabilityContinues true true false = false := rfl
example : section574_2AssessmentPowerApplies true true = true := rfl
example : section575MedicalExpertsAppointmentRegulationContinues false = false := rfl
example : section576ApplicableRecurrenceRegime true true false =
    some .currentActWithSections556And557Adapted := rfl
example : section576ApplicableRecurrenceRegime true true true = some .formerAsbestosisAndSilicosisAct :=
  rfl
example : section577LegacyBenefitPreserved (.recipientAfterDeath true) true false true = true := rfl
example : section577LegacyBenefitPreserved (.permanentlyDisabledWorker true) true true false =
    false := rfl
example : section579SocialAffairsCommissionDivisionRetainsJurisdiction .amountOfCompensation
    .formerAsbestosisAndSilicosisActSection12 = true := rfl
example : section580FormerClassificationRegulationGovernsContestation true false = false := rfl
example : section581LegacyClassificationBoardRetainsFinalJurisdiction true true true = true := rfl
example : section582Sections522And545Apply true 19850819 = true := by decide
example : section583RegionalChiefRetainsReviewJurisdiction .oshActChapterTen true 19850819 = false :=
  by decide
example : section584InspectionReviewOfficeRetainsJurisdiction true false = false := rfl
example : section585OshActSections227And228Apply true 19850818 = false := by decide
example : section587Section535HasEffectOn 19810101 = true := by decide
example : section588Section537HasEffectOn 19810101 19810101 = false := by decide
example : section589CnesstAdministers = true := rfl
example : section590MinisterOfLabourResponsibleForApplication = true := rfl
example : section592CurrentYearReviewBoardListRequirement true false = false := rfl
example : section593CommissionMayMakeRegulation .section454Paragraph3 19850819 = false := by decide
example : section593RegulationEffectiveDay true true 19850815 (some 19850901) =
    some 19850901 := by decide

end QuebecLaw.IndustrialAccidents
