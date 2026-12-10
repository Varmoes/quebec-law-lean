namespace QuebecLaw.TaxationAct.Provisions5371To5580

/-- Verify the applicable tax year, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-3, s. 1029.6.0.1.2. Later of the ordinary and applicable supplementary filing dates. -/
def claimFilingDeadline (regular supplemental : Nat) : Nat :=
  max regular supplemental

/-- I-3, s. 1029.6.0.1.2.1. Aggregate of verified expenditures and costs used in the basis of the particular credit. -/
def expenditureCostAggregate (expenditures costs : Nat) : Nat :=
  expenditures + costs

/-- I-3, s. 1029.6.0.1.2.2. Reduced ceiling as an exact period-weighted ratio after verified exclusions. -/
def maximumByAttributablePeriod (maximum relevant total : Nat) : Nat × Nat :=
  (maximum * relevant, total)

/-- I-3, s. 1029.6.0.1.2.3. Exact proration of the maximum in the applicable multiple-credit expenditure branch. -/
def overlapProration (maximum eligiblePart whole : Nat) : Nat × Nat :=
  (maximum * eligiblePart, whole)

/-- I-3, s. 1029.6.0.1.2.4. Gateway for expenditure excluded by credit coordination in Divisions II.6.6.6.1 and II.6.6.6.2. -/
def hotelExpenditureCoordination (relevantDivision blockedByCoordination : Prop) : Prop :=
  relevantDivision ∧ blockedByCoordination

/-- I-3, s. 1029.6.0.1.4. Permitted exception to §1029.6.0.1(b) remains subject to §1029.6.0.1.5. -/
def creditCoordinationException (conditionsOfSectionSatisfied limitationApplies : Prop) : Prop :=
  conditionsOfSectionSatisfied ∧ ¬ limitationApplies

/-- I-3, s. 1029.6.0.1.5. Date condition for applying the control acquisition limitation. -/
def controlAcquisitionDateGate (acquiredOn : Nat) : Prop :=
  20000313 < acquiredOn

/-- I-3, s. 1029.6.0.1.7. Control classification used by chapter rules after statutory control tests are verified. -/
def chapterControlInquiry (controlCriteriaMet : Prop) : Prop :=
  controlCriteriaMet

/-- I-3, s. 1029.6.0.1.8. Receipt or entitlement to assistance as an input to the rule for listed divisions. -/
def assistanceReceiptGate (listedDivision assistanceReceivedOrReceivable : Prop) : Prop :=
  listedDivision ∧ assistanceReceivedOrReceivable

/-- I-3, s. 1029.6.0.1.8.0.1. Eligibility for the Minister-satisfaction branch in the specified divisions. -/
def ministerSatisfiedOfAssistanceCircumstances (qualifyingDivision shownToMinister : Prop) : Prop :=
  qualifyingDivision ∧ shownToMinister

/-- I-3, s. 1029.6.0.1.8.1. Legal obligation and date gates for an assistance repayment. -/
def assistanceRepaymentGate (paidOn : Nat) (owedByLaw qualifiesAsRepayment : Prop) : Prop :=
  20050421 < paidOn ∧ owedByLaw ∧ qualifiesAsRepayment

/-- I-3, s. 1029.6.0.1.8.2. Deemed repayment feeds into §1029.6.0.1.8.1 when its referenced circumstances have been established. -/
def deemedRepayment (circumstancesForDeemingMet : Prop) : Prop :=
  circumstancesForDeemingMet

/-- I-3, s. 1029.6.0.1.8.3. Interposed partnership member’s share as the agreed proportion. -/
def interposedPartnershipShare (assistance agreedNumerator agreedDenominator : Nat) : Nat × Nat :=
  (assistance * agreedNumerator, agreedDenominator)

/-- I-3, s. 1029.6.0.1.8.4. Share of assistance no longer reasonably expected as the agreed proportion. -/
def ceasedExpectedAssistanceShare (assistance agreedNumerator agreedDenominator : Nat) : Nat × Nat :=
  (assistance * agreedNumerator, agreedDenominator)

/-- I-3, s. 1029.6.0.1.8.5. Minister’s finding of an increased deemed payment purpose disapplies the referenced rules. -/
def partnershipInterpositionExclusion (ministerFindsPurposeOfIncreasedCredit : Prop) : Prop :=
  ministerFindsPurposeOfIncreasedCredit

/-- I-3, s. 1029.6.0.1.8.6. A replacement defaults to the original effective or deemed effective date. -/
def replacementDefaultEffectiveDate (oldEffectiveDate : Nat) (specifiedNewDate : Option Nat) : Nat :=
  specifiedNewDate.getD oldEffectiveDate

/-- I-3, s. 1029.6.0.1.9. Lesser of unused repayment credit and instalment net of other credits for nonnegative inputs. -/
def instalmentRepaymentCredit (aggregate previouslyUsed instalment otherCredit : Nat) : Nat :=
  min (aggregate - previouslyUsed) (instalment - otherCredit)

/-- I-3, s. 1029.6.0.6. Exact adjustment by the verified annual indexing factor before rounding. -/
def annualIndexing (base indexNumerator indexDenominator : Nat) : Nat × Nat :=
  (base * indexNumerator, indexDenominator)

/-- I-3, s. 1029.6.0.6.2. July 1 start of the 12-month indexing period. -/
def julyIndexingPeriod (month day : Nat) : Prop :=
  month = 7 ∧ day = 1

/-- I-3, s. 1029.6.0.7. Nearest $5 multiple for whole-dollar inputs in the specified rounding category. -/
def roundNearestFiveWholeDollars (amount : Nat) : Nat :=
  (amount + 2) / 5 * 5

/-- I-3, s. 1029.6.1. Direct or indirect control by the specified exempt entity branch. -/
def controlledByExemptEntity (exemptEntity directOrIndirectControl : Prop) : Prop :=
  exemptEntity ∧ directOrIndirectControl

/-- I-3, s. 1029.7. Tax status, Canadian business and qualified research inputs for the wages credit. -/
def researchWagesTaxpayerGate (taxExempt businessInCanada qualifyingResearch : Prop) : Prop :=
  ¬ taxExempt ∧ businessInCanada ∧ qualifyingResearch

/-- I-3, s. 1029.7.0.1. Corporate legal classification and certificate for the taxation year. -/
def biopharmaceuticalCertificateGate (verifiedCorporationClass holdsCertificateForYear : Prop) : Prop :=
  verifiedCorporationClass ∧ holdsCertificateForYear

/-- I-3, s. 1029.7.2. Corporation and throughout-year control gate for the ordinary enhancement. -/
def ordinaryResearchEnhancementControl (corporation allYearCanadianControlCondition : Prop) : Prop :=
  corporation ∧ allYearCanadianControlCondition

/-- I-3, s. 1029.7.2.1. Throughout-year control gate for the certified biopharmaceutical enhancement. -/
def specialResearchEnhancementControl (biopharmaRuleApplies allYearCanadianControlCondition : Prop) : Prop :=
  biopharmaRuleApplies ∧ allYearCanadianControlCondition

/-- I-3, s. 1029.7.3. Removal of surplus reassessment from qualifying assets. -/
def researchAssetAdjustment (assets revaluationSurplus : Nat) : Nat :=
  assets - revaluationSurplus

/-- I-3, s. 1029.7.4. Combination of associated assets after the verified statutory adjustment. -/
def associatedResearchAssets (own associated verifiedAdjustment : Nat) : Nat :=
  own + associated - verifiedAdjustment

/-- I-3, s. 1029.7.6. Asset reduction by transaction subject to the statutory disregard test. -/
def researchAssetReductionInquiry (reducedByTransaction qualifiesForDisregard : Prop) : Prop :=
  reducedByTransaction ∧ qualifiesForDisregard

/-- I-3, s. 1029.7.7. Ordinary $3 million expenditure limit. -/
def researchUnassociatedLimit : Nat :=
  3000000

/-- I-3, s. 1029.7.8. Maximum total under the filed associated corporation agreement. -/
def researchGroupMaximum (allocations : Nat) : Prop :=
  allocations ≤ 3000000

/-- I-3, s. 1029.7.9. Thirty-day written notice and total required ministerial allocation. -/
def researchMinisterAllocation (elapsedDays totalAllocation : Nat) (unfiled writtenNotice : Prop) : Prop :=
  unfiled ∧ writtenNotice ∧ 30 < elapsedDays ∧ totalAllocation = 3000000

/-- I-3, s. 1029.7.9.1. Weighted expenditure limit for a taxation year that includes March 13, 2008. -/
def researchTransitionalLimit (daysBeforeMarch14 daysFromMarch14 : Nat) : Nat × Nat :=
  (2000000 * daysBeforeMarch14 + 3000000 * daysFromMarch14, daysBeforeMarch14 + daysFromMarch14)

/-- I-3, s. 1029.7.9.2. Ceiling for covered remuneration after June 4, 2014 in the transitional taxation year. -/
def biopharma2014PostCutoffLimit (ordinaryLimit coveredEarlierRemuneration : Nat) : Nat :=
  ordinaryLimit - coveredEarlierRemuneration

/-- I-3, s. 1029.7.10. Lesser ceiling under the verified multiple-year association branch. -/
def researchLaterSameCalendarYearLimit (first subsequent : Nat) : Nat :=
  min first subsequent

/-- I-3, s. 1029.8. Canadian business, membership and tax status inputs for the partnership credit. -/
def researchPartnershipTaxpayerGate (canadianBusiness memberAtRelevantTime taxpayerExempt : Prop) : Prop :=
  canadianBusiness ∧ memberAtRelevantTime ∧ ¬ taxpayerExempt

/-- I-3, s. 1029.8.0.0.1. Timely filing of the form with required information for the applicable research credit claim. -/
def researchRequiredFiling (withinTime prescribedFormRequiredInformation : Prop) : Prop :=
  withinTime ∧ prescribedFormRequiredInformation

/-- I-3, s. 1029.8.0.0.2. Abstract classification of an individual participating as a trial subject. -/
def clinicalParticipantClassification (qualifyingParticipant : Prop) : Prop :=
  qualifyingParticipant

/-- I-3, s. 1029.8.1. Recognition condition for the eligible public research centre definition. -/
def eligibleResearchCentreRecognition (recognizedUnderApplicableSectoralRules : Prop) : Prop :=
  recognizedUnderApplicableSectoralRules

/-- I-3, s. 1029.8.1.1. Eligible university entity gate in the special research contract rules. -/
def universityEntityContractBranch (eligibleUniversityEntity verifiedSpecialContractRule : Prop) : Prop :=
  eligibleUniversityEntity ∧ verifiedSpecialContractRule

/-- I-3, s. 1029.8.1.1.1. Predecessor corporation and verified contract history inputs. -/
def researchPredecessorGate (predecessor verifiedContractHistory : Prop) : Prop :=
  predecessor ∧ verifiedContractHistory

/-- I-3, s. 1029.8.1.1.2. Alternative contract classes under the referenced definitions. -/
def researchQualifyingContractGateway (eligibleResearchContract universityResearchContract : Prop) : Prop :=
  eligibleResearchContract ∨ universityResearchContract

/-- I-3, s. 1029.8.1.2. Contract consideration treated as qualified subject to the coordination division. -/
def researchQualifiedConsiderationGateway (coveredPartOfConsideration divisionII4Satisfied : Prop) : Prop :=
  coveredPartOfConsideration ∧ divisionII4Satisfied

/-- I-3, s. 1029.8.1.3. Paid qualified corporate amount subject to Division II.4. -/
def corporationQualifiedPaymentGateway (corporationPaidQualifiedAmount divisionII4Satisfied : Prop) : Prop :=
  corporationPaidQualifiedAmount ∧ divisionII4Satisfied

/-- I-3, s. 1029.8.2. Date cutoff for the transitional research contract provision. -/
def historicalResearchContractGate (enteredOn : Nat) : Prop :=
  enteredOn < 19870501

/-- I-3, s. 1029.8.5.1. Current expenditure branch for an eligible public research centre. -/
def publicCentreCurrentExpenditureGate (currentExpenditure eligibleCentre : Prop) : Prop :=
  currentExpenditure ∧ eligibleCentre

/-- I-3, s. 1029.8.5.3. Twenty-four-month pre-contract lookback. -/
def eligibleCorporationLookback : Nat :=
  24

/-- I-3, s. 1029.8.6. Primary tax status, business and qualifying contract gates for direct claim. -/
def directUniversityCreditGate (taxExempt carriesOnCanadianBusiness universityOrResearchContract : Prop) : Prop :=
  ¬ taxExempt ∧ carriesOnCanadianBusiness ∧ universityOrResearchContract

/-- I-3, s. 1029.8.6.2. Corporate control condition for enhanced university research credit. -/
def universityEnhancementControl (corporation allYearControlRequirement : Prop) : Prop :=
  corporation ∧ allYearControlRequirement

/-- I-3, s. 1029.8.6.3. Assets after removal of surplus reassessment. -/
def universityAssetAdjustment (assets surplus : Nat) : Nat :=
  assets - surplus

/-- I-3, s. 1029.8.6.4. Asset combination after externally verified associated-asset adjustment. -/
def universityAssociatedAssetAggregation (own associated adjustment : Nat) : Nat :=
  own + associated - adjustment

/-- I-3, s. 1029.8.6.5. Disregard gateway for covered asset-reducing transactions. -/
def universityAssetReductionInquiry (assetReduction statutoryDisregardCondition : Prop) : Prop :=
  assetReduction ∧ statutoryDisregardCondition

/-- I-3, s. 1029.8.6.6. Ordinary $3 million expenditure ceiling. -/
def universityBaseExpenditureLimit : Nat :=
  3000000

/-- I-3, s. 1029.8.6.7. Filed agreement and statutory cap on group allocations. -/
def universityAgreementAllocation (total : Nat) (agreementFiled : Prop) : Prop :=
  agreementFiled ∧ total ≤ 3000000

/-- I-3, s. 1029.8.6.8. Notice, failure to file and fixed total for Minister’s allocation. -/
def universityMinisterAllocation (elapsedDays total : Nat) (writtenNotice unfiled : Prop) : Prop :=
  writtenNotice ∧ unfiled ∧ 30 < elapsedDays ∧ total = 3000000

/-- I-3, s. 1029.8.6.9. Lesser ceiling where the statutory multiple-year branch applies. -/
def universityLaterYearLimit (first subsequent : Nat) : Nat :=
  min first subsequent

/-- I-3, s. 1029.8.7. Canadian business and alternative eligible contract classifications for a partnership. -/
def universityPartnershipGateway (canadianBusiness universityOrResearchContract : Prop) : Prop :=
  canadianBusiness ∧ universityOrResearchContract

/-- I-3, s. 1029.8.9.0.2. Required relationship between an eligible fee and an eligible research consortium. -/
def eligibleConsortiumFeeGate (qualifyingFee eligibleConsortium : Prop) : Prop :=
  qualifyingFee ∧ eligibleConsortium

/-- I-3, s. 1029.8.9.0.2.1. Consortium expenditure classification input. -/
def consortiumResearchExpenseInput (eligibleConsortium scientificResearchExpense : Prop) : Prop :=
  eligibleConsortium ∧ scientificResearchExpense

/-- I-3, s. 1029.8.9.0.2.2. Current expense branch for a verified research consortium. -/
def consortiumCurrentExpenseGate (currentExpense incurredByEligibleConsortium : Prop) : Prop :=
  currentExpense ∧ incurredByEligibleConsortium

/-- I-3, s. 1029.8.9.0.2.3. Lesser of fair market value and member cost or capital cost. -/
def consortiumMemberTransactionCap (marketValue memberCost : Nat) : Nat :=
  min marketValue memberCost

/-- I-3, s. 1029.8.9.0.3. Tax status, Canadian business and filing gate for direct consortium credits. -/
def directConsortiumCreditGate (taxExempt businessInCanada formWithReturn : Prop) : Prop :=
  ¬ taxExempt ∧ businessInCanada ∧ formWithReturn

/-- I-3, s. 1029.8.9.0.3.1. Corporate and throughout-year control gate for the consortium enhancement. -/
def consortiumCorporateEnhancementGate (corporation allYearControlRequirement : Prop) : Prop :=
  corporation ∧ allYearControlRequirement

/-- I-3, s. 1029.8.9.0.3.2. Deduction of surplus reassessment from assets. -/
def consortiumAssetAdjustment (assets surplus : Nat) : Nat :=
  assets - surplus

/-- I-3, s. 1029.8.9.0.3.3. Associated asset aggregation after verified statutory adjustments. -/
def consortiumAssociatedAssets (own associated adjustment : Nat) : Nat :=
  own + associated - adjustment

/-- I-3, s. 1029.8.9.0.3.4. Gateway to disregard a qualifying assets reduction. -/
def consortiumAssetReductionInquiry (assetReduction statutoryDisregardCondition : Prop) : Prop :=
  assetReduction ∧ statutoryDisregardCondition

/-- I-3, s. 1029.8.9.0.3.5. Ordinary $3 million expenditure limit. -/
def consortiumBaseCeiling : Nat :=
  3000000

/-- I-3, s. 1029.8.9.0.3.6. Filed association agreement and maximum aggregate. -/
def consortiumFiledAllocation (total : Nat) (filed : Prop) : Prop :=
  filed ∧ total ≤ 3000000

/-- I-3, s. 1029.8.9.0.3.7. Expired notice deadline and mandatory allocation total. -/
def consortiumMinisterAllocation (elapsed total : Nat) (writtenNotice unfiled : Prop) : Prop :=
  writtenNotice ∧ unfiled ∧ 30 < elapsed ∧ total = 3000000

/-- I-3, s. 1029.8.9.0.3.8. Lesser ceiling for a later year in the same calendar year under the verified association branch. -/
def consortiumLaterYearLimit (first later : Nat) : Nat :=
  min first later

/-- I-3, s. 1029.8.9.0.4. Canadian business, non-exemption and partnership membership gates. -/
def consortiumPartnershipClaimGate (canadianBusiness taxpayerExempt isMember : Prop) : Prop :=
  canadianBusiness ∧ ¬ taxpayerExempt ∧ isMember

/-- I-3, s. 1029.8.16.1.1. Two cross-referenced classes of excluded research contracts. -/
def excludedPrivateResearchContract (eligibleResearch universityResearch : Prop) : Prop :=
  eligibleResearch ∨ universityResearch

/-- I-3, s. 1029.8.16.1.2. Verified classification for wages in the private-partnership division. -/
def privateResearchWageScope (verifiedWages qualifiesUnderSection : Prop) : Prop :=
  verifiedWages ∧ qualifiesUnderSection

/-- I-3, s. 1029.8.16.1.3. Qualifying consideration subject to Division II.4. -/
def privateResearchConsiderationScope (qualifyingConsideration divisionII4Satisfied : Prop) : Prop :=
  qualifyingConsideration ∧ divisionII4Satisfied

/-- I-3, s. 1029.8.16.1.4. Public-partner and tax-exempt exclusions and Canadian business gate. -/
def directPrivateResearchCreditGate (publicPartner exempt CanadianBusiness : Prop) : Prop :=
  ¬ publicPartner ∧ ¬ exempt ∧ CanadianBusiness

/-- I-3, s. 1029.8.16.1.4.1. Corporate and throughout-year control gate. -/
def privateResearchEnhancedControl (corporation allYearControlRequirement : Prop) : Prop :=
  corporation ∧ allYearControlRequirement

/-- I-3, s. 1029.8.16.1.4.2. Deduction of surplus reassessment from assets. -/
def privateResearchAssetAdjustment (assets surplus : Nat) : Nat :=
  assets - surplus

/-- I-3, s. 1029.8.16.1.4.3. Associated asset combination net of verified adjustments. -/
def privateResearchAssociatedAssets (own associated adjustment : Nat) : Nat :=
  own + associated - adjustment

/-- I-3, s. 1029.8.16.1.4.4. Gateway to disregard a qualifying asset reduction. -/
def privateResearchAssetReductionInquiry (assetReduction statutoryDisregardCondition : Prop) : Prop :=
  assetReduction ∧ statutoryDisregardCondition

/-- I-3, s. 1029.8.16.1.4.5. Ordinary $3 million expenditure limit. -/
def privateResearchBaseLimit : Nat :=
  3000000

/-- I-3, s. 1029.8.16.1.4.6. Filed associated allocation and group ceiling. -/
def privateResearchFiledAllocation (total : Nat) (filed : Prop) : Prop :=
  filed ∧ total ≤ 3000000

/-- I-3, s. 1029.8.16.1.4.7. Notice, unfiled agreement after 30 days and $3 million total. -/
def privateResearchMinisterAllocation (elapsed total : Nat) (writtenNotice unfiled : Prop) : Prop :=
  writtenNotice ∧ unfiled ∧ 30 < elapsed ∧ total = 3000000

/-- I-3, s. 1029.8.16.1.4.8. Lesser limit for a later year under the verified association branch. -/
def privateResearchLaterYearLimit (first later : Nat) : Nat :=
  min first later

/-- I-3, s. 1029.8.16.1.5. Canadian business and research agreement gateway. -/
def privateResearchPartnershipGate (CanadianBusiness agreedJointResearch : Prop) : Prop :=
  CanadianBusiness ∧ agreedJointResearch

/-- I-3, s. 1029.8.16.1.6. Current research expense classification branch. -/
def privateResearchQualifiedExpenseInput (verifiedCurrentExpense verifiedResearchLink : Prop) : Prop :=
  verifiedCurrentExpense ∧ verifiedResearchLink

/-- I-3, s. 1029.8.16.1.9. Exclusion of research after the three-year period measured from last qualification certificate. -/
def privateResearchCertificatePeriodGate (researchDate expiryOfThreeYearPeriod : Nat) : Prop :=
  researchDate ≤ expiryOfThreeYearPeriod

/-- I-3, s. 1029.8.17. Taxable supplier classification passed from paragraph b.1. -/
def taxableSupplierInput (qualifiesUnderDefinition : Prop) : Prop :=
  qualifiesUnderDefinition

/-- I-3, s. 1029.8.17.0.1. Payment arrangement factual inputs. -/
def researchAssistanceArrangementGate (arrangement amountPaidOrPayable : Prop) : Prop :=
  arrangement ∧ amountPaidOrPayable

/-- I-3, s. 1029.8.18. Expense net of verified assistance for the referenced credits. -/
def researchAssistanceOffset (expenditure verifiedAssistance : Nat) : Nat :=
  expenditure - verifiedAssistance

/-- I-3, s. 1029.8.18.0.1. Netting the reduction from the applicable credit basis. -/
def researchRelatedAssistanceOffset (creditBasis verifiedReduction : Nat) : Nat :=
  creditBasis - verifiedReduction

/-- I-3, s. 1029.8.18.1. Taxpayer repayment under legal obligation. -/
def directResearchAssistanceRepayment (legalObligation verifiedRepayment : Prop) : Prop :=
  legalObligation ∧ verifiedRepayment

/-- I-3, s. 1029.8.18.1.1. Partnership repayment under legal obligation. -/
def partnershipResearchAssistanceRepayment (legalObligation verifiedPartnershipRepayment : Prop) : Prop :=
  legalObligation ∧ verifiedPartnershipRepayment

/-- I-3, s. 1029.8.18.1.2. Partnership membership and legally required taxpayer repayment. -/
def researchMemberAssistanceRepayment (member legalObligation verifiedRepayment : Prop) : Prop :=
  member ∧ legalObligation ∧ verifiedRepayment

/-- I-3, s. 1029.8.18.1.3. Repayment gateway for specified recipients including eligible institutions. -/
def researchRecipientAssistanceRepayment (eligibleRecipient qualifiesAsRepayment : Prop) : Prop :=
  eligibleRecipient ∧ qualifiesAsRepayment

/-- I-3, s. 1029.8.18.2. Core conditions for deemed repayment of unrealized assistance. -/
def researchUndeliveredAssistanceRepayment (reducedExpense notReceived noLongerExpected : Prop) : Prop :=
  reducedExpense ∧ notReceived ∧ noLongerExpected

/-- I-3, s. 1029.8.18.3. Recipient-specific deemed repayment feeds into §1029.8.18.1.3. -/
def researchRecipientDeemedRepayment (verifiedRecipient verifiedDeemingFacts : Prop) : Prop :=
  verifiedRecipient ∧ verifiedDeemingFacts

/-- I-3, s. 1029.8.19. Benefit or advantage reasonably compensating or benefiting a project participant. -/
def researchProjectCompensationGate (benefitObtainedReceivableOrExpected reasonablyCompensates : Prop) : Prop :=
  benefitObtainedReceivableOrExpected ∧ reasonablyCompensates

/-- I-3, s. 1029.8.19.1. Currency remainder after removing the verified non-currency portion of a covered institutional payment. -/
def researchCurrencyComponent (total nonCurrency : Nat) : Nat :=
  total - nonCurrency

/-- I-3, s. 1029.8.19.2. Specified consideration and benefit inputs to wage credit limitations. -/
def researchConsiderationBenefitGateway (specifiedConsideration verifiedBenefit : Prop) : Prop :=
  specifiedConsideration ∧ verifiedBenefit

/-- I-3, s. 1029.8.19.3. Verified exception gateway despite §1029.8.19.2. -/
def researchConsiderationExceptionGate (coveredConsideration statutoryExceptionApplies : Prop) : Prop :=
  coveredConsideration ∧ statutoryExceptionApplies

/-- I-3, s. 1029.8.19.5. Alternative wage or consideration classes routed into the section. -/
def researchWageOrConsiderationScope (coveredWages coveredConsideration : Prop) : Prop :=
  coveredWages ∨ coveredConsideration

/-- I-3, s. 1029.8.19.6. Verified project and benefit facts for §1029.8.19.2. -/
def researchProjectBenefitEvidence (projectWithinScope applicableBenefitFacts : Prop) : Prop :=
  projectWithinScope ∧ applicableBenefitFacts

/-- I-3, s. 1029.8.19.7. Additional qualifying-project rule inputs for §1029.8.19.2. -/
def researchProjectAdditionalRules (projectWithinScope verifiedSpecialRule : Prop) : Prop :=
  projectWithinScope ∧ verifiedSpecialRule

/-- I-3, s. 1029.8.19.8. Date conditions for excluding expenditures under a grandfathered research contract or agreement from the reducible base. -/
def researchGrandfatheredExpense (contractDate paymentIncurrenceDate : Nat) : Prop :=
  contractDate ≤ 20141202 ∧ 20141202 < paymentIncurrenceDate

/-- I-3, s. 1029.8.19.9. Asset-linked threshold input after verified exclusions. -/
def researchThresholdAssetInput (assets verifiedAssetAdjustment : Nat) : Nat :=
  assets - verifiedAssetAdjustment

/-- I-3, s. 1029.8.19.10. Deduction of surplus reassessment for threshold assets. -/
def researchThresholdAssetReassessment (assets surplus : Nat) : Nat :=
  assets - surplus

/-- I-3, s. 1029.8.19.11. Potential disregard of an asset reduction under the threshold rules. -/
def researchThresholdAssetTransactionGate (reducedByTransaction statutoryDisregardCondition : Prop) : Prop :=
  reducedByTransaction ∧ statutoryDisregardCondition

/-- I-3, s. 1029.8.19.12. Exact day proration only for periods shorter than 51 weeks. -/
def researchShortPeriodThreshold (threshold days : Nat) : Nat × Nat :=
  if days < 51 * 7 then (threshold * days, 365) else (threshold, 1)

/-- I-3, s. 1029.8.19.13. Open taxation-year start interval for this threshold rule. -/
def taxpayerThresholdYearGate (start : Nat) : Prop :=
  20141202 < start ∧ start < 20200311

/-- I-3, s. 1029.8.19.13.1. Direct taxpayer computation net of the verified statutory exclusion. -/
def taxpayerThresholdBaseReduction (base verifiedReduction : Nat) : Nat :=
  base - verifiedReduction

/-- I-3, s. 1029.8.19.14. Partner credit computation net of the verified exclusion. -/
def partnershipThresholdBaseReduction (base verifiedReduction : Nat) : Nat :=
  base - verifiedReduction

/-- I-3, s. 1029.8.19.14.1. Additional partner reduction applied to the verified credit base. -/
def partnershipAdditionalThresholdReduction (base verifiedReduction : Nat) : Nat :=
  base - verifiedReduction

/-- I-3, s. 1029.8.19.15. Equality condition for designating which expenditures the exclusion threshold reduces. -/
def thresholdExpenditureDesignationAvailable (aggregateReduction applicableThreshold : Nat) : Prop :=
  aggregateReduction = applicableThreshold

/-- I-3, s. 1029.8.20. Canadian business arising from an arrangement and the separately determined purpose test. -/
def researchBusinessPurposeInquiry (businessViaCoveredArrangement statutoryPurposeTestMet : Prop) : Prop :=
  businessViaCoveredArrangement ∧ statutoryPurposeTestMet

/-- I-3, s. 1029.8.21. Business-related research input for a corporation under the referenced divisions. -/
def corporateResearchBusinessLink (corporation researchRelatedToBusiness : Prop) : Prop :=
  corporation ∧ researchRelatedToBusiness

/-- I-3, s. 1029.8.21.0.1. Partnership work performed by or on behalf of the partnership. -/
def partnershipResearchAttribution (partnership workByOrOnBehalf : Prop) : Prop :=
  partnership ∧ workByOrOnBehalf

/-- I-3, s. 1029.8.21.1. Specified property acquisitions by covered taxpayers or partnerships. -/
def researchPropertyAcquisitionScope (specifiedProperty taxpayerOrPartnership : Prop) : Prop :=
  specifiedProperty ∧ taxpayerOrPartnership

/-- I-3, s. 1029.8.21.3.1. Filing precondition for the applicable claim. -/
def researchFilingNecessary (applicableClaim filedRequiredMaterials : Prop) : Prop :=
  applicableClaim ∧ filedRequiredMaterials

/-- I-3, s. 1029.8.21.3.1.1. Separate statutory filing precondition. -/
def researchAdditionalFilingNecessary (applicableClaim filedRequiredMaterials : Prop) : Prop :=
  applicableClaim ∧ filedRequiredMaterials

/-- I-3, s. 1029.8.21.16.1. Qualified corporation associated with the group during the year. -/
def researchAssociatedGroupMember (qualified associated : Prop) : Prop :=
  qualified ∧ associated

/-- I-3, s. 1029.8.21.16.2. Corporation’s amount computed as a verified partnership fraction. -/
def corporateResearchPartnershipShare (amount agreedNumerator agreedDenominator : Nat) : Nat × Nat :=
  (amount * agreedNumerator, agreedDenominator)

/-- I-3, s. 1029.8.21.16.3. Qualified research expenditure subject to §1029.8.21.16.5. -/
def newResearchExpenseScope (classifiedResearchExpense excluded : Prop) : Prop :=
  classifiedResearchExpense ∧ ¬ excluded

/-- I-3, s. 1029.8.21.16.4. Qualified pre-commercialization expenditure subject to §1029.8.21.16.5. -/
def precommercializationExpenseScope (classifiedPrecommercializationExpense excluded : Prop) : Prop :=
  classifiedPrecommercializationExpense ∧ ¬ excluded

/-- I-3, s. 1029.8.21.16.5. Exclusion of a current general administration or management expenditure. -/
def generalAdministrationExpenseExclusion (currentExpense generalAdministrationOrManagement : Prop) : Prop :=
  currentExpense ∧ generalAdministrationOrManagement

/-- I-3, s. 1029.8.21.16.6. Unassociated ceiling and group allocation as branches, with zero supplied when no allocation applies. -/
def newResearchEnhancementLimit (associated : Bool) (verifiedAllocation : Nat) : Nat :=
  if associated then verifiedAllocation else 1000000

/-- I-3, s. 1029.8.21.16.7. Proportional allocation if an associated agreement exceeds $1 million. -/
def proratedNewResearchAllocation (memberAllocation totalAllocation : Nat) : Nat × Nat :=
  if 1000000 < totalAllocation then (1000000 * memberAllocation, totalAllocation) else (memberAllocation, 1)

/-- I-3, s. 1029.8.21.16.8. Expired filing notice and mandatory $1 million allocation total. -/
def newResearchMinisterAllocation (elapsed total : Nat) (writtenNotice unfiled : Prop) : Prop :=
  writtenNotice ∧ unfiled ∧ 30 < elapsed ∧ total = 1000000

/-- I-3, s. 1029.8.21.16.9. Lesser limit in the applicable multiple-year branch before paragraph b proration. -/
def newResearchLaterYearLimit (first later : Nat) : Nat :=
  min first later

/-- I-3, s. 1029.8.21.16.10. Increased deemed payment as a main reason for separate corporate existence. -/
def newResearchDeemedAssociation (reasonablyOneMainReasonIncreasedPayment : Prop) : Prop :=
  reasonablyOneMainReasonIncreasedPayment

/-- I-3, s. 1029.8.21.16.11. Exact day proration of the $50,000 base used in the research threshold allocation. -/
def newResearchProratedThresholdBase (days : Nat) : Nat × Nat :=
  (50000 * days, 365)

/-- I-3, s. 1029.8.21.16.12. Residual threshold branch limited by pre-commercialization expenditure. -/
def precommercializationResidualThreshold (expenditure statutoryBase researchThreshold : Nat) : Nat :=
  min expenditure (statutoryBase - researchThreshold)

/-- I-3, s. 1029.8.21.16.13. Qualification and enclosure conditions for a direct corporation claim. -/
def newDirectCorporationClaimGate (qualified documentsEnclosed : Prop) : Prop :=
  qualified ∧ documentsEnclosed

/-- I-3, s. 1029.8.21.16.14. Non-excluded corporate membership at fiscal period end, with a qualified partnership. -/
def newPartnershipCorporationClaimGate (excluded memberAtPeriodEnd partnershipQualified : Prop) : Prop :=
  ¬ excluded ∧ memberAtPeriodEnd ∧ partnershipQualified

/-- I-3, s. 1029.8.21.16.15. Timely prescribed form and information for covered contractor consideration. -/
def newContractorInformationGate (deadline filedOn : Nat) (prescribedInformation : Prop) : Prop :=
  filedOn ≤ deadline ∧ prescribedInformation

/-- I-3, s. 1029.8.21.16.16. Expense net of statutory assistance reductions. -/
def newResearchExpenseAssistanceReduction (expense verifiedReduction : Nat) : Nat :=
  expense - verifiedReduction

/-- I-3, s. 1029.8.21.16.17. Corporation repayment under a legal obligation. -/
def newDirectCorporateRepaymentGate (legalObligation corporatePayment : Prop) : Prop :=
  legalObligation ∧ corporatePayment

/-- I-3, s. 1029.8.21.16.18. Repayment under legal obligation by a partnership. -/
def newPartnershipRepaymentGate (legalObligation partnershipPayment : Prop) : Prop :=
  legalObligation ∧ partnershipPayment

/-- I-3, s. 1029.8.21.16.19. End-of-period corporate membership and verified member repayment. -/
def newMemberRepaymentGate (corporateMemberAtPeriodEnd memberRepayment : Prop) : Prop :=
  corporateMemberAtPeriodEnd ∧ memberRepayment

/-- I-3, s. 1029.8.21.16.20. Repayment linked to the relevant corporate taxation year or partnership fiscal period. -/
def newOtherRecipientRepaymentGate (corporationYearOrPartnershipPeriod relatedRepayment : Prop) : Prop :=
  corporationYearOrPartnershipPeriod ∧ relatedRepayment

/-- I-3, s. 1029.8.21.16.21. Three conditions deeming unrealized assistance repaid under legal obligation. -/
def newDeemedAssistanceRepayment (reducedExpense notReceived noLongerExpected : Prop) : Prop :=
  reducedExpense ∧ notReceived ∧ noLongerExpected

/-- I-3, s. 1029.8.21.16.22. Compensating or indemnifying project benefit triggers adjustment. -/
def newResearchOffsettingBenefitGate (availableBenefit reasonablyCompensatory : Prop) : Prop :=
  availableBenefit ∧ reasonablyCompensatory

/-- I-3, s. 1029.8.21.16.23. Currency remainder after removing the verified non-currency portion of a covered institutional payment. -/
def newInstitutionCurrencyComponent (total nonCurrency : Nat) : Nat :=
  total - nonCurrency

/-- I-3, s. 1029.8.21.16.24. Covered consideration and verified beneficiary inputs to the project-benefit restriction. -/
def newProjectBenefitRestrictionGate (specifiedConsideration relevantPerson verifiedBenefit : Prop) : Prop :=
  specifiedConsideration ∧ relevantPerson ∧ verifiedBenefit

end QuebecLaw.TaxationAct.Provisions5371To5580
