namespace QuebecLaw.AdministrativeLabourTribunal

/-- Each constructor identifies a qualifying source of Fund revenue under section 98. -/
inductive TribunalFundCreditSource where
  | ministerFromParliamentaryAppropriations
  | cnesstUnderIndustrialAccidentsSection366_1
  | cnesstUnderLabourStandardsSection28_1
  | cnesstUnderOccupationalHealthAndSafetySection228_1
  | constructionCommissionUnderSection8_1
  | mandataryCorporation
  | buildingBoardUnderBuildingAct
  | ministerForWorkforceQualificationSection41_1
  | proceedsUnderTribunalTariff
  | financeMinisterUnderFinancialAdministrationSection54Paragraph1

def section98FundCredit (qualifyingPayment : Option TribunalFundCreditSource) : Bool :=
  qualifyingPayment.isSome

def section98SeparateAccountsRequired : Bool := false

inductive TribunalFundExcludedFinancialAdministrationRule where
  | section53
  | section54Paragraph2
  | section56

def section98FinancialAdministrationRuleApplies
    (_rule : TribunalFundExcludedFinancialAdministrationRule) : Bool := false

def section99FundDebit (amountRequiredForTribunalActivities : Bool) : Bool :=
  amountRequiredForTribunalActivities

def section100FiscalYearEndMonthDay : Nat × Nat := (3, 31)

structure TribunalBudgetEstimatesFacts where
  presidentSubmittedToMinister : Bool
  coversNextFiscalYear : Bool
  followsMinisterFormContentAndSchedule : Bool
  includesSection47Paragraph2Items1Through5 : Bool
  section52ExcessApplies : Bool
  statesSection52Excess : Bool

def section101BudgetEstimatesComply (facts : TribunalBudgetEstimatesFacts) : Bool :=
  facts.presidentSubmittedToMinister && facts.coversNextFiscalYear &&
    facts.followsMinisterFormContentAndSchedule &&
    facts.includesSection47Paragraph2Items1Through5 &&
    (!facts.section52ExcessApplies || facts.statesSection52Excess)

def section101JointPreparationRequired : Bool := false

def section101IncludedInSpecialFundsBudget : Bool := true

def section102AuditorGeneralAuditRequired (annualAuditDue governmentOrderedAudit : Bool) : Bool :=
  annualAuditDue || governmentOrderedAudit

inductive Section103DeadlineText where
  | french
  | english

/-- The supplied day is month and day encoded as MMDD within the reporting year. -/
def section103SubmissionIsTimely (text : Section103DeadlineText) (monthDay : Nat) : Bool :=
  match text with
  | .french => decide (monthDay < 930)
  | .english => decide (monthDay ≤ 930)

def section103ReportContentComplies
    (coversActivitiesAndGovernance includesMinisterRequiredInformation
      namesPersonInTribunalMatter : Bool) : Bool :=
  coversActivitiesAndGovernance && includesMinisterRequiredInformation &&
    !namesPersonInTribunalMatter

def section103MayMakeRecommendations (subjectWithinTribunalJurisdiction : Bool) : Bool :=
  subjectWithinTribunalJurisdiction

inductive AssemblyTablingContext where
  | sitting (tabledWithoutDelay : Bool)
  | resumed (daysElapsedSinceResumption : Nat)

def section103TablingIsTimely (context : AssemblyTablingContext) : Bool :=
  match context with
  | .sitting tabledWithoutDelay => tabledWithoutDelay
  | .resumed days => decide (days ≤ 15)

def section104AnnualPlanComplies
    (presidentPresentsToMinister setsAccessibilityObjectives setsDecisionQualityObjectives
      setsDecisionPromptnessObjectives accountsForPriorYearResults : Bool) : Bool :=
  presidentPresentsToMinister && setsAccessibilityObjectives && setsDecisionQualityObjectives &&
    setsDecisionPromptnessObjectives && accountsForPriorYearResults

inductive TribunalRuleSubject where
  | evidenceOrProcedureForApplyingApplicableStatutes
  | exceptionForRecourseOrDivision
  | labourCodeChapterV_1AgreementOrList

def section105MaySubmitRegulationForGovernmentApproval (_subject : TribunalRuleSubject)
    (memberCount affirmativeVotes : Nat) : Bool :=
  decide (memberCount < 2 * affirmativeVotes ∧ affirmativeVotes ≤ memberCount)

def section106GovernmentMaySetTariffAndPaymentMode
    (beforeOccupationalHealthAndSafetyDivision : Bool) : Bool :=
  !beforeOccupationalHealthAndSafetyDivision

inductive Section107ProtectedActor where
  | tribunal
  | tribunalMember
  | personnelMember

def section107ActProtectedFromProceedings (_actor : Section107ProtectedActor)
    (performedInGoodFaith inExerciseOfFunctions : Bool) : Bool :=
  performedInGoodFaith && inExerciseOfFunctions

inductive Section108ProtectedActor where
  | tribunal
  | tribunalMember
  | labourRelationsOfficer

inductive Section108Remedy where
  | judicialReviewUnderCodeOfCivilProcedure
  | injunction

def section108RemedyBarred (_actor : Section108ProtectedActor) (_remedy : Section108Remedy)
    (actingInOfficialCapacity questionOfJurisdiction : Bool) : Bool :=
  actingInOfficialCapacity && !questionOfJurisdiction

def section108AppealJudgeMaySummarilyAnnul
    (applicationMade decisionOrderOrInjunctionContraryToSection108 : Bool) : Bool :=
  applicationMade && decisionOrderOrInjunctionContraryToSection108

inductive LabourCodeEssentialServicesChapter where
  | chapterV_1
  | chapterV_1_1

inductive Section109TribunalMaterial where
  | report
  | order
  | relatedPublication

def section109RecourseBarred (_chapter : LabourCodeEssentialServicesChapter)
    (_material : Section109TribunalMaterial) (recourseArisesByReasonOrConsequenceOfMaterial : Bool) :
    Bool :=
  recourseArisesByReasonOrConsequenceOfMaterial

end QuebecLaw.AdministrativeLabourTribunal
