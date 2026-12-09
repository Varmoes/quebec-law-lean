namespace QuebecLaw.MunicipalCourts.Establishment

inductive CommonCourtRoute where
  | localMunicipalities
  | extensionOfLocalCourt
  | oneRegionalCounty
  | severalRegionalCounties

inductive SuccessionCase where
  | local (coversOneParty : Prop)
  | commonAtLeastTwo (coversAtLeastTwo noNonPartyCovered : Prop)
  | commonNamesOnly (coversParties namesOnlyChange : Prop)

inductive ApprovalTarget where
  | agreement
  | bylaw
  deriving DecidableEq

/-- Section 1. Act applies to all local and regional county municipalities. -/
def municipalityWithinAct
    (localMunicipality regionalCountyMunicipality : Prop) : Prop :=
  localMunicipality ∨ regionalCountyMunicipality

/-- Section 2. Regional county municipality has local Municipal Code status for this Act only when otherwise provided. -/
def regionalCountyTreatedAsMunicipalCodeLocal
    (expressException : Prop) : Prop :=
  expressException

/-- Section 3. Council may establish local court whose jurisdiction is confined to its municipality. -/
def localCourtEstablishedByCouncil
    (localMunicipality councilAdoptsBylaw onlyMunicipalityTerritory : Prop) : Prop :=
  localMunicipality ∧ councilAdoptsBylaw ∧ onlyMunicipalityTerritory

/-- Section 4. By-law specifies addresses of sittings and court office. -/
def localCourtBylawAddressesSatisfied
    (sittingAddress officeAddress : Prop) : Prop :=
  sittingAddress ∧ officeAddress

/-- Section 5. Common-court establishment division covers multi-municipality territorial jurisdiction. -/
def commonCourtDivisionApplies
    (jurisdictionOverSeveralMunicipalities : Prop) : Prop :=
  jurisdictionOverSeveralMunicipalities

/-- Section 6. Four common-court establishment routes with territorial and delegation predicates. -/
def commonCourtEstablishmentRoute
    (route : CommonCourtRoute) (sameRegionalCountyOrUrbanCommunity delegated contiguousRegionalCounties : Prop) : Prop :=
  match route with
  | .localMunicipalities | .extensionOfLocalCourt => sameRegionalCountyOrUrbanCommunity
  | .oneRegionalCounty => delegated ∧ sameRegionalCountyOrUrbanCommunity
  | .severalRegionalCounties => delegated ∧ contiguousRegionalCounties

/-- Section 7. Local council may authorize a common-court agreement with another local municipality by by-law. -/
def commonCourtAgreementAuthorized
    (localCouncil adoptsAuthorizationBylaw otherLocalMunicipality : Prop) : Prop :=
  localCouncil ∧ adoptsAuthorizationBylaw ∧ otherLocalMunicipality

/-- Section 8. Extends local court through eligible local municipality or qualifying regional county route. -/
def existingLocalCourtExtensionAvailable
    (existingLocalCourt secondLocalHasNoCourtOrWillAbolishOrWithdraw regionalCountySubmittingForOwnPurposes includesFoundingMunicipality : Prop) : Prop :=
  existingLocalCourt ∧ (secondLocalHasNoCourtOrWillAbolishOrWithdraw ∨ (regionalCountySubmittingForOwnPurposes ∧ includesFoundingMunicipality))

/-- Section 9. Two or more local councils and the regional council may authorize delegation agreement. -/
def commonCourtDelegationAgreementAvailable
    (localMunicipalities : Nat) (eachLocalCouncilAndRegionalCountyCouncilAdoptAuthorization : Prop) : Prop :=
  2 ≤ localMunicipalities ∧ eachLocalCouncilAndRegionalCountyCouncilAdoptAuthorization

/-- Section 10. Regional intermunicipal agreement requires at least two eligible counties and no established court. -/
def multiCountyAgreementAvailable
    (regionalCounties : Nat) (allLackMunicipalCourt ordinaryOrExceptionalAuthoritySatisfied : Prop) : Prop :=
  2 ≤ regionalCounties ∧ allLackMunicipalCourt ∧ ordinaryOrExceptionalAuthoritySatisfied

/-- Section 11. Delegated county may submit its own territory for matters within its jurisdiction. -/
def delegatedCountyTerritorySubmissionAvailable
    (delegationUnder9 purposeWithinCountyJurisdiction : Prop) : Prop :=
  delegationUnder9 ∧ purposeWithinCountyJurisdiction

/-- Section 11.1. Local cross-boundary route for municipalities without available ordinary alternatives. -/
def localCrossBoundaryAgreementAvailable
    (adjacency eligibleCounterparty noLocalCourtRoute noSameRegionAgreementRoute noExistingAgreementRoute otherStatutoryRequirements : Prop) : Prop :=
  adjacency ∧ eligibleCounterparty ∧ noLocalCourtRoute ∧ noSameRegionAgreementRoute ∧ noExistingAgreementRoute ∧ otherStatutoryRequirements

/-- Section 12. Seven operative agreement contents, including location, finance, withdrawal and abolition allocation. -/
def commonCourtAgreementContentsSatisfied
    (objectDescribed chiefPlaceTerritoryAndAddresses sittingAddress financialApportionment financeRevisionPoints withdrawalConditions abolitionAssetLiabilityApportionment : Prop) : Prop :=
  objectDescribed ∧ chiefPlaceTerritoryAndAddresses ∧ sittingAddress ∧ financialApportionment ∧ financeRevisionPoints ∧ withdrawalConditions ∧ abolitionAssetLiabilityApportionment

/-- Section 13. Contributions cover intermunicipal capital expenditure and operations related to agreement. -/
def financialContributionCoversRequiredCosts
    (intermunicipalCapitalBeforeAndAfter operatingCostsOfObject : Prop) : Prop :=
  intermunicipalCapitalBeforeAndAfter ∧ operatingCostsOfObject

/-- Section 14. Agreement may create advisory committee composed of participating council members. -/
def advisoryCommitteeAuthorized
    (agreementProvides allFromParticipatingCouncils : Prop) : Prop :=
  agreementProvides ∧ allFromParticipatingCouncils

/-- Section 15. Agreement may permit joining under fixed or determinable conditions and joining by-law. -/
def municipalityMayJoinAgreement
    (admissionProvided conditionsOrMechanismSpecified joiningCouncilBylaw conditionsMet : Prop) : Prop :=
  admissionProvided ∧ conditionsOrMechanismSpecified ∧ joiningCouncilBylaw ∧ conditionsMet

/-- Section 16. Delegated regional county has powers necessary for agreement, including work and property in other municipality. -/
def delegatedPowerAvailable
    (localDelegatedToRegionalCounty necessaryToCarryOutAgreement : Prop) : Prop :=
  localDelegatedToRegionalCounty ∧ necessaryToCarryOutAgreement

/-- Section 17. Municipality may request designation in implementation dispute and must notify other party. -/
def conciliationDesignationRequired
    (implementationDispute municipalityRequests otherPartyNotified : Prop) : Prop :=
  implementationDispute ∧ municipalityRequests ∧ otherPartyNotified

/-- Section 18. Commission may decide equitably after failed conciliation, notice, hearing and report review. -/
def commissionDecisionAvailable
    (conciliationFailed requested otherPartyNotified municipalitiesHeard reportExamined : Prop) : Prop :=
  conciliationFailed ∧ requested ∧ otherPartyNotified ∧ municipalitiesHeard ∧ reportExamined

/-- Section 18.1. Municipal affairs minister notifies Justice Minister of both named triggers. -/
def amalgamationOrAnnexationNoticeRequired
    (receivedJointAmalgamationApplication receivedAnnexationBylaw : Prop) : Prop :=
  receivedJointAmalgamationApplication ∨ receivedAnnexationBylaw

/-- Section 18.2. Three qualifying court succession routes upon amalgamation order in force and single established court at filing. -/
def courtAutomaticallySucceeds
    (orderUnder108InForce onlyOneEstablishedAtFiling : Prop) (case : SuccessionCase) : Prop :=
  orderUnder108InForce ∧ onlyOneEstablishedAtFiling ∧
    match case with
    | .local coversOneParty => coversOneParty
    | .commonAtLeastTwo coversAtLeastTwo noNonPartyCovered => coversAtLeastTwo ∧ noNonPartyCovered
    | .commonNamesOnly coversParties namesOnlyChange => coversParties ∧ namesOnlyChange

/-- Section 18.3. Other amalgamations require court provisions, applicable extension agreement and sequencing of court order. -/
def amalgamationCourtOrderTimingSatisfied
    (outsideAutomaticRoute courtCoversPartyTerritory applicationAddressesCourt extensionProposed extensionAgreementAttached amalgamationOrderAlreadyMadeAndEffectiveForCorrespondingStep : Prop) : Prop :=
  (outsideAutomaticRoute ∧ courtCoversPartyTerritory) → (applicationAddressesCourt ∧ (extensionProposed → extensionAgreementAttached) ∧ amalgamationOrderAlreadyMadeAndEffectiveForCorrespondingStep)

/-- Section 19. Affirmative majority of local council members. -/
def localBylawMajoritySatisfied
    (affirmative councilMembers : Nat) : Prop :=
  affirmative ≤ councilMembers ∧ councilMembers < 2 * affirmative

/-- Section 20. Agreement alone goes through approval where by-law concerns making agreement. -/
def governmentApprovalTarget
    (bylawConcernsAgreement : Bool) (target : ApprovalTarget) : Prop :=
  target = (if bylawConcernsAgreement then .agreement else .bylaw)

/-- Section 21. Transmit certified instruments to Minister, notify municipal affairs and send join by-law to existing parties. -/
def submissionAndNoticeSatisfied
    (certifiedBylawSent agreementExists certifiedAgreementSent municipalAffairsNotified joinsAgreement existingPartiesSentCertifiedBylaw : Prop) : Prop :=
  certifiedBylawSent ∧ (agreementExists → certifiedAgreementSent) ∧ municipalAffairsNotified ∧ (joinsAgreement → existingPartiesSentCertifiedBylaw)

/-- Section 22. Minister can require relevant information or documents, and municipal personnel must comply. -/
def municipalOfficerMustProvideRequestedMaterial
    (ministerConsidersNecessary ministerRequiresFromCouncil : Prop) : Prop :=
  ministerConsidersNecessary ∧ ministerRequiresFromCouncil

/-- Section 23. Commencement at publication plus 15 days or later specified date. -/
def approvalCommencementDay
    (publicationDay : Nat) (laterDay : Option Nat) (effectiveDay : Nat) : Prop :=
  effectiveDay = max (publicationDay + 15) (laterDay.getD 0)

/-- Section 24. Simplified sitting location amendment by approved resolution, with unanimous municipal adoption for common-court address change. -/
def sittingPlaceResolutionRouteAvailable
    (soleSittingPlacePurpose municipalityResolution ministerApproval changesCommonCourtSittingAddress eachPartyAdopts : Prop) : Prop :=
  soleSittingPlacePurpose ∧ municipalityResolution ∧ ministerApproval ∧ (changesCommonCourtSittingAddress → eachPartyAdopts)

/-- Section 24.1. Municipal courts under chief municipal judge’s authority. -/
def chiefMunicipalJudgeAuthorityApplies
    (municipalCourt : Prop) : Prop :=
  municipalCourt

/-- Section 26. Local court chief-place is within founding municipality and common court uses designated agreement territory. -/
def chiefPlaceTerritorySatisfied
    (commonCourt inFoundingMunicipality inAgreementTerritory : Prop) : Prop :=
  (commonCourt ∧ inAgreementTerritory) ∨ (¬ commonCourt ∧ inFoundingMunicipality)

/-- Section 27. Municipal court has original jurisdiction over assigned matters and is a court of record. -/
def courtOriginalJurisdictionApplies
    (matterAssignedByLaw : Prop) : Prop :=
  matterAssignedByLaw

/-- Section 28. Municipal recovery and non-housing lease civil routes, with strict $30,000 lease threshold. -/
def civilMunicipalCourtJurisdiction
    (municipalRecoveryAction qualifyingLeaseAction housingImmovable : Prop) (amountCents : Nat) : Prop :=
  municipalRecoveryAction ∨ (qualifyingLeaseAction ∧ ¬ housingImmovable ∧ amountCents < 3000000)

/-- Section 29. Jurisdiction over penal proceedings under municipal instruments or governing Act. -/
def municipalPenalJurisdiction
    (offenceUnderCharterBylawResolutionOrOrder offenceUnderGoverningAct : Prop) : Prop :=
  offenceUnderCharterBylawResolutionOrOrder ∨ offenceUnderGoverningAct

/-- Section 30. Municipal judge must refer minor to Court of Québec judge when warranted by interest or requested. -/
def minorReferralRequired
    (interestWarrantsReferral minorRequestsReferral : Prop) : Prop :=
  interestWarrantsReferral ∨ minorRequestsReferral

/-- Section 30 preserves the listed exceptions to the ordinary restriction on
    another judge or justice of the peace taking cognizance. -/
def outsideJudgeRestricted (establishingInstrumentInForce municipalJudgeAppointed
    coveredMunicipalOffence statutoryYouthException municipalPeaceJusticePower
    municipalJudgeReferred : Prop) : Prop :=
  establishingInstrumentInForce ∧ municipalJudgeAppointed ∧ coveredMunicipalOffence ∧
    ¬ statutoryYouthException ∧ ¬ municipalPeaceJusticePower ∧ ¬ municipalJudgeReferred

/-- Section 31. Multi-district territory deemed in district of chief-place. -/
def chiefPlaceDistrictDeemingApplies
    (courtTerritorySpansDistricts : Prop) : Prop :=
  courtTerritorySpansDistricts

/-- Section 32. Municipal judges appointed and assigned under Courts of Justice Act. -/
def municipalJudicialAppointmentSatisfied
    (appointedAndAssignedUnderCourtsOfJusticeAct : Prop) : Prop :=
  appointedAndAssignedUnderCourtsOfJusticeAct

end QuebecLaw.MunicipalCourts.Establishment
