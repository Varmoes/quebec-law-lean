namespace QuebecLaw.PublicService.Provisions070To138

/-- F-3.1.1, s. 55. -/
def becomesStateAdministrator (publicServant appointedToListedOffice : Prop) : Prop :=
  publicServant ∧ appointedToListedOffice

/-- F-3.1.1, s. 55.1. -/
def stateAdministratorConduct
    (nonpartisan accountable prudent diligent efficient fair : Prop) : Prop :=
  nonpartisan ∧ accountable ∧ prudent ∧ diligent ∧ efficient ∧ fair

/-- F-3.1.1, s. 56. -/
def administratorAppointmentValid (governmentAppoints primeMinisterMoves : Prop) : Prop :=
  governmentAppoints ∧ primeMinisterMoves

/-- F-3.1.1, s. 57. -/
def contractualAppointeeExcluded (governmentContract listedSection55Office : Prop) : Prop :=
  governmentContract ∧ listedSection55Office

/-- F-3.1.1, s. 58. -/
def interimReplacementAllowed
    (listedOffice incumbentAbsentOrUnable ministerOrDeputyDesignates : Prop) : Prop :=
  listedOffice ∧ incumbentAbsentOrUnable ∧ ministerOrDeputyDesignates

/-- F-3.1.1, s. 58.1. -/
def probationYears : Nat :=
  2

/-- F-3.1.1, s. 58.2. -/
def probationDismissalAvailable
    (duringProbation heldPermanentTenureAtAppointment primeMinisterRecommends priorWrittenNotice : Prop) (noticeDays : Nat) : Prop :=
  duringProbation ∧
    ¬ heldPermanentTenureAtAppointment ∧ primeMinisterRecommends ∧ priorWrittenNotice ∧ 15 ≤ noticeDays

/-- F-3.1.1, s. 59. -/
def reclassificationAuthority (primeMinisterRecommends governmentActs : Prop) : Prop :=
  primeMinisterRecommends ∧ governmentActs

/-- F-3.1.1, s. 60. -/
def classificationAndTermsCompliant
    (governmentClassifies governmentFixesEmploymentTerms : Prop) : Prop :=
  governmentClassifies ∧ governmentFixesEmploymentTerms

/-- F-3.1.1, s. 61. -/
def disciplinaryAuthority (responsibleMinisterOrDeputyImposes : Prop) : Prop :=
  responsibleMinisterOrDeputyImposes

/-- F-3.1.1, s. 62. -/
def causeDismissalAvailable (primeMinisterRecommends justAndSufficientCause : Prop) : Prop :=
  primeMinisterRecommends ∧ justAndSufficientCause

/-- F-3.1.1, s. 63. -/
def otherChapterRuleApplies
    (fromOtherChapter enumeratedException consistentWithAdministratorChapter : Prop) : Prop :=
  fromOtherChapter ∧ ¬ enumeratedException ∧ consistentWithAdministratorChapter

/-- F-3.1.1, s. 64. -/
def generalUnionRepresents
    (publicServant labourCodeEmployee teacher listedProfession otherProfessionalClass listedPeaceOfficer : Prop) : Prop :=
  publicServant ∧
    labourCodeEmployee ∧ ¬ (teacher ∨ listedProfession ∨ otherProfessionalClass ∨ listedPeaceOfficer)

/-- F-3.1.1, s. 65. -/
def labourTribunalUnionGroupDispute (inclusionOrExclusion concernsSection65Group : Prop) : Prop :=
  inclusionOrExclusion ∧ concernsSection65Group

/-- F-3.1.1, s. 66. -/
def groupCertificationAvailable
    (eligibleGroup associationOfEmployees jointCommitteeRecommends : Prop) : Prop :=
  eligibleGroup ∧ associationOfEmployees ∧ jointCommitteeRecommends

/-- F-3.1.1, s. 67. -/
def peaceOfficerJointCertificationFilingTimely
    (coveredMultiGroupApplication : Prop) (daysSinceTribunalDecision : Nat) : Prop :=
  coveredMultiGroupApplication ∧ daysSinceTribunalDecision ≤ 15

/-- F-3.1.1, s. 68. -/
def employeeAssociationAffiliationAllowed
    (section64PeaceOfficerAssociation affiliatesOnlyWithEligibleOfficerGroup : Prop) : Prop :=
  ¬ section64PeaceOfficerAssociation ∨ affiliatesOnlyWithEligibleOfficerGroup

/-- F-3.1.1, s. 69. -/
def strikeNotProhibitedBySection69
    (coveredPeaceOfficerOrCivilProtection essentialServicesAgreement tribunalDecision : Prop) : Prop :=
  ¬ coveredPeaceOfficerOrCivilProtection ∧ (essentialServicesAgreement ∨ tribunalDecision)

/-- F-3.1.1, s. 70. -/
def statutoryEmploymentTermsFallback (collectiveAgreementHasApplicableProvision : Prop) : Prop :=
  ¬ collectiveAgreementHasApplicableProvision

/-- F-3.1.1, s. 71. -/
def jointCommitteeComposition
    (treasuryAppointments associationAppointments : Nat) (nonVotingChair : Prop) : Prop :=
  treasuryAppointments = 4 ∧ associationAppointments = 4 ∧ nonVotingChair

/-- F-3.1.1, s. 72. -/
def jointCommitteeNegotiations (initiatesAndCarriesOn collectiveAgreementOrRenewal : Prop) : Prop :=
  initiatesAndCarriesOn ∧ collectiveAgreementOrRenewal

/-- F-3.1.1, s. 73. -/
def jointCommitteeMustBeConvened (treasuryChairRequests certifiedAssociationRequests : Prop) : Prop :=
  treasuryChairRequests ∨ certifiedAssociationRequests

/-- F-3.1.1, s. 74. -/
def jointRecommendationsToGovernment
    (committeeDeemsExpedient concernsAgreementOrRenewal : Prop) : Prop :=
  committeeDeemsExpedient ∧ concernsAgreementOrRenewal

/-- F-3.1.1, s. 75. -/
def recommendationsHaveAgreementEffect (section74Recommendations governmentApproves : Prop) : Prop :=
  section74Recommendations ∧ governmentApproves

/-- F-3.1.1, s. 76. -/
def disputeMethodNegotiationSatisfied (committeeNegotiatesSettlementMethod : Prop) : Prop :=
  committeeNegotiatesSettlementMethod

/-- F-3.1.1, s. 83. -/
def publicServicePositionExemptionAvailable
    (specialNature urgency publicInterest practicality protectedSections : Prop) : Prop :=
  specialNature ∧ (urgency ∨ publicInterest ∨ practicality) ∧ ¬ protectedSections

/-- F-3.1.1, s. 85. -/
def exemptPositionTermsSetByBoard (positionExempt treasuryBoardSetsTermsAndGovernance : Prop) : Prop :=
  positionExempt ∧ treasuryBoardSetsTermsAndGovernance

/-- F-3.1.1, s. 86. -/
def externalAgreementAvailable
    (governmentOrOrganization facilitatesStatutoryFunctions lawful : Prop) : Prop :=
  governmentOrOrganization ∧ facilitatesStatutoryFunctions ∧ lawful

/-- F-3.1.1, s. 99. -/
def humanResourcesStrategyPeriodAllowed (years : Nat) : Prop :=
  0 < years ∧ years ≤ 5

/-- F-3.1.1, s. 100. -/
def placementDutyApplies (permanentTenure placedOnReserve exercisesReappointmentRight : Prop) : Prop :=
  permanentTenure ∧ (placedOnReserve ∨ exercisesReappointmentRight)

/-- F-3.1.1, s. 101. -/
def reclassificationSalaryProtected (formerRegularSalary newRegularSalary : Nat) : Prop :=
  formerRegularSalary ≤ newRegularSalary

/-- F-3.1.1, s. 102. -/
def chairDelegationAuthorized
    (written designatedDeputyOrChiefExecutive withinInstrumentScope excludedDuty : Prop) : Prop :=
  written ∧ designatedDeputyOrChiefExecutive ∧ withinInstrumentScope ∧ ¬ excludedDuty

/-- F-3.1.1, s. 103. -/
def auditDocumentsRequired (coveredBodyUnderAudit qualifiedRequest documentsNeeded : Prop) : Prop :=
  coveredBodyUnderAudit ∧ qualifiedRequest ∧ documentsNeeded

/-- F-3.1.1, s. 104. -/
def boardCorrectiveActionAvailable (chairRecommends bodyWithinScope : Prop) : Prop :=
  chairRecommends ∧ bodyWithinScope

/-- F-3.1.1, s. 104.1. -/
def auditSectionsExcludedForAssembly (nationalAssembly : Prop) (sectionNumber : Nat) : Prop :=
  nationalAssembly ∧ (sectionNumber = 103 ∨ sectionNumber = 104)

end QuebecLaw.PublicService.Provisions070To138
