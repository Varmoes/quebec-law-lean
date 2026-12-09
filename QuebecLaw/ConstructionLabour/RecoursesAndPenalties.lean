namespace QuebecLaw.ConstructionLabour.RecoursesAndPenalties

/-- Section 109: the incorporated D-2 provisions apply with necessary adaptations. -/
def collectiveAgreementDecreesSectionApplies (sectionNumber : Nat) : Prop :=
  40 ≤ sectionNumber ∧ sectionNumber ≤ 50

def omitProfessionalEmployerQualifier (sectionNumber : Nat) : Prop :=
  sectionNumber = 44 ∨ sectionNumber = 45 ∨ sectionNumber = 47 ∨ sectionNumber = 48

/-- Section 109.1: both anniversary-based periods must be satisfied. -/
def penalProceedingWithinPrescription (withinThreeYearsOfProsecutorKnowledge
    notMoreThanSevenYearsFromOffence : Prop) : Prop :=
  withinThreeYearsOfProsecutorKnowledge ∧ notMoreThanSevenYearsFromOffence

inductive AssociationRecourseBasis where
  | section61SecondParagraph | section62 | section105Complaint

/-- Section 110: association standing without proof of assignment for the specified recourses. -/
def employeeAssociationMayExerciseRecourse (_basis : AssociationRecourseBasis)
    (representsEmployee underlyingRecourseAvailable : Prop) : Prop :=
  representsEmployee ∧ underlyingRecourseAvailable

/-- Section 111: apply the six-month clock from accrual, accounting for grievance interruption. -/
def awardRecourseWithinPrescription (awardUnderSection73
    withinSixMonthClockAccountingForInterruptions : Prop) : Prop :=
  awardUnderSection73 ∧ withinSixMonthClockAccountingForInterruptions

def awardPrescriptionInterrupted (grievanceSettlementProcedureInvoked : Prop) : Prop :=
  grievanceSettlementProcedureInvoked

inductive LegalStatus where
  | naturalPerson | legalPerson

inductive IndustrialActionRole where
  | employer | association | directorOrRepresentativeOfAssociation | other

inductive StewardOffenceActor where
  | individual | association

inductive FineUnit where
  | once | eachDayOrPartOfDay
  deriving DecidableEq

structure FineSchedule where
  minimumDollars : Nat
  maximumDollars : Option Nat
  unit : FineUnit
  deriving DecidableEq

/-- Section 111.1: separate daily ranges for natural and legal persons. -/
def contravenesSection7_4_1 (contravention : Prop) : Prop := contravention

def suspensionOffenceFine : LegalStatus → FineSchedule
  | .naturalPerson => ⟨2500, some 25000, .eachDayOrPartOfDay⟩
  | .legalPerson => ⟨7500, some 75000, .eachDayOrPartOfDay⟩

/-- Section 112: association failure to negotiate in accordance with section 42.3. -/
def negotiationOffence (association failedToNegotiateUnder42_3 : Prop) : Prop :=
  association ∧ failedToNegotiateUnder42_3

def negotiationFine : FineSchedule := ⟨500, some 2500, .eachDayOrPartOfDay⟩

/-- Section 113: specified involvement in a strike, slowdown or lockout contrary to the Act. -/
def unlawfulIndustrialActionOffence (actionContraryToAct ordered encouraged supported participated :
    Prop) : Prop :=
  actionContraryToAct ∧ (ordered ∨ encouraged ∨ supported ∨ participated)

def unlawfulIndustrialActionFine : IndustrialActionRole → FineSchedule
  | .other => ⟨500, some 2500, .eachDayOrPartOfDay⟩
  | _ => ⟨10000, some 100000, .eachDayOrPartOfDay⟩

/-- Section 113.1: reasonable likelihood of job-site obstruction, slowdown or stoppage. -/
def jobSiteIntimidationOffence (intimidationOrThreat reasonablyLikelyToDisruptJobSite : Prop) :
    Prop := intimidationOrThreat ∧ reasonablyLikelyToDisruptJobSite

def jobSiteIntimidationFine : FineSchedule := ⟨1500, some 15000, .eachDayOrPartOfDay⟩

/-- Section 113.2: the statutory examples do not exhaust workforce management decisions. -/
def workforceManagementDecision (listedInSection101SecondParagraph otherwiseQualifies : Prop) :
    Prop := listedInSection101SecondParagraph ∨ otherwiseQualifies

def workforceManagementInterferenceOffence (qualifyingConstructionWorkforceDecision
    intimidationOrThreat reasonablyLikelyToCompelOrPrevent otherwiseImposesDecision : Prop) : Prop :=
  qualifyingConstructionWorkforceDecision ∧
    ((intimidationOrThreat ∧ reasonablyLikelyToCompelOrPrevent) ∨ otherwiseImposesDecision)

def workforceManagementFine : FineSchedule := ⟨5000, some 50000, .once⟩

inductive ImproperCompensationAct where
  | requires | imposes | makes | receives | participates | incites

/-- Section 113.3: covers unreported wages or benefits and other benefits outside the agreement. -/
def improperCompensationOffence (_conduct : ImproperCompensationAct)
    (unreportedWagesOrBenefits otherBenefitOutsideCollectiveAgreement : Prop) : Prop :=
  unreportedWagesOrBenefits ∨ otherBenefitOutsideCollectiveAgreement

def improperCompensationFine : FineSchedule := ⟨2500, some 62500, .once⟩

inductive HiringTermsAct where
  | offers | requires | imposes

/-- Section 113.4: below-standard conditions offered, required or imposed in exchange for hiring. -/
def inferiorHiringTermsOffence (_conduct : HiringTermsAct)
    (inExchangeForHiring termsInferiorToLawRegulationOrAgreement : Prop) : Prop :=
  inExchangeForHiring ∧ termsInferiorToLawRegulationOrAgreement

def inferiorHiringTermsFine : FineSchedule := ⟨2500, some 62500, .once⟩

inductive AssessmentSpender where
  | section1FirstParagraphAssociationAOrB | employeeAssociationAffiliatedToRepresentative
  | csd | csn | ftq

/-- Section 114: the amendment in the archived text prohibits this use of principal assessments. -/
def prohibitedAssessmentExpenditure (_spender : AssessmentSpender)
    (usedPrincipalAssessments forSection38_1Activity : Prop) : Prop :=
  usedPrincipalAssessments ∧ forSection38_1Activity

def prohibitedAssessmentFine : FineSchedule := ⟨5000, some 50000, .once⟩

inductive BenefitTransaction where
  | employerSideOffersGivesOrAttempts | unionSideAcceptsObtainsOrAttempts

/-- Section 115: both listed directions require the listed counterpart and official functions nexus. -/
def prohibitedBenefitOffence (_transaction : BenefitTransaction)
    (listedEmployerAndUnionRoles unionActorPerformingFunctions loanRewardAdvantageOrBenefit : Prop) :
    Prop := listedEmployerAndUnionRoles ∧ unionActorPerformingFunctions ∧ loanRewardAdvantageOrBenefit

def prohibitedBenefitFine : FineSchedule := ⟨5000, some 50000, .once⟩

inductive StewardOffenceGround where
  | falseRequiredDeclaration | noticeBeforeTransmittingDeclaration
  | stewardContravenesSection86_3_f | associationContravenes86_1

/-- Section 115.1: the specified grounds already incorporate the actor role and cross-reference. -/
def stewardOffence (_ground : StewardOffenceGround) (groundEstablished : Prop) : Prop :=
  groundEstablished

def stewardOffenceFine : StewardOffenceActor → FineSchedule
  | .individual => ⟨500, some 2500, .eachDayOrPartOfDay⟩
  | .association => ⟨1500, some 7500, .eachDayOrPartOfDay⟩

/-- Sections 116 and 117: the minimum-only schedule of section 117 marks the local rule's scope. -/
def section116Offence (contravenesSection88_a contravenesSection88_b : Prop) : Prop :=
  contravenesSection88_a ∨ contravenesSection88_b

def section116Fine : FineSchedule := ⟨1000, some 25000, .eachDayOrPartOfDay⟩

def section117Offence (contravenesSection26 : Prop) : Prop := contravenesSection26

def section117Fine : FineSchedule := ⟨2000, none, .eachDayOrPartOfDay⟩

inductive DerivativeConduct where
  | attempt | aidsCommission | aidsAttempt | incitesCommission | incitesAttempt

/-- Section 118: the specified derivative offence takes the underlying offence's penalty. -/
def derivativeOffence (_conduct : DerivativeConduct) (offenceDescribedInAct : Prop) : Prop :=
  offenceDescribedInAct

def derivativeOffenceFine (underlyingOffenceFine : FineSchedule) : FineSchedule :=
  underlyingOffenceFine

end QuebecLaw.ConstructionLabour.RecoursesAndPenalties
