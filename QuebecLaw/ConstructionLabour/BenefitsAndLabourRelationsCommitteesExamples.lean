import QuebecLaw.ConstructionLabour.BenefitsAndLabourRelationsCommittees

namespace QuebecLaw.ConstructionLabour

example : ministerMustEstablishConstructionEmployeeBenefitsCommittee = true := rfl
example : constructionBenefitsCommitteeDefinesComplementaryBenefitsPlans = true := rfl
example : constructionBenefitsCommitteeMemberCount = 11 := rfl
example : constructionBenefitsEmployerAssociationDesignationCount true = 2 := rfl
example : constructionRepresentativeAssociationDesignationsComply true false 5 = false := by decide
example : constructionPlanContinuationBylawPermitted
    (.temporarilyPerformingWorkOutsideAct true) true = false := rfl
example : constructionBenefitsCommitteeMayConcludeReciprocalTransferAgreement true true false =
    false := rfl
example : regulationsActSectionAppliesToConstructionBenefitsBylaw 20 = true := by decide
example : regulationsActSectionAppliesToConstructionBenefitsBylaw 19 = false := by decide
example : constructionBenefitsCommitteeHasQuorum false 5 5 = false := by decide
example : constructionBenefitsCommitteeMayAdoptInternalRules = true := rfl
example : constructionBenefitsCommitteeMemberMayBeRemunerated false = false := rfl
example : adaptedConstructionBenefitsCommitteeCrossReferenceApplies "18.13" = true := rfl
example : ministerMustEstablishConstructionLabourRelationsCommittee = true := rfl
example : constructionLabourRelationsCommitteeMayStudyMatter true true = false := rfl
example : constructionLabourRelationsCommitteeCompositionComplies 5 5 true true false =
    false := by decide
example : constructionLabourRelationsChairHasCastingVote = false := rfl
example : constructionLabourRelationsCommitteeHasQuorum 4 2 = false := by decide
example : constructionLabourRelationsDecisionHasMajority 5 10 = false := by decide
example : constructionLabourRelationsCommitteeMayAdoptInternalRules = true := rfl
example : collectiveAgreementFundMustBearCommitteeOperatingExpenditures true = true := rfl

end QuebecLaw.ConstructionLabour
