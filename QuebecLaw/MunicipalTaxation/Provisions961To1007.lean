namespace QuebecLaw.MunicipalTaxation.Provisions961To1007

/-- F-2.1, s. 548: Two-instalment offer for transitional final account of at least $200. -/
def historicalFinalTaxAccountTwoInstalmentOfferRequired (underSection547 : Prop) (finalAccountDollars : Nat) : Prop :=
  underSection547 ∧ 200 ≤ finalAccountDollars

/-- F-2.1, s. 549: Deemed current-year tax for specified Commission municipale Act purpose. -/
def historicalProvisionalAccountTaxDeemedCurrentYear (taxPayableUnderProvisionalAccount : Prop) : Prop :=
  taxPayableUnderProvisionalAccount

/-- F-2.1, s. 550: Section 530 bar ceases at sending of designated accounts. -/
def historicalAssessmentRollQuashingBarCeases (coveredAccountsUnder544Or547Sent : Prop) : Prop :=
  coveredAccountsUnder544Or547Sent

/-- F-2.1, s. 551: Erratum necessary for fiscal 1980 roll notice citing former filing offices. -/
def historical1980RollErratumRequired (depositNoticeFor1980Roll listsClerkOrFormerRevisionBoardAsFilingOffice : Prop) : Prop :=
  depositNoticeFor1980Roll ∧ listsClerkOrFormerRevisionBoardAsFilingOffice

/-- F-2.1, s. 552: Refer qualifying complaint to competent section secretary. -/
def historical1980RollComplaintReferralRequired (recipientIsCoveredClerkOrRevisionBoard complaintConcernsCoveredRoll : Prop) : Prop :=
  recipientIsCoveredClerkOrRevisionBoard ∧ complaintConcernsCoveredRoll

/-- F-2.1, s. 553: Qualifying special loan taxes survive statutory exemption unless local by-law provides otherwise. -/
def historicalSpecialLoanTaxContinuesDespiteExemption (exemptAndContinuesSolelyFromStatutoryChange specialTaxFundsLoanOrderedBeforeChange localBylawDisapplies : Prop) : Prop :=
  exemptAndContinuesSolelyFromStatutoryChange ∧ specialTaxFundsLoanOrderedBeforeChange ∧ ¬ localBylawDisapplies

/-- F-2.1, s. 554: Fiscal periods within Hydro-Québec transition exemption. -/
def historicalHydroQuebecTaxTransitionFiscalPeriodGate (fiscalYear : Nat) : Prop :=
  fiscalYear = 1980 ∨ fiscalYear = 1981

/-- F-2.1, s. 555: First-paragraph 1980 tax ratio numerator for denominator 15, applied to 1971 tax. -/
def historical1980FirstParagraphPropertyTaxRatioNumerator : Nat :=
  7

/-- F-2.1, s. 556: Second-paragraph 1980 tax ratio numerator for denominator 15, applied to statutory difference. -/
def historical1980SecondParagraphPropertyTaxRatioNumerator : Nat :=
  7

/-- F-2.1, s. 557: Qualifying historic agreements continue. -/
def historicalPredecessorTaxAgreementContinues (agreementUnderPriorSection103 concernsUndertakingSubjectToPriorDecreasingTax : Prop) : Prop :=
  agreementUnderPriorSection103 ∧ concernsUndertakingSubjectToPriorDecreasingTax

/-- F-2.1, s. 558: Prior section 22 periods taken into account for supplement calculation. -/
def historicalTaxSupplementCountsPriorActPeriods (priorSection22AppliedToCoveredImmovable : Prop) : Prop :=
  priorSection22AppliedToCoveredImmovable

/-- F-2.1, s. 560.1: The 1980 tax may not be less than the 1979 tax. -/
def historicalSection222Tax1980MeetsFloor (section222Tax1980 taxPayable1979 : Nat) : Prop :=
  taxPayable1979 ≤ section222Tax1980

/-- F-2.1, s. 561: Section 227 applies on qualifying unpaid tax at dissolution. -/
def historicalSection227AppliesToDissolvedCorporation (coveredCorporation ceasedToExist beforePayingCovered1979Tax : Prop) : Prop :=
  coveredCorporation ∧ ceasedToExist ∧ beforePayingCovered1979Tax

/-- F-2.1, s. 562: Later repeals do not imply historical effectiveness in stated period. -/
def historicalRepealDoesNotImplyPriorEffect (provisionWasReplacedByPriorActSection113 : Prop) : Prop :=
  provisionWasReplacedByPriorActSection113

/-- F-2.1, s. 563: Commencement tied to regulation, subject to listed exceptions. -/
def historicalInstallmentProvisionCommencementGate (coveredInstallmentProvision outsideExceptions requiredRegulationInForce : Prop) : Prop :=
  coveredInstallmentProvision ∧ outsideExceptions ∧ requiredRegulationInForce

/-- F-2.1, s. 564: Factor provision starts when all relevant 1980 roll factors are established. -/
def historicalAssessmentFactorProvisionCommencementGate (coveredMultiplicationRule allInvolved1980RollFactorsEstablished : Prop) : Prop :=
  coveredMultiplicationRule ∧ allInvolved1980RollFactorsEstablished

/-- F-2.1, s. 565: Predecessor section 212 continues for covered deficit. -/
def historicalQuebecTransitDeficitPredecessorRuleContinues (deficitIsCoveredHistoricQuebecTransitDeficit : Prop) : Prop :=
  deficitIsCoveredHistoricQuebecTransitDeficit

/-- F-2.1, s. 566: Reading of temporal expression in charter section 29 paragraph 3. -/
def historicalSchoolCharterSection29EachYearMeans1981Onward (year : Nat) : Prop :=
  1981 ≤ year

/-- F-2.1, s. 567: Reading of temporal expression in charter section 32. -/
def historicalSchoolCharterSection32EachYearMeans1981Onward (year : Nat) : Prop :=
  1981 ≤ year

/-- F-2.1, s. 568: Predecessor sections govern 1979–1980 school year. -/
def historicalSchoolCharterPriorSections32And33ApplyTo1979SchoolYear (schoolYearStarts : Nat) : Prop :=
  schoolYearStarts = 1979

/-- F-2.1, s. 569: Deducts collected transit apportionment excess before distribution. -/
def historicalMontrealApportionmentCertificateAdjustedAmount (certificateAmount collectedExcess : Int) : Int :=
  certificateAmount - collectedExcess

/-- F-2.1, s. 570: Substitute reference date of December 31, 1979 for fiscal 1980. -/
def historicalMontrealSection278Fiscal1980ReferenceDate : Nat :=
  19791231

/-- F-2.1, s. 571: Final 1980 apportionment takes account of covered alterations effective January 1. -/
def historicalMontrealFinalApportionmentIncludesQualifyingAlteration (rollAlterationUnder531 effectiveJanuary1Of1980 : Prop) : Prop :=
  rollAlterationUnder531 ∧ effectiveJanuary1Of1980

/-- F-2.1, s. 572: Business rental valuation cap gate for stated years and sub-$250,000 adjusted unit. -/
def historicalMontrealBusinessRentalCapPositiveGate (cityMemberOfMontrealUrbanCommunity section237Applies : Prop) (rollAdjustedValueDollars fiscalYear : Nat) : Prop :=
  cityMemberOfMontrealUrbanCommunity ∧ section237Applies ∧ rollAdjustedValueDollars < 250000 ∧ 1980 ≤ fiscalYear ∧ fiscalYear ≤ 1983

/-- F-2.1, s. 573: Covered lessee applies to lessor within two years for transitional adjustment. -/
def historicalAbolishedTaxRentAdjustmentApplicationGate (qualifyingLeaseAffectedByAbolishedTax applicationWithinTwoYearsOfCommencement : Prop) : Prop :=
  qualifyingLeaseAffectedByAbolishedTax ∧ applicationWithinTwoYearsOfCommencement

/-- F-2.1, s. 574: Alternative statutory roll-deposit treatment for historic contract. -/
def historicalAssessorDepositDeadlineContractException (contractBeforeNovember20Of1979 contractSpecifiesAnotherDepositTime : Prop) : Prop :=
  contractBeforeNovember20Of1979 ∧ contractSpecifiesAnotherDepositTime

/-- F-2.1, s. 575: Refund for fully paid levy crossing statutory transition. -/
def historicalTransitionTaxOrPermitRefundGate (imposedIn1979 underRuleCeasingJanuary1Of1980 periodEndsIn1980 paidInFull : Prop) : Prop :=
  imposedIn1979 ∧ underRuleCeasingJanuary1Of1980 ∧ periodEndsIn1980 ∧ paidInFull

/-- F-2.1, s. 576: Earlier municipal expense agreements continue until expiry subject to overrides. -/
def historicalMunicipalCostApportionmentAgreementContinues (agreementBeforeDecember21Of1979 termExpired overridingApportionmentProvision : Prop) : Prop :=
  agreementBeforeDecember21Of1979 ∧ ¬ termExpired ∧ ¬ overridingApportionmentProvision

/-- F-2.1, s. 577: Only section 266 paragraphs 3 and 4 govern commencement of covered early regulations. -/
def historicalEarlyRegulationCommencementSpecialRuleApplies (regulationMadeWithinThreeMonthsAfterDecember21Of1979 : Prop) : Prop :=
  regulationMadeWithinThreeMonthsAfterDecember21Of1979

/-- F-2.1, s. 579: Covered municipal fiscal periods for net-transfer support. -/
def historicalGovernmentTransferSupportYears (fiscalYear : Nat) : Prop :=
  1980 ≤ fiscalYear ∧ fiscalYear ≤ 1982

/-- F-2.1, s. 579.1: Outside-territory Montréal tax revenue may enter the other corporation's 1980 aggregate rate. -/
def historicalMontrealOtherTerritoryTaxRevenueMayEnterRate (montrealTaxImposedInOtherCorporationTerritory fiscalPeriod1980 : Prop) : Prop :=
  montrealTaxImposedInOtherCorporationTerritory ∧ fiscalPeriod1980

/-- F-2.1, s. 579.2: Positive gate for municipal 1981 credit. -/
def historicalFiscal1981TaxCreditPositiveGate (businessTaxAtSection233Maximum qualifyingTaxDebtorAndProperty : Prop) : Prop :=
  businessTaxAtSection233Maximum ∧ qualifyingTaxDebtorAndProperty

/-- F-2.1, s. 580: Consolidated Revenue Fund source for covered fiscal period. -/
def historicalGovernmentPaymentChargedToConsolidatedFund (requiredGovernmentPayment fiscalPeriod1979To1980 : Prop) : Prop :=
  requiredGovernmentPayment ∧ fiscalPeriod1979To1980

/-- F-2.1, s. 581: Section 8 effect date January 1, 1972. -/
def historicalMunicipalTaxSection8EffectDate : Nat :=
  19720101

/-- F-2.1, s. 582: Effect from beginning of covered person's fiscal period ending in 1979. -/
def historicalMunicipalTaxSection228EffectDate (startDateOfCoveredFiscalPeriodEnding1979 : Nat) : Nat :=
  startDateOfCoveredFiscalPeriodEnding1979

/-- F-2.1, s. 583: Completion of qualifying schedule triggers specified sections. -/
def historicalVillageRollScheduleCompletionTriggersSpecifiedSections (villageOrRuralCorporation clerkCompletedQualifyingSchedule : Prop) : Prop :=
  villageOrRuralCorporation ∧ clerkCompletedQualifyingSchedule

/-- F-2.1, s. 584: Default effective date for listed Municipal Code municipality provisions. -/
def historicalMunicipalCodeListedSectionsDefaultEffectDate : Nat :=
  19930101

/-- F-2.1, s. 585: Sections 337 and 394 effect date October 1, 1980. -/
def historicalMunicipalTaxSections337And394EffectDate : Nat :=
  19801001

/-- F-2.1, s. 586: Sections 392 and 393 effect date April 1, 1979. -/
def historicalMunicipalTaxSections392And393EffectDate : Nat :=
  19790401

/-- F-2.1, s. 588: Sections 398 and 399 effect date April 15, 1980. -/
def historicalMunicipalTaxSections398And399EffectDate : Nat :=
  19800415

/-- F-2.1, s. 589: Government may set cessation date by order for identified paragraphs. -/
def historicalGovernmentMayFixSpecifiedExemptionEndDateByOrder (orderConcernsParagraph4Or5OfSection204 : Prop) : Prop :=
  orderConcernsParagraph4Or5OfSection204

end QuebecLaw.MunicipalTaxation.Provisions961To1007
