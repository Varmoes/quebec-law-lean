namespace QuebecLaw.MunicipalCode.Provisions1351To1395

/-- C-27.1, art. 997. Authority for additional Code taxes. -/
def additionalMunicipalCodeTaxMayBeLevied (authorizedElsewhereByCode : Prop) : Prop :=
  authorizedElsewhereByCode

/-- C-27.1, art. 998. Annual payment subject to F-2.1. -/
def ordinaryMunicipalTaxAnnualPaymentApplies (underChapter affectedByTaxationActPaymentRule : Prop) : Prop :=
  underChapter ∧ ¬ affectedByTaxationActPaymentRule

/-- C-27.1, art. 999. Entire business tax claim against any partner. -/
def partnershipTaxRecoverableFromAnyMember (commercialPartnershipBusinessTax partnershipMember : Prop) : Prop :=
  commercialPartnershipBusinessTax ∧ partnershipMember

/-- C-27.1, art. 1000. Collection bylaw power for chapter tax. -/
def chapterTaxCollectionBylawAvailable (necessaryToCollectTaxUnderChapter : Prop) : Prop :=
  necessaryToCollectTaxUnderChapter

/-- C-27.1, art. 1000.1. Territorial direct tax via qualifying bylaw, with excluded classes classified. -/
def directMunicipalTaxAuthorityGate (inLocalMunicipality directTax qualifyingBylaw excludedTax : Prop) : Prop :=
  inLocalMunicipality ∧ directTax ∧ qualifyingBylaw ∧ ¬ excludedTax

/-- C-27.1, art. 1000.2. Exempt taxpayer classification for article 1000.1. -/
def article10001TaxExemptionApplies (personWithinStatutoryExemptClass : Prop) : Prop :=
  personWithinStatutoryExemptClass

/-- C-27.1, art. 1000.3. Independent statutory tax authority remains available. -/
def parallelTaxAuthorityPreserved (separatelyAuthorizedTax : Prop) : Prop :=
  separatelyAuthorizedTax

/-- C-27.1, art. 1000.4. Bylaw enforcement does not exhaust other remedies. -/
def parallelTaxEnforcementRemedyAvailable (separateLawfulRemedy : Prop) : Prop :=
  separateLawfulRemedy

/-- C-27.1, art. 1000.5. Collection and recovery agreement route, including State. -/
def directMunicipalTaxCollectionAgreementAvailable (taxUnder10001 coveredCollectionAgreement : Prop) : Prop :=
  taxUnder10001 ∧ coveredCollectionAgreement

/-- C-27.1, art. 1000.5.1. Vacant or underused dwelling property tax gate. -/
def vacantDwellingTaxGate (qualifiedBylaw vacantOrUnderused propertyOtherwiseEligible : Prop) : Prop :=
  qualifiedBylaw ∧ vacantOrUnderused ∧ propertyOtherwiseEligible

/-- C-27.1, art. 1000.5.2. 180 days of occupancy and qualifying occupant or lease. -/
def dwellingProtectedFromVacancyClassification (occupantOwnerOrQualifiedRelation otherOccupant : Prop) (annualOccupiedDays leaseTermDays : Nat) : Prop :=
  180 ≤ annualOccupiedDays ∧ (occupantOwnerOrQualifiedRelation ∨ (otherOccupant ∧ 180 ≤ leaseTermDays))

/-- C-27.1, art. 1000.5.3. Owner and dwelling exceptions. -/
def vacantDwellingTaxExclusionApplies (ownerExemptUnder10002 dwellingInStatutoryExcludedClass : Prop) : Prop :=
  ownerExemptUnder10002 ∨ dwellingInStatutoryExcludedClass

/-- C-27.1, art. 1000.6. Jurisdiction and dedicated fund. -/
def regulatoryDuesFundGate (withinMunicipalJurisdiction duesRevenuesToDedicatedFund : Prop) : Prop :=
  withinMunicipalJurisdiction ∧ duesRevenuesToDedicatedFund

/-- C-27.1, art. 1000.7. Five required bylaw particulars. -/
def regulatoryDuesBylawSelectedContents (regimeAndObjectives participantsAndTerritory amountOrFormula fundAndPurposes collectionMethod : Prop) : Prop :=
  regimeAndObjectives ∧ participantsAndTerritory ∧ amountOrFormula ∧ fundAndPurposes ∧ collectionMethod

/-- C-27.1, art. 1000.8. Beneficiary or regulated activity gate. -/
def regulatoryDuesPersonEligible (benefitsFromRegime carriesOnActivityRequiringRegulation : Prop) : Prop :=
  benefitsFromRegime ∨ carriesOnActivityRequiringRegulation

/-- C-27.1, art. 1000.9. Excluded factors and justified variation. -/
def regulatoryDuesAmountCriteriaComply (usesForbiddenFactor variationJustifiedByRegime : Prop) : Prop :=
  ¬ usesForbiddenFactor ∧ variationJustifiedByRegime

/-- C-27.1, art. 1000.10. Agreement route for collection and regulatory bylaw administration. -/
def regulatoryDuesCollectionAgreementAvailable (coveredRegulatoryDues agreementProvidesCollectionOrAdministration : Prop) : Prop :=
  coveredRegulatoryDues ∧ agreementProvidesCollectionOrAdministration

/-- C-27.1, art. 1000.11. Excluded persons and governmental restriction. -/
def regulatoryDuesCollectionGate (personExempt governmentProhibitsOrRestrictsCollection : Prop) : Prop :=
  ¬ personExempt ∧ ¬ governmentProhibitsOrRestrictsCollection

/-- C-27.1, art. 1001. Annual general collection roll and included taxes. -/
def generalCollectionRollDutyComplies (annualRollMade dueGeneralAndSpecialTaxesIncluded : Prop) : Prop :=
  annualRollMade ∧ dueGeneralAndSpecialTaxesIncluded

/-- C-27.1, art. 1002. Identification column and required separation. -/
def collectionRollSelectedColumnContents (ratepayerIdentification separateRequiredColumns : Prop) : Prop :=
  ratepayerIdentification ∧ separateRequiredColumns

/-- C-27.1, art. 1003. Classified payment demand branch for tax or substitute under F-2.1. -/
def municipalSurrogateTaxPaymentEntryApplies (rightToRequirePaymentUnderTaxationAct : Prop) : Prop :=
  rightToRequirePaymentUnderTaxationAct

/-- C-27.1, art. 1004. Detailed tax entries in distinct columns. -/
def generalCollectionRollSeparateTaxEntriesComply (taxesSinceLastRollDetailed distinctColumnsUsed : Prop) : Prop :=
  taxesSinceLastRollDetailed ∧ distinctColumnsUsed

/-- C-27.1, art. 1005. Selected entry duty under arts. -/
def collectionRollEntryForDesignatedTaxRequired (taxImposedUnder553Or994 : Prop) : Prop :=
  taxImposedUnder553Or994

/-- C-27.1, art. 1006. Entry and collection of ordinary monetary tax. -/
def normallyCollectedMonetaryTaxEntryRequired (normallyCollected municipalTaxPayableInOrConvertedIntoMoney : Prop) : Prop :=
  normallyCollected ∧ municipalTaxPayableInOrConvertedIntoMoney

/-- C-27.1, art. 1007. Completion after January 1 and budget adoption. -/
def collectionRollCompletionAvailable (januaryOneReached budgetAdopted : Prop) : Prop :=
  januaryOneReached ∧ budgetAdopted

/-- C-27.1, art. 1012. 60-day mailing deadline. -/
def taxPaymentDemandMailingTimely (daysAfterRollDepositNotice : Nat) : Prop :=
  daysAfterRollDepositNotice ≤ 60

/-- C-27.1, art. 1013. Seizure and sale route after classified payment deadline. -/
def municipalTaxSeizureCollectionAvailable (applicablePaymentPeriodExpired unpaidCollectionRollAmount : Prop) : Prop :=
  applicablePaymentPeriodExpired ∧ unpaidCollectionRollAmount

/-- C-27.1, art. 1014. Execution notice preparation, filing and addressee. -/
def municipalTaxExecutionNoticeComplies (preparedByMayorOrWarden filedWithCompetentCourt addressedToBailiff : Prop) : Prop :=
  preparedByMayorOrWarden ∧ filedWithCompetentCourt ∧ addressedToBailiff

/-- C-27.1, art. 1015. Notice of date, place and debtor by bailiff. -/
def taxSeizureMovablesSaleNoticeComplies (dateAndPlaceAnnounced debtorIdentified properPublicNotice : Prop) : Prop :=
  dateAndPlaceAnnounced ∧ debtorIdentified ∧ properPublicNotice

/-- C-27.1, art. 1016. Legal authorization and witness conditions during execution. -/
def closedPremisesExecutionAuthorizationGate (statutoryAccessProblem competentOfficerOrder twoWitnessesPresent : Prop) : Prop :=
  statutoryAccessProblem ∧ competentOfficerOrder ∧ twoWitnessesPresent

/-- C-27.1, art. 1017. Opposition and signed suspension order. -/
def taxSeizureSuspensionGate (oppositionIssuedByCompetentCourt signedSuspensionOrder : Prop) : Prop :=
  oppositionIssuedByCompetentCourt ∧ signedSuspensionOrder

/-- C-27.1, art. 1018. Net proceeds after costs. -/
def taxSeizureSaleNetProceeds (grossSaleProceeds seizureAndSaleCosts : Nat) : Nat :=
  grossSaleProceeds - seizureAndSaleCosts

/-- C-27.1, art. 1019. Tax collection action in proper court. -/
def municipalTaxCollectionActionAvailable (inMunicipalityName competentCourt : Prop) : Prop :=
  inMunicipalityName ∧ competentCourt

/-- C-27.1, art. 1020. Strict $7,000 threshold after final art. -/
def municipalTaxRecoveryAppealAmountGate (claimedExcludingInterest : Nat) : Prop :=
  7000 < claimedExcludingInterest

/-- C-27.1, art. 1021. Duty to file municipal tax claim for classified property and proceeding. -/
def municipalTaxClaimFilingRequired (coveredImmovableAndProceeding : Prop) : Prop :=
  coveredImmovableAndProceeding

/-- C-27.1, art. 1021.1. Agreed instalments in municipality’s favour judgment. -/
def municipalJudgmentPaymentInstalmentAgreementAvailable (municipalJudgment debtorAgreed : Prop) : Prop :=
  municipalJudgment ∧ debtorAgreed

end QuebecLaw.MunicipalCode.Provisions1351To1395
