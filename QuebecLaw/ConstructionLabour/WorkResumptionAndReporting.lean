namespace QuebecLaw.ConstructionLabour.WorkResumptionAndReporting

structure WorkResumptionProof where
  holderOfAppropriateBuildingLicence : Prop
  personalCredentialApplicable : Prop
  personalCertificateOrExemption : Prop
  allHiresAndAssigneesProperlyCertifiedExemptOrLicensed : Prop
  publicContractAuthorizationRequired : Prop
  holdsPublicContractAuthorization : Prop
  permittedToContinuePublicContract : Prop

/-- Section 7.5: credentials and applicable public-contract authorization support a discretionary resumption. -/
def mayAuthorizeResumption (workSuspended : Prop) (proof : WorkResumptionProof) : Prop :=
  workSuspended ∧ proof.holderOfAppropriateBuildingLicence ∧
    (proof.personalCredentialApplicable → proof.personalCertificateOrExemption) ∧
    proof.allHiresAndAssigneesProperlyCertifiedExemptOrLicensed ∧
    (proof.publicContractAuthorizationRequired →
      proof.holdsPublicContractAuthorization ∨ proof.permittedToContinuePublicContract)

/-- Section 7.5.1: proof of the regulatory exemption counts for both referenced sections. -/
def deemedProofOfExemptionFor7_3And7_5 (provenSection123SecondParagraphExemption : Prop) :
    Prop := provenSection123SecondParagraphExemption

/-- Section 7.6: authorization is required and credentials must be shown on request. -/
def mayExerciseDelegatedSuspensionPowers (personnelMember authorizedByCommission : Prop) : Prop :=
  personnelMember ∧ authorizedByCommission

def compliantDelegatedIdentification (requested identified showedSection7_1Certificate : Prop) :
    Prop := requested → identified ∧ showedSection7_1Certificate

/-- Section 7.7: section 7.4 review is sought in the Tribunal on the notification clock. -/
def mayRequestReview (believesWronged decisionUnder7_4 applicationToTribunal : Prop)
    (daysFromNotification : Nat) : Prop :=
  believesWronged ∧ decisionUnder7_4 ∧ applicationToTribunal ∧ daysFromNotification ≤ 10

def priorityHearingAndDecisionRequired (section7_7Review : Prop) : Prop := section7_7Review

inductive DecisionForFiling where
  | unreviewedSection7_4 | finalTribunalAfterReview

/-- Section 7.8: a filing must distinguish the original decision from a reviewed one. -/
def mayFileTrueCopy (decision : DecisionForFiling) (reviewPeriodExpired reviewOccurred
    trueCopy properSuperiorCourtOfficeAndDistrict : Prop) : Prop :=
  trueCopy ∧ properSuperiorCourtOfficeAndDistrict ∧ match decision with
  | .unreviewedSection7_4 => reviewPeriodExpired ∧ ¬reviewOccurred
  | .finalTribunalAfterReview => reviewOccurred

def enforceableAsFinalSuperiorCourtJudgment (filedUnderSection7_8 : Prop) : Prop :=
  filedUnderSection7_8

/-- Section 7.9: ministerial request for data, reports or information in the specified form and time. -/
def compliantMinisterialTransmission (requestedRelevantInformation transmittedInTimeAndForm : Prop) :
    Prop := requestedRelevantInformation → transmittedInTimeAndForm

inductive ProtectedActor where
  | commission | section7_1Person | section7_6Person

/-- Section 7.10: immunity applies to official acts done in good faith in the discharge of duties. -/
def judicialProceedingBarred (_actor : ProtectedActor) (officialAct inDischargeOfDuties goodFaith : Prop) :
    Prop := officialAct ∧ inDischargeOfDuties ∧ goodFaith

/-- Section 8: the fiscal year is the calendar year, and administration is charged to the Commission. -/
def fiscalYearInMonths : Nat × Nat := (1, 12)

def administrationExpenseChargedToCommission (expenseOfCommissionAdministration : Prop) : Prop :=
  expenseOfCommissionAdministration

/-- Section 8.1: contribution to the Tribunal Fund covers R-20 matters on Government terms. -/
def tribunalFundContributionRequired (tribunalExpenseFromProceedingUnderAct : Prop) : Prop :=
  tribunalExpenseFromProceedingUnderAct

def compliantTribunalFundContribution (amountDeterminedByGovernment governmentPaymentTermsMet : Prop) :
    Prop := amountDeterminedByGovernment ∧ governmentPaymentTermsMet

/-- Section 9: annual report submission uses the June 30 calendar boundary. -/
def compliantAnnualSubmission (forPriorFiscalYear sentToMinister byJune30 : Prop) : Prop :=
  forPriorFiscalYear ∧ sentToMinister ∧ byJune30

def compliantTrainingFundReporting
    (administeredSection4TrainingFund accountsForUse hasInformationSpecifiedByMinister : Prop) :
    Prop := administeredSection4TrainingFund → accountsForUse ∧ hasInformationSpecifiedByMinister

def permissibleWorkforceProposal (promotesStatutoryPurpose accountsForMandatoryEmployerParticipation :
    Prop) : Prop := promotesStatutoryPurpose ∧ accountsForMandatoryEmployerParticipation

def compliantTabling (assemblySitting : Bool) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  (if assemblySitting then daysFromReceipt else daysFromResumption) ≤ 15

structure CommitteeReportSummaries where
  governanceActivitiesAndBoardAssessment : Prop
  auditMandateAndResourceUsePlan : Prop
  humanResourcesMandate : Prop

/-- Sections 9.1 and 9.2: summarize three reports and publish the employee ethics code. -/
def hasRequiredCommitteeSummaries (f : CommitteeReportSummaries) : Prop :=
  f.governanceActivitiesAndBoardAssessment ∧ f.auditMandateAndResourceUsePlan ∧ f.humanResourcesMandate

def compliantEmployeeEthicsDisclosure (employeeCodePublic : Prop) : Prop := employeeCodePublic

structure BoardGovernanceDisclosure where
  appointmentExpiryAndIndependence : Prop
  otherBoards : Prop
  independentMemberExpertiseAndExperience : Prop
  boardAndCommitteeAttendance : Prop
  boardEthicsAndProfessionalConductRules : Prop
  independenceWomenYouthAndDiversityStatus : Prop
  compositionMetRequirementsAtYearEnd : Prop
  explainsNoncompliance : Prop

/-- Section 9.3: reasons are required when year-end board composition did not meet requirements. -/
def completeGovernanceDisclosure (f : BoardGovernanceDisclosure) : Prop :=
  f.appointmentExpiryAndIndependence ∧ f.otherBoards ∧
    f.independentMemberExpertiseAndExperience ∧ f.boardAndCommitteeAttendance ∧
    f.boardEthicsAndProfessionalConductRules ∧ f.independenceWomenYouthAndDiversityStatus ∧
    (¬f.compositionMetRequirementsAtYearEnd → f.explainsNoncompliance)

structure Remuneration where
  basic : Nat
  signingBonus : Nat
  commissionPensionContribution : Nat
  otherBenefits : Nat
  severance : Nat
  prescribedAdditionalRemuneration : Nat

/-- Section 9.4: compare total remuneration and report all covered categories and parameters. -/
def remunerationValue (r : Remuneration) : Nat :=
  r.basic + r.signingBonus + r.commissionPensionContribution + r.otherBenefits +
    r.severance + r.prescribedAdditionalRemuneration

def officerWithinTopFive (rank : Nat) : Prop := 0 < rank ∧ rank ≤ 5

def discloseAdditionalManager (managementResponsibilities reportsDirectlyToCEO : Prop)
    (remuneration : Remuneration) (topOfficerRemunerations : List Remuneration) : Prop :=
  managementResponsibilities ∧ ¬reportsDirectlyToCEO ∧
    ∃ officer ∈ topOfficerRemunerations, remunerationValue officer < remunerationValue remuneration

def completeCompensationDisclosure (eachDirectorRemunerationAndBenefits
    coveredPersonFinancialDetails requiredAdditionalInformation compensationParameters : Prop) : Prop :=
  eachDirectorRemunerationAndBenefits ∧ coveredPersonFinancialDetails ∧
    requiredAdditionalInformation ∧ compensationParameters

/-- Section 9.5: disclose actual and annualized elements for a part-period officer who qualifies. -/
def disclosePartPeriodOfficer (servedPartOfPeriod : Prop) (annualizedRank : Nat) : Prop :=
  servedPartOfPeriod ∧ officerWithinTopFive annualizedRank

def completePartPeriodDisclosure (actualElements annualizedElements : Prop) : Prop :=
  actualElements ∧ annualizedElements

/-- Section 9.6: the report covering departure carries full severance despite deferred payment. -/
def severanceRequiredInReport (reportCoversDepartureDate : Prop) : Prop := reportCoversDepartureDate

/-- Section 9.7: adapted specifications and prescribed form both apply. -/
def compliantSpecifiedDisclosure (adaptedSpecificationsMet prescribedFormUsed : Prop) : Prop :=
  adaptedSpecificationsMet ∧ prescribedFormUsed

/-- Section 10: prepare two months ahead, send before the preceding month, and apply the fallback. -/
def compliantBudgetProcess (preparedAtLeastTwoMonthsBefore
    sentToBenefitsAndTrainingCommitteesBeforePrecedingMonth : Prop) : Prop :=
  preparedAtLeastTwoMonthsBefore ∧ sentToBenefitsAndTrainingCommitteesBeforePrecedingMonth

def budgetAutomaticallyOperativeJanuary1 (bothCommitteesApprovedByDecember31 : Prop) : Prop :=
  ¬bothCommitteesApprovedByDecember31

/-- Section 11: both periodic and requested audits, with access to qualifying plan accounts. -/
def compliantAudits (annualAudit governmentRequiresAudit additionalAudit : Prop) : Prop :=
  annualAudit ∧ (governmentRequiresAudit → additionalAudit)

def auditorGeneralBookAccessRequired (bookOfComplementaryBenefitsPlanAdministeredByOrForCommission :
    Prop) : Prop := bookOfComplementaryBenefitsPlanAdministeredByOrForCommission

/-- Section 12: hearing of the chief executive on administrative management at least every four years. -/
def compliantParliamentaryHearing (competentCommittee hearsPresidentCEOOnAdministration : Prop)
    (yearsSinceLastHearing : Nat) : Prop :=
  competentCommittee ∧ hearsPresidentCEOOnAdministration ∧ yearsSinceLastHearing ≤ 4

/-- Section 13: provide insurance security for entrusted funds and transmit it to the Minister. -/
def compliantSecurityForEntrustedFunds (insurancePolicyProvided policySentToMinister : Prop) :
    Prop := insurancePolicyProvided ∧ policySentToMinister

/-- Section 14: required regional offices and consideration of written complaints. -/
def regionalOfficeRequired (commissionConsidersOfficeNecessary : Prop) : Prop :=
  commissionConsidersOfficeNecessary

def mustConsiderWrittenComplaint (written employerOrEmployee concernsPerformanceOfCommissionDuties :
    Prop) : Prop := written ∧ employerOrEmployee ∧ concernsPerformanceOfCommissionDuties

end QuebecLaw.ConstructionLabour.WorkResumptionAndReporting
