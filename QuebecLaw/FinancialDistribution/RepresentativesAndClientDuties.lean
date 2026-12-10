namespace QuebecLaw.FinancialDistribution.RepresentativesAndClientDuties

inductive ClaimsAdjusterEdition where
  | french
  | english

inductive Sector where
  | personsInsurance
  | groupPersonsInsurance
  | damageInsurance
  | claimsAdjustment
  | financialPlanning
  | mortgageBrokerage

/-- Section 1. Four statutory representative classes. -/
def representative
    (insuranceRepresentative claimsAdjuster financialPlanner mortgageBroker : Prop) : Prop :=
  insuranceRepresentative ∨ claimsAdjuster ∨ financialPlanner ∨ mortgageBroker

/-- Section 2. Four insurance representative subclasses. -/
def insuranceRepresentative
    (personsInsurance groupInsurance damageAgent damageBroker : Prop) : Prop :=
  personsInsurance ∨ groupInsurance ∨ damageAgent ∨ damageBroker

/-- Section 3. Individual insurance or annuity distributor and two exclusions. -/
def personsInsuranceRepresentative
    (naturalPerson offersIndividualPersonsInsuranceOrAnnuities qualifyingAudience specifiedGroupAdhesionRole benefitAssociationMemberOfferingItsPolicies : Prop) : Prop :=
  naturalPerson ∧ offersIndividualPersonsInsuranceOrAnnuities ∧ qualifyingAudience ∧ ¬ specifiedGroupAdhesionRole ∧ ¬ benefitAssociationMemberOfferingItsPolicies

/-- Section 4. Group products and actuarial capacity exclusion. -/
def groupInsuranceRepresentative
    (naturalPerson offersGroupPersonsInsuranceOrAnnuities actuarialCapacity : Prop) : Prop :=
  naturalPerson ∧ offersGroupPersonsInsuranceOrAnnuities ∧ ¬ actuarialCapacity

/-- Section 5. Direct public offers for insurer firm or exclusive single-insurer firm. -/
def damageInsuranceAgent
    (naturalPerson offersDamageProductsDirectlyToPublic actsForFirmThatIsInsurer actsForFirmExclusivelyContractedToOneDamageInsurer : Prop) : Prop :=
  naturalPerson ∧ offersDamageProductsDirectlyToPublic ∧ (actsForFirmThatIsInsurer ∨ actsForFirmExclusivelyContractedToOneDamageInsurer)

/-- Section 6. Public or distributor-facing damage brokerage routes. -/
def damageInsuranceBroker
    (naturalPerson publicOfferRangeFromSeveralInsurers offersFromOneOrMoreInsurersToQualifyingDistributionEntity : Prop) : Prop :=
  naturalPerson ∧ (publicOfferRangeFromSeveralInsurers ∨ offersFromOneOrMoreInsurersToQualifyingDistributionEntity)

/-- Section 7. Customs-broker capacity excludes damage agent/broker classification. -/
def customsBrokerDamageRoleExcluded
    (customsBroker offersInsuranceInCustomsBrokerCapacity : Prop) : Prop :=
  customsBroker ∧ offersInsuranceInCustomsBrokerCapacity

/-- Section 7.1. Suretyship excluded irrespective of product designation. -/
def suretyshipExcludedFromInsuranceProducts
    (suretyshipContract : Prop) : Prop :=
  suretyshipContract

/-- Section 8. Authorized insurer status subject to two exclusions. -/
def insurerUnderAct
    (authorizedUnderInsurersAct selfRegulatoryOrganizationAuthorizedForProfessionalLiability authorizedReciprocalUnion : Prop) : Prop :=
  authorizedUnderInsurersAct ∧ ¬ selfRegulatoryOrganizationAuthorizedForProfessionalLiability ∧ ¬ authorizedReciprocalUnion

/-- Section 10. Separate French disjunctive and English conjunctive readings of loss-adjustment duties. -/
def claimsAdjuster
    (edition : ClaimsAdjusterEdition) (naturalPerson damageInsurance investigatesLoss appraisesDamage negotiatesSettlement statutoryExclusion : Prop) : Prop :=
  naturalPerson ∧ damageInsurance ∧ ¬ statutoryExclusion ∧ (match edition with | .french => investigatesLoss ∨ appraisesDamage ∨ negotiatesSettlement | .english => investigatesLoss ∧ appraisesDamage ∧ negotiatesSettlement)

/-- Section 10.1. AMF may temporarily authorize three adjustment categories in exceptional circumstances. -/
def exceptionalAdjusterPermission
    (exceptionalCircumstances withinPeriod meetsAuthorityConditions certifiedDamageAgentOrBroker formerlyCertifiedClaimsAdjuster authorizedClaimsAdjusterOutsideQuebec : Prop) : Prop :=
  exceptionalCircumstances ∧ withinPeriod ∧ meetsAuthorityConditions ∧ (certifiedDamageAgentOrBroker ∨ formerlyCertifiedClaimsAdjuster ∨ authorizedClaimsAdjusterOutsideQuebec)

/-- Section 11. Natural person using financial planner title. -/
def financialPlanner
    (naturalPerson usesFinancialPlannerTitle : Prop) : Prop :=
  naturalPerson ∧ usesFinancialPlannerTitle

/-- Section 11.1. Brokerage for others with loan-contingent remuneration and immovable security. -/
def mortgageBroker
    (naturalPerson actsForOthers remuneratedContingentOnLoan brokerageRelatedToLoanWithImmovableHypothec : Prop) : Prop :=
  naturalPerson ∧ actsForOthers ∧ remuneratedContingentOnLoan ∧ brokerageRelatedToLoanWithImmovableHypothec

/-- Section 11.2. Four exclusions. Paragraph 4 is repealed. -/
def mortgageBrokerExclusion
    (listedProfessionalWithinFunctions charteredAccountantInGoodStanding actsOnlyForMortgageCreditorOrItsFinancialGroup regulatedProfessionalOrPerson ancillaryMereReferral : Prop) : Prop :=
  listedProfessionalWithinFunctions ∨ charteredAccountantInGoodStanding ∨ actsOnlyForMortgageCreditorOrItsFinancialGroup ∨ (regulatedProfessionalOrPerson ∧ ancillaryMereReferral)

/-- Section 12. Certificate requirement subject to Title VIII. -/
def representativeActivityPermitted
    (actsAsOrPurportsToBeRepresentative appropriateAuthorityCertificate titleEightException : Prop) : Prop :=
  actsAsOrPurportsToBeRepresentative → (appropriateAuthorityCertificate ∨ titleEightException)

/-- Section 13. Practice only in certificate-authorized sectors or classes. -/
def authorizedSector
    (sector : Sector) (certificateCovers : Sector → Prop) : Prop :=
  certificateCovers sector

/-- Section 14. Three practice structures and transaction-specific firm disclosure. -/
def practiceStructureCompliant
    (actsForFirm registeredIndependent memberOrEmployeeOfOneIndependentPartnership actsForSeveralFirms identifiesCurrentFirm : Prop) : Prop :=
   (actsForFirm ∨ registeredIndependent ∨ memberOrEmployeeOfOneIndependentPartnership) ∧ (actsForSeveralFirms → identifiesCurrentFirm)

/-- Section 15. Remuneration cannot be claimed or received after section 12 or 14 breach. -/
def remunerationBar
    (breachSection12 breachSection14 remunerationForCoveredProductOrService : Prop) : Prop :=
   (breachSection12 ∨ breachSection14) ∧ remunerationForCoveredProductOrService

/-- Section 16. Honesty, loyalty, competence and professional integrity. -/
def representativeConductCompliant
    (honesty loyalty competence professionalIntegrity : Prop) : Prop :=
  honesty ∧ loyalty ∧ competence ∧ professionalIntegrity

/-- Section 17. Disclose additional remuneration and regulated benefits where customer compensation required. -/
def compensationDisclosureCompliant
    (requiresCompensationFromCustomer disclosesOtherRemunerationAndPrescribedBenefitsAsRequired : Prop) : Prop :=
  requiresCompensationFromCustomer → disclosesOtherRemunerationAndPrescribedBenefitsAsRequired

/-- Section 18. Bars tied insurance, undue pressure and fraudulent tactics. -/
def prohibitedSalesConduct
    (conditionsContractOnInsurance unduePressure fraudulentInducement : Prop) : Prop :=
  conditionsContractOnInsurance ∨ unduePressure ∨ fraudulentInducement

/-- Section 19. Prescribed ten-day rescission notice for simultaneous insurance, subject to short-term exception. -/
def insuranceRescissionNoticeRequired
    (representativeCausesInsuranceWhenContractMade insuranceEndsWithinTenDays : Prop) : Prop :=
  representativeCausesInsuranceWhenContractMade ∧ ¬ insuranceEndsWithinTenDays

/-- Section 20. Ten-day registered-mail rescission, excluding short-term contract; first contract retains its effects. -/
def simultaneousInsuranceRescissionAvailable
    (daysSinceSigning : Nat) (simultaneousInsurance registeredMail expiresWithinTenDays : Prop) : Prop :=
  simultaneousInsurance ∧ registeredMail ∧ daysSinceSigning ≤ 10 ∧ ¬ expiresWithinTenDays

/-- Section 20.1. AMF regulatory power for further rescission or cancellation routes. -/
def authorityMayRegulateAdditionalTermination
    (insurerInsuranceOrAnnuityContractOrSubscription otherRescissionOrCancellationConditionsOrProcedure : Prop) : Prop :=
  insurerInsuranceOrAnnuityContractOrSubscription ∧ otherRescissionOrCancellationConditionsOrProcedure

/-- Section 21. General alteration bar with bundle-terms exception for remainder. -/
def simultaneousContractClauseCompliant
    (altersContractOnInsuranceRescissionOrCancellation onlyRemovesFavourableTermsFromCombinedContractsForRemainder : Prop) : Prop :=
  altersContractOnInsuranceRescissionOrCancellation → onlyRemovesFavourableTermsFromCombinedContractsForRemainder

/-- Section 22. Prescribed notice of debtor choice of insurance when loan insurance required. -/
def borrowerChoiceNoticeRequired
    (coveredFinancingProvider financesPurchaseOfGoodsOrServices requiresRepaymentGuaranteeInsurance : Prop) : Prop :=
  coveredFinancingProvider ∧ financesPurchaseOfGoodsOrServices ∧ requiresRepaymentGuaranteeInsurance

/-- Section 23. Disclosure to attached or current acting firm establishment, subject to lawful recipient rule. -/
def clientInformationDisclosureCompliant
    (allCollectedInformationSentToApplicableEstablishment onlyDisclosedToRecipientsAuthorizedByLaw : Prop) : Prop :=
  allCollectedInformationSentToApplicableEstablishment ∧ onlyDisclosedToRecipientsAuthorizedByLaw

/-- Section 24. Commission sharing through represented firm or independent partnership. -/
def commissionShareReceiptCompliant
    (receivesCommissionShare throughFirmOrIndependentPartnershipRepresented : Prop) : Prop :=
  receivesCommissionShare → throughFirmOrIndependentPartnershipRepresented

/-- Section 25. Right to consult organizational information requires statutory access. -/
def recordConsultationCompliant
    (actsForFirmOrIndependentPartnership consultsItsInformation authorizedUnder91And92 : Prop) : Prop :=
   (actsForFirmOrIndependentPartnership ∧ consultsItsInformation) → authorizedUnder91And92

/-- Section 26. Risk placement relationship disclosure. -/
def businessRelationshipDisclosureCompliant
    (placingRisk qualifyingBusinessRelationship disclosedToCounterparty : Prop) : Prop :=
   (placingRisk ∧ qualifyingBusinessRelationship) → disclosedToCounterparty

/-- Section 27. Needs assessment, authorized advice and available suitable product. -/
def insuranceAdviceCompliant
    (inquiredIntoSituationAndAssessedNeeds appropriateAdviceWithinAuthorizedSectors canOfferSuitableProduct offersSuitableProduct : Prop) : Prop :=
  inquiredIntoSituationAndAssessedNeeds ∧ appropriateAdviceWithinAuthorizedSectors ∧ (canOfferSuitableProduct → offersSuitableProduct)

/-- Section 28. Pre-contract product and coverage explanation, with disclosure and explanation of exclusions. -/
def precontractInsuranceExplanationCompliant
    (beforeContract describesProductAgainstNeeds specifiesCoverage particularExclusions existClearExclusionsExplanation : Prop) : Prop :=
  beforeContract ∧ describesProductAgainstNeeds ∧ specifiesCoverage ∧ (particularExclusions → existClearExclusionsExplanation)

/-- Section 29. Counter/credit assignment bar with four exceptions. -/
def insuranceRepresentativeAssignmentCompliant
    (currentCounterTransactionOrCreditOperation creditReferral appropriateCreditAdvice insurancePurchaseOrInvestmentCredit governmentOrderedCreditOperation : Prop) : Prop :=
  currentCounterTransactionOrCreditOperation → (creditReferral ∨ appropriateCreditAdvice ∨ insurancePurchaseOrInvestmentCredit ∨ governmentOrderedCreditOperation)

/-- Section 3. An insurance-of-persons representative can enroll a person in group coverage. -/
def maySecureGroupAdhesion (personsInsuranceRepresentative groupInsuranceOrAnnuityContract :
    Prop) : Prop :=
  personsInsuranceRepresentative ∧ groupInsuranceOrAnnuityContract

/-- Section 10. The technology route is limited by domicile, employer and supervision. -/
def supervisedTechnologyExclusion (domiciledInCanada qualifyingEmployer onlyInformationTechnology
    directCompensationAutoClaim autoGlassBreakage settlementRoute supervisesAsRequired : Prop)
    (settlementDollars : Nat) : Prop :=
  domiciledInCanada ∧ qualifyingEmployer ∧ onlyInformationTechnology ∧ supervisesAsRequired ∧
    (directCompensationAutoClaim ∨ autoGlassBreakage ∨
      (settlementRoute ∧ settlementDollars ≤ 7500))

def adjustmentFunctionExcluded (nonInsuranceActivity performsAutomobileDamageAppraisal
    supervisedTechnologyExclusionApplies : Prop) : Prop :=
  nonInsuranceActivity ∨ performsAutomobileDamageAppraisal ∨ supervisedTechnologyExclusionApplies

/-- Section 10.1. Temporary increased settlement ceiling. -/
def exceptionalCeilingAuthorized (exceptionalCircumstances withinAuthorityPeriod : Prop)
    (ceilingDollars : Nat) : Prop :=
  exceptionalCircumstances ∧ withinAuthorityPeriod ∧ 7500 < ceilingDollars

def exceptionalDecisionPublishedAndEffective (decisionDate effectiveDate : Nat)
    (laterDateDetermined publishedInAuthorityBulletin : Prop) : Prop :=
  publishedInAuthorityBulletin ∧ (effectiveDate = decisionDate ∨
    (decisionDate < effectiveDate ∧ laterDateDetermined))

/-- Section 12. Publicity on behalf of a financial institution is separately permitted. -/
def certificateFreeInsurancePublicity (actsForFinancialInstitution onlyInvitesPublicByPublicity :
    Prop) : Prop :=
  actsForFinancialInstitution ∧ onlyInvitesPublicByPublicity

/-- Section 26. Listed relationship sources include direct or indirect ownership. -/
def insuranceBusinessRelationship (representativeOrFirmRelationshipEstablished
    insurerInterestInFirm firmInterestInInsurer prescribedBenefitOrOtherInterest : Prop) : Prop :=
  representativeOrFirmRelationshipEstablished ∨ insurerInterestInFirm ∨ firmInterestInInsurer ∨
    prescribedBenefitOrOtherInterest

/-- Section 29. A counter is defined by the financial institution transactions it conducts. -/
def isCounter (currentDepositsAndWithdrawalsAtPlaceForFinancialInstitution : Prop) : Prop :=
  currentDepositsAndWithdrawalsAtPlaceForFinancialInstitution

def governmentCreditOrderNoticeTimely (daysAdvanceNotice : Nat) : Prop :=
  60 ≤ daysAdvanceNotice

end QuebecLaw.FinancialDistribution.RepresentativesAndClientDuties
