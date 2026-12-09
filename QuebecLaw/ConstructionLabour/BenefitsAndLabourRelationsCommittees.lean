namespace QuebecLaw.ConstructionLabour

/-- Sections 18.14.1–18.14.3. -/
def ministerMustEstablishConstructionEmployeeBenefitsCommittee : Bool := true
def constructionBenefitsCommitteeDefinesComplementaryBenefitsPlans : Bool := true
def constructionBenefitsCommitteeMemberCount : Nat := 11

inductive ConstructionBenefitsCommitteeChair where
  | presidentAndCEO
  | commissionEmployeeDesignatedByPresidentAndCEO
  | other

/-- Section 18.14.4. -/
def ConstructionBenefitsCommitteeChair.eligible : ConstructionBenefitsCommitteeChair → Bool
  | .other => false
  | _ => true

def constructionBenefitsEmployerAssociationDesignationCount (isACQ : Bool) : Nat :=
  if isACQ then 2 else 1

def constructionRepresentativeAssociationDesignationsComply
    (eachDesignatesOneInitially remainingSeatsFilledInRotatingRepresentativenessOrder : Bool)
    (totalSeatsFilled : Nat) : Bool :=
  eachDesignatesOneInitially && remainingSeatsFilledInRotatingRepresentativenessOrder &&
    decide (totalSeatsFilled = 5)

/-- Section 18.14.5. -/
def constructionBenefitsCommitteeMayImplementPlanClauseByBylaw
    (collectiveAgreementClauseEstablishesOrAmendsComplementaryPlan : Bool) : Bool :=
  collectiveAgreementClauseEstablishesOrAmendsComplementaryPlan

def constructionBenefitsPlanContributionOrExpressClauseMayBeChanged
    (changeByExpressCollectiveAgreementClause : Bool) : Bool :=
  changeByExpressCollectiveAgreementClause

def constructionPensionTransferProcedureMayBeMadeByBylaw
    (assetsFromCoveredSupplementalConstructionPensionPlan
      groupPreviouslyCoveredByAgreementUnderAct : Bool) : Bool :=
  assetsFromCoveredSupplementalConstructionPensionPlan && groupPreviouslyCoveredByAgreementUnderAct

inductive ConstructionBenefitsPlanContinuationGround where
  | noLongerCoveredByAgreementUnderAct
  | temporarilyPerformingWorkOutsideAct (participationProhibitedByApplicableAgreementOrDecree : Bool)
  | applicableAgreementOrDecreeExpresslyProvidesParticipation
  | other

def constructionPlanContinuationBylawPermitted
    (ground : ConstructionBenefitsPlanContinuationGround)
    (bylawDeterminesAssessmentsAndContributions : Bool) : Bool :=
  bylawDeterminesAssessmentsAndContributions && match ground with
    | .temporarilyPerformingWorkOutsideAct prohibited => !prohibited
    | .other => false
    | _ => true

/-- Section 18.14.6. The reciprocal transfer may involve all or part of the amounts.
    Terms giving effect to the agreement may be set by by-law. -/
def constructionBenefitsCommitteeMayConcludeReciprocalTransferAgreement
    (counterpartyPersonOrAssociation conformsToLaw
      transfersAccumulatedBeneficiarySumsUnderQualifyingPlan : Bool) : Bool :=
  counterpartyPersonOrAssociation && conformsToLaw && transfersAccumulatedBeneficiarySumsUnderQualifyingPlan

/-- Section 18.14.7. Applicable to a by-law under section 18.14.5 or 18.14.6. -/
def regulationsActSectionAppliesToConstructionBenefitsBylaw (sectionNumber : Nat) : Bool :=
  decide (sectionNumber = 15 ∨ sectionNumber = 20)

/-- Section 18.14.8. -/
def constructionBenefitsCommitteeHasQuorum
    (chairPresent : Bool) (employerMembers representativeAssociationMembers : Nat) : Bool :=
  chairPresent && decide (3 ≤ employerMembers ∧ 3 ≤ representativeAssociationMembers)

/-- Sections 18.14.9–18.14.11. -/
def constructionBenefitsCommitteeMayAdoptInternalRules : Bool := true

def constructionBenefitsCommitteeMemberMayBeRemunerated
    (governmentProvidesAndConditionsAndLimitsMet : Bool) : Bool :=
  governmentProvidesAndConditionsAndLimitsMet

def constructionBenefitsCommitteeMemberMayRecoverExpenses
    (incurredInPerformanceOfFunctions governmentConditionsAndLimitsMet : Bool) : Bool :=
  incurredInPerformanceOfFunctions && governmentConditionsAndLimitsMet

def commissionBearsConstructionBenefitsCommitteeCompensationCosts : Bool := true

def adaptedConstructionBenefitsCommitteeCrossReferenceApplies (sectionNumber : String) : Bool :=
  ["18.10", "18.11", "18.13"].contains sectionNumber

/-- Section 18.14.12. -/
def ministerMustEstablishConstructionLabourRelationsCommittee : Bool := true

/-- Section 18.14.13. Reserved matters are those of the Commission board or either
    of the vocational-training and employee-benefits committees. -/
def constructionLabourRelationsCommitteeMayStudyMatter
    (constructionLabourRelationsOrEmploymentConditions
      reservedToCommissionBoardOrOtherSpecifiedCommittee : Bool) : Bool :=
  constructionLabourRelationsOrEmploymentConditions &&
    !reservedToCommissionBoardOrOtherSpecifiedCommittee

def constructionLabourRelationsCommitteeMayDiscussPotentialGrievance
    (problematicLabourRelationsSituationOrCollectiveAgreementDisagreement : Bool) : Bool :=
  problematicLabourRelationsSituationOrCollectiveAgreementDisagreement

def constructionLabourRelationsCommitteeMayTakeUpMatterOnOwnInitiative
    (matterRelatesToItsMandate : Bool) : Bool :=
  matterRelatesToItsMandate

def constructionLabourRelationsCommitteeMustInformCommissionOfAgreedInterpretation
    (interpretationOfCollectiveAgreementClauseAgreed : Bool) : Bool :=
  interpretationOfCollectiveAgreementClauseAgreed

/-- Section 18.14.14. -/
def constructionLabourRelationsCommitteeCompositionComplies
    (managementMembers unionMembers : Nat)
    (managementDesignationsPerSectorAndEmployerAssociationComply
      unionDesignationsComply substituteDesignatedForEachMember : Bool) : Bool :=
  decide (managementMembers = 5 ∧ unionMembers = 5) &&
    managementDesignationsPerSectorAndEmployerAssociationComply && unionDesignationsComply &&
    substituteDesignatedForEachMember

def constructionLabourRelationsSubstituteMayAttend
    (representedMemberAbsent : Bool) : Bool :=
  representedMemberAbsent

def constructionLabourRelationsMemberOrSubstituteRemainsInOffice (replaced : Bool) : Bool :=
  !replaced

/-- Section 18.14.15. The chosen chair has an ordinary vote and no casting vote. -/
def constructionLabourRelationsMeetingRolesComply
    (chairChosenByCommitteeFromMembersPresent minutesPreparedByCommitteeDesignee : Bool) : Bool :=
  chairChosenByCommitteeFromMembersPresent && minutesPreparedByCommitteeDesignee

def constructionLabourRelationsChairHasOrdinaryVote : Bool := true
def constructionLabourRelationsChairHasCastingVote : Bool := false

/-- Section 18.14.16. -/
def constructionLabourRelationsCommitteeHasQuorum (managementMembers unionMembers : Nat) :
    Bool :=
  decide (3 ≤ managementMembers ∧ 3 ≤ unionMembers)

/-- Section 18.14.17. The English text specifies majority of members.
    The caller supplies the applicable denominator for the decision. -/
def constructionLabourRelationsDecisionHasMajority (affirmative applicableMembers : Nat) :
    Bool :=
  decide (affirmative ≤ applicableMembers ∧ applicableMembers < 2 * affirmative)

/-- Section 18.14.18. -/
def constructionLabourRelationsCommitteeMayAdoptInternalRules : Bool := true

/-- Section 18.15. -/
def commissionMayEstablishCommitteeToImplementCollectiveAgreement
    (purposeIsToGiveEffectToCollectiveAgreement : Bool) : Bool :=
  purposeIsToGiveEffectToCollectiveAgreement

def collectiveAgreementFundMustBearCommitteeOperatingExpenditures
    (commissionEstablishedCommitteeManagesFundEstablishedByCollectiveAgreement : Bool) : Bool :=
  commissionEstablishedCommitteeManagesFundEstablishedByCollectiveAgreement

end QuebecLaw.ConstructionLabour
