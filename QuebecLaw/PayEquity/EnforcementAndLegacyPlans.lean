namespace QuebecLaw.PayEquity.EnforcementAndLegacyPlans

inductive CommissionResponse where
  | mustRefuseOrCease | mayRefuseOrCease | noGroundUnderSection111
  deriving DecidableEq

/-- Section 111. A voluntary request is mandatory after its character has been verified. -/
def commissionResponse (requested verifiedFreeAndVoluntary lacksSufficientInterest
    frivolousVexatiousOrBadFaith : Bool) : CommissionResponse :=
  if requested && verifiedFreeAndVoluntary then .mustRefuseOrCease
  else if lacksSufficientInterest || frivolousVexatiousOrBadFaith then .mayRefuseOrCease
  else .noGroundUnderSection111

def tribunalReferralWithin90Days (daysSinceReceipt : Nat) : Bool := daysSinceReceipt ≤ 90

/-- Sections 112–113. Matters concerning the Act may be heard on referral. -/
def tribunalHasJurisdiction (referred concerningApplicationOfAct : Bool) : Bool :=
  referred && concerningApplicationOfAct

def tribunalDecisionAppealable : Bool := false

inductive RegulationSubject where
  | typicalClassesForSmallEmployer | typicalClassesForPlan
  | alternativeValuationMethod | reports | posting | retainedInformation

/-- Section 114. Both typical-class routes require absence of predominantly male classes. -/
def regulationSubjectApplies (employees : Nat) (hasPredominantlyMaleClass : Bool)
    (subject : RegulationSubject) : Bool :=
  match subject with
  | .typicalClassesForSmallEmployer => employees < 50 && !hasPredominantlyMaleClass
  | .typicalClassesForPlan => !hasPredominantlyMaleClass
  | _ => true

def commissionRegulationApproved (governmentApproved : Bool) : Bool := governmentApproved

/-- Section 114.1. The funding source is the Chapter III.1 contributions under N-1.1. -/
def fundedFromLabourStandardsContributions (expenseIncurredForAct : Bool) : Bool :=
  expenseIncurredForAct

/-- Section 115(1). A paragraph label is supplied where the prohibition is restricted
to that paragraph. The other listed entries cover the entire section. -/
def listedContravention (sectionLabel : String) (paragraph : Nat) : Bool :=
  (["14", "14.1", "15", "16", "23", "34", "35", "71", "73", "75", "76.1", "76.2.1",
    "76.3", "76.5.2", "76.6.1", "76.8", "76.9"].contains sectionLabel) ||
    ([("4", 2), ("10", 1), ("29", 2), ("31", 1), ("76", 2), ("76.4", 2)].contains
      (sectionLabel, paragraph))

def section115Offence (listedProvisionContravened missingRequiredMaterial providedFalseInformation
    reprisalOrAttempt obstructionOrAttempt : Bool) : Bool :=
  listedProvisionContravened || missingRequiredMaterial || providedFalseInformation ||
    reprisalOrAttempt || obstructionOrAttempt

/-- Dollar bounds; use none for a person other than an employer. -/
def fineRangeDollars (employeeCount : Option Nat) (repeatOffence : Bool) : Nat × Nat :=
  let tier := match employeeCount with
    | none => 1
    | some count => if count < 50 then 1 else if count < 100 then 2 else 3
  let factor := if repeatOffence then 2 * tier else tier
  (1000 * factor, 15000 * factor)

inductive OffenceParticipation where
  | aids | encourages | counsels | allows | authorizes | orders | other

/-- Section 116. The penalty is the range under section 115. -/
def participationOffence (otherPersonCommittedOffence : Bool) (conduct : OffenceParticipation) :
    Bool :=
  otherPersonCommittedOffence && match conduct with
    | .other => false
    | _ => true

/-- Section 117. The court must take both statutory factors into account. -/
def sentencingFactorsConsidered (injurySuffered benefitsDerived : Bool) : Bool :=
  injurySuffered && benefitsDerived

/-- Section 118. Commission authority to institute penal proceedings under this Act. -/
def commissionMayInstitutePenalProceedings (offenceUnderAct : Bool) : Bool := offenceUnderAct

structure LegacyPlanCriteria where
  jobClassesAndProportionsIdentified : Bool
  valuationToolsAndFactorsDocumented : Bool
  wageGapMethodIncluded : Bool
  everyPredominantlyFemaleClassCompared : Bool
  elementsAndApplicationFreeOfGenderDiscrimination : Bool

def legacyPlanMeetsCommonCriteria (plan : LegacyPlanCriteria) : Bool :=
  plan.jobClassesAndProportionsIdentified && plan.valuationToolsAndFactorsDocumented &&
    plan.wageGapMethodIncluded && plan.everyPredominantlyFemaleClassCompared &&
    plan.elementsAndApplicationFreeOfGenderDiscrimination

/-- Section 119. Inputs about progress are assessed on November 21, 1996. -/
def legacyPlanDeemedCompliant (plan : LegacyPlanCriteria)
    (completedBeforeCutoff inProgressAtCutoff halfFemaleClassesCompleted valuationBegun : Bool) :
    Bool :=
  legacyPlanMeetsCommonCriteria plan &&
    (completedBeforeCutoff || (inProgressAtCutoff && (halfFemaleClassesCompleted || valuationBegun)))

/-- Section 120. Months are counted from November 21, 1997. -/
def legacyReportWithinTime (monthsSinceStatutoryStart : Nat) : Bool :=
  monthsSinceStatutoryStart ≤ 12

def legacyReportContentSufficient (section119Information inProgress degreeOfCompletion : Bool) :
    Bool :=
  section119Information && (!inProgress || degreeOfCompletion)

def legacyReportPublicationComplies (posted hasCertifiedAssociation sentToAssociation : Bool) :
    Bool :=
  posted && (!hasCertifiedAssociation || sentToAssociation)

def legacyReportObservationsInTime (employeeOrCertifiedAssociation : Bool)
    (daysSincePosting : Nat) : Bool :=
  employeeOrCertifiedAssociation && daysSincePosting ≤ 90

/-- Section 121. The Commission specifies the shortcomings and measures. -/
def correctiveMeasuresRequired (commissionFoundSection119NotMet : Bool) : Bool :=
  commissionFoundSection119NotMet

def employerReferralInTime (daysSinceCommissionDecision : Nat) : Bool :=
  tribunalReferralWithin90Days daysSinceCommissionDecision

/-- Sections 122–123. The transitional plan payment provisions apply with adaptations. -/
def legacyAdjustmentSections : List Nat := [70, 71, 73, 74]

def inProgressPlanCompletionAndAdjustmentsRequired (inProgress meetsSection119 : Bool) : Bool :=
  inProgress && meetsSection119

def completedPlanAdjustmentsRequired (completed meetsSection119 unpaid : Bool) : Bool :=
  completed && meetsSection119 && unpaid

def completedPlanFirstAdjustmentInTime (monthsSinceDecision : Nat) : Bool :=
  monthsSinceDecision ≤ 3

/-- Section 124. A qualifying plan gives rise to an ongoing maintenance duty. -/
def legacyMaintenanceRequired (foundCompliantWithSection119 : Bool) : Bool :=
  foundCompliantWithSection119

/-- Section 128. The applicable Charter is the one for the pre-cutoff complaint. -/
def legacyCharterApplies (genderPayComplaintUnderCharterSection19
    filedWithRightsCommissionBeforeNovember21_1997 : Bool) : Bool :=
  genderPayComplaintUnderCharterSection19 && filedWithRightsCommissionBeforeNovember21_1997

/-- Section 129. Transfer of the file seises the pay equity Commission by operation of law. -/
def transferToPayEquityCommissionRequired (rightsCommissionReceivedComplaint
    matterWithinPayEquityCommissionJurisdiction : Bool) : Bool :=
  rightsCommissionReceivedComplaint && matterWithinPayEquityCommissionJurisdiction

/-- Section 130. Dates are comparable YYYYMMDD literals. The tabling interval is in days. -/
def ministerialReportDueBy : Nat := 20190528

def ministerialReportTablingDays : Nat := 15

def ministerialReportTablingStart (assemblySitting : Bool) (reportDay resumptionDay : Nat) : Nat :=
  if assemblySitting then reportDay else resumptionDay

/-- Sections 131–133. The specified historical expenses are from labour ministry appropriations. -/
def usesLabourMinistryAppropriations (fiscalYearStarting1996 expenseToCarryOutAct : Bool) : Bool :=
  fiscalYearStarting1996 && expenseToCarryOutAct

inductive ResponsibleBody where
  | commission | labourMinister
  deriving DecidableEq

def administrationBody : ResponsibleBody := .commission

def carryingOutBody : ResponsibleBody := .labourMinister

end QuebecLaw.PayEquity.EnforcementAndLegacyPlans
