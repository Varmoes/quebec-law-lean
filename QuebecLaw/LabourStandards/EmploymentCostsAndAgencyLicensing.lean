namespace QuebecLaw.LabourStandards

/-- N-1.1, s. 85. The covered tipped worker's comparison uses the general minimum wage. -/
def specialClothingWageBasis (coveredByTaxationActTipRule : Bool)
    (wages attributedOrReportedTips applicableMinimum generalMinimum : Nat) : Nat × Nat :=
  if coveredByTaxationActTipRule then (wages + attributedOrReportedTips, generalMinimum)
  else (wages, applicableMinimum)

def specialClothingMustBeSuppliedFree (wearingRequired paidMinimumWage : Bool) : Bool :=
  wearingRequired && paidMinimumWage

def specialClothingChargeProhibited
    (chargeForPurchaseUseOrUpkeep wouldLowerPayBelowApplicableFloor
      specialClothingIdentifiesEstablishmentEmployee
      compelledPurchaseOfClothingOrAccessoriesSoldByEmployer : Bool) : Bool :=
  (chargeForPurchaseUseOrUpkeep && wouldLowerPayBelowApplicableFloor) ||
    specialClothingIdentifiesEstablishmentEmployee ||
    compelledPurchaseOfClothingOrAccessoriesSoldByEmployer

/-- N-1.1, s. 85.1. The two charge prohibitions are independent. -/
def workMaterialsMustBeSuppliedFree (requiredForContractPerformance paidMinimumWage : Bool) : Bool :=
  requiredForContractPerformance && paidMinimumWage

def workMaterialsOrBusinessChargeProhibited
    (materialsPurchaseUseOrMaintenanceCharge wouldLowerPayBelowMinimum
      chargeForEnterpriseOperationsOrMandatoryEmploymentCosts : Bool) : Bool :=
  (materialsPurchaseUseOrMaintenanceCharge && wouldLowerPayBelowMinimum) ||
    chargeForEnterpriseOperationsOrMandatoryEmploymentCosts

/-- N-1.1, s. 85.2. -/
def travelOrTrainingReimbursementRequired
    (employerRequestedRequiredTravelOrTraining reasonablyIncurredExpense : Bool) : Bool :=
  employerRequestedRequiredTravelOrTraining && reasonablyIncurredExpense

/-- N-1.1, s. 86.1. Status is preserved when the operational change does not
convert the employee into a contractor without employee status. -/
def employeeStatusRetained (changedOperatingMode becomesNonemployeeContractor : Bool) : Bool :=
  changedOperatingMode && !becomesNonemployeeContractor

def statusComplaintInquiryRequired
    (disagreementOnEffectOfOperatingChange writtenComplaintReceivedByCommission : Bool) : Bool :=
  disagreementOnEffectOfOperatingChange && writtenComplaintReceivedByCommission

def statusComplaintReferralRequestTimely
    (refusalUnder107Or107_1 writtenRequestToCommission : Bool) (daysSinceDecision : Nat) : Bool :=
  refusalUnder107Or107_1 && writtenRequestToCommission && (daysSinceDecision ≤ 30)

def statusComplaintImmediateReferralRequired
    (inquiryCompleted commissionAgreedToProceed : Bool) : Bool :=
  inquiryCompleted && commissionAgreedToProceed

def statusComplaintTribunalDecisionTimely (daysSinceFilingAtTribunal : Nat) : Bool :=
  daysSinceFilingAtTribunal ≤ 60

/-- N-1.1, s. 87. The baseline transmission duty and the requested action are distinct. -/
def commissionLabourStandardsInformationMustBeTransmitted
    (informationDocumentFurnishedByCommission : Bool) : Bool :=
  informationDocumentFurnishedByCommission

def commissionLabourStandardsDocumentDirectionApplies
    (documentFurnishedByCommission commissionRequestedAction : Bool) : Bool :=
  documentFurnishedByCommission && commissionRequestedAction

inductive HiringDateDistinctionMatter where
  | applicableStandardInListedDivisions | matchingMatterFixedByRegulation | pensionOrEmployeeBenefits
  | other
  deriving DecidableEq, Repr

/-- N-1.1, ss. 87.1–87.2. The pension or benefit route has its own trigger. -/
def hiringDateDistinctionProhibited
    (matter : HiringDateDistinctionMatter)
    (sameTasksAndEstablishment solelyHiringDate seniorityOrYearsOfService
      agreementOrDecree lessAdvantageousCondition : Bool) : Bool :=
  sameTasksAndEstablishment && solelyHiringDate && !seniorityOrYearsOfService &&
    match matter with
    | .applicableStandardInListedDivisions | .matchingMatterFixedByRegulation =>
      agreementOrDecree && lessAdvantageousCondition
    | .pensionOrEmployeeBenefits => true
    | .other => false

/-- N-1.1, s. 87.3. -/
def conditionDisregardedForHiringDateComparison
    (disabilityArrangement temporaryAfterReclassificationDemotionMergerOrReorganization
      temporaryProtectiveWageIntegration sameRateOrScaleEstablishedForComparableEmployees
      differenceProgressivelyEliminatedWithinReasonableTime : Bool) : Bool :=
  disabilityArrangement || temporaryAfterReclassificationDemotionMergerOrReorganization ||
    (temporaryProtectiveWageIntegration && sameRateOrScaleEstablishedForComparableEmployees &&
      differenceProgressivelyEliminatedWithinReasonableTime)

inductive DivisionIWageRegulationCategory where
  | management | commission | loggingSawmillOrPublicWorks | caretaker | tips
  | section1_10_iThrough_iii | studentInVacationCampOrQualifyingNonprofit
  | legallyRecognizedVocationalOrInductionTrainee | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 88. Authority to exempt or set distinct Division I standards. -/
def divisionIWageRegulationCategoryCovered (category : DivisionIWageRegulationCategory) : Bool :=
  category != .other

inductive Section89LabourStandardsRegulationMatter where
  | minimumWage | paySheets | maximumBedAndBoardCharge | standardWorkweek
  | benefitsDuringSpecifiedAbsenceOrLeave | parentalLeaveEndBy104Weeks
  | divisionOfSpecifiedLeaveIntoWeeks | longerAbsenceUnder81_17_1
  | collectiveDismissalNotice | reclassificationContribution | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 89. For leave-related subjects the constructors carry the section's
cross-reference classifications. The workweek list in paragraph 4 is illustrative. -/
def section89RegulationMatterAuthorized (matter : Section89LabourStandardsRegulationMatter) :
    Bool :=
  matter != .other

inductive YoungWorkerExemptionRule where
  | firstParagraph84_3 | section84_6 | section84_7 | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 89.1. -/
def youngWorkerRegulatoryExceptionAuthorized
    (rule : YoungWorkerExemptionRule) (consultedCommission : Bool) : Bool :=
  consultedCommission && rule != .other

/-- N-1.1, s. 90. -/
def reeducationInstitutionRegulationAuthorized
    (designatedInstitutionOrClassForPhysicalMentalOrSocialReeducation : Bool) : Bool :=
  designatedInstitutionOrClassForPhysicalMentalOrSocialReeducation

/-- N-1.1, s. 90.1. The retroactivity ceiling applies to the covered category exemptions. -/
def divisionVI_1AndSection122_1ExemptionAuthorized
    (designatedEmployeeOrEmployerCategory : Bool) (monthsRetroactive : Nat) : Bool :=
  designatedEmployeeOrEmployerCategory && (monthsRetroactive ≤ 6)

inductive Section91VariationBasis where
  | fieldOfActivity | typeOfWork | residesWithEmployer | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 91. The variation covers standards contemplated in ss. 88–90. -/
def standardsVariationAuthorized (standardContemplatedIn88Through90 : Bool)
    (basis : Section91VariationBasis) : Bool :=
  standardContemplatedIn88Through90 && basis != .other

inductive ClothingIndustryRegulationMatter where
  | minimumWage | standardWorkweek | paidGeneralHolidaysAndIndemnity
  | annualLeaveDurationDivisionAndIndemnity | mealPeriod | familyEventsUnder80Or80_1 | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 92.1. Eligibility follows the expired decree's former scope. -/
def clothingIndustryRegulationAuthorized
    (coveredIfDecreeHadNotExpired consultedMostRepresentativeEmployeeAndEmployerAssociations : Bool)
    (matter : ClothingIndustryRegulationMatter) : Bool :=
  coveredIfDecreeHadNotExpired && consultedMostRepresentativeEmployeeAndEmployerAssociations &&
    matter != .other

def clothingIndustryMonitoringProgramRequired : Bool := true

inductive LicensedEmploymentAgencyKind where
  | personnelPlacement | temporaryForeignWorkerRecruitment | other
  deriving DecidableEq, Repr

/-- N-1.1, ss. 92.5–92.6. Licence is from the Commission under the regulation. -/
def operatingAgencyProhibited (kind : LicensedEmploymentAgencyKind)
    (holdsRequiredCommissionLicence : Bool) : Bool :=
  kind != .other && !holdsRequiredCommissionLicence

def clientRetainingAgencyProhibited (kind : LicensedEmploymentAgencyKind)
    (clientEnterprise holdsRequiredCommissionLicence : Bool) : Bool :=
  clientEnterprise && operatingAgencyProhibited kind holdsRequiredCommissionLicence

def publicAgencyLicenceListDutyMet (drawnUp keptCurrent madePublic : Bool) : Bool :=
  drawnUp && keptCurrent && madePublic

inductive AgencyLicensingRegulationMatter where
  | definitions | licenceCategoriesAndActivities | validityIssueOrMaintenance
  | administrativeMeasures | agencyAndClientObligations | employeeRightsProtection | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 92.7. -/
def agencyLicensingRegulationMatterAuthorized (matter : AgencyLicensingRegulationMatter) : Bool :=
  matter != .other

/-- N-1.1, s. 92.7.1. Month zero is the issue month. The last valid month is month three. -/
def revenueCertificateWithinValidityWindow (calendarMonthsAfterIssueMonth : Nat) : Bool :=
  calendarMonthsAfterIssueMonth ≤ 3

def revenueCertificateShowsTaxCompliance
    (filedRequiredReturnsAndReports noOverdueAmount recoveryLegallySuspended
      paymentArrangementsNotInDefault : Bool) : Bool :=
  filedRequiredReturnsAndReports &&
    (noOverdueAmount || recoveryLegallySuspended || paymentArrangementsNotInDefault)

def agencyLicenceCertificateConditionMet
    (validCertificateIssuedByRevenuQuebec : Bool) : Bool :=
  validCertificateIssuedByRevenuQuebec

def revenueCertificateApplicationProcedureMet (madeAsTaxationAct1079_8_19Provides : Bool) :
    Bool :=
  madeAsTaxationAct1079_8_19Provides

/-- N-1.1, s. 92.7.2. -/
def revenueInformationTransmissionRequired (informationRequiredForSubdivision : Bool) : Bool :=
  informationRequiredForSubdivision

inductive ReviewableAgencyLicensingDecision where
  | refusedApplication | suspendedLicence | revokedLicence | administrativeMeasureUnder92_7_4 | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 92.8. -/
def agencyLicensingTribunalContestTimely (decision : ReviewableAgencyLicensingDecision)
    (daysSinceNotification : Nat) : Bool :=
  decision != .other && (daysSinceNotification ≤ 30)

/-- N-1.1, s. 92.9. Apply the same required content to notice and registration. -/
def temporaryForeignWorkerReportContentComplete
    (arrivalDate contractTerm departureDiffersFromContractEnd departureDateAndReasons : Bool) :
    Bool :=
  arrivalDate && contractTerm && (!departureDiffersFromContractEnd || departureDateAndReasons)

def temporaryForeignWorkerReportingDutiesMet
    (commissionInformedWithoutDelay completeContentSent completeContentRegistered : Bool) : Bool :=
  commissionInformedWithoutDelay && completeContentSent && completeContentRegistered

/-- N-1.1, s. 92.10. The presence of a complaint does not affect this authority. -/
def commissionMayExerciseTemporaryForeignWorkerRecourse
    (inquiryConducted groundsToBelieveStatutoryOrRegulatoryRightViolated settlementReached : Bool) :
    Bool :=
  inquiryConducted && groundsToBelieveStatutoryOrRegulatoryRightViolated && !settlementReached

/-- N-1.1, ss. 92.11–92.12. -/
def temporaryForeignWorkerCustodyDemandProhibited
    (employerRequiresCustodyOfPersonalDocumentsOrProperty : Bool) : Bool :=
  employerRequiresCustodyOfPersonalDocumentsOrProperty

def temporaryForeignWorkerRecruitmentFeeProhibited
    (employerChargesRecruitmentFee authorizedUnderCanadianGovernmentProgram : Bool) : Bool :=
  employerChargesRecruitmentFee && !authorizedUnderCanadianGovernmentProgram

end QuebecLaw.LabourStandards
