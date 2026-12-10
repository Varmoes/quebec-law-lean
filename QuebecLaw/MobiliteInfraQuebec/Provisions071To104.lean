namespace QuebecLaw.MobiliteInfraQuebec.Provisions071To104

/-- M-36.1 s. 91. Collective expertise of the initial appointments. -/
def initialMobiliteCollectiveExpertiseComplies
    (projectGovernanceAndPortfolioManagement projectManagement finance
      humanResourcesLabourAndDevelopment ethicsAndGovernance sustainableMobilityAndClimate landUse
      universalAccessibility : Prop) : Prop :=
  projectGovernanceAndPortfolioManagement ∧ projectManagement ∧ finance ∧
    humanResourcesLabourAndDevelopment ∧ ethicsAndGovernance ∧ sustainableMobilityAndClimate ∧
    landUse ∧ universalAccessibility

/-- M-36.1 s. 92. Public-service ethics and discipline until applicable code approved.. -/
def interimPublicServiceEthicsApplies
    (mobiliteEmployee boardApprovedApplicableEthicsCode : Prop) : Prop :=
  mobiliteEmployee ∧ ¬ boardApprovedApplicableEthicsCode

/-- M-36.1 s. 93. Adapted policy continuity. -/
def transferredTransportMinistryPolicyContinues
    (applicableTransportMinistryPolicy replacedAmendedOrRepealedByMobilite : Prop) : Prop :=
  applicableTransportMinistryPolicy ∧ ¬ replacedAmendedOrRepealedByMobilite

/-- M-36.1 s. 94. Contracting power and recruitment exclusion. -/
def deputyMinisterTransitionContractAuthorized
    (beforeFirstChiefExecutiveTakesOffice actsForMobilite
      considersNecessaryForEstablishmentAndOperations recruitsEmployees : Prop) : Prop :=
  beforeFirstChiefExecutiveTakesOffice ∧ actsForMobilite ∧
    considersNecessaryForEstablishmentAndOperations ∧ ¬ recruitsEmployees

/-- M-36.1 s. 95. Five-member committee and ex officio membership. -/
def mobiliteTransitionCommitteeCompositionComplies
    (members : Nat) (deputyMinisterIsExOfficioMember : Prop) : Prop :=
  members = 5 ∧ deputyMinisterIsExOfficioMember

/-- M-36.1 s. 96. Identification deadline, approval, date and conditions.. -/
def mobiliteStaffTransferComplies
    (identifiedByDeputyMinister approvedByChiefExecutive
      identifiedByOneYearAfterSection1Commencement agreedTransferDate respectsEmploymentConditions :
      Prop) : Prop :=
  identifiedByDeputyMinister ∧ approvedByChiefExecutive ∧
    identifiedByOneYearAfterSection1Commencement ∧ agreedTransferDate ∧ respectsEmploymentConditions

/-- M-36.1 s. 97. Public-service transfer or promotion routes. -/
def publicServiceReentryOrPromotionRouteAvailable
    (transferredUnder96 publicServantAtTransfer permanentTenureAtTransfer casualAtTransfer : Prop) :
      Prop :=
  transferredUnder96 ∧ publicServantAtTransfer ∧ (permanentTenureAtTransfer ∨ ¬ casualAtTransfer)

/-- M-36.1 s. 98. Three assessment factors and distinct transfer probation rule. -/
def mobiliteClassificationAssessmentCriteriaComply
    (originalClassification mobiliteExperience mobiliteSchooling : Prop) : Prop :=
  originalClassification ∧ mobiliteExperience ∧ mobiliteSchooling

/-- M-36.1 s. 99. Reserve placement after discontinuance and required service. -/
def mobiliteStaffReservePlacementEntitlement
    (activityDiscontinued eligibleSection97Employee permanentAtTransfer
      nonPermanentQualifyingAccumulatedService : Prop) : Prop :=
  activityDiscontinued ∧ eligibleSection97Employee ∧ (permanentAtTransfer ∨
    nonPermanentQualifyingAccumulatedService)

/-- M-36.1 s. 100. Public Service Act recourse subject to relevant remedies and probation.. -/
def mobiliteDismissalRecourseAvailable
    (dismissed coveredEmployee subjectToApplicableCollectiveRemedies permanentAtTransfer
      nonPermanentWithRequiredProbationComplete : Prop) : Prop :=
  dismissed ∧ coveredEmployee ∧ subjectToApplicableCollectiveRemedies ∧ (permanentAtTransfer ∨
    nonPermanentWithRequiredProbationComplete)

/-- M-36.1 s. 101. Filing by class and separate tribunal outcomes. -/
def mobiliteCertificationPetitionTimely
    (daysAfterApplicableFirstTransferOrHire : Nat) (associationSeeksCoveredBargainingUnit
      filedWithAdministrativeLabourTribunal : Prop) : Prop :=
  daysAfterApplicableFirstTransferOrHire ≤ 30 ∧ associationSeeksCoveredBargainingUnit ∧
    filedWithAdministrativeLabourTribunal

/-- M-36.1 s. 102. Continuity for projects managed or supported at the applicable commencement date, subject to Treasury Board intervention.. -/
def sqiProjectRoleContinues
    (majorPublicTransportInfrastructure qualifyingExistingManagementOrCollaboration carryingOutStage
      treasuryBoardDiscontinuedRole : Prop) : Prop :=
  majorPublicTransportInfrastructure ∧ qualifyingExistingManagementOrCollaboration ∧
    carryingOutStage ∧ ¬ treasuryBoardDiscontinuedRole

/-- M-36.1 s. 103. Five-year reporting basis and contents. -/
def mobiliteImplementationReportComplies
    (withinFiveYearsOfSection1Commencement reportToGovernment recommendationsForReview
      effectivenessAndPerformanceAssessment : Prop) : Prop :=
  withinFiveYearsOfSection1Commencement ∧ reportToGovernment ∧ recommendationsForReview ∧
    effectivenessAndPerformanceAssessment

/-- M-36.1 s. 104. Ministerial administration.. -/
def mobiliteActAdministrationAssigned (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

/-- M-36.1 s. 93. Relevant ministry records become Mobilité Infra Québec records. -/
def transportMinistryRecordTransferred (relatesToMobiliteMissionAndFunctions : Prop) : Prop :=
  relatesToMobiliteMissionAndFunctions

/-- M-36.1 s. 98. Probation safeguard for the non-permanent employee's transfer route. -/
def mobiliteTransferApplicationProbationComplies
    (coveredNonPermanentEmployee hadIncompleteProbation remainingProbationCompletedSuccessfully :
      Prop) : Prop :=
  (coveredNonPermanentEmployee ∧ hadIncompleteProbation) →
    remainingProbationCompletedSuccessfully

/-- M-36.1 s. 101. The tribunal distinguishes no valid petition, one petition, or competition. -/
inductive CertificationRoute where
  | unrepresentedUntilQualifyingPetition
  | certifySolePetitioner
  | holdVoteAndCertifyHighestVoteRecipient
  deriving DecidableEq

def mobiliteCertificationRoute (validPetitionCount : Nat) : CertificationRoute :=
  match validPetitionCount with
  | 0 => .unrepresentedUntilQualifyingPetition
  | 1 => .certifySolePetitioner
  | _ => .holdVoteAndCertifyHighestVoteRecipient

/-- M-36.1 s. 103. Use resumption of the Assembly when it was not sitting. -/
def mobiliteImplementationReportTablingTimely
    (assemblySitting : Bool) (daysSinceReport daysSinceResumption : Nat) : Prop :=
  (if assemblySitting then daysSinceReport else daysSinceResumption) ≤ 30

end QuebecLaw.MobiliteInfraQuebec.Provisions071To104
