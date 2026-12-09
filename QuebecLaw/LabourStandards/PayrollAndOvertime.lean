namespace QuebecLaw.LabourStandards

def section45PriorWorkingDayPaymentRequired (usualPaydayIsStatutoryNonWorkingHoliday : Bool) :
    Bool :=
  usualPaydayIsStatutoryNonWorkingHoliday

inductive PaySheetParticular where
  | employerName
  | employeeName
  | occupation
  | paymentDateAndWorkPeriod
  | hoursPaidAtPrevailingRate
  | overtimePaidOrReplacedWithPremiumLeave
  | natureAndAmountOfBonusesIndemnitiesAllowancesOrCommissions
  | wageRate
  | grossWages
  | natureAndAmountOfDeductions
  | netWages
  | employeeReportedTipsUnderTaxationAct1019_4
  | employerAttributedTipsUnderTaxationAct42_11
  | requiredByRegulation
  deriving DecidableEq

def section46ParticularRequired (item : PaySheetParticular)
    (applicable exemptionForEmployerCategory regulationRequires : Bool) : Bool :=
  match item with
  | .requiredByRegulation => applicable && regulationRequires
  | _ => applicable && !exemptionForEmployerCategory

def section46PaySheetComplies
    (remittedWithWages sufficientToVerifyComputation allRequiredParticularsIncluded : Bool) : Bool :=
  remittedWithWages && sufficientToVerifyComputation && allRequiredParticularsIncluded

def section47SigningFormalityPermitted (solelyConfirmsSumMatchesNetWagesOnPaySheet : Bool) : Bool :=
  solelyConfirmsSumMatchesNetWagesOnPaySheet

def section48PaySheetAcceptanceEntailsWaiver : Bool := false

inductive WageDeductionAuthority where
  | requiredByAct
  | requiredByRegulation
  | requiredByCourtOrder
  | requiredByCollectiveAgreement
  | requiredByOrderOrDecree
  | requiredByMandatorySupplementalPensionPlan
  | specificWrittenConsent (withdrawn pertainsToGroupInsuranceOrSupplementalPension : Bool)
  | none

def section49DeductionAuthorized : WageDeductionAuthority → Bool
  | .specificWrittenConsent withdrawn protectedPlanMembership =>
      !withdrawn || protectedPlanMembership
  | .none => false
  | _ => true

def section49ConsentMayBeRevoked (pertainsToGroupInsuranceOrSupplementalPensionMembership : Bool) :
    Bool :=
  !pertainsToGroupInsuranceOrSupplementalPensionMembership

def section49RemittanceComplies (withheldAmountsPaidToIntendedReceiver : Bool) : Bool :=
  withheldAmountsPaidToIntendedReceiver

inductive CustomerCharge where
  | directOrIndirectGratuity
  | serviceChargeOnBill
  | administrationCostOnBill
  | other

def section50IsTip : CustomerCharge → Bool
  | .directOrIndirectGratuity | .serviceChargeOnBill => true
  | _ => false

def section50EmployeeOwnsTip (charge : CustomerCharge) (employeeRenderedService : Bool) : Bool :=
  section50IsTip charge && employeeRenderedService

def section50WageTreatmentComplies (tipsKeptSeparate : Bool) (wagesExcludingTips minimum : Nat) :
    Bool :=
  tipsKeptSeparate && decide (minimum ≤ wagesExcludingTips)

def section50EmployerTipRemittanceComplies
    (employerCollectedTip entireTipRemittedToEmployeeWhoRenderedService : Bool) : Bool :=
  !employerCollectedTip || entireTipRemittedToEmployeeWhoRenderedService

def section50TipSharingComplies
    (freeAndVoluntaryConsentOfEmployeesEntitledToTips employerImposedOrIntervened : Bool) : Bool :=
  freeAndVoluntaryConsentOfEmployeesEntitledToTips && !employerImposedOrIntervened

inductive TipAdjustedIndemnity where
  | section58
  | section62
  | section74
  | section76
  | section79_7
  | section79_16
  | section80
  | section81
  | section81_1
  | section83
  | section84_0_13
  | other
  deriving DecidableEq

def section50IndemnityWageBase (indemnity : TipAdjustedIndemnity)
    (employeeCoveredByTaxationAct42_11Or1019_4 : Bool)
    (wages attributedOrReportedTips : Nat) : Nat :=
  if decide (indemnity ≠ .other) && employeeCoveredByTaxationAct42_11Or1019_4 then
    wages + attributedOrReportedTips
  else wages

def section50_1CreditCardCostRequirementProhibited (employerRequiresEmployeeToPay : Bool) : Bool :=
  employerRequiresEmployeeToPay

def section50_2RefusalProhibited (writtenReportCompliesWithTaxationAct1019_4 employerRefuses :
    Bool) : Bool :=
  writtenReportCompliesWithTaxationAct1019_4 && employerRefuses

def section51RoomAndBoardChargeWithinCap (employerCharge regulatoryMaximum : Nat) : Bool :=
  decide (employerCharge ≤ regulatoryMaximum)

def section51_0_1RoomAndBoardChargeProhibited
    (domestic housedOrTakesMealsInEmployersResidence employerRequiresCharge : Bool) : Bool :=
  domestic && housedOrTakesMealsInEmployersResidence && employerRequiresCharge

def section51_1ContributionReimbursementProhibited
    (employeeReimbursesEmployerDirectlyOrIndirectlyForChapterIII_1Contribution : Bool) : Bool :=
  employeeReimbursesEmployerDirectlyOrIndirectlyForChapterIII_1Contribution

def section52RegularWorkweekHours (regulatoryHours : Option Nat) : Nat :=
  regulatoryHours.getD 40

inductive WorkingHourStaggeringAuthority where
  | commissionAuthorized
  | collectiveAgreementOrDecree
  | individualWrittenAgreement
  | none

/-- Each duration is measured in the same unit, with units per hour supplied separately. -/
def section53StaggeringPermitted (authority : WorkingHourStaggeringAuthority)
    (standardWeek unitsPerHour : Nat) (weeklyDurations : List Nat) : Bool :=
  let averageMatchesStandard :=
    !weeklyDurations.isEmpty && decide (weeklyDurations.sum = standardWeek * weeklyDurations.length)
  decide (0 < unitsPerHour) && averageMatchesStandard &&
    match authority with
    | .commissionAuthorized | .collectiveAgreementOrDecree => true
    | .individualWrittenAgreement =>
        decide (weeklyDurations.length ≤ 4) &&
          weeklyDurations.all (fun duration => decide (duration ≤ standardWeek + 10 * unitsPerHour))
    | .none => false

def section53IndividualStaggeringAgreementTerminationTimely (daysBeforeExpectedEnd : Nat) :
    Bool :=
  decide (14 ≤ daysBeforeExpectedEnd)

inductive OvertimeEmployeeClass where
  | qualifyingStudentInCampOrSocialOrCommunityNonprofit
  | managerialPersonnel
  | offsiteWithUncontrollableHours
  | fruitOrVegetableCanningPackagingOrFreezingDuringHarvest
  | fishingFishProcessingOrFishCanning
  | farmWorker
  | exclusiveCareInRecipientsDwelling (employerSeeksProfitFromWork : Bool)
  | other
  deriving DecidableEq

def section54Section52ThresholdApplies : OvertimeEmployeeClass → Bool
  | .exclusiveCareInRecipientsDwelling employerSeeksProfit => employerSeeksProfit
  | .other => true
  | _ => false

def section54GovernmentMayPrescribeThreshold : OvertimeEmployeeClass → Bool
  | .qualifyingStudentInCampOrSocialOrCommunityNonprofit
  | .fruitOrVegetableCanningPackagingOrFreezingDuringHarvest
  | .fishingFishProcessingOrFishCanning
  | .farmWorker
  | .exclusiveCareInRecipientsDwelling false => true
  | _ => false

def section55OvertimeDuration (worked regularThreshold : Nat) : Nat :=
  worked - regularThreshold

def section55PremiumPercent : Nat := 50

/-- Returns twice the extra premium per overtime hour after excluding hourly bonuses. -/
def section55TwiceOvertimePremiumPerHour
    (prevailingHourlyWageIncludingHourlyBonuses hourlyBonuses : Nat) : Nat :=
  prevailingHourlyWageIncludingHourlyBonuses - hourlyBonuses

def section55PaidLeaveSubstitutionPermitted (employeeRequested collectiveAgreementOrDecreeAllows :
    Bool) : Bool :=
  employeeRequested || collectiveAgreementOrDecreeAllows

/-- Returns twice the paid-leave duration to preserve fractional input units. -/
def section55TwicePaidLeaveDuration (overtimeDuration : Nat) : Nat :=
  3 * overtimeDuration

def section55DefaultLeaveTimingComplies (takenOnAgreedDate : Bool) (monthsAfterOvertime : Nat) :
    Bool :=
  takenOnAgreedDate && decide (monthsAfterOvertime ≤ 12)

def section55PaymentDueInsteadOfLeave
    (terminatedBeforeEmployeeCouldBenefitFromLeave timelyLeaveUnderApplicableRule : Bool) : Bool :=
  terminatedBeforeEmployeeCouldBenefitFromLeave || !timelyLeaveUnderApplicableRule

def section55OvertimeDueWithFinalWages (terminatedBeforeEmployeeCouldBenefitFromLeave : Bool) :
    Bool :=
  terminatedBeforeEmployeeCouldBenefitFromLeave

end QuebecLaw.LabourStandards
