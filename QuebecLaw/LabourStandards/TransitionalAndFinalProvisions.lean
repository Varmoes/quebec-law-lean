namespace QuebecLaw.LabourStandards

/-- N-1.1, s. 151. A successor instrument ends the modeled continuation. -/
def legacyRegulationOrResolutionContinues
    (madeByMinimumWageCommission conflictsWithAct
      repealedAmendedOrReplacedBySuccessorRegulationOrResolution : Bool) : Bool :=
  madeByMinimumWageCommission && !conflictsWithAct &&
    !repealedAmendedOrReplacedBySuccessorRegulationOrResolution

/-- N-1.1, s. 152. A continuing ordinance has the value and effect of a regulation under the Act. -/
def legacyOrdinanceHasRegulatoryEffect
    (issuedByMinimumWageCommission matterRegulableUnder88Or89
      repealedAmendedOrReplacedByRegulationUnder88Or89 : Bool) : Bool :=
  issuedByMinimumWageCommission && matterRegulableUnder88Or89 &&
    !repealedAmendedOrReplacedByRegulationUnder88Or89

def caretakerStandardWorkweekAvailableUnder152 (regulationFixingWorkweekInForce : Bool) :
    Bool :=
  regulationFixingWorkweekInForce

/-- N-1.1, s. 153. -/
structure MinimumWageCommissionSuccession where
  rightsAcquiredByLabourStandardsCommission : Bool
  liabilitiesAssumedByLabourStandardsCommission : Bool

def minimumWageCommissionSuccession : MinimumWageCommissionSuccession := ⟨true, true⟩

/-- N-1.1, s. 154. Eligible matters continue and are decided without restarting proceedings. -/
def legacyMinimumWageMatterContinues
    (pendingBeforeMinimumWageCommissionAtReplacement
      notPrescribedUnderLegacyActAtReplacement : Bool) : Bool :=
  pendingBeforeMinimumWageCommissionAtReplacement || notPrescribedUnderLegacyActAtReplacement

/-- N-1.1, s. 155. -/
def minimumWageCommissionStaffTransfersAutomatically
    (secretaryOrStaffInOfficeOn1980April15 : Bool) : Bool :=
  secretaryOrStaffInOfficeOn1980April15

/-- N-1.1, s. 156. -/
def legacyCommissionerMayContributeOnFullTimeSalary
    (oldCommissionerBecomesPartTimeSuccessorMember noticeToPensionCommission : Bool) : Bool :=
  oldCommissionerBecomesPartTimeSuccessorMember && noticeToPensionCommission

inductive LegacyCollectiveInstrument where
  | labourCodeAgreementInForceOn1980April16
  | labourCodeAgreementSignedDaysAfter1980April16 (days : Nat)
  | decreeInForceOn1980April16
  | decreeMadeExtendedOrRenewedDaysAfter1980April16 (days : Nat)
  | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 157. For a decree already in force, the continuation ends at
expiry, prolongation or renewal. Other covered instruments continue until expiry. -/
def legacyCollectiveInstrumentContinues
    (instrument : LegacyCollectiveInstrument)
    (beforeApplicableEnd minimumWageOrMaternityLeaveMatter : Bool) : Bool :=
  beforeApplicableEnd && !minimumWageOrMaternityLeaveMatter &&
    match instrument with
    | .labourCodeAgreementInForceOn1980April16 | .decreeInForceOn1980April16 => true
    | .labourCodeAgreementSignedDaysAfter1980April16 days |
      .decreeMadeExtendedOrRenewedDaysAfter1980April16 days => (0 < days) && (days ≤ 90)
    | .other => false

/-- N-1.1, s. 158. The maternity-leave clock is independent of the regulation. -/
def actAppliesUnder158
    (functionsNotCoveredByLegacyOrder maternityLeaveMatter
      onOrAfter1980April16 applicableRegulationInForce : Bool) : Bool :=
  functionsNotCoveredByLegacyOrder &&
    (if maternityLeaveMatter then onOrAfter1980April16 else applicableRegulationInForce)

/-- N-1.1, s. 158.1. Month zero begins July 1, 2000. -/
def interimClothingIndustryStandardCanApply
    (coveredByFormerDecree relevantSection92_1Matter section92_1RegulationInForce : Bool)
    (completeMonthsSince2000July1 : Nat) : Bool :=
  coveredByFormerDecree && relevantSection92_1Matter && !section92_1RegulationInForce &&
    (completeMonthsSince2000July1 < 42)

inductive InterimClothingStandardMatter where
  | minimumWage | standardWorkweek | annualLeave | other
  deriving DecidableEq, Repr

def interimClothingStandardMayVaryByDecreeFactors (matter : InterimClothingStandardMatter) :
    Bool :=
  matter != .other

def interimClothingHarmonizingProvisionAuthorized
    (conditionsVaryBetweenDecrees governmentConsidersMeasureExpedient : Bool) : Bool :=
  conditionsVaryBetweenDecrees && governmentConsidersMeasureExpedient

def interimClothingConditionsDeemedLabourStandards (determinedUnder158_1 : Bool) : Bool :=
  determinedUnder158_1

/-- N-1.1, s. 158.2. The referral is discretionary and is to a single arbitrator. -/
def commissionMayReferInterimClothingDifficultyToSingleArbitrator
    (minimumConditionsEstablishedUnder158_1 difficultyCausedByNatureOfWork : Bool) : Bool :=
  minimumConditionsEstablishedUnder158_1 && difficultyCausedByNatureOfWork

/-- N-1.1, s. 158.3. The qualification includes directly related incidental domestic tasks. -/
def caregiverActApplicationUnder158_3
    (exclusiveQualifyingCareInRecipientsHome employerPursuesProfitThroughWork
      section3_2Excludes onOrAfter2004June1 : Bool) : Bool :=
  exclusiveQualifyingCareInRecipientsHome && !employerPursuesProfitThroughWork &&
    !section3_2Excludes && onOrAfter2004June1

def caregiverMinimumWageRegulationAuthorized
    (coveredCaregiver before2004June1 : Bool) : Bool :=
  coveredCaregiver && before2004June1

def gradualCaregiverMinimumWageRuleCompliant
    (reachesOtherCoveredWorkersMinimumBy2006June30 : Bool) : Bool :=
  reachesOtherCoveredWorkersMinimumBy2006June30

def caregiverHolidayAndAnnualLeaveIndemnityRegulationAuthorized (coveredCaregiver : Bool) :
    Bool :=
  coveredCaregiver

/-- N-1.1, s. 169. The advance or payment requires governmental authority and
a qualifying need. The Commission reimburses the amount from revenue. -/
def financeMinisterMayPayOrAdvanceToCommission
    (governmentAuthorized necessaryForListedCostsOrApplicationExpenses : Bool) : Bool :=
  governmentAuthorized && necessaryForListedCostsOrApplicationExpenses

def commissionOwesRepaymentFromRevenue (receivedQualifyingPaymentOrAdvance : Bool) : Bool :=
  receivedQualifyingPaymentOrAdvance

inductive LabourStandardsAdministrationSubject where
  | chapterIII_1 | sections84_0_1Through84_0_7 | sections84_0_9Through84_0_12 | remainingAct
  deriving DecidableEq, Repr

inductive LabourStandardsResponsibleMinister where
  | ministerUnderAct | revenue | employmentAndSocialSolidarity | finance
  deriving DecidableEq, Repr

/-- N-1.1, s. 170. -/
def statutoryLabourStandardsAdministration :
    LabourStandardsAdministrationSubject → LabourStandardsResponsibleMinister
  | .chapterIII_1 => .revenue
  | .sections84_0_1Through84_0_7 | .sections84_0_9Through84_0_12 => .employmentAndSocialSolidarity
  | .remainingAct => .ministerUnderAct

/-- The publisher's note to s. 170 identifies Order in Council 1160-2025.
Applicability of the order is supplied independently of statutory allocation. -/
def exercisingLabourStandardsFunctions
    (order1160_2025Applies : Bool) (subject : LabourStandardsAdministrationSubject) :
    LabourStandardsResponsibleMinister :=
  let statutoryMinister := statutoryLabourStandardsAdministration subject
  if order1160_2025Applies && statutoryMinister == .revenue then .finance else statutoryMinister

/-- N-1.1, s. 170.1. Classify a provision in the two ranges cited by the section. -/
def commencementOn1980March20Under170_1
    (withinSections33Through38 withinSections88Through92 : Bool) : Bool :=
  withinSections33Through38 || withinSections88Through92

/-- N-1.1, unnumbered Repeal Schedules, first paragraph.
The section number concerns the original 1979 Act in its November 1980 state. -/
def original1979ProvisionRepealedUnderSchedule
    (provisionIn1979Chapter45AsOf1980November1 revisedChapterN1_1InForce : Bool)
    (originalSection : Nat) : Bool :=
  provisionIn1979Chapter45AsOf1980November1 && revisedChapterN1_1InForce &&
    (originalSection != 150) && (originalSection != 171)

/-- N-1.1, unnumbered Repeal Schedules, second paragraph. -/
def originalSection75RepealedUnderUpdatingSchedule
    (section75In1979Chapter45AsOf1981December31 updatingTo1981December31InForce : Bool) : Bool :=
  section75In1979Chapter45AsOf1981December31 && updatingTo1981December31InForce

end QuebecLaw.LabourStandards
