import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions5841To6040

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1029.8.36.0.3.82. Captures legal repayment route for earlier digitization credit. -/
def earlierDigitizationAssistanceRepaymentGate (c : Context) (corporationPaidInRepaymentYear pursuantToLegalObligation verifiedEarlierReducedCredit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.82" ∧
    (corporationPaidInRepaymentYear ∧ pursuantToLegalObligation ∧ verifiedEarlierReducedCredit)

/-- Section 1029.8.36.0.3.83. Captures deemed repayment of unreceived assistance that previously reduced wages and ceased to be expected. -/
def deemedEarlierDigitizationRepayment (c : Context) (assistanceReducedQualifyingWages receivedAssistance ceasedReasonablyExpectedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.83" ∧
    (assistanceReducedQualifyingWages ∧ ¬ receivedAssistance ∧ ceasedReasonablyExpectedInYear)

/-- Section 1029.8.36.0.3.84. Captures ordinary 24-month activity period from start of qualifying contract work. -/
def ordinaryDigitizationTwentyFourMonthPeriod (c : Context) (eligibleDigitizationContract thirdParagraphException : Prop) (completedMonthsFromFirstActivity : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.84" ∧
    (eligibleDigitizationContract ∧ ¬ thirdParagraphException ∧ completedMonthsFromFirstActivity < 24)

/-- Section 1029.8.36.0.3.85. Captures 24% credit on verified eligible contract wages and filing gate. -/
def qualifiedDigitizationWageCredit (c : Context) (qualifiedCorporation documentsEnclosedWithReturn noSecondParagraphOverride : Prop) (verifiedQualifiedWages credit : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.85" ∧
    (qualifiedCorporation ∧ documentsEnclosedWithReturn ∧ noSecondParagraphOverride ∧ credit = verifiedQualifiedWages * 24 / 100)

/-- Section 1029.8.36.0.3.86. Captures repayment in later year linked to relevant digitization credit. -/
def digitizationContractRepaymentGate (c : Context) (corporationPaysUnderLegalObligation priorAssistanceReducedRelevantCredit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.86" ∧
    (corporationPaysUnderLegalObligation ∧ priorAssistanceReducedRelevantCredit)

/-- Section 1029.8.36.0.3.87. Captures deemed repayment of unreceived assistance that previously reduced wages and ceased to be expected. -/
def digitizationContractDeemedRepayment (c : Context) (assistanceReducedQualifyingWages receivedAssistance ceasedReasonablyExpectedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.87" ∧
    (assistanceReducedQualifyingWages ∧ ¬ receivedAssistance ∧ ceasedReasonablyExpectedInYear)

/-- Section 1029.8.36.0.3.88. Captures statutory inclusive eligibility period. -/
def mediaConversionEligibilityWindow (c : Context) (activityDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.88" ∧
    (20180328 ≤ activityDate ∧ activityDate ≤ 20251231)

/-- Section 1029.8.36.0.3.89. Captures standalone $20 million cost limit. -/
def standaloneMediaConversionCostLimit (c : Context) (memberOfAssociatedGroup : Prop) (limitDollars : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.89" ∧
    (¬ memberOfAssociatedGroup ∧ limitDollars = 20000000)

/-- Section 1029.8.36.0.3.90. Captures prescribed associated-group agreement and aggregate $20 million cap. -/
def associatedMediaGroupAgreementCap (c : Context) (allEligibleGroupMembersAgreed prescribedForm : Prop) (aggregateAllocatedDollars : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.90" ∧
    (allEligibleGroupMembersAgreed ∧ prescribedForm ∧ aggregateAllocatedDollars ≤ 20000000)

/-- Section 1029.8.36.0.3.91. Captures context of Ministerial attribution. -/
def ministerialMediaGroupAllocationGate (c : Context) (qualifiedMemberOfAssociatedGroup verifiedMissingOrDefectiveAgreementTrigger : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.91" ∧
    (qualifiedMemberOfAssociatedGroup ∧ verifiedMissingOrDefectiveAgreementTrigger)

/-- Section 1029.8.36.0.3.92. Captures override scope under sections 3.89–3.91. -/
def associatedMediaGroupSpecialOverride (c : Context) (groupMember qualifyingSpecialFiscalPeriodOrMemberCircumstances : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.92" ∧
    (groupMember ∧ qualifyingSpecialFiscalPeriodOrMemberCircumstances)

/-- Section 1029.8.36.0.3.93. Captures separate existence main-purpose criterion. -/
def mediaGroupSeparateExistenceInquiry (c : Context) (multipleCorporationsOrPartnerships reasonableToConsiderSpecifiedMainPurpose : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.93" ∧
    (multipleCorporationsOrPartnerships ∧ reasonableToConsiderSpecifiedMainPurpose)

/-- Section 1029.8.36.0.3.94. Captures verified membership requirement for cost limit rules. -/
def mediaAssociatedGroupDefinitionGate (c : Context) (allWithinVerifiedRelevantAssociationAndQualificationClasses : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.94" ∧
    (allWithinVerifiedRelevantAssociationAndQualificationClasses)

/-- Section 1029.8.36.0.3.95. Captures agreed-proportion share of partnership amount. -/
def mediaCorporatePartnershipShare (c : Context) (corporationMemberAtFiscalPeriodEnd : Prop) (agreedProportion amount share : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.95" ∧
    (corporationMemberAtFiscalPeriodEnd ∧ share = agreedProportion * amount)

/-- Section 1029.8.36.0.3.96. Captures direct corporation’s documentary credit gate. -/
def mediaConversionCorporateClaimGate (c : Context) (qualifiedCorporation enclosesRequiredDocumentsWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.96" ∧
    (qualifiedCorporation ∧ enclosesRequiredDocumentsWithReturn)

/-- Section 1029.8.36.0.3.97. Captures corporation’s partnership claimant class. -/
def mediaConversionPartnershipClaimGate (c : Context) (corporationNotExcluded memberOfQualifiedPartnershipAtPeriodEnd : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.97" ∧
    (corporationNotExcluded ∧ memberOfQualifiedPartnershipAtPeriodEnd)

/-- Section 1029.8.36.0.3.98. Captures credit bar for qualifying cessation of property use. -/
def mediaConversionPropertyUseBar (c : Context) (directCorporatePropertyExpenditure useEndedWithinStatutoryPeriod verifiedInvoluntaryException : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.98" ∧
    (directCorporatePropertyExpenditure ∧ useEndedWithinStatutoryPeriod ∧ ¬ verifiedInvoluntaryException)

/-- Section 1029.8.36.0.3.99. Captures analogous partnership property-use bar. -/
def mediaConversionPartnershipPropertyUseBar (c : Context) (partnershipPropertyExpenditure useEndedWithinStatutoryPeriod verifiedException : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.99" ∧
    (partnershipPropertyExpenditure ∧ useEndedWithinStatutoryPeriod ∧ ¬ verifiedException)

/-- Section 1029.8.36.0.3.100. Captures direct wage base reduction for government and other qualifying assistance. -/
def mediaConversionNetCorporateWages (c : Context) (qualifiedWages verifiedAttributableAssistance rawNetWages : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.100" ∧
    (rawNetWages = qualifiedWages - verifiedAttributableAssistance)

/-- Section 1029.8.36.0.3.101. Captures assistance adjustment context for corporate member’s credit. -/
def mediaConversionNetPartnershipExpenseScope (c : Context) (claimThroughQualifiedPartnership qualifyingAssistanceAffectsCosts : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.101" ∧
    (claimThroughQualifiedPartnership ∧ qualifyingAssistanceAffectsCosts)

/-- Section 1029.8.36.0.3.102. Captures direct repayment date and legal obligation conditions. -/
def mediaDirectRepaymentBefore2028 (c : Context) (corporationRepaysUnderLegalObligation : Prop) (paymentDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.102" ∧
    (corporationRepaysUnderLegalObligation ∧ paymentDate < 20280101)

/-- Section 1029.8.36.0.3.103. Captures partnership repayment date and legal obligation conditions. -/
def mediaPartnershipRepaymentBefore2028 (c : Context) (partnershipRepaysUnderLegalObligation : Prop) (paymentDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.103" ∧
    (partnershipRepaysUnderLegalObligation ∧ paymentDate < 20280101)

/-- Section 1029.8.36.0.3.104. Captures member and repayment cutoff for alternative pathway. -/
def mediaMemberRepaymentBefore2028 (c : Context) (corporatePartnershipMemberAtRelevantPeriodEnd verifiedRepayment : Prop) (paymentDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.104" ∧
    (corporatePartnershipMemberAtRelevantPeriodEnd ∧ verifiedRepayment ∧ paymentDate < 20280101)

/-- Section 1029.8.36.0.3.105. Captures deemed repayment for unreceived assistance previously reducing the covered basis. -/
def mediaDeemedRepaymentScope (c : Context) (assistanceReducedCoveredWagesOrPropertyCosts receivedAssistance ceasedReasonablyExpected : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.105" ∧
    (assistanceReducedCoveredWagesOrPropertyCosts ∧ ¬ receivedAssistance ∧ ceasedReasonablyExpected)

/-- Section 1029.8.36.0.3.106. Captures restricted computation scope for qualified expenditure. -/
def mediaPropertyExpenditureAdjustmentScope (c : Context) (computingSection396Or397Amount verifiedQualifiedExpenditureAdjustment : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.106" ∧
    (computingSection396Or397Amount ∧ verifiedQualifiedExpenditureAdjustment)

/-- Section 1029.8.36.0.3.107. Captures eligible employee employment context. -/
def mediaEmploymentCertificationScope (c : Context) (eligibleEmployeeOfQualifiedCorporationOrPartnership verifiedCertificationCondition : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.107" ∧
    (eligibleEmployeeOfQualifiedCorporationOrPartnership ∧ verifiedCertificationCondition)

/-- Section 1029.8.36.0.3.108. Captures contract condition for special certification rule. -/
def mediaContractCertificationScope (c : Context) (eligibleConversionContractOfQualifiedCorporationOrPartnership verifiedCertificationCondition : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.108" ∧
    (eligibleConversionContractOfQualifiedCorporationOrPartnership ∧ verifiedCertificationCondition)

/-- Section 1029.8.36.0.3.109. Captures employment and annual or part-year eligibility. -/
def mediaWorkerDefinitionScope (c : Context) (employeeOfCorporationOrPartnership inEligibleTaxYearOrFiscalPeriod verifiedOtherQualification : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.109" ∧
    (employeeOfCorporationOrPartnership ∧ inEligibleTaxYearOrFiscalPeriod ∧ verifiedOtherQualification)

/-- Section 1029.8.36.0.3.110. Captures corporate member agreed share for media wage credit. -/
def mediaWageCreditCorporatePartnerShare (c : Context) (corporationMemberAtFiscalPeriodEnd : Prop) (agreedProportion amount share : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.110" ∧
    (corporationMemberAtFiscalPeriodEnd ∧ share = agreedProportion * amount)

/-- Section 1029.8.36.0.3.111. Captures filing threshold for media wage claimant. -/
def mediaWageDirectDocumentaryGate (c : Context) (qualifiedCorporation enclosesThirdParagraphDocuments : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.111" ∧
    (qualifiedCorporation ∧ enclosesThirdParagraphDocuments)

/-- Section 1029.8.36.0.3.112. Captures member claimant class. -/
def mediaWagePartnerClaimGate (c : Context) (corporationNotExcluded qualifiedPartnershipMemberAtPeriodEnd : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.112" ∧
    (corporationNotExcluded ∧ qualifiedPartnershipMemberAtPeriodEnd)

/-- Section 1029.8.36.0.3.113. Captures December 17, 2020 exclusive deadline for late filing exception. -/
def lateMediaWageDocumentsCutoff (c : Context) (filedRequiredDocumentsUnderNamedThirdParagraph : Prop) (filingDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.3.113" ∧
    (filedRequiredDocumentsUnderNamedThirdParagraph ∧ filingDate < 20201217)

/-- Section 1029.8.36.0.3.114. Captures membership and special-rule scope. -/
def mediaWagePartnerSpecialPeriodGate (c : Context) (notExcluded qualifiedPartnershipMemberAtEndOfFiscalPeriod verifiedSpecialConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.114" ∧
    (notExcluded ∧ qualifiedPartnershipMemberAtEndOfFiscalPeriod ∧ verifiedSpecialConditions)

/-- Section 1029.8.36.0.3.115. Captures direct repayment route. -/
def mediaWageCorporateRepaymentGate (c : Context) (corporationRepaysUnderLegalObligation priorAssistanceReducedWageCredit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.115" ∧
    (corporationRepaysUnderLegalObligation ∧ priorAssistanceReducedWageCredit)

/-- Section 1029.8.36.0.3.116. Captures partnership repayment pathway. -/
def mediaWagePartnershipRepaymentGate (c : Context) (partnershipRepaysUnderLegalObligation priorAssistanceReducedWageCredit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.116" ∧
    (partnershipRepaysUnderLegalObligation ∧ priorAssistanceReducedWageCredit)

/-- Section 1029.8.36.0.3.117. Captures corporate member route. -/
def mediaWageMemberRepaymentGate (c : Context) (corporateMemberAtFiscalPeriodEnd verifiedAssistanceRepayment : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.117" ∧
    (corporateMemberAtFiscalPeriodEnd ∧ verifiedAssistanceRepayment)

/-- Section 1029.8.36.0.3.118. Captures deemed repayment cross-reference. -/
def mediaWageDeemedRepaymentScope (c : Context) (applyingSections3115Through3117 verifiedDeemingTrigger : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.118" ∧
    (applyingSections3115Through3117 ∧ verifiedDeemingTrigger)

/-- Section 1029.8.36.0.3.119. Captures employee scope for special certificate provision. -/
def mediaWageWorkerCertificationGate (c : Context) (eligibleEmployeeOfQualifiedCorporationOrPartnership verifiedExceptionalCertificateEvent : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.3.119" ∧
    (eligibleEmployeeOfQualifiedCorporationOrPartnership ∧ verifiedExceptionalCertificateEvent)

/-- Section 1029.8.36.0.17. Captures aggregate acquisition cost for qualified property. -/
def qualifiedPropertyAcquisitionCostAggregate (c : Context) (qualifiedProperty : Prop) (verifiedCostComponents : List Rat) (acquisitionCosts : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.17" ∧
    (qualifiedProperty ∧ acquisitionCosts = verifiedCostComponents.foldl (· + ·) 0)

/-- Section 1029.8.36.0.18. Captures historical $41,667 day-prorated amount for earliest branch. -/
def earlyNewEconomyCentreWageCap (c : Context) (carriesOrMayCarryOnBusinessInNewEconomyCentre : Prop) (yearEnd eligibleDays : Nat) (cap : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.18" ∧
    (carriesOrMayCarryOnBusinessInNewEconomyCentre ∧ yearEnd < 19990616 ∧ cap = 41667 * Std.Internal.mkRat eligibleDays 1 / 365)

/-- Section 1029.8.36.0.18.1. Captures override context for exempt corporation deeming. -/
def deemedExemptCorporationScope (c : Context) (applyingSections19Or20 qualifiesForDeemedExemption : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.18.1" ∧
    (applyingSections19Or20 ∧ qualifiesForDeemedExemption)

/-- Section 1029.8.36.0.18.2. Captures trigger classes for special year treatment. -/
def acquisitionControlElectionGate (c : Context) (specifiedAcquisitionOfControl specifiedElection : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.18.2" ∧
    (specifiedAcquisitionOfControl ∨ specifiedElection)

/-- Section 1029.8.36.0.19. Captures documentary conditions for exempt corporation wage credit. -/
def exemptCorporationWageCreditGate (c : Context) (exemptCorporation documentsEnclosedWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.19" ∧
    (exemptCorporation ∧ documentsEnclosedWithReturn)

/-- Section 1029.8.36.0.20. Captures first-year pathway subject to statutory priority. -/
def exemptFirstYearCreditGate (c : Context) (exemptCorporation qualifyingFirstTaxationYear fourthParagraphOverride : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.20" ∧
    (exemptCorporation ∧ qualifyingFirstTaxationYear ∧ ¬ fourthParagraphOverride)

/-- Section 1029.8.36.0.21. Captures overlap gate for centre corporation. -/
def newEconomyCentreSplitYearScope (c : Context) (corporationCarriesOrMayCarryOnBusinessInNewEconomyCentre taxYearOverlapsQualifyingPeriod : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.21" ∧
    (corporationCarriesOrMayCarryOnBusinessInNewEconomyCentre ∧ taxYearOverlapsQualifyingPeriod)

/-- Section 1029.8.36.0.21.1. Captures overlap gate for IT centre corporation. -/
def informationTechnologyCentreSplitYearScope (c : Context) (carriesOrMayCarryOnBusinessInInformationTechnologyCentre taxYearOverlapsQualifyingPeriod : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.21.1" ∧
    (carriesOrMayCarryOnBusinessInInformationTechnologyCentre ∧ taxYearOverlapsQualifyingPeriod)

/-- Section 1029.8.36.0.21.2. Captures legal centre and period conditions for special computation. -/
def biotechnologyCentreAmountScope (c : Context) (carriesOrMayCarryOnBusinessInBiotechnologyCentre verifiedApplicablePeriod : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.21.2" ∧
    (carriesOrMayCarryOnBusinessInBiotechnologyCentre ∧ verifiedApplicablePeriod)

/-- Section 1029.8.36.0.22. Captures filing and corporation/site eligibility. -/
def designatedSiteSpecifiedCorporationGate (c : Context) (specifiedCorporationForDesignatedSite documentsEnclosedWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.22" ∧
    (specifiedCorporationForDesignatedSite ∧ documentsEnclosedWithReturn)

/-- Section 1029.8.36.0.22.1. Captures legal eligibility for special site computation. -/
def specifiedBiotechnologyCentreAmountGate (c : Context) (qualifyingBiotechnologyCentreCorporation verifiedSpecialPeriod : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.22.1" ∧
    (qualifyingBiotechnologyCentreCorporation ∧ verifiedSpecialPeriod)

/-- Section 1029.8.36.0.23. Captures paragraph a wage component for sections 19 and 20. -/
def exemptWageCreditBaseComponent (c : Context) (qualifiedWages : Rat) (fortyPercentComponent : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.23" ∧
    (fortyPercentComponent = qualifiedWages * 40 / 100)

/-- Section 1029.8.36.0.24. Captures designated-site wage claim computation scope. -/
def specifiedSiteWageComputationScope (c : Context) (applyingSection22FirstParagraph coveredSpecifiedWages : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.24" ∧
    (applyingSection22FirstParagraph ∧ coveredSpecifiedWages)

/-- Section 1029.8.36.0.25. Captures alternate entity classes and qualified property prerequisite. -/
def qualifiedPropertyCreditGate (c : Context) (exemptCorporation specifiedCorporationForBiotechnologyCentre qualifyingProperty : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.25" ∧
    ((exemptCorporation ∨ specifiedCorporationForBiotechnologyCentre) ∧ qualifyingProperty)

/-- Section 1029.8.36.0.25.0.1. Captures bar overriding section 25 qualified property credit. -/
def qualifiedPropertyOverrideGate (c : Context) (wouldQualifyUnderSection25 verifiedStatutoryBar : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.25.0.1" ∧
    (wouldQualifyUnderSection25 ∧ verifiedStatutoryBar)

/-- Section 1029.8.36.0.25.1. Captures legal corporation and centre condition. -/
def exemptBiotechnologyPropertyCreditGate (c : Context) (exemptCorporation carriesOrMayCarryOnBusinessInBiotechnologyCentre : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.25.1" ∧
    (exemptCorporation ∧ carriesOrMayCarryOnBusinessInBiotechnologyCentre)

/-- Section 1029.8.36.0.25.2. Captures special computation scope for centre business. -/
def biotechnologyPropertyCreditAdjustmentScope (c : Context) (qualifyingBiotechnologyCentreBusiness verifiedSpecialPeriodContext : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.25.2" ∧
    (qualifyingBiotechnologyCentreBusiness ∧ verifiedSpecialPeriodContext)

/-- Section 1029.8.36.0.27. Captures denial notwithstanding chapter provisions. -/
def exemptCorporationCreditDenialScope (c : Context) (exemptCorporation verifiedStatutoryDenial : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.27" ∧
    (exemptCorporation ∧ verifiedStatutoryDenial)

/-- Section 1029.8.36.0.28. Captures common denial for named centre credits. -/
def multipleCentreCreditsBarScope (c : Context) (claimUnderNamedCentreCredit verifiedDisqualifyingCondition : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.28" ∧
    (claimUnderNamedCentreCredit ∧ verifiedDisqualifyingCondition)

/-- Section 1029.8.36.0.29. Captures assistance adjustment scope. -/
def centreCreditAssistanceAdjustmentGate (c : Context) (computingNamedCentreCredit attributableAssistanceOrBenefit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.29" ∧
    (computingNamedCentreCredit ∧ attributableAssistanceOrBenefit)

/-- Section 1029.8.36.0.29.1. Captures adjustment scope for alternative centre credit. -/
def alternativeCentreCreditAssistanceGate (c : Context) (computingNamedAlternativeCentreCredit attributableAssistanceOrBenefit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.29.1" ∧
    (computingNamedAlternativeCentreCredit ∧ attributableAssistanceOrBenefit)

/-- Section 1029.8.36.0.30. Captures repayment gateway for prior centre credit. -/
def centreWageCreditRepaymentGate (c : Context) (corporationPaysInRepaymentYear legalRepaymentObligation relevantPriorAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.30" ∧
    (corporationPaysInRepaymentYear ∧ legalRepaymentObligation ∧ relevantPriorAssistance)

/-- Section 1029.8.36.0.31. Captures exclusive 2015 cutoff and legally required repayment. -/
def centreCreditRepaymentBefore2015 (c : Context) (corporationRepaysUnderLegalObligation : Prop) (repaymentDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.31" ∧
    (corporationRepaysUnderLegalObligation ∧ repaymentDate < 20150101)

/-- Section 1029.8.36.0.32. Captures repayment context for affected property credit. -/
def centreQualifiedPropertyRepaymentGate (c : Context) (corporateRepaymentYear legalRepaymentObligation relevantPriorPropertyAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.32" ∧
    (corporateRepaymentYear ∧ legalRepaymentObligation ∧ relevantPriorPropertyAssistance)

/-- Section 1029.8.36.0.32.1. Captures rental-assistance repayment context. -/
def centreRentalRepaymentGate (c : Context) (corporateRepaymentYear legalRepaymentObligation relevantPriorRentalAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.32.1" ∧
    (corporateRepaymentYear ∧ legalRepaymentObligation ∧ relevantPriorRentalAssistance)

/-- Section 1029.8.36.0.33. Captures first-paragraph wage assistance deemed repayment conditions. -/
def wageAssistanceDeemedRepaymentScope (c : Context) (assistanceReducedQualifyingOrSpecifiedWages receivedAssistance ceasedReasonablyExpectedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.33" ∧
    (assistanceReducedQualifyingOrSpecifiedWages ∧ ¬ receivedAssistance ∧ ceasedReasonablyExpectedInYear)

/-- Section 1029.8.36.0.34. Captures first-paragraph qualified property or rental assistance deemed repayment conditions. -/
def propertyAssistanceDeemedRepaymentScope (c : Context) (assistanceReducedCoveredPropertyOrRentalCosts receivedAssistance ceasedReasonablyExpectedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.34" ∧
    (assistanceReducedCoveredPropertyOrRentalCosts ∧ ¬ receivedAssistance ∧ ceasedReasonablyExpectedInYear)

/-- Section 1029.8.36.0.35. Captures basis adjustment context. -/
def qualifiedPropertyCostsAdjustmentGate (c : Context) (acquisitionCostsOrRentalExpenseOfQualifiedProperty verifiedAdjustmentComponent : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.35" ∧
    (acquisitionCostsOrRentalExpenseOfQualifiedProperty ∧ verifiedAdjustmentComponent)

/-- Section 1029.8.36.0.35.1. Captures special rental expense reduction context. -/
def eligibleFacilityRentalAdjustmentGate (c : Context) (eligibleFacilityRentalExpense verifiedRequiredReduction : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.35.1" ∧
    (eligibleFacilityRentalExpense ∧ verifiedRequiredReduction)

/-- Section 1029.8.36.0.36. Captures benefit obtained, entitled or reasonably expected in property context. -/
def thirdPartyAssistanceForQualifiedPropertyGate (c : Context) (acquisitionOrLeaseOfQualifiedProperty anyPersonOrPartnershipHasOrExpectsAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.36" ∧
    (acquisitionOrLeaseOfQualifiedProperty ∧ anyPersonOrPartnershipHasOrExpectsAssistance)

/-- Section 1029.8.36.0.36.1. Captures assistance attribution gate for eligible lease. -/
def thirdPartyAssistanceForEligibleFacilityGate (c : Context) (leaseOfEligibleFacility anyPersonOrPartnershipHasOrExpectsAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.36.1" ∧
    (leaseOfEligibleFacility ∧ anyPersonOrPartnershipHasOrExpectsAssistance)

/-- Section 1029.8.36.0.94. Captures associated-group definition for archived ethanol credit. -/
def ethanolAssociatedGroupMembership (c : Context) (corporationsAssociatedInYear everyCorporationQualifiedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.94" ∧
    (corporationsAssociatedInYear ∧ everyCorporationQualifiedInYear)

/-- Section 1029.8.36.0.94.1. Captures date and statutory inventory context. -/
def mixedEthanolTaxAccountingGate (c : Context) (qualifiedCorporation producedEligibleEthanolInQuebec mixedReservoir : Prop) (eventDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.94.1" ∧
    (qualifiedCorporation ∧ producedEligibleEthanolInQuebec ∧ mixedReservoir ∧ 20110317 < eventDate)

/-- Section 1029.8.36.0.95. Captures corporate filing gate for archived ethanol credit. -/
def ethanolCreditFilingGate (c : Context) (qualifiedCorporation enclosesRequiredDocumentsWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.95" ∧
    (qualifiedCorporation ∧ enclosesRequiredDocumentsWithReturn)

/-- Section 1029.8.36.0.96. Captures statutory standalone monthly litre ceiling. -/
def standaloneEthanolMonthlyProductionCeiling (c : Context) (memberOfAssociatedGroup : Prop) (daysInMonth ceilingLitres : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.96" ∧
    (¬ memberOfAssociatedGroup ∧ ceilingLitres = 821917 * daysInMonth)

/-- Section 1029.8.36.0.96.1. Captures statutory bar on conflicting credit treatment. -/
def ethanolCreditConflictBarGate (c : Context) (wouldClaimSection95 verifiedDisqualifyingOverlap : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.96.1" ∧
    (wouldClaimSection95 ∧ verifiedDisqualifyingOverlap)

/-- Section 1029.8.36.0.99. Captures assistance and benefit amounts aggregated under section 99. -/
def ethanolCreditAssistanceAggregation (c : Context) (verifiedGovernmentOrNonGovernmentAssistance verifiedBenefitOrAdvantage aggregate : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.99" ∧
    (aggregate = verifiedGovernmentOrNonGovernmentAssistance + verifiedBenefitOrAdvantage)

/-- Section 1029.8.36.0.101. Captures prior credit as prerequisite to later repayment treatment. -/
def ethanolCreditAssistancePaidLaterGate (c : Context) (deemedPaymentUnderSection95 verifiedLaterAssistanceRepaymentCondition : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.101" ∧
    (deemedPaymentUnderSection95 ∧ verifiedLaterAssistanceRepaymentCondition)

/-- Section 1029.8.36.0.102. Captures deemed payment dependency. -/
def ethanolAssistanceDeemedPaymentScope (c : Context) (applyingSection101 verifiedDeemedPaymentTrigger : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.102" ∧
    (applyingSection101 ∧ verifiedDeemedPaymentTrigger)

/-- Section 1029.8.36.0.103. Captures associated group definition for cellulosic credit. -/
def cellulosicEthanolAssociatedGroupMembership (c : Context) (corporationsAssociatedInYear everyCorporationQualifiedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.103" ∧
    (corporationsAssociatedInYear ∧ everyCorporationQualifiedInYear)

/-- Section 1029.8.36.0.104. Captures statutory inventory context. -/
def mixedCellulosicEthanolTaxAccountingGate (c : Context) (qualifiedCorporation producedEligibleCellulosicEthanolInQuebec mixedReservoir : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.104" ∧
    (qualifiedCorporation ∧ producedEligibleCellulosicEthanolInQuebec ∧ mixedReservoir)

/-- Section 1029.8.36.0.105. Captures documentary claim prerequisites. -/
def cellulosicCreditFilingGate (c : Context) (qualifiedCorporation enclosesRequiredDocumentsWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.105" ∧
    (qualifiedCorporation ∧ enclosesRequiredDocumentsWithReturn)

/-- Section 1029.8.36.0.106. Captures standalone cellulosic monthly litre ceiling. -/
def standaloneCellulosicMonthlyCeiling (c : Context) (memberOfAssociatedGroup : Prop) (daysInMonth ceilingLitres : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.106" ∧
    (¬ memberOfAssociatedGroup ∧ ceilingLitres = 821917 * daysInMonth)

/-- Section 1029.8.36.0.106.0.1. Captures statutory credit conflict bar. -/
def cellulosicCreditConflictBarGate (c : Context) (wouldClaimSection105 verifiedDisqualifyingOverlap : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.0.1" ∧
    (wouldClaimSection105 ∧ verifiedDisqualifyingOverlap)

/-- Section 1029.8.36.0.106.1. Captures associated group definition for biodiesel credit. -/
def biodieselAssociatedGroupMembership (c : Context) (corporationsAssociatedInYear everyCorporationQualifiedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.1" ∧
    (corporationsAssociatedInYear ∧ everyCorporationQualifiedInYear)

/-- Section 1029.8.36.0.106.2. Captures direct corporate filing prerequisites. -/
def biodieselCreditFilingGate (c : Context) (qualifiedCorporation enclosesRequiredDocumentsWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.2" ∧
    (qualifiedCorporation ∧ enclosesRequiredDocumentsWithReturn)

/-- Section 1029.8.36.0.106.3. Captures standalone biodiesel monthly production ceiling. -/
def standaloneBiodieselMonthlyCeiling (c : Context) (memberOfAssociatedGroup : Prop) (daysInMonth ceilingLitres : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.106.3" ∧
    (¬ memberOfAssociatedGroup ∧ ceilingLitres = 821917 * daysInMonth)

/-- Section 1029.8.36.0.106.3.1. Captures statutory bar gate under competing rules. -/
def biodieselCreditConflictBarGate (c : Context) (wouldClaimSection1062 verifiedDisqualifyingOverlap : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.3.1" ∧
    (wouldClaimSection1062 ∧ verifiedDisqualifyingOverlap)

/-- Section 1029.8.36.0.106.4. Captures assistance and benefits subtracted in credit calculation. -/
def biodieselCreditAssistanceAggregation (c : Context) (verifiedGovernmentOrNonGovernmentAssistance verifiedBenefitOrAdvantage aggregate : Rat) : Prop :=
  c.sectionApplies "1029.8.36.0.106.4" ∧
    (aggregate = verifiedGovernmentOrNonGovernmentAssistance + verifiedBenefitOrAdvantage)

/-- Section 1029.8.36.0.106.5. Captures earlier credit prerequisite for later assistance repayment. -/
def biodieselCreditLaterRepaymentGate (c : Context) (deemedPaymentUnderSection1062 verifiedLaterRepaymentCondition : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.5" ∧
    (deemedPaymentUnderSection1062 ∧ verifiedLaterRepaymentCondition)

/-- Section 1029.8.36.0.106.6. Captures dependent payment deeming context. -/
def biodieselDeemedPaymentScope (c : Context) (applyingSection1065 verifiedDeemedPaymentEvent : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.6" ∧
    (applyingSection1065 ∧ verifiedDeemedPaymentEvent)

/-- Section 1029.8.36.0.106.7. Captures associated company qualification for oil credit. -/
def pyrolysisOilAssociatedGroupMembership (c : Context) (corporationsAssociatedInYear everyCorporationQualifiedInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.7" ∧
    (corporationsAssociatedInYear ∧ everyCorporationQualifiedInYear)

/-- Section 1029.8.36.0.106.8. Captures statutory inventory and event date context. -/
def pyrolysisOilMixedInventoryTaxGate (c : Context) (qualifiedCorporation producedEligiblePyrolysisOilInQuebec mixedReservoir : Prop) (eventDate : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.106.8" ∧
    (qualifiedCorporation ∧ producedEligiblePyrolysisOilInQuebec ∧ mixedReservoir ∧ 20180331 < eventDate)

/-- Section 1029.8.36.0.106.9. Captures documentary threshold for oil credit. -/
def pyrolysisOilCorporateClaimGate (c : Context) (qualifiedCorporation enclosesRequiredDocumentsWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.0.106.9" ∧
    (qualifiedCorporation ∧ enclosesRequiredDocumentsWithReturn)

/-- Section 1029.8.36.0.106.10. Captures associated group allocation branch for monthly or part-month litre ceiling. -/
def pyrolysisOilAssociatedGroupCeilingGate (c : Context) (memberOfAssociatedGroup qualifyingAgreementOrMinisterialAllocation verifiedThirdParagraphCondition : Prop) (allocatedLitres groupCeiling : Nat) : Prop :=
  c.sectionApplies "1029.8.36.0.106.10" ∧
    (memberOfAssociatedGroup ∧ qualifyingAgreementOrMinisterialAllocation ∧ verifiedThirdParagraphCondition ∧ groupCeiling = allocatedLitres)

end QuebecLaw.TaxationAct.Provisions5841To6040
