import Std

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions451To500

/-- I-14, s. 396. -/
def assessmentReferendumProcedure (verifiedApplicableVersion : Prop)
    (submittedForElectorApproval followsSections397Through3995 followsElectionsActAsAdapted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (submittedForElectorApproval → followsSections397Through3995 ∧ followsElectionsActAsAdapted)

/-- I-14, s. 397. -/
def referendumElectorList (verifiedApplicableVersion : Prop)
    (basedOnLastGeneralCommissionerElection subjectToRevision : Prop) (daysFiledBeforeReferendum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (basedOnLastGeneralCommissionerElection ∧ subjectToRevision ∧ 45 ≤ daysFiledBeforeReferendum)

/-- I-14, s. 398. -/
def referendumDateAndNotice (verifiedApplicableVersion : Prop)
    (dateSetByCouncilResolution publicNoticeGivesPlaceDateTime : Prop) (daysAfterAssessment daysNoticeBeforePoll : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dateSetByCouncilResolution ∧ publicNoticeGivesPlaceDateTime ∧ daysAfterAssessment ≤ 90 ∧ 15 ≤ daysNoticeBeforePoll)

/-- I-14, s. 399. -/
def referendumBallot (verifiedApplicableVersion : Prop)
    (usesPrescribedText rateAndTaxBasePercentageSpecified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usesPrescribedText ∧ rateAndTaxBasePercentageSpecified)

/-- I-14, s. 399.1. -/
def pollingStationAgents (verifiedApplicableVersion : Prop)
    (requestedInWriting oneAgentForEachSideAtEachStation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestedInWriting → oneAgentForEachSideAtEachStation)

/-- I-14, s. 399.2. -/
def assessmentVoteMark (verifiedApplicableVersion : Prop)
    (yesMarked noMarked : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((yesMarked ∧ ¬ noMarked) ∨ (noMarked ∧ ¬ yesMarked))

/-- I-14, s. 399.3. -/
def referendumApprovedByCount (verifiedApplicableVersion : Prop)
    (returningOfficerCastsYes : Prop) (yesVotes noVotes : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noVotes < yesVotes ∨ (yesVotes = noVotes ∧ returningOfficerCastsYes))

/-- I-14, s. 399.4. -/
def referendumAdditionalElectionProvisions (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (173 ≤ sectionNumber ∧ sectionNumber ≤ 190)

/-- I-14, s. 399.5. -/
def courtNewReferendumPower (verifiedApplicableVersion : Prop)
    (courtAnnulledReferendum : Prop) : Prop :=
  verifiedApplicableVersion ∧ (courtAnnulledReferendum)

/-- I-14, s. 423. -/
def constituteRegionalSchoolBoard (verifiedApplicableVersion : Prop)
    (boardsApplied ministerRecommended forOneOrMoreHighSchools : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardsApplied ∧ ministerRecommended ∧ forOneOrMoreHighSchools)

/-- I-14, s. 424. -/
def regionalBoardTerritory (verifiedApplicableVersion : Prop)
    (territoryAggregatesAllMemberBoardTerritories : Prop) : Prop :=
  verifiedApplicableVersion ∧ (territoryAggregatesAllMemberBoardTerritories)

/-- I-14, s. 425. -/
def formationResolutionValid (verifiedApplicableVersion : Prop)
    (resolutionPassed certifiedCopyForwardedToMinister : Prop) (daysElapsedAfterPublication : Nat) : Prop :=
  verifiedApplicableVersion ∧ (resolutionPassed ∧ certifiedCopyForwardedToMinister ∧ 30 ≤ daysElapsedAfterPublication)

/-- I-14, s. 426. -/
def joinRegionalSchoolBoard (verifiedApplicableVersion : Prop)
    (boardApplied governmentOrder regionalBoardRecommended ministerRecommended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardApplied ∧ governmentOrder ∧ regionalBoardRecommended ∧ ministerRecommended)

/-- I-14, s. 427. -/
def withdrawFromRegionalSchoolBoard (verifiedApplicableVersion : Prop)
    (governmentOrder ministerRecommended municipalCommissionRecommended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentOrder ∧ ministerRecommended ∧ municipalCommissionRecommended)

/-- I-14, s. 427.1. -/
def postWithdrawalExecutiveElection (verifiedApplicableVersion : Prop)
    (qualifyingWithdrawal appropriateCommissionersElect : Prop) (daysBeforeEffectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingWithdrawal → appropriateCommissionersElect ∧ 1 ≤ daysBeforeEffectiveDate ∧ daysBeforeEffectiveDate ≤ 15)

/-- I-14, s. 427.2. -/
def postWithdrawalParentsMeeting (verifiedApplicableVersion : Prop)
    (qualifyingWithdrawal secretaryGeneralConvenedEligibleDelegates : Prop) (daysBeforeEffectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingWithdrawal → secretaryGeneralConvenedEligibleDelegates ∧ 1 ≤ daysBeforeEffectiveDate ∧ daysBeforeEffectiveDate ≤ 15)

/-- I-14, s. 428. -/
def regionalBoardReorganizationNotice (verifiedApplicableVersion : Prop)
    (eachBoardPassedResolution gazetteNoticePublished : Prop) (daysAfterLastResolutionPublication daysAfterLastGazetteNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eachBoardPassedResolution ∧ gazetteNoticePublished ∧ 30 ≤ daysAfterLastResolutionPublication ∧ 15 ≤ daysAfterLastGazetteNotice)

/-- I-14, s. 428.1. -/
def preReorganizationExecutiveElection (verifiedApplicableVersion : Prop)
    (newBoardCommissionersElect : Prop) (daysBeforeEffectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (newBoardCommissionersElect ∧ 1 ≤ daysBeforeEffectiveDate ∧ daysBeforeEffectiveDate ≤ 30)

/-- I-14, s. 428.2. -/
def newRegionalParentsCommitteeElection (verifiedApplicableVersion : Prop)
    (coveredChairOrRepresentativeElection appliesSection474Adapted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredChairOrRepresentativeElection → appliesSection474Adapted)

/-- I-14, s. 429. -/
def regionalHeadOfficeResolution (verifiedApplicableVersion : Prop)
    (placeFixedByResolution copySentToMinisterAndMembers gazetteNoticePublished : Prop) : Prop :=
  verifiedApplicableVersion ∧ (placeFixedByResolution ∧ copySentToMinisterAndMembers ∧ gazetteNoticePublished)

/-- I-14, s. 430. -/
def regionalExecutiveCommissionerCount (verifiedApplicableVersion : Prop)
    (regionalCommissioners appointedVotingCommissioners : Nat) (ministerApprovedNineAfterPetition : Bool) : Prop :=
  verifiedApplicableVersion ∧ (appointedVotingCommissioners = (if ministerApprovedNineAfterPetition then 9 else if 25 < regionalCommissioners then 7 else 5))

/-- I-14, s. 431. -/
def regionalBoardRuleExtension (verifiedApplicableVersion : Prop)
    (concernsSchoolBoardStatusPowersDutiesOrObligations appliesWithNecessaryModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (concernsSchoolBoardStatusPowersDutiesOrObligations → appliesWithNecessaryModifications)

/-- I-14, s. 431.1. -/
def noonRegionalTransportCost (verifiedApplicableVersion : Prop)
    (organizedByRegionalBoard goesHomeForLunchAndReturnsForAfternoonClasses beneficiaryCharged : Prop) : Prop :=
  verifiedApplicableVersion ∧ (organizedByRegionalBoard ∧ goesHomeForLunchAndReturnsForAfternoonClasses ∧ beneficiaryCharged)

/-- I-14, s. 431.2. -/
def regionalTransportOwnOrRented (verifiedApplicableVersion : Prop)
    (boardUsesOwnOrRentedVehicles priorMinisterialAuthorization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardUsesOwnOrRentedVehicles → priorMinisterialAuthorization)

/-- I-14, s. 431.3. -/
def regionalTransportContractAward (verifiedApplicableVersion : Prop)
    (negotiated calledForPublicTenders : Prop) : Prop :=
  verifiedApplicableVersion ∧ (negotiated ∨ calledForPublicTenders)

/-- I-14, s. 431.4. -/
def regionalTransportContractValidity (verifiedApplicableVersion : Prop)
    (written conformsToRegulation : Prop) (ministerLimit : Option Nat) (termSchoolYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (written ∧ conformsToRegulation ∧ termSchoolYears ≤ ministerLimit.getD 3)

/-- I-14, s. 431.5. -/
def regionalTransportAdditionalRiders (verifiedApplicableVersion : Prop)
    (boardAuthorizedAdditionalRider : Prop) (spareSeats : Nat) : Prop :=
  verifiedApplicableVersion ∧ (boardAuthorizedAdditionalRider ∧ 0 < spareSeats)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions451To500
