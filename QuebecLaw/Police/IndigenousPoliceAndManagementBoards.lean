namespace QuebecLaw.Police

/-- P-13.1, s. 90. -/
def indigenousPoliceForceAgreementQualifies
    (oneOrMoreIndigenousCommunities eachRepresentedByBandCouncil
      agreementWithGovernment determinesTerritoryAndEstablishesOrMaintainsForce : Bool) : Bool :=
  oneOrMoreIndigenousCommunities && eachRepresentedByBandCouncil && agreementWithGovernment &&
    determinesTerritoryAndEstablishesOrMaintainsForce

def indigenousPoliceForceRecognizedDuringAgreement
    (establishedOrMaintainedUnderQualifyingAgreement agreementInForce : Bool) : Bool :=
  establishedOrMaintainedUnderQualifyingAgreement && agreementInForce

/-- P-13.1, s. 91. Hiring standards and ethics tribunal designations are optional,
with distinct effects when included. -/
structure IndigenousPoliceForceAgreementContents where
  employmentStatus : Bool
  swearingIn : Bool
  administrativeIndependence : Bool
  civilLiability : Bool
  internalDiscipline : Bool
  accountability : Bool

def IndigenousPoliceForceAgreementContents.requiredContentsMet
    (c : IndigenousPoliceForceAgreementContents) : Bool :=
  c.employmentStatus && c.swearingIn && c.administrativeIndependence && c.civilLiability &&
    c.internalDiscipline && c.accountability

def indigenousPoliceHiringStandardPrevails
    (agreementProvidesHiringStandard incompatibleActOrRegulationStandard : Bool) : Bool :=
  agreementProvidesHiringStandard && incompatibleActOrRegulationStandard

def indigenousPoliceEthicsTribunalAppointmentProvisionBindsTribunal
    (agreementContainsApplicableAppointmentProvision : Bool) : Bool :=
  agreementContainsApplicableAppointmentProvision

inductive IndigenousPoliceAgreementTablingClock where
  | signatureWhileAssemblySitting (daysAfterSignature : Nat)
  | resumptionWhenAssemblyNotSitting (daysAfterResumption : Nat)

/-- P-13.1, s. 92. -/
def indigenousPoliceAgreementTablingTimely : IndigenousPoliceAgreementTablingClock → Bool
  | .signatureWhileAssemblySitting days | .resumptionWhenAssemblyNotSitting days => days ≤ 15

/-- P-13.1, s. 93. Statutory offences are within province-wide jurisdiction.
The by-law route is limited to the territory in which the force is established. -/
def indigenousPoliceForceHasOffenceJurisdiction
    (recognizedIndigenousPoliceForce statutoryOffenceInQuebec
      byLawOffenceInForceEstablishmentTerritory : Bool) : Bool :=
  recognizedIndigenousPoliceForce &&
    (statutoryOffenceInQuebec || byLawOffenceInForceEstablishmentTerritory)

inductive IndigenousBoardPriorNoticeRecipient where
  | minister | government
  deriving DecidableEq, Repr

/-- P-13.1, s. 93.1. The archived French addresses advance notice to the Minister;
the archived English addresses it to the Government. -/
def indigenousBoardFormationNoticeRecipientMatches
    (recipient requiredUnderSelectedOfficialWording : IndigenousBoardPriorNoticeRecipient) :
    Bool :=
  recipient == requiredUnderSelectedOfficialWording

def indigenousBoardFormationAgreementQualifies
    (multipleIndigenousCommunities eachRepresentedByBandCouncil
      agreementRequestsGovernmentBoardForJointPoliceForce priorNoticeSentToRequiredRecipient :
      Bool) : Bool :=
  multipleIndigenousCommunities && eachRepresentedByBandCouncil &&
    agreementRequestsGovernmentBoardForJointPoliceForce && priorNoticeSentToRequiredRecipient

/-- P-13.1, s. 93.2. These are the enumerated agreement particulars. -/
structure IndigenousPoliceBoardAgreementParticulars where
  name : Bool
  headOffice : Bool
  directorCompositionAppointmentsChairAndTerms : Bool
  allocationOfDirectorVotes : Bool
  operationalRules : Bool
  apportionmentOfCommunityContributions : Bool
  disputeResolution : Bool
  termRenewalAndCancellation : Bool
  assetsLiabilitiesAndPersonnelOnModificationOrDissolution : Bool

def IndigenousPoliceBoardAgreementParticulars.complete
    (p : IndigenousPoliceBoardAgreementParticulars) : Bool :=
  p.name && p.headOffice && p.directorCompositionAppointmentsChairAndTerms &&
    p.allocationOfDirectorVotes && p.operationalRules && p.apportionmentOfCommunityContributions &&
    p.disputeResolution && p.termRenewalAndCancellation &&
    p.assetsLiabilitiesAndPersonnelOnModificationOrDissolution

/-- P-13.1, s. 93.3. -/
def indigenousPoliceBoardAgreementSubmissionCompliant
    (agreementAndAuthorizingResolutionsSentToMinister territoryAgreed
      applicableAgreementChangesAgreed : Bool) : Bool :=
  agreementAndAuthorizingResolutionsSentToMinister && territoryAgreed &&
    applicableAgreementChangesAgreed

def ministerMayRequestIndigenousPoliceBoardAgreementMaterial
    (ministerConsidersInformationOrDocumentNecessaryForAnalysis : Bool) : Bool :=
  ministerConsidersInformationOrDocumentNecessaryForAnalysis

/-- P-13.1, ss. 93.4–93.5. -/
def indigenousPoliceBoardEstablishmentOrderCompliant
    (madeByGovernment agreementAppended orderConformsToAppendedAgreement : Bool) : Bool :=
  madeByGovernment && agreementAppended && orderConformsToAppendedAgreement

def indigenousPoliceBoardAgreementModificationRequirementsMet
    (communitiesAgree priorNoticeToMinister adaptedSection93_3Followed : Bool) : Bool :=
  communitiesAgree && priorNoticeToMinister && adaptedSection93_3Followed

def governmentMayAmendIndigenousPoliceBoardEstablishmentOrder
    (section93_1AgreementModified : Bool) : Bool :=
  section93_1AgreementModified

/-- P-13.1, s. 93.6. Dissolution requires an order and any one statutory ground. -/
def indigenousPoliceBoardDissolutionOrderAuthorized
    (allParticipatingCommunitiesRequested agreementEndedUnderApplicableWording
      governmentConsidersDissolutionNecessaryInPublicInterest : Bool) : Bool :=
  allParticipatingCommunitiesRequested || agreementEndedUnderApplicableWording ||
    governmentConsidersDissolutionNecessaryInPublicInterest

/-- P-13.1, ss. 93.7–93.9. -/
def indigenousPoliceManagementBoardIsLegalPerson : Bool := true

def indigenousPoliceManagementBoardCompositionCompliant
    (managementBoardComposedOfDirectors allDirectorsFromBandCouncilsWithinJurisdiction : Bool) :
    Bool :=
  managementBoardComposedOfDirectors && allDirectorsFromBandCouncilsWithinJurisdiction

def indigenousPoliceBoardDirectorMeetingsMustBePublic : Bool := true

/-- P-13.1, ss. 93.10–93.11. Quorum counts members; a vote uses the applicable
agreement's vote allocation and denominator. -/
def indigenousPoliceBoardQuorum (membersPresent totalMembers : Nat) : Bool :=
  (membersPresent ≤ totalMembers) && (totalMembers < 2 * membersPresent)

def indigenousPoliceBoardDecisionHasMajority (votesFor applicableVoteTotal : Nat) : Bool :=
  (votesFor ≤ applicableVoteTotal) && (applicableVoteTotal < 2 * votesFor)

inductive IndigenousBoardReelectionTiming where
  | frenchElectionPrecedesTermExpiry | englishElectionHeldAfterTermExpiry
  deriving DecidableEq, Repr

/-- P-13.1, s. 93.12. Each version requires re-election but describes a different
ordering between the election and the expiry of the existing term. -/
def indigenousPoliceBoardReelectionPreservesOffice
    (wording : IndigenousBoardReelectionTiming)
    (termExpired reelectedInElectionPrecedingExpiry reelectedInElectionAfterExpiry : Bool) : Bool :=
  termExpired &&
    match wording with
    | .frenchElectionPrecedesTermExpiry => reelectedInElectionPrecedingExpiry
    | .englishElectionHeldAfterTermExpiry => reelectedInElectionAfterExpiry

def indigenousPoliceBoardDirectorCeasesOffice
    (lostQualifyingBandCouncilMembership applicableReelectionException : Bool) : Bool :=
  lostQualifyingBandCouncilMembership && !applicableReelectionException

/-- P-13.1, ss. 93.13–93.14. -/
def indigenousPoliceBoardMayAppointEmployee
    (directorsConsiderAppointmentAdvisable employeeUsefulForOperations : Bool) : Bool :=
  directorsConsiderAppointmentAdvisable && employeeUsefulForOperations

def indigenousPoliceBoardDirectorsMayMakeInternalBylaws : Bool := true

/-- P-13.1, s. 93.15. An agreement can establish or maintain a force within
the board's jurisdiction; the adapted ss. 91–93 apply to this route. -/
def indigenousPoliceBoardForceAgreementQualifies
    (boardEstablishedUnder93_4 agreementWithGovernment
      forceEstablishedOrMaintainedWithinBoardJurisdiction : Bool) : Bool :=
  boardEstablishedUnder93_4 && agreementWithGovernment &&
    forceEstablishedOrMaintainedWithinBoardJurisdiction

def adaptedIndigenousPoliceAgreementProvisionApplies
    (agreementUnder93_15 : Bool) (sectionNumber : Nat) : Bool :=
  agreementUnder93_15 && ([91, 92, 93].contains sectionNumber)

end QuebecLaw.Police
