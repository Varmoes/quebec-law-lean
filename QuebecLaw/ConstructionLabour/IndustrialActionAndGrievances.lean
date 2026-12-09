namespace QuebecLaw.ConstructionLabour

/-- Sections 56–58. The sector and actor-specific rules use separate predicates. -/
def sectorStrikeOrLockoutProhibited (agreementInForce inSector isStrikeOrLockout : Prop) : Prop :=
  agreementInForce ∧ inSector ∧ isStrikeOrLockout

def employeeSideIndustrialConductProhibited (agreementInForce coveredActor
    ordersEncouragesSupportsOrParticipates strikeOrSlowdown
    associationOrRepresentativeExercisingHealthAndSafetyRightOrFunction : Prop) : Prop :=
  agreementInForce ∧ coveredActor ∧ ordersEncouragesSupportsOrParticipates ∧ strikeOrSlowdown ∧
    ¬ associationOrRepresentativeExercisingHealthAndSafetyRightOrFunction

def employerSideLockoutConductProhibited (agreementInForce coveredActor
    ordersEncouragesSupportsOrParticipatesInLockout : Prop) : Prop :=
  agreementInForce ∧ coveredActor ∧ ordersEncouragesSupportsOrParticipatesInLockout

/-- Section 58.1 uses the adapted Labour Code powers for unlawful industrial action. -/
def tribunalIndustrialActionPowersAvailable (unlawfulStrikeSlowdownOrLockout
    interestedPartyRequested : Prop) : Prop :=
  unlawfulStrikeSlowdownOrLockout ∧ interestedPartyRequested

/-- Sections 60–60.1. Merely stopping work through strike or lockout preserves status. -/
def employmentStatusProtected (ceasedWorkDueToStrikeOrLockout soleReasonForLossOfStatus : Prop) :
    Prop :=
  ceasedWorkDueToStrikeOrLockout ∧ soleReasonForLossOfStatus

def expiredEmploymentTermsContinue (agreementExpired commonMatter lawfullyRenewedOrRevised
    extensionUntilNewAgreement newAgreementInForce lawfulIndustrialRightExercised : Prop) : Prop :=
  agreementExpired ∧
    ((commonMatter ∧ ¬ lawfullyRenewedOrRevised) ∨
      (extensionUntilNewAgreement ∧ ¬ newAgreementInForce) ∨
      (¬ extensionUntilNewAgreement ∧ ¬ lawfulIndustrialRightExercised ∧ ¬ newAgreementInForce))

/-- Section 60.2. The Quebec French and English publisher versions differ at the exact
half boundary. Representativeness is supplied as a share of the full denominator. -/
inductive SpecialAgreementThreshold where
  | frenchStrict
  | englishInclusive
  deriving DecidableEq, Repr

def specialAgreementRepresentativeness (reading : SpecialAgreementThreshold)
    (represented total : Nat) : Prop :=
  0 < total ∧ represented ≤ total ∧
    match reading with
    | .frenchStrict => total < 2 * represented
    | .englishInclusive => total ≤ 2 * represented

def specialProjectAgreementAllowed (reading : SpecialAgreementThreshold)
    (associationCount represented total approvedEstimatedSimultaneousWorkers : Nat)
    (employerAssociationInSector estimatesApproved beforeFirstCallForTenders : Prop) : Prop :=
  3 ≤ associationCount ∧ specialAgreementRepresentativeness reading represented total ∧
    500 ≤ approvedEstimatedSimultaneousWorkers ∧ employerAssociationInSector ∧
    estimatesApproved ∧ beforeFirstCallForTenders

def specialAgreementVariationAllowed (isSection61_1Matter : Prop) : Prop :=
  ¬ isSection61_1Matter

/-- Section 60.3. Filing without an applicable agreement leads to limited application
until a sector agreement takes effect. -/
inductive SpecialAgreementStatus where
  | limitedCollectiveAgreement
  | scheduleToSectorAgreement
  deriving DecidableEq, Repr

def specialAgreementStatus (sectorAgreementApplicableAtFiling laterSectorAgreementInForce : Bool) :
    SpecialAgreementStatus :=
  if sectorAgreementApplicableAtFiling || laterSectorAgreementInForce then
    .scheduleToSectorAgreement
  else
    .limitedCollectiveAgreement

def specialAgreementClauseApplies (duringSpecifiedPeriod coveredProjectEmployerOrEmployee :
    Prop) : Prop :=
  duringSpecifiedPeriod ∧ coveredProjectEmployerOrEmployee

/-- Sections 61–61.1. Mandatory clause families are supplied as completed content facts. -/
def sectorAgreementRequiredContents (allFirstParagraphClauses allSecondParagraphClauses :
    Prop) : Prop :=
  allFirstParagraphClauses ∧ allSecondParagraphClauses

def jurisdictionalConflictProcedure (fair timely writtenAndSubstantiatedOutcomes : Prop) :
    Prop :=
  fair ∧ timely ∧ writtenAndSubstantiatedOutcomes

inductive CommonAgreementTopic where
  | unionSecurity
  | unionRepresentation
  | grievanceSettlement
  | disciplinaryRecourses
  | arbitration
  | basicSupplementalBenefits
  deriving DecidableEq, Repr

def commonAgreementClauseRequirement (sharedAcrossAllSectors : CommonAgreementTopic → Prop) :
    Prop :=
  ∀ topic, sharedAcrossAllSectors topic

/-- Sections 61.2–61.4. The statutory exclusion is distinct from the Tribunal's
determination of how far the clause is contrary to the Act. -/
structure ProhibitedAgreementClause where
  preferenceForAssociation : Prop
  unionAllegianceDiscrimination : Prop
  placementOrReferral : Prop
  limitsEmployerRequestForServices : Prop
  limitsEmployeeOfferOfServices : Prop
  restrictsProvinceWideMobilityOrHiring : Prop
  discriminatesAgainstEmployerAssociationOrGroup : Prop
  inconsistentWithIntergovernmentalMobilityCommitment : Prop
  addsUnauthorizedCommissionObligationOrProcedure : Prop
  otherwiseContraryToLaw : Prop

def ProhibitedAgreementClause.isProhibited (c : ProhibitedAgreementClause) : Prop :=
  c.preferenceForAssociation ∨ c.unionAllegianceDiscrimination ∨ c.placementOrReferral ∨
    c.limitsEmployerRequestForServices ∨ c.limitsEmployeeOfferOfServices ∨
    c.restrictsProvinceWideMobilityOrHiring ∨ c.discriminatesAgainstEmployerAssociationOrGroup ∨
    c.inconsistentWithIntergovernmentalMobilityCommitment ∨
    c.addsUnauthorizedCommissionObligationOrProcedure ∨ c.otherwiseContraryToLaw

def agreementClauseDeemedUnwritten (contraryToThisAct : Prop) : Prop :=
  contraryToThisAct

def tribunalClauseDeterminationApplication (byAttorneyGeneralOrInterestedParty
    servedOtherInterestedParties : Prop) : Prop :=
  byAttorneyGeneralOrInterestedParty ∧ servedOtherInterestedParties

/-- Section 62. Interpretation arbitration and the resulting suspension are separate
from the employee grievance referral rule. -/
inductive MandatoryGrievanceTopic where
  | section61SecondParagraph
  | seniority
  | labourMobility
  | workforceMovement
  | noticeBoard
  | statutoryPsychologicalHarassment
  deriving DecidableEq, Repr

def singleArbitratorSelection (partyAgreement chosenAtNegotiation chosenByCommissionFromList :
    Prop) : Prop :=
  (partyAgreement ∧ chosenAtNegotiation) ∨ (¬ partyAgreement ∧ chosenByCommissionFromList)

def associationInterpretationArbitrationAllowed (qualifyingAssociation interpretationDifficulty
    otherSection61Topic : Prop) : Prop :=
  qualifyingAssociation ∧ interpretationDifficulty ∧ otherSection61Topic

def interpretationGrievanceSuspendsPrescription (receivedAsPrescribed civilActionBasedOnClause :
    Prop) (receipt day : Nat) (awardDate : Option Nat) : Prop :=
  receivedAsPrescribed ∧ civilActionBasedOnClause ∧ receipt ≤ day ∧
    match awardDate with
    | some award => day < award
    | none => True

def interpretationAwardMustBeConsidered (section62SecondParagraphAward applyingAgreement : Prop) :
    Prop :=
  section62SecondParagraphAward ∧ applyingAgreement

/-- Sections 63–64. Prior roles are material where connected to negotiation, application
or renewal of the agreement in question. -/
def grievanceArbitratorQualified (interestInGrievance priorDisqualifyingRole : Prop) : Prop :=
  ¬ interestInGrievance ∧ ¬ priorDisqualifyingRole

def arbitratorRecusalDisclosure (awareOfValidGround writtenAndFiledWithoutWaiting : Prop) :
    Prop :=
  awareOfValidGround → writtenAndFiledWithoutWaiting

def partyRecusalDisclosure (awareOfGround writtenAndFiledPromptly : Prop) : Prop :=
  awareOfGround → writtenAndFiledPromptly

def recusalWaiver (written filedInRecord : Prop) : Prop :=
  written ∧ filedInRecord

/-- Section 65. The merits inquiry pauses upon service of the recusal motion. -/
def recusalNoticeDays : Nat := 3

def recusalMotionNoticeComplies (servedOtherParty servedArbitrator : Prop) (noticeDays : Nat) :
    Prop :=
  servedOtherParty ∧ servedArbitrator ∧ recusalNoticeDays ≤ noticeDays

def tribunalDecidesRecusal (noticePeriodExpired writtenConsentFiledWithTribunal : Prop) : Prop :=
  noticePeriodExpired ∧ ¬ writtenConsentFiledWithTribunal

def meritsInquirySuspended (motionServed recusalDecided : Prop) : Prop :=
  motionServed ∧ ¬ recusalDecided

def recusalReplacementRequired (voluntaryWithdrawal recusalUpheld : Prop) : Prop :=
  voluntaryWithdrawal ∨ recusalUpheld

/-- Sections 66–67. The hearing opportunity applies even with an agreed procedure. -/
def grievanceArbitratorProsecutionBar (officialAct inPerformanceOfDuties goodFaith : Prop) :
    Prop :=
  officialAct ∧ inPerformanceOfDuties ∧ goodFaith

def grievanceInquiryComplies (prompt employeeHeardOrOffered associationHeardOrOffered
    employerHeardOrOffered agreementSpecifiesProcedure followedAgreement arbitratorProcedure :
    Prop) : Prop :=
  prompt ∧ employeeHeardOrOffered ∧ associationHeardOrOffered ∧ employerHeardOrOffered ∧
    (agreementSpecifiesProcedure → followedAgreement) ∧
    (¬ agreementSpecifiesProcedure → arbitratorProcedure)

/-- Section 68. Salaried witnesses retain travel and living expense reimbursement. -/
def grievanceWitnessSummons (partyApplied arbitratorConsidersNecessary inWriting : Prop) :
    Prop :=
  partyApplied ∧ arbitratorConsidersNecessary ∧ inWriting

def summonedWitnessMayBeCompelled (properlySummoned refusesAppearanceOrTestimony : Prop) :
    Prop :=
  properlySummoned ∧ refusesAppearanceOrTestimony

def witnessIndemnitiesAndAllowancesPayable (summoned receivesSalaryForPeriod : Prop) : Prop :=
  summoned ∧ ¬ receivesSalaryForPeriod

def witnessExpenseReimbursement (summoned travelOrLivingExpenseIncurred : Prop) : Prop :=
  summoned ∧ travelOrLivingExpenseIncurred

/-- Section 69. A visit request accepted by the arbitrator triggers an invitation. -/
def grievanceWorkplaceVisitAllowed (partyRequested arbitratorConsidersVisitUseful
    placeRelatedToGrievance : Prop) : Prop :=
  partyRequested ∧ arbitratorConsidersVisitUseful ∧ placeRelatedToGrievance

def grievanceVisitMayQuestionPersons (duringVisit allPartiesPresentAssent : Prop) : Prop :=
  duringVisit ∧ allPartiesPresentAssent

end QuebecLaw.ConstructionLabour
