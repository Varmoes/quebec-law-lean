namespace QuebecLaw.MunicipalAgglomerations.Provisions111To165

/-- E-20.001 s. 99.1.3. Permit tariff and power to require application materials. -/
def municipalityMaySetContributionPermitTariff
    (collectsUnderSection991Agreement interventionsSubjectToContribution
      permitOrCertificateRelatesToInterventions : Prop) : Prop :=
  collectsUnderSection991Agreement ∧ interventionsSubjectToContribution ∧
    permitOrCertificateRelatesToInterventions

/-- E-20.001 s. 99.2. By-law gate for cross-referenced municipal authority.. -/
def agglomerationCrossReferencedBylawPower
    (applicableCityOrMunicipalCodePower bylawSubjectToSection115Objection : Prop) : Prop :=
  applicableCityOrMunicipalCodePower ∧ bylawSubjectToSection115Objection

/-- E-20.001 s. 100. Two specified uses of aggregate rate. -/
def agglomerationRatePurpose
    (maximumIndustrialOrNonResidentialRate paymentInLieuPortion : Prop) : Prop :=
  maximumIndustrialOrNonResidentialRate ∨ paymentInLieuPortion

/-- E-20.001 s. 101. Only covered agglomeration revenue included. -/
def agglomerationRateRevenueEligible (otherwiseEligible imposedByAgglomerationCouncil : Prop) : Prop :=
  otherwiseEligible ∧ imposedByAgglomerationCouncil

/-- E-20.001 s. 102. Adjusted value route; ordinarily uses agglomeration roll.. -/
def agglomerationRateAdjustedValuesMayApply
    (adjustedValuesRequiredForComparableRegularPurpose councilExercised25327 : Prop) : Prop :=
  adjustedValuesRequiredForComparableRegularPurpose ∧ councilExercised25327

/-- E-20.001 s. 103. Property assessment purpose. -/
def agglomerationTaxableNonResidentialAssessmentPurpose
    (calculatesMaxSpecificIndustrialOrNonResidentialRate : Prop) : Prop :=
  calculatesMaxSpecificIndustrialOrNonResidentialRate

/-- E-20.001 s. 104.1. Industrial park exclusion with dated by-law exception. -/
def industrialParkValueExcludedFromFiscalWeight
    (relatedMunicipalityInMetropolitanCommunity industrialParkProperty
      section36BylawPutParkOutsideExclusiveJurisdiction : Prop) : Prop :=
  relatedMunicipalityInMetropolitanCommunity ∧ industrialParkProperty ∧ ¬
    section36BylawPutParkOutsideExclusiveJurisdiction

/-- E-20.001 s. 105. Concurrent action is possible. -/
def otherCouncilDecisionDoesNotBarTaxMeasure
    (separateCompetentCouncils qualifyingTaxMeasure : Prop) : Prop :=
  separateCompetentCouncils ∧ qualifyingTaxMeasure

/-- E-20.001 s. 106. Adapts Division IV.3 to agglomeration roll when averaging ordered.. -/
def agglomerationAveragingRulesApply (councilExercised25327ForAveraging : Prop) : Prop :=
  councilExercised25327ForAveraging

/-- E-20.001 s. 107. Selected adaptations to abatement and surcharge rules.. -/
def agglomerationAbatementSurchargeInputs
    (agglomerationRoll agglomerationCouncilTaxes agglomerationExpenditures : Prop) : Prop :=
  agglomerationRoll ∧ agglomerationCouncilTaxes ∧ agglomerationExpenditures

/-- E-20.001 s. 108. Gate to adapted section 253.54.1; agglomeration-specific rates only.. -/
def agglomerationTransitionSpecificRateRuleApplies
    (councilExercised25354 councilExercised24429 : Prop) : Prop :=
  councilExercised25354 ∧ councilExercised24429

/-- E-20.001 s. 109. Continued application to central municipality. -/
def transitionalTaxBurdenSchemeStillApplies
    (schemeGovernsCentralMunicipality appliesToCentralRatherThanReconstituted : Prop) : Prop :=
  schemeGovernsCentralMunicipality ∧ appliesToCentralRatherThanReconstituted

/-- E-20.001 s. 110. Continuation for central territory and regular council financing. -/
def formerStandardizationRuleContinues
    (centralMunicipalityTerritory financingByRegularCouncil : Prop) : Prop :=
  centralMunicipalityTerritory ∧ financingByRegularCouncil

/-- E-20.001 s. 111. Audit scope covers both aspects.. -/
def centralMunicipalAuditScope
    (auditsAgglomerationAdministration auditsOtherAdministration : Prop) : Prop :=
  auditsAgglomerationAdministration ∧ auditsOtherAdministration

/-- E-20.001 s. 112. Duty to contribute, classified as agglomeration expenditure funded by its revenues.. -/
def centralContributionToOtherBodyRequired
    (powerNotConferredUnder52 exercisedThroughoutAndOnlyAgglomeration expendituresRelateToThatPower
      : Prop) : Prop :=
  powerNotConferredUnder52 ∧ exercisedThroughoutAndOnlyAgglomeration ∧ expendituresRelateToThatPower

/-- E-20.001 s. 114. Allocation mirrors hypothetical tax shares. -/
def programPaymentSplitMatchesHypotheticalTaxes
    (agglomerationPart totalPayment agglomerationTaxes totalHypotheticalTaxes : Nat) : Prop :=
  0 < totalHypotheticalTaxes ∧ agglomerationPart * totalHypotheticalTaxes = totalPayment *
    agglomerationTaxes

/-- E-20.001 s. 115. Thirty-day objection and routing; timely objection triggers approval requirement.. -/
def agglomerationObjectionTimely
    (daysAfterAdoption : Nat) (authenticatedObjectionSentSimultaneouslyToCommissionAndAllOthers :
      Prop) : Prop :=
  daysAfterAdoption ≤ 30 ∧ authenticatedObjectionSentSimultaneouslyToCommissionAndAllOthers

/-- E-20.001 s. 115.1. General early publication categories. -/
def agglomerationBylawEarlyPublicationAllowed
    (agglomerationBudgetRevenueBylaw requiredBy69 ordersLoan : Prop) : Prop :=
  agglomerationBudgetRevenueBylaw ∨ requiredBy69 ∨ ordersLoan

/-- E-20.001 s. 116. Prior qualifying council agreement for publication or approval.. -/
def affectedMunicipalityAgreementRequiredForPublication
    (industrialParkBylawUnder36 removalBylawUnder39 : Prop) : Prop :=
  industrialParkBylawUnder36 ∨ removalBylawUnder39

/-- E-20.001 s. 116.1. Unanimous waiver allows early publication. -/
def unanimousWaiverPermitsEarlyPublication (allRelatedMunicipalitiesWaived : Prop) : Prop :=
  allRelatedMunicipalitiesWaived

/-- E-20.001 s. 117. Split mixed decision documents.. -/
def centralMunicipalityDecisionDocumentDivisionRequired
    (agglomerationDecisionElements otherDecisionElements : Prop) : Prop :=
  agglomerationDecisionElements ∧ otherDecisionElements

/-- E-20.001 s. 117.1. Trigger for required meeting steps. -/
def centralOfficialsMeetingStepsRequired (reconstitutedMunicipality : Prop) : Prop :=
  reconstitutedMunicipality

/-- E-20.001 s. 118. Split mixed administrative documents and results.. -/
def centralMunicipalityAdministrativeDocumentDivisionRequired
    (agglomerationAdministrativeElements otherAdministrativeElements : Prop) : Prop :=
  agglomerationAdministrativeElements ∧ otherAdministrativeElements

/-- E-20.001 s. 118.1. By-law authority from regular budget adoption. -/
def regularRevenueBylawAllowedBeforeEntireBudget (regularBudgetPartAdopted : Prop) : Prop :=
  regularBudgetPartAdopted

/-- E-20.001 s. 118.2. Share financing for qualifying expenditures. -/
def quebecLongueuilAgglomerationShareFinancingApplies
    (quebecOrLongueuil centralExpenditureInAgglomerationPower statutoryException : Prop) : Prop :=
  quebecOrLongueuil ∧ centralExpenditureInAgglomerationPower ∧ ¬ statutoryException

/-- E-20.001 s. 118.3. Ordinary 1.65 adapted fiscal potential weighting. -/
def adaptedFiscalPotentialEqualsStatutorySum
    (fiscalPotential standardizedPropertyValue eligibleNonResidentialValue : Nat) : Prop :=
  100 * fiscalPotential = 100 * standardizedPropertyValue + 165 * eligibleNonResidentialValue

/-- E-20.001 s. 118.4. By-law for calculating or paying shares, subject to objection.. -/
def agglomerationSharePaymentBylawAllowed
    (addressesShareDeterminationOrPayment subjectToSection115Objection : Prop) : Prop :=
  addressesShareDeterminationOrPayment ∧ subjectToSection115Objection

/-- E-20.001 s. 118.5. Applies C-19 s. -/
def transitShareTreatedAsDirectContribution
    (qualifyingTransitAuthorityTerritoryMatchesAgglomeration financingCentralContribution : Prop) :
      Prop :=
  qualifyingTransitAuthorityTerritoryMatchesAgglomeration ∧ financingCentralContribution

/-- E-20.001 s. 118.5.1. Default application once 90-day payment period expires, even if contested. -/
def defaultApplicationAfterFormalNoticeAllowed
    (daysAfterReceipt : Nat) (outstandingPayment centralMunicipalityRequests : Prop) : Prop :=
  90 ≤ daysAfterReceipt ∧ outstandingPayment ∧ centralMunicipalityRequests

/-- E-20.001 s. 118.6. Special chapter applies to Québec and Longueuil.. -/
def quebecLongueuilAdaptationScope (quebecAgglomeration longueuilAgglomeration : Prop) : Prop :=
  quebecAgglomeration ∨ longueuilAgglomeration

/-- E-20.001 s. 118.7. Selected substituted water-supply category for Longueuil. -/
def longueuilWaterSupplyEquipmentInScope
    (qualifyingCollectionWorksOrSupplyInfrastructure : Prop) : Prop :=
  qualifyingCollectionWorksOrSupplyInfrastructure

/-- E-20.001 s. 118.8. Turns off Division III in Longueuil.. -/
def longueuilDivisionIIIExcluded (longueuilAgglomeration sectionIs22Through241 : Prop) : Prop :=
  longueuilAgglomeration ∧ sectionIs22Through241

/-- E-20.001 s. 118.9. Replacement section 25 excludes Saint-Bruno-de-Montarville, within the Longueuil adaptation.. -/
def longueuilWaterPurificationExclusiveJurisdictionApplies (saintBrunoDeMontarville : Prop) : Prop :=
  ¬ saintBrunoDeMontarville

/-- E-20.001 s. 118.10. Longueuil adapted section 115 by-law list; section 99.1 resolutions remain included separately.. -/
def longueuilAuthenticatedBylawCopyRequired (bylawUnder : String) : Prop :=
  bylawUnder ∈ ["37", "38", "39", "41", "47", "55", "56", "69", "99.1.1", "99.2", "118.3", "118.4"]

/-- E-20.001 s. 118.11. Deletes industrial parks wording in Québec adaptation.. -/
def quebecSection19IndustrialParksRemoved (quebecAgglomeration : Prop) : Prop :=
  quebecAgglomeration

/-- E-20.001 s. 118.12. Québec version adds sections 22 and 27 to shared copy-routing grounds.. -/
def quebecAuthenticatedBylawCopyRequired (bylawUnder : String) : Prop :=
  bylawUnder ∈ ["22", "27"] ∨ longueuilAuthenticatedBylawCopyRequired bylawUnder

/-- E-20.001 s. 118.13. Identifies excluded Division VIII sections in the applicable chapter.. -/
def section32Through36ExcludedForQuotashareRegime (sectionNumber : Nat) (coveredAgglomeration : Prop) : Prop :=
  32 ≤ sectionNumber ∧ sectionNumber ≤ 36 ∧ coveredAgglomeration

/-- E-20.001 s. 118.14. Replacement section 37 central rules govern related municipal programs, including central municipality.. -/
def businessTaxCreditRulesGovernRelatedMunicipality
    (centralBylawSubjectToObjection relatedMunicipalCreditProgram : Prop) : Prop :=
  centralBylawSubjectToObjection ∧ relatedMunicipalCreditProgram

/-- E-20.001 s. 118.15. Deletes tax levy wording from section 46 paragraph two.. -/
def section46TaxLevyWordingRemoved (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.16. French textual change from tout to le recorded by both editions.. -/
def section70FrenchTextReplacementApplies (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.17. Substitutes ordered financing wording and removes paragraph two.. -/
def section76FinancingWordingSubstituted (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.18. Lists disapplied sections in adapted regime. -/
def sectionsExcludedFromShareFinancingRegime (sectionNumber : Nat) : Prop :=
  ((79 ≤ sectionNumber ∧ sectionNumber ≤ 89) ∨ (91 ≤ sectionNumber ∧ sectionNumber ≤ 99) ∨ (100 ≤ sectionNumber ∧ sectionNumber ≤ 108))

/-- E-20.001 s. 118.19. Uses ordered financing wording in section 110.. -/
def section110FinancingWordingSubstituted (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.20. Section 114 disapplied.. -/
def section114ExcludedForCoveredAgglomeration (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.21. Replaces general section 115.1 paragraph 1 item 1. -/
def localEarlyPublicationCategory (bylawUnder1183Or1184 : Prop) : Prop :=
  bylawUnder1183Or1184

/-- E-20.001 s. 118.22. First paragraph of section 116 removed.. -/
def section116FirstParagraphStruck (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.23. Replaces phrase opening paragraph three with revenues only.. -/
def section1181RevenueWordingSubstituted (coveredAgglomeration : Prop) : Prop :=
  coveredAgglomeration

/-- E-20.001 s. 118.23.1. Agglomeration-wide classification despite local siting. -/
def quebecNetworkAccessoryWorkConcernsAll (necessaryAccessoryWorkForCoveredNetwork : Prop) : Prop :=
  necessaryAccessoryWorkForCoveredNetwork

/-- E-20.001 s. 118.24. Delegation prerequisites and exclusions. -/
def agglomerationActDelegationPermitted
    (withinCouncilJurisdiction priorReconstitutedMunicipalConsent compliantBylaw nonDelegableAct :
      Prop) : Prop :=
  withinCouncilJurisdiction ∧ priorReconstitutedMunicipalConsent ∧ compliantBylaw ∧ ¬ nonDelegableAct

/-- E-20.001 s. 118.25. By-law option for general-administration expenses. -/
def delegatedAdministrationExpensesMayBeUnmixed
    (qualifyingSection57ActDelegatedUnder11824 providedByBylaw : Prop) : Prop :=
  qualifyingSection57ActDelegatedUnder11824 ∧ providedByBylaw

/-- E-20.001 s. 118.26. Consent, timing and expenditure gate. -/
def agglomerationExpenditureShareDecisionComplies
    (priorReconstitutedMunicipalConsent beforeOctober1OfPrecedingFiscalYear
      agglomerationPowerExpenditure : Prop) : Prop :=
  priorReconstitutedMunicipalConsent ∧ beforeOctober1OfPrecedingFiscalYear ∧ agglomerationPowerExpenditure

/-- E-20.001 s. 115. A timely objection activates Commission approval. -/
def commissionApprovalRequiredAfterObjection (timelyObjectionFiled : Prop) : Prop :=
  timelyObjectionFiled

/-- E-20.001 ss. 118.10 and 118.12. These resolutions remain on the copy-routing path. -/
def adaptedAuthenticatedResolutionCopyRequired (resolutionUnder991 : Prop) : Prop :=
  resolutionUnder991

/-- E-20.001 s. 118.5.1. The end of the statutory period is an input. -/
def agglomerationContestationDoesNotSuspendPayment (amountClaimedAndContested : Prop) :
    Prop :=
  amountClaimedAndContested

end QuebecLaw.MunicipalAgglomerations.Provisions111To165
