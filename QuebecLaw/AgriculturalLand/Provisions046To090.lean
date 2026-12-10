namespace QuebecLaw.AgriculturalLand.Provisions046To090

/-- Section 21.1. Interested-person contest within thirty days of notification. -/
def CommissionDecisionContestTimely
    (interestedPerson coveredDecisionOrOrder : Prop) (daysAfterNotification : Nat) : Prop :=
  interestedPerson ∧ coveredDecisionOrOrder ∧ daysAfterNotification ≤ 30

/-- Section 21.2. Different suspension rules for decisions and orders. -/
def ContestationSuspendsExecution
    (contestFiled orderRatherThanDecision restorationConclusion provisionalExecutionAllowed : Prop) : Prop :=
  contestFiled ∧ ((orderRatherThanDecision ∧ restorationConclusion) ∨ (¬ orderRatherThanDecision ∧ ¬ provisionalExecutionAllowed))

/-- Section 21.3. Automatic suspension of duplicate relief applications pending Tribunal decision. -/
def FurtherApplicationSuspended
    (decisionContested sameConclusions tribunalDecisionMade : Prop) : Prop :=
  decisionContested ∧ sameConclusions ∧ ¬ tribunalDecisionMade

/-- Section 21.4. Significant error gate on Tribunal reevaluation. -/
def TribunalMayReevaluateCommissionAssessment
    (significantErrorOfLawOrFact : Prop) : Prop :=
  significantErrorOfLawOrFact

/-- Section 21.5. Copies to parties, interested persons and local and regional authorities. -/
def TribunalDecisionDistributionSatisfied
    (sentToPartiesAndInterestedPersons sentToLocalMunicipalityAndRCM : Prop) : Prop :=
  sentToPartiesAndInterestedPersons ∧ sentToLocalMunicipalityAndRCM

/-- Section 22. Decree power over Québec territory. -/
def GovernmentMayDesignateAgriculturalRegion
    (territoryInQuebec designationByDecree : Prop) : Prop :=
  territoryInQuebec ∧ designationByDecree

/-- Section 23. Publication channels and notice contents. -/
def AgriculturalDesignationNoticeSatisfied
    (publishedInGazette publishedInRegionalNewspaper containsObjectEffectDateAndMunicipalList : Prop) : Prop :=
  publishedInGazette ∧ publishedInRegionalNewspaper ∧ containsObjectEffectDateAndMunicipalList

/-- Section 24. Certified filing, registry transmission, municipal transmission and public posting. -/
def DesignationDocumentDistributionSatisfied
    (twoCertifiedCopiesFiledWithCommission certifiedCopySentToLandRegistry certifiedCopiesSentToAffectedMunicipalities noticeAndPlanPosted : Prop) : Prop :=
  twoCertifiedCopiesFiledWithCommission ∧ certifiedCopySentToLandRegistry ∧ certifiedCopiesSentToAffectedMunicipalities ∧ noticeAndPlanPosted

/-- Section 25. Schedule A designation effect since November 9, 1978. -/
def ScheduleADesignationApplies
    (municipalityListedInScheduleA : Prop) (date : Nat) : Prop :=
  municipalityListedInScheduleA ∧ 19781109 ≤ date

/-- Section 26. Authorization requirement for non-agricultural use subject to regulation exception. -/
def NonAgriculturalUseProhibited
    (inDesignatedAgriculturalRegion nonAgriculturalUse regulationException commissionAuthorized : Prop) : Prop :=
  inDesignatedAgriculturalRegion ∧ nonAgriculturalUse ∧ ¬ regulationException ∧ ¬ commissionAuthorized

/-- Section 27. Non-maple-syrup use of sugar bush requires authorization. -/
def NonMapleSugarBushUseProhibited
    (sugarBushInDesignatedArea useOtherThanMapleSyrupProduction commissionAuthorized : Prop) : Prop :=
  sugarBushInDesignatedArea ∧ useOtherThanMapleSyrupProduction ∧ ¬ commissionAuthorized

/-- Section 28. Subdivision prohibition subject to regulatory and residual-part exceptions. -/
def AgriculturalSubdivisionProhibited
    (inDesignatedArea subdivision regulationException residualPartException commissionAuthorized : Prop) : Prop :=
  inDesignatedArea ∧ subdivision ∧ ¬ regulationException ∧ ¬ residualPartException ∧ ¬ commissionAuthorized

/-- Section 29. Alienation prohibition where right on contiguous lot is retained, subject to authorization and exceptions. -/
def AgriculturalAlienationProhibited
    (inDesignatedArea alienatesLot retainsRightOnContiguousLot regulationException commissionAuthorized : Prop) : Prop :=
  inDesignatedArea ∧ alienatesLot ∧ retainsRightOnContiguousLot ∧ ¬ regulationException ∧ ¬ commissionAuthorized

/-- Section 29.2. Alienated and contiguous residual areas each at least one hundred hectares. -/
def AdequateAreaAlienationExceptionApplies
    (residualAreaContiguousOrDeemedContiguous : Prop) (alienatedAreaHectares residualAreaHectares : Nat) : Prop :=
  residualAreaContiguousOrDeemedContiguous ∧ 100 ≤ alienatedAreaHectares ∧ 100 ≤ residualAreaHectares

/-- Section 30. Annulment for enumerated transactions unless later authorized. -/
def ContraveningLandTransactionMayBeAnnulled
    (coveredContravention subsequentCommissionAuthorization : Prop) : Prop :=
  coveredContravention ∧ ¬ subsequentCommissionAuthorization

/-- Section 31. Historical filing and construction cutoffs and one-residence limit. -/
def HistoricalResidenceRouteAvailable
    (qualifyingOwnerTitlePredatesDecree qualifyingLotOrGroup oneResidence areaWithinHalfHectare : Prop) (statementDate constructionDate : Nat) : Prop :=
  qualifyingOwnerTitlePredatesDecree ∧ qualifyingLotOrGroup ∧ oneResidence ∧ areaWithinHalfHectare ∧ statementDate < 19870701 ∧ constructionDate < 19880701

/-- Section 31.1. Contiguous-area floor with capped residential footprint and prior filing. -/
def LargeAgriculturalLotResidenceRouteAvailable
    (applicantOwnsQualifyingVacantLots notSubjectToChapterVII oneResidence areaWithinHalfHectare priorStatementTitleAndPlanFiled : Prop) (contiguousAreaHectares : Nat) : Prop :=
  applicantOwnsQualifyingVacantLots ∧ notSubjectToChapterVII ∧ oneResidence ∧ areaWithinHalfHectare ∧ priorStatementTitleAndPlanFiled ∧ 100 ≤ contiguousAreaHectares

/-- Section 32. Prior declaration requirement for applicable permit application without authorization. -/
def UnauthorizedBuildingPermitDeclarationRequired
    (coveredRegulatoryCase permitApplicationForAgriculturalZoneLot commissionAuthorizationHeld : Prop) : Prop :=
  coveredRegulatoryCase ∧ permitApplicationForAgriculturalZoneLot ∧ ¬ commissionAuthorizationHeld

/-- Section 32.1. Declaration trigger for covered transactions involving recognized land rights. -/
def ChapterVIILandTransactionDeclarationRequired
    (regulatedCase qualifyingSubdivisionAlienationOrRetention chapterVIIRightRecognized : Prop) : Prop :=
  regulatedCase ∧ qualifyingSubdivisionAlienationOrRetention ∧ chapterVIIRightRecognized

/-- Section 34. Minister must prepare provisional plan for covered municipal territory. -/
def ProvisionalReservedAreaPlanRequired
    (localMunicipalTerritoryInDesignatedRegion : Prop) : Prop :=
  localMunicipalTerritoryInDesignatedRegion

/-- Section 35. Filing, municipal copies and Gazette notice. -/
def ProvisionalPlanDistributionSatisfied
    (planAndApplicableDescriptionFiledWithCommission twoCopiesSentToMunicipalities gazetteNoticePublished : Prop) : Prop :=
  planAndApplicableDescriptionFiledWithCommission ∧ twoCopiesSentToMunicipalities ∧ gazetteNoticePublished

/-- Section 36. Ministerial provisional-plan amendment via additional filings. -/
def ProvisionalPlanAmendmentFilingSatisfied
    (additionalPlanAndDescriptionFiled coveredReservedAreaModified : Prop) : Prop :=
  additionalPlanAndDescriptionFiled ∧ coveredReservedAreaModified

/-- Section 37. Tabling with National Assembly for Schedule A region. -/
def ScheduleAProvisionalPlanTabled
    (identifiedSessionalPapersTabled relatedTechnicalDescriptionIncluded : Prop) : Prop :=
  identifiedSessionalPapersTabled ∧ relatedTechnicalDescriptionIncluded

/-- Section 38. Post-December 22, 1978 transmission has legal effect of §35 filing. -/
def TabledProvisionalPlanTransmissionHasFilingEffect
    (tabledUnder37 transmittedToCommission : Prop) (date : Nat) : Prop :=
  tabledUnder37 ∧ transmittedToCommission ∧ 19781222 < date

/-- Section 39. After filing enumerated rules apply only to lots in reserved area. -/
def ListedRulesLimitedToReservedArea
    (provisionalPlanFiled sectionListedIn39 : Prop) : Prop :=
  provisionalPlanFiled ∧ sectionListedIn39

/-- Section 40. Individual farmer’s residence route in reserved area. -/
def FarmerResidenceReservedAreaRouteAvailable
    (inReservedArea farmIsPrincipalOccupation farmerOwnsLot andFarmsLot eligibleResident : Prop) : Prop :=
  inReservedArea ∧ farmIsPrincipalOccupation ∧ farmerOwnsLot ∧ andFarmsLot ∧ eligibleResident

/-- Section 41. Public-service use permissive for eligible actor and purpose. -/
def PublicServiceReservedAreaUseAuthorized
    (eligiblePublicActor reservedAreaLot regulatedMunicipalOrPublicServicePurpose : Prop) : Prop :=
  eligiblePublicActor ∧ reservedAreaLot ∧ regulatedMunicipalOrPublicServicePurpose

/-- Section 42. Provisional plan applies until municipal agricultural zone decree takes effect. -/
def ProvisionalPlanStillEffective
    (provisionalPlanApplies agriculturalZoneDecreeInForce : Prop) : Prop :=
  provisionalPlanApplies ∧ ¬ agriculturalZoneDecreeInForce

/-- Section 47. Municipal agreement due within 180 days after notice. -/
def AgriculturalZoneAgreementDutySatisfied
    (commissionNoticeSent agreementReached : Prop) (daysAfterNotice : Nat) : Prop :=
  commissionNoticeSent → agreementReached ∧ daysAfterNotice ≤ 180

/-- Section 48. Commission prepares plan on agreement or failure thereof, with branch-specific duties. -/
def AgriculturalZonePlanPreparationSatisfied
    (agreementReached planPrepared memorandumPrepared submissionsConsidered : Prop) : Prop :=
  planPrepared ∧ (agreementReached → memorandumPrepared) ∧ (¬ agreementReached → submissionsConsidered)

/-- Section 49. Agricultural zone description and technical boundaries. -/
def AgriculturalZonePlanContentsSatisfied
    (zoneDescribed technicalBoundaryDescriptionIncluded : Prop) : Prop :=
  zoneDescribed ∧ technicalBoundaryDescriptionIncluded

end QuebecLaw.AgriculturalLand.Provisions046To090
