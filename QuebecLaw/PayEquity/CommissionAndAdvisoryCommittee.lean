namespace QuebecLaw.PayEquity

inductive PayEquityCommissionFunction where
  | monitorPlansAdjustmentsAndAudits
  | adviseMinister
  | authorizeSeparateRegionalPlan
  | approveComparablePredominantlyMaleJobClasses
  | determineEmployeeMemberDesignationMethod
  | reviewNumberOfEmployeeRepresentatives
  | authorizeAlternateDesignationMethod
  | authorizeAlternateCommitteeComposition
  | investigateAndDetermineComplianceMeasures
  | investigateSmallEnterpriseCharterComplaint
  | developPlanAndAuditImplementationTools
  | developSmallEnterprisePayEquityTools
  | fosterAssistAndApproveSectorCommitteeWork
  | fosterEnterpriseCoordinationAndParticipation
  | assistInCommitteeMemberTraining
  | disseminateInformation
  | conductResearchAndStudies

/-- Section 93(1). A listed function remains subject to its particular statutory conditions. -/
def commissionHasEnumeratedPayEquityFunction (_function : PayEquityCommissionFunction) : Bool :=
  true

def commissionMayAuthorizeSeparateRegionalPlan (regionalDisparitiesWarrantPlan : Bool) : Bool :=
  regionalDisparitiesWarrantPlan

def commissionMayReviewEmployeeRepresentativeCount
    (requestedByCertifiedAssociationOrUnrepresentedEmployee : Bool) : Bool :=
  requestedByCertifiedAssociationOrUnrepresentedEmployee

inductive PayEquityNonAdversarialInvestigationBasis where
  | ownInitiative
  | section96Or98Dispute
  | complaintUnder96_1_97_99_100_101Or107
  | other

def PayEquityNonAdversarialInvestigationBasis.withinSection93Paragraph6 :
    PayEquityNonAdversarialInvestigationBasis → Bool
  | .other => false
  | _ => true

def smallEnterprisePayEquityCharterInvestigationWithinSection93
    (employees : Nat) (employeeFiledCharterSection19Complaint
      allegedDiscriminationBetweenPredominantlyFemaleAndMaleJobClasses : Bool) : Bool :=
  decide (employees < 10) && employeeFiledCharterSection19Complaint &&
    allegedDiscriminationBetweenPredominantlyFemaleAndMaleJobClasses

def payEquityToolForUndersizedEnterpriseWithinSection93 (employees : Nat) : Bool :=
  decide (employees < 50)

/-- Section 93, second paragraph. This limits the inquiry to the last required posting
    for section 100(2) complaints and own-initiative inquiries of the specified kind. -/
def payEquityAuditInvestigationMayCoverRequestedAudit
    (section100SecondParagraphComplaint ownInitiativeAuditInquiryRequiredPostingsMissing
      latestAuditForWhichPostingsShouldHaveOccurred : Bool) : Bool :=
  !(section100SecondParagraphComplaint || ownInitiativeAuditInquiryRequiredPostingsMissing) ||
    latestAuditForWhichPostingsShouldHaveOccurred

def informationFromPayEquityAssistanceBarredFromInvestigativeUse
    (enterpriseInformationObtainedInInformationOrAssistanceActivities
      proposedUseIsInvestigationComplaintOrDisputeProcessing : Bool) : Bool :=
  enterpriseInformationObtainedInInformationOrAssistanceActivities &&
    proposedUseIsInvestigationComplaintOrDisputeProcessing

inductive PayEquityCommissionPower where
  | formCommitteeAndDetermineMandateAndRules
  | retainExpertFromMinisterialListAfterConsultation
  | entrustInvestigationToNonStaffPersonWithReportDeadline
  | enterAuthorizedAgreement
  | requireRelevantInformation

/-- Section 94. The classifications include any express conditions. -/
def commissionMayExerciseEnumeratedPayEquityPower (_power : PayEquityCommissionPower) : Bool :=
  true

/-- Section 95. -/
def commissionMayRequireEmployerPayEquityReport
    (applicableSection37Or76_1PeriodExpired : Bool) : Bool :=
  applicableSection37Or76_1PeriodExpired

def employerPayEquityReportMeetsSection95
    (submittedWithinSpecifiedDeadline describesMeasuresToAchieveOrMaintainPayEquity
      usesPrescribedFormAndIncludesRequiredInformation : Bool) : Bool :=
  submittedWithinSpecifiedDeadline && describesMeasuresToAchieveOrMaintainPayEquity &&
    usesPrescribedFormAndIncludesRequiredInformation

/-- Section 95.1. Both employee categories must supply at least two representatives. -/
def payEquityAdvisoryCommitteeCompositionComplies
    (employerMembers employeeMembers certifiedAssociationEmployeeMembers
      nonCertifiedAssociationEmployeeMembers : Nat) : Bool :=
  decide (employerMembers = employeeMembers ∧ 2 ≤ certifiedAssociationEmployeeMembers ∧
    2 ≤ nonCertifiedAssociationEmployeeMembers ∧
    certifiedAssociationEmployeeMembers + nonCertifiedAssociationEmployeeMembers = employeeMembers)

def payEquityAdvisoryCommitteeEstablishmentMeetsSection95_1
    (ministerialOrderPublishedInGazette appointmentConsultationWithRepresentativeBodies : Bool) :
    Bool :=
  ministerialOrderPublishedInGazette && appointmentConsultationWithRepresentativeBodies

def payEquityAdvisoryCommitteeMustGiveOpinion
    (matterConcerningActImplementationSubmittedByMinisterOrCommission : Bool) : Bool :=
  matterConcerningActImplementationSubmittedByMinisterOrCommission

/-- Section 95.2. -/
def payEquityAdvisoryCommitteeMeetingAndSecretariatComply
    (responsibleCommissionViceChairCalledAndChaired commissionProvidesSecretariat
      designatedSecretaryPreparesAndPreservesMinutesAndOpinions : Bool) : Bool :=
  responsibleCommissionViceChairCalledAndChaired && commissionProvidesSecretariat &&
    designatedSecretaryPreparesAndPreservesMinutesAndOpinions

/-- Section 95.3. -/
def payEquityAdvisoryCommitteeMemberMayBeRemunerated
    (ministerialOrderProvidesAndApplicableConditionsAndLimitsMet : Bool) : Bool :=
  ministerialOrderProvidesAndApplicableConditionsAndLimitsMet

def payEquityAdvisoryCommitteeMemberEntitledToExpenses
    (expensesIncurredInExerciseOfFunctions ministerialOrderConditionsAndLimitsMet : Bool) : Bool :=
  expensesIncurredInExerciseOfFunctions && ministerialOrderConditionsAndLimitsMet

inductive PayEquityAdvisoryConsultationMatter where
  | proposedRegulationUnderAct
  | proposedToolsForAchievingOrMaintainingEquity
  | difficultiesApplyingAct
  | otherMatterSelectedByCommissionOrMinister
  | other

/-- Section 95.4. -/
def commissionMustSeekPayEquityAdvisoryOpinion : PayEquityAdvisoryConsultationMatter → Bool
  | .other => false
  | _ => true

def payEquityAdvisoryOpinionBindsCommission : Bool := false

end QuebecLaw.PayEquity
