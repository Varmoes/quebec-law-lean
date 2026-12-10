/-! Partial models of archived A-14, r. 9, ss. 20–39. Amounts are in dollars. -/
namespace QuebecLaw.LegalAid.HistoricalAdvocateTrialTariff

structure HistoricalContext where
  date : Nat
  independentlyVerifiedVersionApplies : Prop

/-- The archive was replaced by A-14, r. 5.2 on 27 March 2013. Applicability to
an individual mandate still requires verification of version and temporal rules. -/
def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20130327 ∧ c.independentlyVerifiedVersionApplies

inductive ChargeClass where
  | exclusiveSuperiorCourt | otherIndictable | absoluteProvincial | summary
  deriving DecidableEq

inductive SentencingAttendance where
  | judgmentOrJudgmentAndSentence | sentenceOnly
  deriving DecidableEq

inductive ExclusiveCourtService where
  | successfulPreliminaryObjectionOutsideInquiryOrTrial
  | waiverOfPreliminaryInquiryUnder549
  | preliminaryInquiry (hearingPeriods : Nat)
  | decisionOrVoluntaryExaminationWithoutWitness
  | trialPreparationForActualTrialWithJudgment
  | trial (hearingPeriods : Nat)
  | attendanceToEnterGuiltyPlea
  | withdrawalOfGuiltyPlea
  | sentencingOnDifferentDay (attendance : SentencingAttendance)
  deriving DecidableEq

/-- Sections 20–25 and 27–29. The service constructors represent the specified conditions. -/
def ExclusiveCourtService.amount : ExclusiveCourtService → Nat
  | .successfulPreliminaryObjectionOutsideInquiryOrTrial => 800
  | .waiverOfPreliminaryInquiryUnder549 => 100
  | .preliminaryInquiry periods => 215 * periods
  | .decisionOrVoluntaryExaminationWithoutWitness => 60
  | .trialPreparationForActualTrialWithJudgment => 800
  | .trial periods => 400 * periods
  | .attendanceToEnterGuiltyPlea => 150
  | .withdrawalOfGuiltyPlea => 250
  | .sentencingOnDifferentDay .judgmentOrJudgmentAndSentence => 165
  | .sentencingOnDifferentDay .sentenceOnly => 80

def exclusiveCourtFeePayable (c : HistoricalContext) (charge : ChargeClass)
    (s : ExclusiveCourtService) (dollars : Nat) : Prop :=
  c.applies ∧ charge = .exclusiveSuperiorCourt ∧ dollars = s.amount

/-- Section 26. Commission or director general authorization in first- or second-degree murder.
The tariff covers hearing periods and excludes preparation fees. -/
def juniorCounselFeePayable (c : HistoricalContext)
    (firstOrSecondDegreeMurder authorizedByDirectorGeneralOrCommission : Prop)
    (hearingPeriods hearingFee preparationFee : Nat) : Prop :=
  c.applies ∧ firstOrSecondDegreeMurder ∧ authorizedByDirectorGeneralOrCommission ∧
    hearingFee = 100 * hearingPeriods ∧ preparationFee = 0

/-- Section 30. At most two adjournments obtained at the advocate's request are claimable.
The number of other eligible attendances is provided separately. -/
def adjournmentAttendanceFeePayable (c : HistoricalContext) (charge : ChargeClass)
    (advocateRequestedClaimed otherEligibleClaimed dollars : Nat) : Prop :=
  c.applies ∧ charge = .exclusiveSuperiorCourt ∧ advocateRequestedClaimed ≤ 2 ∧
    dollars = 25 * (advocateRequestedClaimed + otherEligibleClaimed)

/-- Section 31. Indictable matters outside Criminal Code sections 469 and 553. -/
def otherIndictableSubdivisionApplies (c : HistoricalContext) (charge : ChargeClass) : Prop :=
  c.applies ∧ charge = .otherIndictable

/-- Section 34. Criminal Code section 553 or Part XXVII proceedings. -/
def summaryOrAbsoluteSubdivisionApplies (c : HistoricalContext) (charge : ChargeClass) : Prop :=
  c.applies ∧ (charge = .absoluteProvincial ∨ charge = .summary)

/-- Sections 32 and 35. The hearing was held and the prosecutor opposed release. -/
def contestedBailFeePayable (c : HistoricalContext) (charge : ChargeClass)
    (actuallyHeld prosecutionOpposedRelease : Prop) (dollars : Nat) : Prop :=
  (otherIndictableSubdivisionApplies c charge ∨ summaryOrAbsoluteSubdivisionApplies c charge) ∧
    actuallyHeld ∧ prosecutionOpposedRelease ∧ dollars = 150

inductive TrialMode where
  | judgeAndJury | judgeAlone
  deriving DecidableEq

def additionalTrialPeriodRate : TrialMode → Nat
  | .judgeAndJury => 400
  | .judgeAlone => 215

/-- Section 33. The two included periods apply separately to the preliminary inquiry and trial. -/
def otherIndictableFirstInstanceAmount (mode : TrialMode) (inquiryPeriods trialPeriods : Nat) :
    Nat :=
  550 + 215 * (inquiryPeriods - 2) + additionalTrialPeriodRate mode * (trialPeriods - 2)

def otherIndictableFirstInstanceFeePayable (c : HistoricalContext) (charge : ChargeClass)
    (servicesThroughFinalFirstInstanceJudgment : Prop) (mode : TrialMode)
    (inquiryPeriods trialPeriods dollars : Nat) : Prop :=
  otherIndictableSubdivisionApplies c charge ∧ servicesThroughFinalFirstInstanceJudgment ∧
    dollars = otherIndictableFirstInstanceAmount mode inquiryPeriods trialPeriods

/-- Section 36. Other services through final first-instance judgment, apart from bail. -/
def summaryOrAbsoluteFirstInstanceFeePayable (c : HistoricalContext) (charge : ChargeClass)
    (otherServicesThroughFinalFirstInstanceJudgment : Prop) (trialPeriods dollars : Nat) : Prop :=
  summaryOrAbsoluteSubdivisionApplies c charge ∧ otherServicesThroughFinalFirstInstanceJudgment ∧
    dollars = 330 + 215 * (trialPeriods - 2)

/-- Section 37. The subdivision covers services actually rendered in appeal. -/
def appealSubdivisionApplies (c : HistoricalContext) (servicesRenderedInAppeal : Prop) : Prop :=
  c.applies ∧ servicesRenderedInAppeal

inductive CaseStatedService where
  | applicationPreparation | necessaryAttendanceBeforeTrialJudge | otherProceedingsAndAttendance
  | appealNoticePreparation | appealHearing
  deriving DecidableEq

/-- Section 38. Case-stated appeal amounts by service. -/
def CaseStatedService.amount : CaseStatedService → Nat
  | .applicationPreparation => 210
  | .necessaryAttendanceBeforeTrialJudge | .otherProceedingsAndAttendance => 110
  | .appealNoticePreparation => 100
  | .appealHearing => 430

def caseStatedFeePayable (c : HistoricalContext) (serviceInCaseStatedAppeal : Prop)
    (service : CaseStatedService) (dollars : Nat) : Prop :=
  appealSubdivisionApplies c serviceInCaseStatedAppeal ∧ dollars = service.amount

inductive SummaryAppealService where
  | prehearingProceduresAndAttendances | timeExtensionMotion | leaveHearing
  | argumentAndFactum | appealHearing
  deriving DecidableEq

/-- Section 39. Appeal on a question of law in summary conviction proceedings. -/
def SummaryAppealService.amount : SummaryAppealService → Nat
  | .prehearingProceduresAndAttendances => 110
  | .timeExtensionMotion => 200
  | .leaveHearing => 220
  | .argumentAndFactum | .appealHearing => 325

def summaryAppealFeePayable (c : HistoricalContext)
    (serviceInCourtOfAppealOnLawInSummaryConviction : Prop)
    (service : SummaryAppealService) (dollars : Nat) : Prop :=
  appealSubdivisionApplies c serviceInCourtOfAppealOnLawInSummaryConviction ∧
    dollars = service.amount

end QuebecLaw.LegalAid.HistoricalAdvocateTrialTariff
