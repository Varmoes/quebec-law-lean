namespace QuebecLaw.Family

def contraryFiliationClaimBarredArt542_19
    (claimContraryToBirthAct uninterruptedStatusConsistentWithAct : Prop) : Prop :=
  claimContraryToBirthAct ∧ uninterruptedStatusConsistentWithAct

def statusContestationBarredArt542_19
    (uninterruptedStatusConsistentWithAct otherLawPermits : Prop) : Prop :=
  uninterruptedStatusConsistentWithAct ∧ ¬ otherLawPermits

def possessionPriorityArt542_19
    (simultaneousPossessionPreventsEstablishment thirdPersonContribution
      biologicallyRelated formedProjectWithChildsParent : Prop) : Prop :=
  simultaneousPossessionPreventsEstablishment ∧
    ((thirdPersonContribution ∧ formedProjectWithChildsParent) ∨
      (¬ thirdPersonContribution ∧ biologicallyRelated))

def thirdPersonProjectContestationBarredArt542_20
    (birthFromThirdPersonProjectIsSoleGround : Prop) : Prop :=
  birthFromThirdPersonProjectIsSoleGround

def projectFiliationContestationArt542_20
    (lacksUninterruptedStatusConsistentWithAct proofEstablishedParentWasNotParty
      proofChildWasNotBornOfProject : Prop) : Prop :=
  lacksUninterruptedStatusConsistentWithAct ∧
    (proofEstablishedParentWasNotParty ∨ proofChildWasNotBornOfProject)

def interestedPersonMayContestArt542_21
    (interestedPerson lacksUninterruptedStatusConsistentWithAct : Prop) : Prop :=
  interestedPerson ∧ lacksUninterruptedStatusConsistentWithAct

def childMayContestArt542_22
    (childIsApplicant bornAsResultOfAssaultByFatherOrNonBirthingParent : Prop) : Prop :=
  childIsApplicant ∧ bornAsResultOfAssaultByFatherOrNonBirthingParent

def contestationMayBeGrantedArt542_22
    (childMayContest childInterestDemandsRemoval : Prop) : Prop :=
  childMayContest ∧ childInterestDemandsRemoval

def maySeekPermanentRestorationArt542_22
    (childIsApplicant bondRemovedAtChildsRequest childAdopted : Prop) : Prop :=
  childIsApplicant ∧ bondRemovedAtChildsRequest ∧ ¬ childAdopted

inductive EstablishedOtherFiliation where
  | acknowledgementInBirthDeclaration
  | uninterruptedPossessionOfStatus
  | spousalPresumption

def childFiliationClaimGroundArt542_23
    (childIsApplicant filiationInBirthActDiffersFromUninterruptedStatus : Prop) : Prop :=
  childIsApplicant ∧ filiationInBirthActDiffersFromUninterruptedStatus

def parentFiliationClaimGroundArt542_23
    (parentIsApplicant lacksUninterruptedStatusConsistentWithAct : Prop) : Prop :=
  parentIsApplicant ∧ lacksUninterruptedStatusConsistentWithAct

def requiredContestationJoinedArt542_23 (otherFiliation : Option EstablishedOtherFiliation)
    (joinedToContestationOfEstablishedStatus : Prop) : Prop :=
  match otherFiliation with
  | none => True
  | some _ => joinedToContestationOfEstablishedStatus

def childMayObjectArt542_24 (childBornAsResultOfAssault targetCommittedAssault : Prop) : Prop :=
  childBornAsResultOfAssault ∧ targetCommittedAssault

/-- The objection does not itself bar the child's later claim. Other rules
govern whether that claim is available and well founded. -/
def priorObjectionDoesNotBarChildClaimArt542_24 (childPreviouslyObjected : Prop) : Prop :=
  childPreviouslyObjected

def filiationActionProperlyDirectedArt542_25
    (directedAgainstChild subjectPersonApplicable directedAgainstSubject : Prop) : Prop :=
  directedAgainstChild ∧ (subjectPersonApplicable → directedAgainstSubject)

inductive FiliationProofMode where
  | testimony
  | other

def modeOfProofPassesArt542_26 (mode : FiliationProofMode)
    (commencementOfProof strongPresumptionsOrIndicationsFromEstablishedFacts : Prop) : Prop :=
  match mode with
  | .testimony => commencementOfProof ∨ strongPresumptionsOrIndicationsFromEstablishedFacts
  | .other => True

inductive FiliationWriting where
  | familyDocuments
  | domesticRecordsOrPapers
  | otherPublicOrPrivateWriting

def commencementOfProofArt542_27 (_writing : FiliationWriting)
    (originatedFromPartyEngagedOrWouldHaveInterestIfAlive : Prop) : Prop :=
  originatedFromPartyEngagedOrWouldHaveInterestIfAlive

def modeOfProofPermittedInOppositionArt542_28 (_mode : FiliationProofMode) : Prop :=
  True

def judgmentMayProveAssaultArt542_29 (judgmentProducedRecognizingAssault : Prop) : Prop :=
  judgmentProducedRecognizingAssault

def geneticAnalysisMayBeOrderedArt542_30
    (courtSeizedOfFiliationAction interestedPersonApplied targetInvolved
      actionSeeksEstablishment commencementShownByClaimant
      strongIndicationsFromFactsEstablishedByClaimant : Prop) : Prop :=
  courtSeizedOfFiliationAction ∧ interestedPersonApplied ∧ targetInvolved ∧
    (actionSeeksEstablishment →
      commencementShownByClaimant ∨ strongIndicationsFromFactsEstablishedByClaimant)

/-- The court regulates the conditions of legally ordered analysis under
articles 542.30 and 542.36. Only the judicial safeguards are represented. -/
structure FiliationAnalysisCourtSafeguards where
  respectsPhysicalIntegrityAsFarAsPossible : Prop
  specifiesNatureDateAndPlace : Prop
  identifiesResponsibleExpert : Prop
  governsSampleUse : Prop
  protectsResultsConfidentiality : Prop

def courtSafeguardsArt542_30And542_36 (facts : FiliationAnalysisCourtSafeguards) : Prop :=
  facts.respectsPhysicalIntegrityAsFarAsPossible ∧ facts.specifiesNatureDateAndPlace ∧
    facts.identifiesResponsibleExpert ∧ facts.governsSampleUse ∧ facts.protectsResultsConfidentiality

def adversePresumptionAvailableArt542_30And542_36
    (analysisOrdered unjustifiedRefusal : Prop) : Prop :=
  analysisOrdered ∧ unjustifiedRefusal

def deceasedParticipationPresumedArt542_31
    (spousesAtDeath otherSpouseHasEstablishedFiliation bornOfTransferOfEmbryoCreatedBeforeDeath :
      Prop) : Prop :=
  spousesAtDeath ∧ otherSpouseHasEstablishedFiliation ∧ bornOfTransferOfEmbryoCreatedBeforeDeath

def courtMayEstablishPosthumousFiliationArt542_31
    (childBornOfAssistedActivityAfterDeath participationAtDeathEstablished
      statutoryOriginOfReproductiveMaterialEstablished : Prop) : Prop :=
  childBornOfAssistedActivityAfterDeath ∧ participationAtDeathEstablished ∧
    statutoryOriginOfReproductiveMaterialEstablished

/-- A deadline, when supplied, is the legally computed three-year forfeiture
deadline applicable to the heir. Non-heir actions have no prescription gate. -/
def filiationActionPassesTimeGateArt542_32 (heirDeadline : Option Nat) (filingDay : Nat) : Prop :=
  match heirDeadline with
  | none => True
  | some deadline => filingDay ≤ deadline

def initialLumpSumContributionDueArt542_33
    (childBornAsResultOfAssault personCommittedAssault filiationWithThatPerson : Prop) : Prop :=
  childBornAsResultOfAssault ∧ personCommittedAssault ∧ ¬ filiationWithThatPerson

def lumpSumCoversNeedArt542_33
    (childsNeedFromBirthThroughSufficientAutonomy : Prop) : Prop :=
  childsNeedFromBirthThroughSufficientAutonomy

def judgmentMayProveAssaultArt542_33 (judgmentProducedRecognizingAssault : Prop) : Prop :=
  judgmentProducedRecognizingAssault

def initialContributionPayableToArt542_33 (recipientIsVictim : Prop) : Prop :=
  recipientIsVictim

def contributionStandardsRouteArt542_33
    (madeByMinisterOfJustice madeByRegulation : Prop) : Prop :=
  madeByMinisterOfJustice ∧ madeByRegulation

def additionalContributionDueArt542_34
    (significantHealthChange dueToCircumstancesUnknownOrUnforeseeableAtInitialAssessment
      substantiallyAltersNeeds significantlyDelaysAutonomy preventsAutonomy : Prop) : Prop :=
  significantHealthChange ∧ dueToCircumstancesUnknownOrUnforeseeableAtInitialAssessment ∧
    (substantiallyAltersNeeds ∨ significantlyDelaysAutonomy ∨ preventsAutonomy)

def additionalContributionCoversNeedArt542_34
    (additionalChildNeedWithinPeriodToAutonomy : Prop) : Prop :=
  additionalChildNeedWithinPeriodToAutonomy

def adultChildMaySeekDirectPaymentArt542_35
    (childOfFullAge victimHasNotExercisedRights victimNotified : Prop) : Prop :=
  childOfFullAge ∧ victimHasNotExercisedRights ∧ victimNotified

def needWithinDirectPaymentScopeArt542_35 (majorityDay earliestEligibleDay needDay : Nat) :
    Prop :=
  majorityDay ≤ needDay ∧ earliestEligibleDay ≤ needDay

def geneticAnalysisMayBeOrderedArt542_36
    (forInitialContributionClaim assaultProved targetCommittedAssault : Prop) : Prop :=
  forInitialContributionClaim ∧ assaultProved ∧ targetCommittedAssault

inductive ContributionClaimant where
  | victim
  | childOfFullAge

/-- A supplied deadline is the legally computed six-month date after the death
of the person who committed the assault. -/
def contributionClaimPassesTimeGateArt542_37 (_claimant : ContributionClaimant)
    (deadlineAfterDeath : Option Nat) (filingDay : Nat) : Prop :=
  match deadlineAfterDeath with
  | none => True
  | some deadline => filingDay ≤ deadline

end QuebecLaw.Family
