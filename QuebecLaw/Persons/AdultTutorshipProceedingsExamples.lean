import QuebecLaw.Persons.AdultTutorshipProceedings

namespace QuebecLaw.Persons

example : adultTutorshipApplicationMayPrecedeMajority true = true := rfl
example : anticipatoryAdultTutorshipJudgmentTakesEffect false = false := rfl
example : courtMayDecideAdultCustody true true false = false := rfl
example : courtMayDesignateProvisionalPersonalProtectionOrRepresentation
    .beforeImminentProceedings true = true := rfl
example : existingAdministrationActContinues true false = true := rfl
example : managementOfAnothersBusinessRulesApply false true = false := rfl
example : actorMayPerformEmergencyPreservationAct
    .beforeImminentProceedings false false true true true = true := rfl
example : actorMayPerformEmergencyPreservationAct
    .beforeImminentProceedings false false true false true = false := rfl
example : courtMayDesignateProvisionalPropertyActor
    .proceedings .simpleAdministration false true true = false := rfl
example : courtMayDesignateProvisionalPropertyActor
    .beforeImminentProceedings .specificAct false false true = true := rfl
example : dwellingAndFurnishingsKeptAvailable true = true := rfl
example : precariousEnjoymentCeasesOnReturn true true = true := rfl
example : disposalPermittedUnderAdultDwellingRule true true true false = false := rfl
example : AdultTutorshipInstitutionReview.meetsArticle276
    ⟨true, true, true, true, true, true, false⟩ = false := rfl
example : adultTutorshipJudgmentReviewableAtAnyTime = true := rfl
example : adultReassessmentDeadlineWithinLimit .medical 10 true = true := by decide
example : adultReassessmentDeadlineWithinLimit .psychosocial 6 true = false := by decide
example : adultReassessmentDeadlineWithinLimit .medical 11 true = false := by decide
example : AdultTutorshipAssessorReport.followsRequiredRoute
    ⟨true, true, true, false, false, false, false, false, true⟩
    .reassessmentDeadlineShouldChange = true := rfl
example : AdultTutorshipAssessorReport.followsRequiredRoute
    ⟨true, true, true, true, true, true, true, true, false⟩
    .situationChangedSufficiently = true := rfl
example : competentPersonMustAttestAndFileCessation true false true = true := rfl
example : cessationReportContainsRequiredAssessments true false = false := rfl
example : AdultTutorshipReviewFiling.takesEffectByLaw ⟨true, true, false, false⟩
    .reassessmentDeadline = false := rfl
example : AdultTutorshipReviewFiling.takesEffectByLaw ⟨true, true, true, false⟩
    .release = true := rfl
example : AdultTutorshipReviewFiling.takesEffectByLaw ⟨true, true, true, true⟩
    .modification = false := rfl
example : tutorFollowsMinorPropertyAdministrationRules true true = false := rfl
example : adaptedCivilRightsRulesForMinorsApply true = true := rfl
example : AdultTutorshipCapacityReview.considersRequiredFactors
    ⟨true, true, true, false, false⟩ = true := rfl

end QuebecLaw.Persons
