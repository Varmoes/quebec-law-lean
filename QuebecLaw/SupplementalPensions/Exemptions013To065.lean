import Std.Internal.Rat

namespace QuebecLaw.SupplementalPensions.Exemptions013To065

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 11.0.1. Captures earliest endpoint for deferral of unlocked contribution refund or transfer. -/
def earliestDeferralEnd (c : Context) (employerStipulation : Prop) (activeMembershipEnd firstDayLessThanTenYearsFromNormalAge deferralEnd : Nat) : Prop :=
  c.sectionApplies "11.0.1" ∧
    (employerStipulation ∧ deferralEnd = min activeMembershipEnd firstDayLessThanTenYearsFromNormalAge)

/-- Section 11.1. Captures conditions for registration exemption for compatible employer stipulations. -/
def standardStipulationRegistrationExemption (c : Context) (listedStipulation compatibleWithRegisteredStandardOrVariation : Prop) : Prop :=
  c.sectionApplies "11.1" ∧
    (listedStipulation ∧ compatibleWithRegisteredStandardOrVariation)

/-- Section 12. Captures employer’s written notice to financial institution and required association. -/
def employerWithdrawalNotice (c : Context) (withdraws notifiedFinancialInstitutionInWriting accreditedAssociationRequired associationNotifiedInWriting : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (withdraws ∧ notifiedFinancialInstitutionInWriting ∧ (accreditedAssociationRequired → associationNotifiedInWriting))

/-- Section 13. Captures notice-related transfer window for member benefits. -/
def memberTransferNoticeWindow (c : Context) (affectedMember statementSent : Prop) (statementDay transferDay : Nat) : Prop :=
  c.sectionApplies "13" ∧
    (affectedMember ∧ statementSent ∧ statementDay ≤ transferDay ∧ transferDay ≤ statementDay + 60)

/-- Section 14. Captures remittance obligation to Minister of Revenue when affected member cannot be found. -/
def unlocatedMemberRemittance (c : Context) (amountDueToAffectedMember memberCannotBeFound : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (amountDueToAffectedMember ∧ memberCannotBeFound)

/-- Section 15. Captures reporting deadline after affected benefits paid. -/
def paymentAccountDeadline (c : Context) (benefitsPaid : Prop) (paymentDay filingDay : Nat) : Prop :=
  c.sectionApplies "15" ∧
    (benefitsPaid ∧ paymentDay ≤ filingDay ∧ filingDay ≤ paymentDay + 90)

/-- Section 16. Captures annual statement disclosure of additional employer contribution. -/
def annualAdditionalEmployerContributionDisclosure (c : Context) (section112Statement showsAdditionalEmployerContributionForFiscalYear : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (section112Statement ∧ showsAdditionalEmployerContributionForFiscalYear)

/-- Section 16.2. Captures 30-day delivery requirement for affected members. -/
def mergerStatementDeadline (c : Context) (memberAffectedByMerger : Prop) (mergerDay statementDay : Nat) : Prop :=
  c.sectionApplies "16.2" ∧
    (memberAffectedByMerger ∧ mergerDay ≤ statementDay ∧ statementDay ≤ mergerDay + 30)

/-- Section 16.3. Captures employer register fields. -/
def simplifiedEmployerRegister (c : Context) (partyEmployer registerHasJoinAndWithdrawalDates registerHasSpecificAmendments registerHasRequiredNotices : Prop) : Prop :=
  c.sectionApplies "16.3" ∧
    (partyEmployer ∧ registerHasJoinAndWithdrawalDates ∧ registerHasSpecificAmendments ∧ registerHasRequiredNotices)

/-- Section 17. Captures ordinary duty assignment to the administrator. -/
def financialInstitutionAssumesOrdinaryCommitteeDuties (c : Context) (simplifiedPlanAdministrator committeeObligation verifiedException : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (simplifiedPlanAdministrator ∧ committeeObligation ∧ ¬ verifiedException)

/-- Section 18. Captures single-document, no-incorporation, title and separate-terms rules. -/
def simplifiedPlanDocument (c : Context) (singleCompleteDocument incorporatesOutsideProvisions requiredTitle commonAndSpecificTermsSeparate : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (singleCompleteDocument ∧ ¬ incorporatesOutsideProvisions ∧ requiredTitle ∧ commonAndSpecificTermsSeparate)

/-- Section 19. Captures invalid creation by amendment to convert an existing plan. -/
def invalidAmendmentConversion (c : Context) (amendsExistingPlan intendedConversionIntoSimplifiedPlan : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (amendsExistingPlan ∧ intendedConversionIntoSimplifiedPlan)

/-- Section 19.1. Captures parent Act plan categories covered by the division. -/
def conversionDivisionScope (c : Context) (planUnderActSection116Paragraph2Or3 : Prop) : Prop :=
  c.sectionApplies "19.1" ∧
    (planUnderActSection116Paragraph2Or3)

/-- Section 19.2. Captures gates to exemption from Act section 236 for uninsured benefits. -/
def conversionExemptionForUninsuredBenefits (c : Context) (compliantSection204Notice noticeStatesPurposeIsConversion namesSimplifiedPlanFinancialInstitution meetsSection193 activeMemberAtTermination joinedSimplifiedPlan uninsuredBenefits : Prop) : Prop :=
  c.sectionApplies "19.2" ∧
    (compliantSection204Notice ∧ noticeStatesPurposeIsConversion ∧ namesSimplifiedPlanFinancialInstitution ∧ meetsSection193 ∧ activeMemberAtTermination ∧ joinedSimplifiedPlan ∧ uninsuredBenefits)

/-- Section 19.3. Captures maximum delay until termination and latest employer admission. -/
def terminationAndJoinderDeadlines (c : Context) (noticeDay terminationDay employerJoinDay : Nat) : Prop :=
  c.sectionApplies "19.3" ∧
    (terminationDay ≤ noticeDay + 60 ∧ employerJoinDay ≤ terminationDay + 1)

/-- Section 19.4. Captures payment through transfer of uninsured benefit value to named plan. -/
def uninsuredTransferAtValue (c : Context) (coveredSection192Member transfersToNamedSimplifiedPlan : Prop) (benefitValue amountTransferred : Rat) : Prop :=
  c.sectionApplies "19.4" ∧
    (coveredSection192Member ∧ transfersToNamedSimplifiedPlan ∧ amountTransferred = benefitValue)

/-- Section 20. Captures two plan classes and strict $5 million exemption threshold. -/
def auditExemptionCategories (c : Context) (guaranteedPlan simplifiedPlan : Prop) (marketNetAssetsDollars : Rat) : Prop :=
  c.sectionApplies "20" ∧
    (guaranteedPlan ∨ simplifiedPlan ∨ marketNetAssetsDollars < 5000000)

/-- Section 26. Captures statutory flexible-plan definition. -/
def flexiblePlanDefinition (c : Context) (definedBenefitPlan permitsMemberOnlyPayment convertibleToAncillaryBenefit satisfiesCRARequirements : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (definedBenefitPlan ∧ permitsMemberOnlyPayment ∧ convertibleToAncillaryBenefit ∧ satisfiesCRARequirements)

/-- Section 27. Captures incorporation of modified voluntary contribution rules. -/
def optionalContributionRuleAdaptation (c : Context) (optionalAncillaryContribution adaptedVoluntaryContributionRules : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (optionalAncillaryContribution ∧ adaptedVoluntaryContributionRules)

/-- Section 28. Captures temporal scope of section 47 incorporation. -/
def section47UntilConversionOrRefund (c : Context) (optionalAncillaryContribution converted refunded : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (optionalAncillaryContribution ∧ ¬ converted ∧ ¬ refunded)

/-- Section 29. Captures plan text and designation requirements. -/
def flexiblePlanDocument (c : Context) (contributionRightsTerms choiceAndValuationTerms unconvertedRefundTerms requiredDesignationShown : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (contributionRightsTerms ∧ choiceAndValuationTerms ∧ unconvertedRefundTerms ∧ requiredDesignationShown)

/-- Section 33. Captures cross-reference to valuation method. -/
def ancillaryBenefitValuationAuthority (c : Context) (valueCalculatedUnderR6Section674 : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (valueCalculatedUnderR6Section674)

/-- Section 33.1. Captures flexible-plan summary scope and two content exceptions. -/
def planSummaryContents (c : Context) (describesSection29SubjectsExceptValuationAndFormation : Prop) : Prop :=
  c.sectionApplies "33.1" ∧
    (describesSection29SubjectsExceptValuationAndFormation)

/-- Section 33.2. Captures classification for annual and cessation statements. -/
def ancillaryStatementDistinction (c : Context) (statementUnder35Through36 optionalAncillaryContribution treatedAsAdditionalVoluntaryContribution : Prop) : Prop :=
  c.sectionApplies "33.2" ∧
    (statementUnder35Through36 ∧ optionalAncillaryContribution ∧ ¬ treatedAsAdditionalVoluntaryContribution)

/-- Section 35. Captures section 35(1) disclosures for affected active members. -/
def activeMemberStatementContributions (c : Context) (activeMember priorAncillaryContributions statementShowsSeparateCurrentAndAccumulatedWithInterest : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (activeMember ∧ priorAncillaryContributions ∧ statementShowsSeparateCurrentAndAccumulatedWithInterest)

/-- Section 35.1. Captures statement of benefits chosen by non-active member who exercised options. -/
def nonActiveMemberOptionDisclosure (c : Context) (nonActiveMember priorAncillaryContributions optionsExercised statesNatureOfChosenBenefits : Prop) : Prop :=
  c.sectionApplies "35.1" ∧
    (nonActiveMember ∧ priorAncillaryContributions ∧ optionsExercised ∧ statesNatureOfChosenBenefits)

/-- Section 36. Captures disclosed period for section 35(1)–(2) information in cessation statement. -/
def cessationStatementAncillaryPeriod (c : Context) (priorAncillaryContributions : Prop) (lastFiscalCoverageEnd ceasedActiveDay verifiedPeriodStart verifiedPeriodEnd : Nat) : Prop :=
  c.sectionApplies "36" ∧
    (priorAncillaryContributions ∧ verifiedPeriodStart = lastFiscalCoverageEnd ∧ verifiedPeriodEnd = ceasedActiveDay)

/-- Section 37. Captures capital treatment for aggregate benefits under r. 6 section 36.1. -/
def unconvertedAmountsTreatedAsCapital (c : Context) (optionalAncillaryContribution converted treatedAsCapitalBenefit : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (optionalAncillaryContribution ∧ ¬ converted ∧ treatedAsCapitalBenefit)

/-- Section 39. Captures common employer, stipulation and additional defined contribution gate. -/
def connectedPlanEligibility (c : Context) (sameEmployer section41Stipulation definedContributionPlan employerPartyToOtherQualifyingStipulatedPlan : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (sameEmployer ∧ section41Stipulation ∧ (definedContributionPlan → employerPartyToOtherQualifyingStipulatedPlan))

end QuebecLaw.SupplementalPensions.Exemptions013To065
