namespace QuebecLaw.PublicTransitAuthorities.Provisions286To344

/-- Applicability of the historical archived Act must be verified independently. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive DissolvedAuthority
  | montrealUrbanCommunity | quebecUrbanCommunity | outaouaisUrbanCommunity
  | laval | montrealSouthShore | quebecSouthShore | desForges | saguenay | sherbrooke
  deriving DecidableEq

def dissolvedAuthorities : List DissolvedAuthority :=
  [.montrealUrbanCommunity, .quebecUrbanCommunity, .outaouaisUrbanCommunity,
   .laval, .montrealSouthShore, .quebecSouthShore, .desForges, .saguenay, .sherbrooke]

/-- Section 245. All nine authorities in the dissolution list. -/
def formerAuthorityDissolved (context : ArchivedContext)
    (authority : DissolvedAuthority) : Prop :=
  context.applicableVersionVerified ∧
    (authority ∈ dissolvedAuthorities)

/-- Section 246. Succession when a qualifying authority shares all or part of the former jurisdiction. -/
def successorAcquiresRightsAndObligations (context : ArchivedContext)
    (newAuthorityUnderSection1 formerAuthorityDissolved sharesPartOfJurisdiction : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (newAuthorityUnderSection1 ∧ formerAuthorityDissolved ∧ sharesPartOfJurisdiction)

/-- Section 247. Substitution in pending matters without continuance of suit. -/
def successorSubstitutedInProceeding (context : ArchivedContext)
    (matterPending formerAuthorityPartyOrImpleaded qualifyingSuccessor : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (matterPending ∧ formerAuthorityPartyOrImpleaded ∧ qualifyingSuccessor)

/-- Section 248. Binding effect of acts for or by a former authority, following the French wording. -/
def formerActBindsSuccessor (context : ArchivedContext)
    (qualifyingSuccessor performedForOrByFormerAuthority : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSuccessor ∧ performedForOrByFormerAuthority)

/-- Section 249. Transfer of records and other documents. -/
def recordsTransferToSuccessor (context : ArchivedContext)
    (documentOfFormerAuthority qualifyingSuccessor : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (documentOfFormerAuthority ∧ qualifyingSuccessor)

/-- Section 250. Trigger for automatic employment transfer and preservation of employment benefits and seniority. -/
def employmentProtectionApplies (context : ArchivedContext)
    (employedByFormerAuthority qualifyingSuccessor : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (employedByFormerAuthority ∧ qualifyingSuccessor)

/-- Section 251. Successor bound by qualifying certification or collective agreement. -/
def successorBoundByLabourArrangement (context : ArchivedContext)
    (qualifyingSuccessor formerAuthorityDissolvedOnCommencement certificationOrCollectiveAgreement : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSuccessor ∧ formerAuthorityDissolvedOnCommencement ∧ certificationOrCollectiveAgreement)

/-- Section 252. Trigger for continued pension membership and successor participation. -/
def pensionMembershipContinues (context : ArchivedContext)
    (formerAuthorityEmployee previousPlanMember qualifyingSuccessor : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (formerAuthorityEmployee ∧ previousPlanMember ∧ qualifyingSuccessor)

/-- Section 253. Temporary right to use former name, acronym and symbol. -/
def mayUseFormerBrand (context : ArchivedContext)
    (withinThreeYearPeriod replacesDissolvedAuthority : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (withinThreeYearPeriod ∧ replacesDissolvedAuthority)

/-- Section 253.1. Funding consultation covers municipalities and designated main stakeholders. -/
def ministerMustConsultFundingParticipant (context : ArchivedContext)
    (municipalityFinancesQuebecPublicTransit mainStakeholderSelectedByMinister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (municipalityFinancesQuebecPublicTransit ∨ mainStakeholderSelectedByMinister)

/-- Section 254. Transition committee budget jurisdiction and fiscal-year limits. -/
def transitionCommitteeBudgetJurisdiction (context : ArchivedContext)
    (pledgesCoveredCommunityOrMunicipalCredit supplementaryBudget : Prop) (year : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (pledgesCoveredCommunityOrMunicipalCredit ∧ (year = 2002 ∨ (year = 2001 ∧ supplementaryBudget)))

/-- Section 255. Approved or authorized budget deemed the 2002 budget. -/
def approvedBudgetDeemed2002Budget (context : ArchivedContext)
    (section254Budget approvedOrAuthorized : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section254Budget ∧ approvedOrAuthorized)

/-- Section 256. Deeming of 2001-adopted budgets for the four statutory transitions. -/
def other2001BudgetDeemed2002Budget (context : ArchivedContext)
    (adoptedIn2001 forOneOfFourSpecifiedAuthorities : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (adoptedIn2001 ∧ forOneOfFourSpecifiedAuthorities)

/-- Section 257. Continuity of 2001 fares and rates. -/
def successorDeemedToSetFare (context : ArchivedContext)
    (fareOrRateMadeIn2001 byDissolvedAuthority qualifyingSuccessor : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (fareOrRateMadeIn2001 ∧ byDissolvedAuthority ∧ qualifyingSuccessor)

/-- Section 258. Authority of elected persons to make board and officer designations in 2001. -/
def firstBoardDesignationWindow (context : ArchivedContext)
    (electedAtRelevantStatutoryElection actsDuring2001 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (electedAtRelevantStatutoryElection ∧ actsDuring2001)

/-- Section 259. Operating-cost ceiling applies in covered former territory while contract in force, subject to added service. -/
def formerTerritoryChargeLimitedToOperatingCost (context : ArchivedContext)
    (successorToMunicipalBusContract immovableInFormerTerritory contractEffective additionalService : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (successorToMunicipalBusContract ∧ immovableInFormerTerritory ∧ contractEffective ∧ ¬ additionalService)

/-- Section 259.1. Continued remunerated transport within Sherbrooke authority territory without further authorization. -/
def carrierMayContinueUnderContract (context : ArchivedContext)
    (partyToSaintElieDOrfordPublicBusContract withinSherbrookeAuthorityTerritory compliesWithContract beforeContractEnd : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (partyToSaintElieDOrfordPublicBusContract ∧ withinSherbrookeAuthorityTerritory ∧ compliesWithContract ∧ beforeContractEnd)

/-- Section 260. Four cross-referenced sections apply to the statutory transit authority group as applicable. -/
def listedRulesApplyWithAdaptations (context : ArchivedContext)
    (oneOfThreeStatutoryAuthorities relevantToCase : Prop) (sectionNumber : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (oneOfThreeStatutoryAuthorities ∧ relevantToCase ∧ sectionNumber ∈ ([86, 160, 167, 175] : List Nat))

/-- Section 261. Payment and residency conditions for reimbursement application. -/
def contributionRefundApplicationRequirements (context : ArchivedContext)
    (governmentOrderCovers claimProvesPayment residentInCoveredMunicipalityWhenPaid residentInCoveredMunicipalityWhenApplying : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (governmentOrderCovers ∧ claimProvesPayment ∧ residentInCoveredMunicipalityWhenPaid ∧ residentInCoveredMunicipalityWhenApplying)

/-- Section 262. Minister of Transport has residual responsibility subject to Municipal Affairs exceptions. -/
def ministerOfTransportHasResidualResponsibility (context : ArchivedContext)
    (withinMunicipalAffairsExceptions : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (¬ withinMunicipalAffairsExceptions)

end QuebecLaw.PublicTransitAuthorities.Provisions286To344
