namespace QuebecLaw.LabourCode

def section37SecretBallotRequired (petitionersMembers unitEmployees : Nat)
    (anyAssociationAbsoluteMajority : Bool) : Bool :=
  !anyAssociationAbsoluteMajority && decide (0 < unitEmployees ∧
    35 * unitEmployees ≤ 100 * petitionersMembers ∧ 2 * petitionersMembers ≤ unitEmployees)

def section37MayCompete (certifiedAssociation petitioningAssociation : Bool)
    (members unitEmployees : Nat) : Bool :=
  certifiedAssociation || (petitioningAssociation &&
    decide (0 < unitEmployees ∧ 35 * unitEmployees ≤ 100 * members))

def section37_1NewBallotRequired (associations totalAssociationVotes eligibleVoters : Nat)
    (noAssociationAbsoluteMajority : Bool) : Bool :=
  noAssociationAbsoluteMajority && decide (2 < associations ∧ eligibleVoters < 2 * totalAssociationVotes)

def section37_1ExcludedFromNewBallot (newBallotRequired associationWithFewestVotes : Bool) : Bool :=
  newBallotRequired && associationWithFewestVotes

def section37_1TwoAssociationWinnerCertified (candidateVotes otherVotes eligibleVoters : Nat) :
    Bool :=
  decide (otherVotes < candidateVotes ∧ eligibleVoters < 2 * (candidateVotes + otherVotes))

def section37_2TribunalMustSetRules (tribunalHoldsOrOrdersStatutorySecretBallot : Bool) : Bool :=
  tribunalHoldsOrOrdersStatutorySecretBallot

def section37_2TribunalMayGiveMeasuresOrInstructions (necessaryToSmoothAndProperBallot : Bool) :
    Bool :=
  necessaryToSmoothAndProperBallot

def section38EmployerMustFacilitate (voteBeingHeld : Bool) : Bool :=
  voteBeingHeld

def section38EmployeeMustVote (inTribunalDesignatedGroup legitimateExcuse : Bool) : Bool :=
  inTribunalDesignatedGroup && !legitimateExcuse

inductive Section39CertificationMatter where
  | employeeStatus
  | associationMembership
  | bargainingUnitMembership
  | otherCertificationMatter
  deriving Repr, DecidableEq

def section39TribunalMayDecide (_matter : Section39CertificationMatter)
    (ownMotionDuringInvestigation interestedPartyRequested : Bool) : Bool :=
  ownMotionDuringInvestigation || interestedPartyRequested

def section39_1DecisionTimely (daysAfterCertificationPetitionFiled : Nat) : Bool :=
  decide (daysAfterCertificationPetitionFiled ≤ 60)

def section39_1LabourRelationsOfficerProcedureCompliant
    (interestedPartiesAllowedRepresentations andApplicableDocuments : Bool) : Bool :=
  interestedPartiesAllowedRepresentations && andApplicableDocuments

def section39_1AdministrativeLabourTribunalAct35Applies (decisionByLabourRelationsOfficer : Bool) :
    Bool :=
  !decisionByLabourRelationsOfficer

inductive Section40PreviousPetition where
  | refused (inadmissibleUnder27_1 : Bool)
  | withdrawn (inadmissibleUnder27_1 qualifyingTerritorialReorganization
      metropolitanPersonnelIntegration transitAuthorityEstablished : Bool)
  deriving Repr, DecidableEq

def section40RenewalPermitted (threeMonthsElapsed : Bool) (previous : Section40PreviousPetition) :
    Bool :=
  threeMonthsElapsed ||
    match previous with
    | .refused inadmissible => inadmissible
    | .withdrawn inadmissible reorganization integration transit =>
        inadmissible || reorganization || integration || transit

def section41CancellationAvailable (withinStatutoryWindow
    associationCeasedOrLostAbsoluteMajority : Bool) : Bool :=
  withinStatutoryWindow && associationCeasedOrLostAbsoluteMajority

def section41EmployerMayRequestExamination (withinStatutoryWindow : Bool) : Bool :=
  withinStatutoryWindow

def section41OfficerReportCompliant (sentToPetitionerAssociationAndEmployer : Bool) : Bool :=
  sentToPetitionerAssociationAndEmployer

def section41ReportContestTimely (eligibleRecipient gaveWrittenReasonsToTribunal : Bool)
    (daysAfterReceipt : Nat) : Bool :=
  eligibleRecipient && gaveWrittenReasonsToTribunal && decide (daysAfterReceipt ≤ 10)

inductive Section42Petition where
  | certification
  | reconsideration
  | cancellation
  | section45Application
  deriving Repr, DecidableEq

inductive Section42InterimMeasure where
  | suspendNegotiations
  | suspendStrikeOrLockoutPeriod
  | preventCollectiveAgreementRenewal
  deriving Repr, DecidableEq

def section42InterimOrderAvailable (_petition : Section42Petition)
    (_measure : Section42InterimMeasure) : Bool := true

def section42AgreementConditionsAndSection60Continue (orderIssued tribunalDecisionRendered : Bool) :
    Bool :=
  orderIssued && !tribunalDecisionRendered

def section43PriorCertificationAnnulled (newCertification sameGroup : Bool) : Bool :=
  newCertification && sameGroup

def section44AgreementRenewalBarredAndAssociationLosesBenefits
    (associationCertificationCancelled : Bool) : Bool :=
  associationCertificationCancelled

inductive Section45Transfer where
  | alienationOrWholeOperationByAnother
  | partialOperationTransfer (alsoTransfersMostCharacterizingElements : Bool)
  deriving Repr, DecidableEq

def section45ExistingCertificationAgreementAndProceedingsPreserved (_transfer : Section45Transfer) :
    Bool :=
  true

def section45NewEmployerSucceeds : Section45Transfer → Bool
  | .alienationOrWholeOperationByAnother => true
  | .partialOperationTransfer qualifying => qualifying

def section45_2AgreementDeemedExpiredAtTransfer (partialOperationTransfer
    qualifyingUnexpiredAgreement publicOrParapublicTransfer : Bool) : Bool :=
  partialOperationTransfer && qualifyingUnexpiredAgreement && !publicOrParapublicTransfer

def section45_2NewEmployerReleased (partialOperationTransfer
    specialAgreementWaivesSecondParagraphOf45 : Bool) : Bool :=
  partialOperationTransfer && specialAgreementWaivesSecondParagraphOf45

def section45_2WaiverLeavesCertificationWithTransferor (validWaiverBySignatories : Bool) : Bool :=
  validWaiverBySignatories

def section45_3FederalInstrumentsDeemedQuebecAndPendingProceedingsContinue
    (undertakingTransitionsFromFederalToQuebecLabourJurisdiction : Bool) : Bool :=
  undertakingTransitionsFromFederalToQuebecLabourJurisdiction

inductive Section45_3BoundEmployer where
  | existing
  | newSubstitutedInRelatedProceedings
  deriving Repr, DecidableEq

def section45_3BoundEmployer (section45Paragraph2WouldHaveApplied : Bool) :
    Section45_3BoundEmployer :=
  if section45Paragraph2WouldHaveApplied then .newSubstitutedInRelatedProceedings else .existing

def section45_3PartialTransferRulesApply (transitionResultedFromPartialOperationTransfer : Bool) :
    Bool :=
  transitionResultedFromPartialOperationTransfer

def section46TribunalMustDisposeOfApplicationQuestion (interestedPartyMoved applicationOf45To45_3 :
    Bool) : Bool :=
  interestedPartyMoved && applicationOf45To45_3

def section46MaySettleDifficultyOrImplementAgreement (interestedPartyMoved
    relatesToApplicationEffectsOrAgreementImplementation : Bool) : Bool :=
  interestedPartyMoved && relatesToApplicationEffectsOrAgreementImplementation

inductive Section46MultiAssociationMeasure where
  | grantOrAmendCertification
  | certifyMajorityOrUseQualifyingSecretBallot
  | describeOrModifyUnit
  | mergeUnitsAndSelectOrAdaptCollectiveAgreement
  deriving Repr, DecidableEq

def section46MultiAssociationMeasureAvailable (_measure : Section46MultiAssociationMeasure)
    (multipleAssociationsUnder45Or45_3 : Bool) : Bool :=
  multipleAssociationsUnder45Or45_3

def section46SeniorityListsMerge (unitsMerged seniorityListsExist : Bool) : Bool :=
  unitsMerged && seniorityListsExist

def section46SuccessiveBindingAvailable (operationTransferredDuringCertificationProceeding : Bool) :
    Bool :=
  operationTransferredDuringCertificationProceeding

inductive Section46AntiAvoidanceRemedy where
  | setAside45Paragraph3AndFacilitateParagraph2
  | setAside45_2EarlyExpiryAndKeepAgreementToScheduledDate
  deriving Repr, DecidableEq

def section46AntiAvoidanceRemedyAvailable (_remedy : Section46AntiAvoidanceRemedy)
    (interestedPartyMoved partialOperationTransfer mainlyAimsToHinderFormationOrUndermineIntegrity :
      Bool) (daysAfterTransferEffective : Nat) : Bool :=
  interestedPartyMoved && partialOperationTransfer && mainlyAimsToHinderFormationOrUndermineIntegrity &&
    decide (daysAfterTransferEffective ≤ 30)

def section46_1ApplicabilityDecisionTimely (daysSinceMotionFiled : Nat) : Bool :=
  decide (daysSinceMotionFiled ≤ 90)

end QuebecLaw.LabourCode
