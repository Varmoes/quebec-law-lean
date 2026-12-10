namespace QuebecLaw.MunicipalCode.Provisions1306To1350

/-- C-27.1 art. 966.2.3. Audit scope excludes the merits of policies and objectives.. -/
def externalAuditScopeComplies (questionsPolicyOrObjectiveMerits : Prop) : Prop :=
  ¬ questionsPolicyOrObjectiveMerits

/-- C-27.1 art. 966.3. Commission reporting trigger and deadline. -/
def largeMunicipalityAuditReportTimely
    (population daysSinceCouncilFiling : Nat) (valueForMoneyUnder96621 sentToCommission : Prop) :
      Prop :=
  (10000 ≤ population ∧ valueForMoneyUnder96621) → (sentToCommission ∧ daysSinceCouncilFiling ≤ 30)

/-- C-27.1 art. 966.4. Disqualifications and professional exception. -/
def externalAuditorEligible
    (councilMember officerOrEmployee associateOfEither qualifyingContractConnection
      connectionFromProfession : Prop) : Prop :=
  ¬ councilMember ∧ ¬ officerOrEmployee ∧ ¬ associateOfEither ∧ (qualifyingContractConnection →
    connectionFromProfession)

/-- C-27.1 art. 966.5. Ratepayer-triggered audit, deposit and scope. -/
def ratepayerAuditRequired
    (requesters depositDollars : Nat) (writtenRequest withinPrecedingFiveYears noSimilarAudit
      outsideCommissionMandate : Prop) : Prop :=
  10 ≤ requesters ∧ depositDollars = 500 ∧ writtenRequest ∧ withinPrecedingFiveYears ∧
    (noSimilarAudit ∨ outsideCommissionMandate)

/-- C-27.1 art. 966.6. Same responsibility when using employees. -/
def adHocAuditDelegationComplies (usesEmployees retainsSameResponsibility : Prop) : Prop :=
  usesEmployees → retainsSameResponsibility

/-- C-27.1 art. 967. Notice options, timing and required attendance, documents and explanations. -/
def adHocAuditNoticeComplies
    (daysBeforeAudit : Nat) (compliantSpecialNotice writtenBailiffNoticeWithReturn
      requiresAttendanceAndRecords : Prop) : Prop :=
  5 ≤ daysBeforeAudit ∧ (compliantSpecialNotice ∨ writtenBailiffNoticeWithReturn) ∧
    requiresAttendanceAndRecords

/-- C-27.1 art. 968. Audit continuation despite default. -/
def adHocAuditContinuesDespiteDefault (refusesOrNeglectsSection967Order : Prop) : Prop :=
  refusesOrNeglectsSection967Order

/-- C-27.1 art. 969. Full payment within fifteen days from report service.. -/
def clerkAuditShortagePaymentTimely
    (daysFromService : Nat) (paymentCoversShortageCostsAndDisbursements : Prop) : Prop :=
  daysFromService ≤ 15 ∧ paymentCoversShortageCostsAndDisbursements

/-- C-27.1 art. 970. Claimant and grounds for action. -/
def clerkAuditActionMayBeBrought
    (municipalityOrInterestedRatepayer defaultedUnder969 acknowledgedDebtInDeedAcceptedByCouncil :
      Prop) : Prop :=
  municipalityOrInterestedRatepayer ∧ (defaultedUnder969 ∨ acknowledgedDebtInDeedAcceptedByCouncil)

/-- C-27.1 art. 971. Five-year period runs from report of shortage to council. -/
def clerkAdministrationPrescriptionYears : Nat := 5

/-- C-27.1 art. 975. One-quarter prior-year appropriation at designated quarter starts. -/
def countyInterimAppropriationApplies
    (specifiedQuarterStart budgetOrCorrespondingPartPending : Prop) : Prop :=
  specifiedQuarterStart ∧ budgetOrCorrespondingPartPending

/-- C-27.1 art. 976. Ordinary and authorized alternative deadline. -/
def countyApportionmentTimingComplies
    (madeAndCertifiedCopiesSentBeforeMarch1 compliedWithAuthorizedLaterDate : Prop) : Prop :=
  madeAndCertifiedCopiesSentBeforeMarch1 ∨ compliedWithAuthorizedLaterDate

/-- C-27.1 art. 978. Ordinary apportionment rule. -/
def ordinaryPropertyTaxAllocationComplies
    (currentRoll proportionalTaxableValue fairApportionmentAllLiableProperty : Prop) : Prop :=
  currentRoll ∧ proportionalTaxableValue ∧ fairApportionmentAllLiableProperty

/-- C-27.1 art. 979. Allowed tax bases. -/
def worksSpecialTaxBasisAllowed (municipalValuation area frontage : Prop) : Prop :=
  municipalValuation ∨ area ∨ frontage

/-- C-27.1 art. 979.1. Core conditions for rates on corresponding categories. -/
def differentSpecialRatesCoreConditions
    (sameFiscalYearSpecialTaxOnValueOfAllImmovables qualifyingGeneralTaxSpecificRates
      matchedCategories matchedApplicableRateProportions : Prop) : Prop :=
  sameFiscalYearSpecialTaxOnValueOfAllImmovables ∧ qualifyingGeneralTaxSpecificRates ∧
    matchedCategories ∧ matchedApplicableRateProportions

/-- C-27.1 art. 979.2. Core special tax authority. -/
def amalgamatedSectorSpecialTaxCoreConditions
    (amalgamatedMunicipality charterExclusiveSectorFinanceObligation
      basedOnValueOfAllSectorTaxableImmovables : Prop) : Prop :=
  amalgamatedMunicipality ∧ charterExclusiveSectorFinanceObligation ∧
    basedOnValueOfAllSectorTaxableImmovables

/-- C-27.1 art. 979.4. Similarity alone does not justify combining data.. -/
def taxDataIntegrationUnjustifiedOnSimilarityAlone
    (integrationBasedSolelyOnSimilarTaxCharacteristics : Prop) : Prop :=
  integrationBasedSolelyOnSimilarTaxCharacteristics

/-- C-27.1 art. 980. Conversion after due date by judgment or noticed resolution.. -/
def municipalInKindAmountsConvertible
    (due courtJudgment councilResolution specialNotice : Prop) : Prop :=
  due ∧ (courtJudgment ∨ (councilResolution ∧ specialNotice))

/-- C-27.1 art. 980.1. General fund must cover loan shortfall. -/
def generalFundLoanShortfallRequired (loanUnderBylawInsufficientForObject : Prop) : Prop :=
  loanUnderBylawInsufficientForObject

/-- C-27.1 art. 980.2. Additional borrowing before excess incurred.. -/
def additionalLoanBylawAllowed (loanShortfallUnder9801 excessExpenditureAlreadyIncurred : Prop) : Prop :=
  loanShortfallUnder9801 ∧ ¬ excessExpenditureAlreadyIncurred

/-- C-27.1 art. 981. The default 5% rate and resolution override. -/
def annualMunicipalTaxInterestRatePercent (resolutionRate : Option Nat) : Nat := resolutionRate.getD 5

/-- C-27.1 art. 982. Potential payers regardless of roll entry. -/
def municipalLandTaxMayBeCollectedFrom
    (owner occupantOrOtherPossessor subsequentPurchaser : Prop) : Prop :=
  owner ∨ occupantOrOtherPossessor ∨ subsequentPurchaser

/-- C-27.1 art. 982.1. Status of tax claims against covered property. -/
def municipalTaxPriorClaimAndHypothec (taxDueByReasonOfCoveredProperty : Prop) : Prop :=
  taxDueByReasonOfCoveredProperty

/-- C-27.1 art. 982.2. Registered legal hypothec leaves existing prior claim exercisable.. -/
def registeredMunicipalHypothecDoesNotBarPriority (municipalityHasPriorClaim : Prop) : Prop :=
  municipalityHasPriorClaim

/-- C-27.1 art. 982.3. Declaration and registration within 30 days. -/
def municipalPriorityDeclarationTimely
    (daysSinceNotification : Nat) (amountDeclaredAndEnteredInRegister : Prop) : Prop :=
  daysSinceNotification ≤ 30 ∧ amountDeclaredAndEnteredInRegister

/-- C-27.1 art. 983. Subrogation without formality. -/
def occupantSubrogatedAfterPayingLandTax
    (occupiesLand owner paidMunicipalTaxesDueByReasonOfLand : Prop) : Prop :=
  occupiesLand ∧ ¬ owner ∧ paidMunicipalTaxesDueByReasonOfLand

/-- C-27.1 art. 984. Initial subrogation conditions. -/
def thirdPartyTaxSubrogationEffective
    (outsideArticle983 nonDebtor paidQualifyingAmount writtenConsent receiptRecordsThirdPartyPayment
      : Prop) : Prop :=
  outsideArticle983 ∧ nonDebtor ∧ paidQualifyingAmount ∧ writtenConsent ∧ receiptRecordsThirdPartyPayment

/-- C-27.1 art. 985. Property-tax interruption requirements. -/
def propertyTaxPrescriptionInterruptedForAll
    (filedBeforePrescription servedOnArticle982Person servedBySixtyDaysAfterExpiry : Prop) : Prop :=
  filedBeforePrescription ∧ servedOnArticle982Person ∧ servedBySixtyDaysAfterExpiry

/-- C-27.1 art. 988. Tax form and statutory exceptions.. -/
def municipalTaxImpositionForm (bylaw procesVerbal otherwiseAuthorized : Prop) : Prop :=
  bylaw ∨ procesVerbal ∨ otherwiseAuthorized

/-- C-27.1 art. 989. Resolution route once by-law is in force. -/
def annualPropertyTaxResolutionRequired
    (bylawEffectiveAndUnrepealedProvidesForResolution : Prop) : Prop :=
  bylawEffectiveAndUnrepealedProvidesForResolution

/-- C-27.1 art. 991. Allowed scope of annual levy for construction or maintenance. -/
def publicWorksTaxScope
    (allTaxableProperty propertyOfSpeciallyInterestedPersons propertyOfSpecialBeneficiaries : Prop)
      : Prop :=
  allTaxableProperty ∨ propertyOfSpeciallyInterestedPersons ∨ propertyOfSpecialBeneficiaries

/-- C-27.1 art. 992. General or special tax to satisfy transit authority obligation.. -/
def publicTransitAuthorityTaxAllowed
    (authorityHasJurisdictionInMunicipality paysAmountsOwed basedOnTaxablePropertyValuation : Prop)
      : Prop :=
  authorityHasJurisdictionInMunicipality ∧ paysAmountsOwed ∧ basedOnTaxablePropertyValuation

/-- C-27.1 art. 992.1. Two-thirds vote, amount, collection agreement, jurisdiction and qualifying geography. -/
def sharedTransitRegistrationTaxAdopted
    (votesFor votesCast : Nat) (countyAffirmedSharedTransitJurisdiction
      registrationInQualifyingTerritory eligiblePassengerVehicle amountSpecified collectionAgreement
      : Prop) : Prop :=
  0 < votesCast ∧ 3 * votesFor ≥ 2 * votesCast ∧ countyAffirmedSharedTransitJurisdiction ∧
    registrationInQualifyingTerritory ∧ eligiblePassengerVehicle ∧ amountSpecified ∧
    collectionAgreement

/-- C-27.1 art. 993. Specified Environment Quality Act purposes. -/
def environmentalPaymentSpecialTaxPurpose (orderedUnder4533Or61 claimedUnder113 : Prop) : Prop :=
  orderedUnder4533Or61 ∨ claimedUnder113

/-- C-27.1 art. 995. Penal action or civil recovery choice despite absence from roll.. -/
def licenceOrPermitEnforcementRoutesAvailable
    (licenceOrPermitRequiredByMunicipalBylaw bylawProvidesFineOrPenalty : Prop) : Prop :=
  licenceOrPermitRequiredByMunicipalBylaw ∧ bylawProvidesFineOrPenalty

/-- C-27.1 art. 996. Local exception to general fund treatment. -/
def licenceRevenueMayBeAppropriatedLocally
    (licenceOrPermitProceedsFromAreaResidents usedForAreaSidewalkWaterOrLighting : Prop) : Prop :=
  licenceOrPermitProceedsFromAreaResidents ∧ usedForAreaSidewalkWaterOrLighting

end QuebecLaw.MunicipalCode.Provisions1306To1350
