namespace QuebecLaw.Securities.MarketIntegrityAndDesignatedOrganizations

def courseOfActionAvailable172 (recognizedUnder169 neededForProperOperation
    neededForPublicProtection : Bool) : Bool :=
  recognizedUnder169 && (neededForProperOperation || neededForPublicProtection)

def creditRatingDesignationAvailable186_1 (creditRatingOrganization regulatoryCriteriaAndConditions :
    Bool) : Bool :=
  creditRatingOrganization && regulatoryCriteriaAndConditions

inductive CreditRatingRequirement186_2 where
  | conductCode
  | ratingProhibition
  | conflictProcedure
  | records
  | disclosures
  | complianceOfficer

def creditRatingRequirementApplies186_2 (_ : CreditRatingRequirement186_2)
    (designated prescribed : Bool) : Bool :=
  designated && prescribed

def benchmarkDesignationAvailable186_2_0_1 (benchmarkAndItsAdministrator
    regulatoryCriteriaAndConditions : Bool) : Bool :=
  benchmarkAndItsAdministrator && regulatoryCriteriaAndConditions

def contributorRequirementsAvailable186_2_0_1 (requirementsPrescribedByRegulation
    suppliesDataForDesignatedBenchmark : Bool) : Bool :=
  requirementsPrescribedByRegulation && suppliesDataForDesignatedBenchmark

def section318AppliesToAdministrator186_2_0_1 (decisionConcernsBenchmarkDesignation : Bool) :
    Bool :=
  decisionConcernsBenchmarkDesignation

inductive BenchmarkRequirement186_2_1 where
  | governanceAndConflicts
  | contributorConductCode
  | benchmarkIntegrity
  | restrictionsOnProvisionOrAdministration
  | records
  | disclosures
  | methodology
  | activityControlFramework

def benchmarkRequirementApplies186_2_1 (_ : BenchmarkRequirement186_2_1)
    (designatedAdministrator prescribed : Bool) : Bool :=
  designatedAdministrator && prescribed

def inspectionAvailable186_3 (designatedRatingOrganizationOrBenchmarkAdministrator
    verifiesLegalCompliance : Bool) : Bool :=
  designatedRatingOrganizationOrBenchmarkAdministrator && verifiesLegalCompliance

def prohibitedMeritsRepresentation186_4 (designatedEntityOrAgent
    oralOrWrittenRepresentationOfAuthorityMeritsApproval : Bool) : Bool :=
  designatedEntityOrAgent && oralOrWrittenRepresentationOfAuthorityMeritsApproval

def regulationBar186_5 (regulatesRatingContent regulatesDesignatedRatingOrganizationMethodology :
    Bool) : Bool :=
  regulatesRatingContent || regulatesDesignatedRatingOrganizationMethodology

def changesMayBeImposed186_6 (designatedRatingOrganizationOrBenchmarkAdministrator
    authorityConsidersNecessaryToProtectPublic : Bool) : Bool :=
  designatedRatingOrganizationOrBenchmarkAdministrator && authorityConsidersNecessaryToProtectPublic

structure InsiderTradeFacts187 where
  coveredPersonWithPrivilegedInformation : Bool
  tradesIssuerSecurity : Bool
  changesEconomicInterestInRelatedInstrument : Bool
  provedJustifiedBeliefPublicOrCounterpartyKnowledge : Bool
  counterpartyReportingIssuer : Bool
  tradeNecessaryInIssuersBusiness : Bool
  provedQualifyingPreKnowledgeWrittenPlan : Bool
  provedRequiredUnderPreKnowledgeWrittenContract : Bool

def prohibitedTrade187 (f : InsiderTradeFacts187) : Bool :=
  f.coveredPersonWithPrivilegedInformation &&
    (f.tradesIssuerSecurity || f.changesEconomicInterestInRelatedInstrument) &&
    !((f.provedJustifiedBeliefPublicOrCounterpartyKnowledge &&
      !(f.tradesIssuerSecurity && f.counterpartyReportingIssuer && !f.tradeNecessaryInIssuersBusiness)) ||
      f.provedQualifyingPreKnowledgeWrittenPlan || f.provedRequiredUnderPreKnowledgeWrittenContract)

def prohibitedDisclosureOrRecommendation188 (coveredPersonWithPrivilegedInformation
    disclosesOrRecommendsTrading justifiedBeliefKnownToPublicOrCounterparty
    requiredBusinessDisclosure withoutGroundToBelieveContraryUseOrDisclosure : Bool) : Bool :=
  coveredPersonWithPrivilegedInformation && disclosesOrRecommendsTrading &&
    !(justifiedBeliefKnownToPublicOrCounterparty ||
      (requiredBusinessDisclosure && withoutGroundToBelieveContraryUseOrDisclosure))

inductive ExtendedRole189 where
  | titleIIIOfficerOrDirector
  | affiliate
  | coveredFundManagerAdviserInvestorOrInsider
  | recipientThroughWorkOrRelations
  | knownDisclosureByCoveredPerson
  | knowinglyHasPrivilegedInformation
  | statutoryAssociate
  | otherPersonWithPrivilegedInformation (issuerSubjectToCanadianSecuritiesLaw
      personSubjectToCanadianSecuritiesLaw : Bool)
  | other

inductive ArchiveEdition where
  | french
  | english

def extendedRoleCovered189 (edition : ArchiveEdition) : ExtendedRole189 → Bool
  | .other => false
  | .otherPersonWithPrivilegedInformation issuerSubject personSubject =>
    match edition with
    | .french => issuerSubject
    | .english => personSubject
  | _ => true

def otherUseProhibited189_1 (prohibitedUnder187Or189 usesPrivilegedInformation
    justifiedBeliefGenerallyPublic : Bool) : Bool :=
  prohibitedUnder187Or189 && usesPrivilegedInformation && !justifiedBeliefGenerallyPublic

def personalUseProhibited190 (knowsCoveredFundOrPortfolioProgram usesForOwnBenefit
    tradesIssuerSecuritiesIncludedInProgram : Bool) : Bool :=
  knowsCoveredFundOrPortfolioProgram && usesForOwnBenefit && tradesIssuerSecuritiesIncludedInProgram

def deemedKnowledge191 (portfolioManagingAdviser qualifyingRelatedPerson participatesInDecisionsOrAdvice
    learnedBeforeImplementation : Bool) : Bool :=
  portfolioManagingAdviser ||
    (qualifyingRelatedPerson && (participatesInDecisionsOrAdvice || learnedBeforeImplementation))

inductive MaterialOrderAction where
  | trade
  | recommend
  | disclose

structure MaterialOrderFacts191_1 where
  knowsMaterialOrderInformation : Bool
  justifiedBeliefOtherPartyAlreadyKnew : Bool
  necessaryBusinessDisclosureWithoutGroundToBelieveContraryUse : Bool
  preKnowledgeWrittenAutomaticPlan : Bool
  preKnowledgeWrittenObligation : Bool
  agentUnderSpecificUnsolicitedOrPreKnowledgeSolicitedInstructions : Bool

def prohibitedMaterialOrderConduct191_1 (action : MaterialOrderAction)
    (f : MaterialOrderFacts191_1) : Bool :=
  f.knowsMaterialOrderInformation && !f.justifiedBeliefOtherPartyAlreadyKnew &&
    match action with
    | .disclose => !f.necessaryBusinessDisclosureWithoutGroundToBelieveContraryUse
    | .trade => !(f.preKnowledgeWrittenAutomaticPlan || f.preKnowledgeWrittenObligation ||
        f.agentUnderSpecificUnsolicitedOrPreKnowledgeSolicitedInstructions)
    | .recommend => true

def prohibitedAuthorityEndorsement192 (representsApprovalOfSecurityOrRegistrantAttributes :
    Bool) : Bool :=
  representsApprovalOfSecurityOrRegistrantAttributes

def prohibitedRegistrationRepresentation192_1 (claimsRegistration actuallyRegistered
    specifiesRegistrationCategory : Bool) : Bool :=
  claimsRegistration && (!actuallyRegistered || !specifiesRegistrationCategory)

def prohibitedExcessTransactions193 (dealerOrAdviser multipliesClientTransactions
    solePurposeIncreasingRemuneration : Bool) : Bool :=
  dealerOrAdviser && multipliesClientTransactions && solePurposeIncreasingRemuneration

def prohibitedShortSale194 (sellsSecurityShort executingDealerPreviouslyNotified : Bool) : Bool :=
  sellsSecurityShort && !executingDealerPreviouslyNotified

inductive ComplianceOffence195 where
  | contravenesAuthorityOrTribunalDecision
  | breachesAuthorityOrTribunalUndertaking
  | lateRequiredInformationOrDocument
  | investigationSummonsOrProductionFailure
  | attemptsInterferenceWithInspectionOrInvestigation
  | providesFalseMaterialOrAccessToAuthority
  | other
  deriving DecidableEq

def listedOffence195 (conduct : ComplianceOffence195) : Bool :=
  conduct != .other

def representativeEmploymentOffence195_1 (registeredDealerOrAdviser employsRepresentative
    representativeRegisteredForThisDealerOrAdviser : Bool) : Bool :=
  registeredDealerOrAdviser && employsRepresentative &&
    !representativeRegisteredForThisDealerOrAdviser

def marketManipulationOffence195_2 (influencesOrAttemptsToInfluenceMarketPriceOrValue
    byUnfairImproperOrFraudulentPractices : Bool) : Bool :=
  influencesOrAttemptsToInfluenceMarketPriceOrValue && byUnfairImproperOrFraudulentPractices

inductive DisclosureDocument196 where
  | prospectusOrPrescribedOfferingMemorandum
  | incorporatedInSimplifiedProspectus
  | specialSection64Disclosure
  | issuerDisclosureUnder73Or74
  | takeoverOrIssuerBidCircular
  | other
  deriving DecidableEq

def misrepresentationOffence196 (kind : DisclosureDocument196) (misrepresentation : Bool) : Bool :=
  kind != .other && misrepresentation

end QuebecLaw.Securities.MarketIntegrityAndDesignatedOrganizations
