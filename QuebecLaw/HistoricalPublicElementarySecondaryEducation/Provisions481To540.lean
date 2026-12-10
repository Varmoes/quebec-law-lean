import Std

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions481To540

/-- E-8.1, s. 480. -/
def scheduledConfessionalBoardContinues (verifiedHistoricalApplicability : Prop)
    (boardListedInScheduleD territoryInScheduleD : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (boardListedInScheduleD ∧ territoryInScheduleD)

/-- E-8.1, s. 481. -/
def confessionalRenamingDate (verifiedHistoricalApplicability : Prop)
    (isEitherNamedBoard : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (isEitherNamedBoard ∧ 19860701 ≤ date)

/-- E-8.1, s. 482. -/
def chooseConfessionalBoardJurisdiction (verifiedHistoricalApplicability : Prop)
    (naturalPerson domiciledInScheduleDTerritory ownsTaxableImmovableThere : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (naturalPerson ∧ (domiciledInScheduleDTerritory ∨ ownsTaxableImmovableThere))

/-- E-8.1, s. 483. -/
def changeConfessionalBoardBoundaries (verifiedHistoricalApplicability : Prop)
    (governmentOrder resolutionsFromAllConcernedCouncils : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentOrder ∧ resolutionsFromAllConcernedCouncils)

/-- E-8.1, s. 484. -/
def scheduledDissentientBoardContinues (verifiedHistoricalApplicability : Prop)
    (boardListedInScheduleE territoryInScheduleE : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (boardListedInScheduleE ∧ territoryInScheduleE)

/-- E-8.1, s. 485. -/
def chooseDissentientBoardJurisdiction (verifiedHistoricalApplicability : Prop)
    (naturalPerson domiciledInScheduleETerritory ownsTaxableImmovableThere : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (naturalPerson ∧ (domiciledInScheduleETerritory ∨ ownsTaxableImmovableThere))

/-- E-8.1, s. 486. -/
def exerciseRightToDissent (verifiedHistoricalApplicability : Prop)
    (territoryOutsideScheduleD prescribedDissentFormalitiesMet : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (territoryOutsideScheduleD ∧ prescribedDissentFormalitiesMet)

/-- E-8.1, s. 487. -/
def ministerElectionTerritoryNotice (verifiedHistoricalApplicability : Prop)
    (territoriesEstablishedByGovernment gazetteNotice : Prop) (noticeDate electionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (territoriesEstablishedByGovernment ∧ gazetteNotice ∧ noticeDate < 19850301 ∧ electionDate = 19850617)

/-- E-8.1, s. 488. -/
def reservedSeatsForNewBoard (verifiedHistoricalApplicability : Prop)
    (parentSeatsUnder115 representativeSeatUnder120 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (parentSeatsUnder115 ∧ representativeSeatUnder120)

/-- E-8.1, s. 489. -/
def firstCommissionerTermEnd (verifiedHistoricalApplicability : Prop)
    (declarationOfElectionForScheduledDate : Prop) (scheduledElectionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (declarationOfElectionForScheduledDate ∧ scheduledElectionDate = 19891015)

/-- E-8.1, s. 490. -/
def firstParentMembersRemain (verifiedHistoricalApplicability : Prop)
    (isFirstParentMember replacementElectionUnder121Held : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isFirstParentMember ∧ ¬ replacementElectionUnder121Held)

/-- E-8.1, s. 491. -/
def montrealBoardsDesignationScope (verifiedHistoricalApplicability : Prop)
    (schoolBoardOnMontrealIsland designationUnder407 : Prop) (deemedElectionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (schoolBoardOnMontrealIsland ∧ designationUnder407 ∧ deemedElectionDate = 19860701)

/-- E-8.1, s. 491.1. -/
def confessionalFirstCommissionerElection (verifiedHistoricalApplicability : Prop)
    (boardUnder480 followsSection495 : Prop) (electionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (boardUnder480 ∧ followsSection495 ∧ electionDate = 19851209)

/-- E-8.1, s. 492. -/
def agreementOnNewBoardBoundaries (verifiedHistoricalApplicability : Prop)
    (existingBoardOutsideSection487 agreedWithMinister : Prop) (agreementDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (existingBoardOutsideSection487 → agreedWithMinister ∧ agreementDate < 19850601)

/-- E-8.1, s. 493. -/
def provisionalCouncilComposition (verifiedHistoricalApplicability : Prop)
    (commissioners parents : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (0 < parents ∧ commissioners = 2 * parents)

/-- E-8.1, s. 494. -/
def electionWithoutProvisionalAgreement (verifiedHistoricalApplicability : Prop)
    (agreementMissing ministerialGazetteNotice : Prop) (electionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (agreementMissing ∧ ministerialGazetteNotice ∧ electionDate = 19851007)

/-- E-8.1, s. 494.1. -/
def provisionalCouncilFirstElection (verifiedHistoricalApplicability : Prop)
    (provisionalCouncilUnder493 : Prop) (electionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (provisionalCouncilUnder493 ∧ electionDate = 19860609)

/-- E-8.1, s. 494.2. -/
def dissentientFirstElection (verifiedHistoricalApplicability : Prop)
    (boardUnder484 : Prop) (electionDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (boardUnder484 ∧ electionDate = 19860609)

/-- E-8.1, s. 495. -/
def firstElectionAdministrativeDuties (verifiedHistoricalApplicability : Prop)
    (chiefElectoralOfficerPreparesRoll drawsWards holdsPoll : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chiefElectoralOfficerPreparesRoll ∧ drawsWards ∧ holdsPoll)

/-- E-8.1, s. 496. -/
def newBoardPreliminaryMeasures (verifiedHistoricalApplicability : Prop)
    (commissionersOrProvisionalCouncil implementsNeededMeasuresInItsTerritory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (commissionersOrProvisionalCouncil ∧ implementsNeededMeasuresInItsTerritory)

/-- E-8.1, s. 497. -/
def requestExistingBoardStaff (verifiedHistoricalApplicability : Prop)
    (staffFromExistingBoardWithinTerritory priorAuthorizationFromExistingBoard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (staffFromExistingBoardWithinTerritory ∧ priorAuthorizationFromExistingBoard)

/-- E-8.1, s. 498. -/
def preliminaryDelegationToDirectorGeneral (verifiedHistoricalApplicability : Prop)
    (delegatesSpecifiedPowersToDirectorGeneral inWriting termsDetermined : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (delegatesSpecifiedPowersToDirectorGeneral ∧ inWriting ∧ termsDetermined)

/-- E-8.1, s. 499. -/
def distributeExistingBoardImmovables (verifiedHistoricalApplicability : Prop)
    (cooperatedWithInterestedCouncils determinedOwnershipDistribution : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (cooperatedWithInterestedCouncils ∧ determinedOwnershipDistribution)

/-- E-8.1, s. 500. -/
def threeYearImmovablePlan (verifiedHistoricalApplicability : Prop)
    (allocationAndDestinationPlanned addressesDistributedImmovables : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (allocationAndDestinationPlanned ∧ addressesDistributedImmovables)

/-- E-8.1, s. 501. -/
def jointRightsObligationsDistributionPlan (verifiedHistoricalApplicability : Prop)
    (preparedWithOtherInterestedCouncil distributesRightsAndObligations : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (preparedWithOtherInterestedCouncil ∧ distributesRightsAndObligations)

/-- E-8.1, s. 502. -/
def governmentDistributionPlanApproval (verifiedHistoricalApplicability : Prop)
    (submittedToGovernment approvedWithOrWithoutAmendment published : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (submittedToGovernment ∧ approvedWithOrWithoutAmendment ∧ published)

/-- E-8.1, s. 503. -/
def successorBoardRightsObligations (verifiedHistoricalApplicability : Prop)
    (newBoardHasTerritorialJurisdiction planAssignsRightsOrObligations : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (newBoardHasTerritorialJurisdiction ∧ planAssignsRightsOrObligations ∧ 19860701 ≤ date)

/-- E-8.1, s. 504. -/
def newBoardAdvisoryCommitteeFunction (verifiedHistoricalApplicability : Prop)
    (councilEstablishesNewBoardAdvisoryCommittees : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (councilEstablishesNewBoardAdvisoryCommittees)

/-- E-8.1, s. 504.1. -/
def provisionalCouncilElectionResponsibility (verifiedHistoricalApplicability : Prop)
    (provisionalCouncilConductsFirstElection appliesSections115Through212 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (provisionalCouncilConductsFirstElection ∧ appliesSections115Through212)

/-- E-8.1, s. 505. -/
def limitedTransitionalCouncilFunctions (verifiedHistoricalApplicability : Prop)
    (during1985To1986 exercisesOnlyDivisionFunctions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (during1985To1986 → exercisesOnlyDivisionFunctions)

/-- E-8.1, s. 506. -/
def preliminaryCostsFundingSource (verifiedHistoricalApplicability : Prop)
    (chargedToExistingBoardPayments : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (chargedToExistingBoardPayments)

/-- E-8.1, s. 507. -/
def ministerialImplementationSupport (verifiedHistoricalApplicability : Prop)
    (necessaryInformationReceived necessaryAssistanceReceived : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (necessaryInformationReceived ∧ necessaryAssistanceReceived)

/-- E-8.1, s. 508. -/
def ministerSchoolBoardDisputeAuthority (verifiedHistoricalApplicability : Prop)
    (disputeAmongNewBoards concernsTransferOrReassignmentOfCertifiedAssociationMembers : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (disputeAmongNewBoards ∧ ¬ concernsTransferOrReassignmentOfCertifiedAssociationMembers)

/-- E-8.1, s. 509. -/
def schoolPersonnelTransfer (verifiedHistoricalApplicability : Prop)
    (followsApplicableTransferAndReassignmentNorms : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (followsApplicableTransferAndReassignmentNorms)

/-- E-8.1, s. 510. -/
def schoolPersonnelEmploymentContinuity (verifiedHistoricalApplicability : Prop)
    (transferred contractTerminatedSolelyByTransfer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (transferred → ¬ contractTerminatedSolelyByTransfer)

/-- E-8.1, s. 511. -/
def nonunionTransferRules (verifiedHistoricalApplicability : Prop)
    (notMemberOfCertifiedAssociation rulesByMinisterialRegulation jointConsultationFirst : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (notMemberOfCertifiedAssociation → rulesByMinisterialRegulation ∧ jointConsultationFirst)

/-- E-8.1, s. 512. -/
def unionTransferRules (verifiedHistoricalApplicability : Prop)
    (memberOfCertifiedAssociation managementAndUnionNegotiatedAndApproved : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (memberOfCertifiedAssociation → managementAndUnionNegotiatedAndApproved)

/-- E-8.1, s. 513. -/
def referTransferDisagreement (verifiedHistoricalApplicability : Prop)
    (noAgreementBeforeSeptember1_1985 referredToArbitration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (noAgreementBeforeSeptember1_1985 → referredToArbitration)

/-- E-8.1, s. 514. -/
def transferArbitrationComposition (verifiedHistoricalApplicability : Prop)
    (managementDesignatedMember unionDesignatedMember chairSelectedByDesignees : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (managementDesignatedMember ∧ unionDesignatedMember ∧ chairSelectedByDesignees)

/-- E-8.1, s. 515. -/
def transferMultipleBargainingAgentsAppearance (verifiedHistoricalApplicability : Prop)
    (differentAgentsRepresentSameTransferredClass agentMayAppearAndMakeRepresentations : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (differentAgentsRepresentSameTransferredClass → agentMayAppearAndMakeRepresentations)

/-- E-8.1, s. 516. -/
def transferAwardScope (verifiedHistoricalApplicability : Prop)
    (fixesNormsOfTransferAndReassignment fixesEmployeesRightsOfAction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (fixesNormsOfTransferAndReassignment ∧ fixesEmployeesRightsOfAction)

/-- E-8.1, s. 517. -/
def transferAwardTimeliness (verifiedHistoricalApplicability : Prop)
    (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (date ≤ 19851201)

/-- E-8.1, s. 518. -/
def alternativeTransferDisputeSettlement (verifiedHistoricalApplicability : Prop)
    (agreementOfManagementAndUnion : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agreementOfManagementAndUnion)

/-- E-8.1, s. 519. -/
def newBoardAdministrativePlanning (verifiedHistoricalApplicability : Prop)
    (structureEstablished collaborativeExecutiveAndAdministrativeDistribution : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (structureEstablished ∧ collaborativeExecutiveAndAdministrativeDistribution)

/-- E-8.1, s. 520. -/
def newBoardStaffingPlan (verifiedHistoricalApplicability : Prop)
    (staffNeedsDeterminedByClass : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (staffNeedsDeterminedByClass)

/-- E-8.1, s. 521. -/
def consultTransferredPersonnelAssociations (verifiedHistoricalApplicability : Prop)
    (consultedAssociationsOnStructure consultedInterestedAssociationsOnDistribution : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (consultedAssociationsOnStructure ∧ consultedInterestedAssociationsOnDistribution)

/-- E-8.1, s. 522. -/
def sendStaffTransferPlans (verifiedHistoricalApplicability : Prop)
    (associationRepresentsAffectedClass copiesOfRelevantDistributionAndTransferPlansSent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (associationRepresentsAffectedClass → copiesOfRelevantDistributionAndTransferPlansSent)

/-- E-8.1, s. 523. -/
def employerIdentificationNotice (verifiedHistoricalApplicability : Prop)
    (isTeacher writtenIdentifiesJuly1_1986Employer : Prop) (noticeDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (writtenIdentifiesJuly1_1986Employer ∧ ((isTeacher → noticeDate ≤ 19860630) ∧ (¬ isTeacher → noticeDate ≤ 19860228)))

/-- E-8.1, s. 524. -/
def certifiedAssociationReassignment (verifiedHistoricalApplicability : Prop)
    (employeeMemberOfCertifiedAssociation appliesJuly1_1986Agreement appliesNormsUnder512To518 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (employeeMemberOfCertifiedAssociation → appliesJuly1_1986Agreement ∧ appliesNormsUnder512To518)

/-- E-8.1, s. 525. -/
def labourCodeGapFilling (verifiedHistoricalApplicability : Prop)
    (labourCodeRuleInconsistentWithSubdivision appliesRule : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (labourCodeRuleInconsistentWithSubdivision → ¬ appliesRule)

/-- E-8.1, s. 526. -/
def groupNonSupportBargainingUnits (verifiedHistoricalApplicability : Prop)
    (sameCategory nonSupport employedByNewBoard commonConsent : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (sameCategory ∧ nonSupport ∧ employedByNewBoard ∧ commonConsent ∧ 19860701 ≤ date ∧ date ≤ 19870101)

/-- E-8.1, s. 527. -/
def supportAssociationCertificationApplicant (verifiedHistoricalApplicability : Prop)
    (certifiedOnFebruary28_1986 representsSupportStaff qualifyingExistingBoard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (certifiedOnFebruary28_1986 ∧ representsSupportStaff ∧ qualifyingExistingBoard)

/-- E-8.1, s. 528. -/
def supportCertificationFiling (verifiedHistoricalApplicability : Prop)
    (filedAtCommissionerOffice proofOfCertification requiredInformationIncluded : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (filedAtCommissionerOffice ∧ proofOfCertification ∧ requiredInformationIncluded ∧ 19860301 ≤ date ∧ date ≤ 19860331)

/-- E-8.1, s. 529. -/
def untimelySupportPetitionDismissal (verifiedHistoricalApplicability : Prop)
    (filedAtCommissionerOfficeInMarch1986 petitionDismissed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ filedAtCommissionerOfficeInMarch1986 → petitionDismissed)

/-- E-8.1, s. 530. -/
def sendCertificationPetitionCopies (verifiedHistoricalApplicability : Prop)
    (sentToExistingBoards sentToNewBoard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (sentToExistingBoards ∧ sentToNewBoard)

/-- E-8.1, s. 531. -/
def certifyWithoutSupportBallot (verifiedHistoricalApplicability : Prop)
    (onlyTerritoriallyCertifiedOrOnlyPetitioningAssociation allEligibleAssociationsAgreed petitioningAssociationsAgreedOnOne : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (onlyTerritoriallyCertifiedOrOnlyPetitioningAssociation ∨ allEligibleAssociationsAgreed ∨ petitioningAssociationsAgreedOnOne)

/-- E-8.1, s. 532. -/
def supportCertificationInitialVoterEligibility (verifiedHistoricalApplicability : Prop)
    (onNewBoardTransferPlanFebruary28_1986 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (onNewBoardTransferPlanFebruary28_1986)

/-- E-8.1, s. 533. -/
def supportCertificationBallot (verifiedHistoricalApplicability : Prop)
    (secret underCommissionerResponsibility greatestVoteCount : Prop) (voteDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (secret ∧ underCommissionerResponsibility ∧ greatestVoteCount ∧ voteDate ≤ 19860630)

/-- E-8.1, s. 534. -/
def successorAssociationSubrogation (verifiedHistoricalApplicability : Prop)
    (newlyCertifiedAssociation replacesAssociation partyToCollectiveAgreement : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (newlyCertifiedAssociation ∧ replacesAssociation ∧ partyToCollectiveAgreement ∧ 19860701 ≤ date)

/-- E-8.1, s. 535. -/
def defaultCollectiveAgreementSelection (verifiedHistoricalApplicability : Prop)
    (inForceOnJune30_1986 certifiedAssociationWasParty : Prop) (date : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (inForceOnJune30_1986 ∧ certifiedAssociationWasParty ∧ 19860701 ≤ date)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions481To540
