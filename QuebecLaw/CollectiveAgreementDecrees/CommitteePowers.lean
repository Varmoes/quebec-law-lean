namespace QuebecLaw.CollectiveAgreementDecrees.CommitteePowers

/-- Section 22: publication of the section 19 notice confers legal personality. -/
def committeeIsLegalPerson (section19NoticePublished : Prop) : Prop := section19NoticePublished

def mayExerciseEmployeeRecourse (arisesUnderActOrDecree noSuitServedWithinFifteenDays : Prop) :
    Prop := arisesUnderActOrDecree ∧ noSuitServedWithinFifteenDays

def mayExerciseRecourseAgainstDirectors (employeeHasRemedyAgainstDirectors : Prop) : Prop :=
  employeeHasRemedyAgainstDirectors

def mayContinueEmployeeSuit (qualifyingEmployeeSuitServed : Prop) (daysOfNeglect : Nat) : Prop :=
  qualifyingEmployeeSuitServed ∧ 15 ≤ daysOfNeglect

/-- Exact 20% amount, expressed without imposing a rounding rule. -/
def wageViolationRecovery (decreeWage actualWage recovery : Nat) : Prop :=
  actualWage < decreeWage ∧ 5 * recovery = decreeWage - actualWage

def maySettleEmployeeRecourse (recourseWithinStatutoryCases settlementDeemedExpedient : Prop) :
    Prop := recourseWithinStatutoryCases ∧ settlementDeemedExpedient

inductive CommitteeAppointment where
  | generalManager | secretary | inspector | otherMandatary | employee

def mayAppointWithDutiesAndPay (_post : CommitteeAppointment) (committeeFormed : Prop) : Prop :=
  committeeFormed

def fundAdministratorSecurityRequired (administersFunds : Prop) : Prop := administersFunds

def compliantFundSecurity (insurancePolicy approvedInAdvanceByMinister : Prop) : Prop :=
  insurancePolicy ∧ approvedInAdvanceByMinister

inductive InspectionOffice where
  | generalManager | secretary | inspector

def mayEnterWorkplace (_office : InspectionOffice) (employerWorkplace reasonableTime : Prop) :
    Prop := employerWorkplace ∧ reasonableTime

def mayInspectAndCopyEmploymentRecords (_office : InspectionOffice) (statutoryRecord : Prop) :
    Prop := statutoryRecord

def mayDemandInformation (_office : InspectionOffice)
    (employerOrEmployee deemedNecessary : Prop) : Prop := employerOrEmployee ∧ deemedNecessary

def mayDemandSignature (informationReducedToWriting : Prop) : Prop := informationReducedToWriting

def mustIdentifyAndShowCertificate (_office : InspectionOffice) (requested : Prop) : Prop :=
  requested

def mayRequireDocumentProduction (_office : InspectionOffice)
    (specifiedInSection22 relatesToAdministrationOfActDecreeOrRegulation : Prop) : Prop :=
  specifiedInSection22 ∨ relatesToAdministrationOfActDecreeOrRegulation

def copyAdmissibleWithOriginalWeight (properlyCertifiedTrueCopy : Prop) : Prop :=
  properlyCertifiedTrueCopy

def mayRequirePosting (professionalEmployerOrArtisan writtenDemand coveredCopySent : Prop) :
    Prop := professionalEmployerOrArtisan ∧ writtenDemand ∧ coveredCopySent

inductive GazetteRegulationPower where
  | registrationOrRegister | monthlyReport | implementationLevy
  | trustInterestForFundAdministration | useUnclaimedTrustFunds

def mayExerciseGazetteRegulationPower (_power : GazetteRegulationPower)
    (governmentApproved gazettePublished : Prop) : Prop := governmentApproved ∧ gazettePublished

/-- One-half of one percent, without an assumed currency rounding rule. -/
def withinHalfPercent (base levy : Nat) : Prop := 200 * levy ≤ base

def mayRequireEmployeeLevyWithholding (employeeLevyRequired validRegulation : Prop) : Prop :=
  employeeLevyRequired ∧ validRegulation

def artisanLevyMayUseSpecialBasis (notServingProfessionalEmployer validRegulation : Prop) :
    Prop := notServingProfessionalEmployer ∧ validRegulation

def governmentMayChangeLevy (orderGazettePublished : Prop) : Prop := orderGazettePublished

def mayRequireClassificationCertificate (exemptFromF5QualificationCertificate : Prop) : Prop :=
  exemptFromF5QualificationCertificate

def attendanceAllowanceAuthorized (approvedRegulation : Prop) : Prop := approvedRegulation

def mayAdministerSocialOrVacationBenefits (decreeProvidesBenefitsOrVacationFund : Prop) : Prop :=
  decreeProvidesBenefitsOrVacationFund

def unclaimedFundsMustBeTransferred (unclaimedWithinThreeYearsFromPayability : Prop) : Prop :=
  unclaimedWithinThreeYearsFromPayability

def compliantUnclaimedFundsTransfer (toRevenueMinister regulatoryDeductionApplied
    statementHasIdentitiesLastKnownAddressesAndTransferDate : Prop) : Prop :=
  toRevenueMinister ∧ regulatoryDeductionApplied ∧ statementHasIdentitiesLastKnownAddressesAndTransferDate

def unclaimedPropertyActApplies (transferredUnderSection22 : Prop) : Prop :=
  transferredUnderSection22

def maySupportIndustrialStrategies (decreeConditionsAndExtentMet : Prop) : Prop :=
  decreeConditionsAndExtentMet

def mayParticipateAsTrainingMutual (recognizedUnderD8_3 decreeConditionsAndExtentMet : Prop) :
    Prop := recognizedUnderD8_3 ∧ decreeConditionsAndExtentMet

def subsidyUseAuthorized (actingAsTrainingMutual subsidyPaidForThatPurpose : Prop) : Prop :=
  actingAsTrainingMutual ∧ subsidyPaidForThatPurpose

def trainingMutualLevyAuthorized (actingAsTrainingMutual approvedRegulation employerExempt : Prop)
    (payroll levy : Nat) : Prop :=
  actingAsTrainingMutual ∧ approvedRegulation ∧ ¬employerExempt ∧ withinHalfPercent payroll levy

def trainingMutualServiceFeesAuthorized (actingAsTrainingMutual approvedRegulation : Prop) :
    Prop := actingAsTrainingMutual ∧ approvedRegulation

def compliantBenefitInsurance (committeePolicyholder committeeBeneficiary : Prop) : Prop :=
  committeePolicyholder ∧ committeeBeneficiary

def compliantInsuranceReturnUse (includedInAuditedStatements usedForPlanImprovement : Prop) :
    Prop := includedInAuditedStatements ∧ usedForPlanImprovement

structure CommitteeReporting where
  budgetEstimates : Prop
  auditedStatements : Prop
  independentAuditorStatement : Prop
  allFundsStatus : Prop
  transferRecords : Prop
  annualReport : Prop
  ministerialForm : Prop
  applicableInsuranceAndPensionDocuments : Prop

/-- Section 23: annual and applicable supplementary documents for the Minister. -/
def completeMinisterialReporting (f : CommitteeReporting) : Prop :=
  f.budgetEstimates ∧ f.auditedStatements ∧ f.independentAuditorStatement ∧
    f.allFundsStatus ∧ f.transferRecords ∧ f.annualReport ∧ f.ministerialForm ∧
    f.applicableInsuranceAndPensionDocuments

def compliantRecordAccess (copiesKept requestDuringOfficeHours accessGiven : Prop) : Prop :=
  copiesKept ∧ (requestDuringOfficeHours → accessGiven)

inductive CommitteeRecipient where
  | member | officer | mandatary | employee

/-- Section 23.1: classified Minister request and timely response. -/
def ministerMayDemandInformationOrDocuments (_recipient : CommitteeRecipient)
    (relatesToActAdministration : Prop) : Prop := relatesToActAdministration

def compliantMinisterialResponse (requestAnswered withinSpecifiedTime : Prop) : Prop :=
  requestAnswered ∧ withinSpecifiedTime

end QuebecLaw.CollectiveAgreementDecrees.CommitteePowers
