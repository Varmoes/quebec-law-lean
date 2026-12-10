import Std

namespace QuebecLaw.TaxationAct.Provisions5161To5370

/-- I-3, s. 985.8.7. Models validity of receipts from before registration annulment in verified circumstances. -/
def receiptValidityBeforeAnnulment (verifiedApplicableVersion : Prop)
    (prescribedReceiptBeforeAnnulment validIfRegistered deemedValid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedReceiptBeforeAnnulment ∧ validIfRegistered → deemedValid)

/-- I-3, s. 985.9. Models A/365 × B given independently established B. -/
def charityQuotaDayProration (verifiedApplicableVersion : Prop)
    (daysInYear statutoryBase amount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (365 * amount = daysInYear * statutoryBase)

/-- I-3, s. 985.9.4. Models one authorization route. -/
def ministerCharityQuotaPeriodAuthority (verifiedApplicableVersion : Prop)
    (coveredDetermination ministerAuthorizedChangeToPeriods : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDetermination ∧ ministerAuthorizedChangeToPeriods)

/-- I-3, s. 985.14. Models receipt inclusion subject to exclusions. -/
def charityGiftsInclusion (verifiedApplicableVersion : Prop)
    (giftReceivedInYear excludedGift included : Prop) : Prop :=
  verifiedApplicableVersion ∧ (giftReceivedInYear ∧ ¬ excludedGift → included)

/-- I-3, s. 985.17. Models explicit exclusions in income calculation. -/
def charitableTrustFoundationSection657Exclusion (verifiedApplicableVersion : Prop)
    (charitableFoundationTrust section657AOrBApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (charitableFoundationTrust → ¬ section657AOrBApplies)

/-- I-3, s. 985.20. Models permitted ordinal tax-year offsets. -/
def charityDisbursementExcessYearWindow (verifiedApplicableVersion : Prop)
    (originYear applicationYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (applicationYear + 1 = originYear ∨ (originYear < applicationYear ∧ applicationYear ≤ originYear + 5))

/-- I-3, s. 985.21. Models difference after quota. -/
def charityDisbursementExcessAmount (verifiedApplicableVersion : Prop)
    (qualifyingSpending quota excess : Nat) : Prop :=
  verifiedApplicableVersion ∧ (excess = qualifyingSpending - quota)

/-- I-3, s. 985.22. Models six-month deadline. -/
def charityQuebecReturnDeadline (verifiedApplicableVersion : Prop)
    (registeredCharityActiveInQuebec filed : Prop) (monthsAfterYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (registeredCharityActiveInQuebec → filed ∧ monthsAfterYear ≤ 6)

/-- I-3, s. 985.23. Models express exemption. -/
def registeredCharityExempt (verifiedApplicableVersion : Prop)
    (registeredCharity exempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredCharity → exempt)

/-- I-3, s. 985.23.1. Models definition source for Canadian amateur athletic association. -/
def athleticAssociationDefinitionScope (verifiedApplicableVersion : Prop)
    (qualifiesUnderSection985point23point2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesUnderSection985point23point2)

/-- I-3, s. 985.23.2. Models two definition elements. -/
def canadianAmateurAthleticAssociationBasicGate (verifiedApplicableVersion : Prop)
    (createdUnderCanadianLaw residentCanada : Prop) : Prop :=
  verifiedApplicableVersion ∧ (createdUnderCanadianLaw ∧ residentCanada)

/-- I-3, s. 985.23.3. Models two definition elements. -/
def quebecAmateurAthleticAssociationBasicGate (verifiedApplicableVersion : Prop)
    (createdUnderQuebecOrCanadianLaw managementControlInQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (createdUnderQuebecOrCanadianLaw ∧ managementControlInQuebec)

/-- I-3, s. 985.23.4. Models entry to deeming for eligible deployment of resources. -/
def athleticAssociationResourceDeemingScope (verifiedApplicableVersion : Prop)
    (eligibleAthleticAssociation usesResourcesInQualifyingWay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAthleticAssociation ∧ usesResourcesInQualifyingWay)

/-- I-3, s. 985.23.5. Models the affected resource use scope. -/
def athleticAssociationDirectOrIndirectSupportScope (verifiedApplicableVersion : Prop)
    (eligibleAthleticAssociation resourcesToCoveredDirectOrIndirectSupport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAthleticAssociation ∧ resourcesToCoveredDirectOrIndirectSupport)

/-- I-3, s. 985.23.6. Models ministerial registration gateway. -/
def athleticAssociationRegistrationGateway (verifiedApplicableVersion : Prop)
    (eligibleAthleticAssociation applicationInPrescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAthleticAssociation ∧ applicationInPrescribedForm)

/-- I-3, s. 985.23.7. Models six-month filing deadline. -/
def registeredAthleticAssociationReturnDeadline (verifiedApplicableVersion : Prop)
    (registeredAthleticAssociation filed : Prop) (monthsAfterYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (registeredAthleticAssociation → filed ∧ monthsAfterYear ≤ 6)

/-- I-3, s. 985.23.8. Models exemption for both registered types. -/
def registeredAthleticAssociationExempt (verifiedApplicableVersion : Prop)
    (registeredAthleticAssociation exempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredAthleticAssociation → exempt)

/-- I-3, s. 985.23.9. Models discretionary revocation gateway. -/
def athleticAssociationRevocationScope (verifiedApplicableVersion : Prop)
    (coveredAssociation verifiedRevocationGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAssociation ∧ verifiedRevocationGround)

/-- I-3, s. 985.23.10. Models incorporation of specified provisions with adaptations. -/
def athleticAssociationImportedRulesScope (verifiedApplicableVersion : Prop)
    (registeredAthleticAssociation specifiedImportedProvisionsApply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredAthleticAssociation → specifiedImportedProvisionsApply)

/-- I-3, s. 985.24. Models validity and revocation boundary. -/
def artsServiceOrganizationRegisteredFederalScope (verifiedApplicableVersion : Prop)
    (validlyFederallyRegistered ministerialRevocation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validlyFederallyRegistered ∧ ¬ ministerialRevocation)

/-- I-3, s. 985.25. Models incorporation for charity treatment in listed contexts. -/
def artsServiceOrganizationRegisteredCharityTreatment (verifiedApplicableVersion : Prop)
    (registeredNationalArtsServiceOrganization appliesListedProvisionsAsCharity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredNationalArtsServiceOrganization → appliesListedProvisionsAsCharity)

/-- I-3, s. 985.26. Models chapter exclusions. -/
def artsAndCulturalOrganizationsExcludedFromChapter (verifiedApplicableVersion : Prop)
    (recognizedArtsOrRegisteredCulturalCommunicationsOrganization chapterApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizedArtsOrRegisteredCulturalCommunicationsOrganization → ¬ chapterApplies)

/-- I-3, s. 985.26.1. Models registration and revocation boundary. -/
def journalismFederalRegistrationRecognitionScope (verifiedApplicableVersion : Prop)
    (validlyFederallyRegisteredAsJournalism revokedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validlyFederallyRegisteredAsJournalism ∧ ¬ revokedByMinister)

/-- I-3, s. 985.26.2. Models six-month filing deadline independent of demand. -/
def journalismReturnDeadline (verifiedApplicableVersion : Prop)
    (registeredJournalismOrganization filed : Prop) (monthsAfterYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (registeredJournalismOrganization → filed ∧ monthsAfterYear ≤ 6)

/-- I-3, s. 985.26.3. Models express exemption. -/
def registeredJournalismExempt (verifiedApplicableVersion : Prop)
    (registeredJournalismOrganization exempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredJournalismOrganization → exempt)

/-- I-3, s. 985.35.1. Models the quota by reference to the verified statutory amount for a registered museum. -/
def disbursementQuotaMuseum (verifiedApplicableVersion : Prop)
    (verifiedReferenceAmount quota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (quota = verifiedReferenceAmount)

/-- I-3, s. 985.35.2. Models application and decision gates. -/
def prescribedRegistrationApplicationMuseum (verifiedApplicableVersion : Prop)
    (applicationInPrescribedForm ministerSatisfiedOfStatutoryConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationInPrescribedForm ∧ ministerSatisfiedOfStatutoryConditions)

/-- I-3, s. 985.35.3. Models minimum qualifying disbursement relative to annual quota for a registered museum. -/
def disbursementMinimumMuseum (verifiedApplicableVersion : Prop)
    (qualifyingActivitiesAndGiftAmounts verifiedQuota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQuota ≤ qualifyingActivitiesAndGiftAmounts)

/-- I-3, s. 985.35.4. Models the application gateway to discretionary amount specification. -/
def ministerSpecifiedAmountMuseum (verifiedApplicableVersion : Prop)
    (coveredEntity appliesInPrescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ appliesInPrescribedForm)

/-- I-3, s. 985.35.5. Models excess and eligible-year gates for a registered museum. -/
def pastDisbursementExcessScopeMuseum (verifiedApplicableVersion : Prop)
    (expendedDisbursementExcess eligibleComplianceYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expendedDisbursementExcess ∧ eligibleComplianceYear)

/-- I-3, s. 985.35.7. Models the six-month information return deadline for a registered museum. -/
def informationReturnDeadlineMuseum (verifiedApplicableVersion : Prop)
    (coveredEntity informationReturnFiled : Prop) (monthsAfterYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → informationReturnFiled ∧ monthsAfterYearEnd ≤ 6)

/-- I-3, s. 985.35.8. Models noncompliance gateway to ministerial revocation. -/
def revocationForNoncomplianceMuseum (verifiedApplicableVersion : Prop)
    (coveredEntity verifiedStatutoryNoncompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ verifiedStatutoryNoncompliance)

/-- I-3, s. 985.35.9. Models qualifying transaction trigger for ministerial revocation. -/
def transactionRevocationScopeMuseum (verifiedApplicableVersion : Prop)
    (coveredEntity participatedInCoveredTransaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ participatedInCoveredTransaction)

/-- I-3, s. 985.35.10. Models importation of listed procedural provisions. -/
def proceduralCrossReferencesMuseum (verifiedApplicableVersion : Prop)
    (coveredEntity appliesListedAdaptedProcedures : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → appliesListedAdaptedProcedures)

/-- I-3, s. 985.35.11. Models the quota by reference to the verified statutory amount for a registered cultural or communications organization. -/
def disbursementQuotaCulturalOrganization (verifiedApplicableVersion : Prop)
    (verifiedReferenceAmount quota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (quota = verifiedReferenceAmount)

/-- I-3, s. 985.35.12. Models application and decision gates. -/
def prescribedRegistrationApplicationCulturalOrganization (verifiedApplicableVersion : Prop)
    (applicationInPrescribedForm ministerSatisfiedOfStatutoryConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationInPrescribedForm ∧ ministerSatisfiedOfStatutoryConditions)

/-- I-3, s. 985.35.13. Models minimum qualifying disbursement relative to annual quota for a registered cultural or communications organization. -/
def disbursementMinimumCulturalOrganization (verifiedApplicableVersion : Prop)
    (qualifyingActivitiesAndGiftAmounts verifiedQuota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQuota ≤ qualifyingActivitiesAndGiftAmounts)

/-- I-3, s. 985.35.14. Models the application gateway to discretionary amount specification. -/
def ministerSpecifiedAmountCulturalOrganization (verifiedApplicableVersion : Prop)
    (coveredEntity appliesInPrescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ appliesInPrescribedForm)

/-- I-3, s. 985.35.15. Models excess and eligible-year gates for a registered cultural or communications organization. -/
def pastDisbursementExcessScopeCulturalOrganization (verifiedApplicableVersion : Prop)
    (expendedDisbursementExcess eligibleComplianceYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expendedDisbursementExcess ∧ eligibleComplianceYear)

/-- I-3, s. 985.35.17. Models the six-month information return deadline for a registered cultural or communications organization. -/
def informationReturnDeadlineCulturalOrganization (verifiedApplicableVersion : Prop)
    (coveredEntity informationReturnFiled : Prop) (monthsAfterYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → informationReturnFiled ∧ monthsAfterYearEnd ≤ 6)

/-- I-3, s. 985.35.18. Models noncompliance gateway to ministerial revocation. -/
def revocationForNoncomplianceCulturalOrganization (verifiedApplicableVersion : Prop)
    (coveredEntity verifiedStatutoryNoncompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ verifiedStatutoryNoncompliance)

/-- I-3, s. 985.35.19. Models qualifying transaction trigger for ministerial revocation. -/
def transactionRevocationScopeCulturalOrganization (verifiedApplicableVersion : Prop)
    (coveredEntity participatedInCoveredTransaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ participatedInCoveredTransaction)

/-- I-3, s. 985.35.20. Models importation of listed procedural provisions. -/
def proceduralCrossReferencesCulturalOrganization (verifiedApplicableVersion : Prop)
    (coveredEntity appliesListedAdaptedProcedures : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → appliesListedAdaptedProcedures)

/-- I-3, s. 985.36. Models the quota by reference to the verified statutory amount for a recognized political education organization. -/
def disbursementQuotaPoliticalEducation (verifiedApplicableVersion : Prop)
    (verifiedReferenceAmount quota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (quota = verifiedReferenceAmount)

/-- I-3, s. 985.37. Models minimum qualifying disbursement relative to annual quota for a recognized political education organization. -/
def disbursementMinimumPoliticalEducation (verifiedApplicableVersion : Prop)
    (qualifyingActivitiesAndGiftAmounts verifiedQuota : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQuota ≤ qualifyingActivitiesAndGiftAmounts)

/-- I-3, s. 985.38. Models the application gateway to discretionary amount specification. -/
def ministerSpecifiedAmountPoliticalEducation (verifiedApplicableVersion : Prop)
    (coveredEntity appliesInPrescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ appliesInPrescribedForm)

/-- I-3, s. 985.39. Models excess and eligible-year gates for a recognized political education organization. -/
def pastDisbursementExcessScopePoliticalEducation (verifiedApplicableVersion : Prop)
    (expendedDisbursementExcess eligibleComplianceYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expendedDisbursementExcess ∧ eligibleComplianceYear)

/-- I-3, s. 985.41. Models the six-month information return deadline for a recognized political education organization. -/
def informationReturnDeadlinePoliticalEducation (verifiedApplicableVersion : Prop)
    (coveredEntity informationReturnFiled : Prop) (monthsAfterYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → informationReturnFiled ∧ monthsAfterYearEnd ≤ 6)

/-- I-3, s. 985.42. Models noncompliance gateway to ministerial revocation. -/
def revocationForNoncompliancePoliticalEducation (verifiedApplicableVersion : Prop)
    (coveredEntity verifiedStatutoryNoncompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ verifiedStatutoryNoncompliance)

/-- I-3, s. 985.43. Models qualifying transaction trigger for ministerial revocation. -/
def transactionRevocationScopePoliticalEducation (verifiedApplicableVersion : Prop)
    (coveredEntity participatedInCoveredTransaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ participatedInCoveredTransaction)

/-- I-3, s. 985.44. Models importation of listed procedural provisions. -/
def proceduralCrossReferencesPoliticalEducation (verifiedApplicableVersion : Prop)
    (coveredEntity appliesListedAdaptedProcedures : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity → appliesListedAdaptedProcedures)

/-- I-3, s. 986. Models general restriction in verified prohibited benefit cases. -/
def privateIncomeBenefitExemptionRestriction (verifiedApplicableVersion : Prop)
    (coveredEntity incomePayableForProhibitedPrivateBenefit exemptionAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ incomePayableForProhibitedPrivateBenefit → ¬ exemptionAllowed)

/-- I-3, s. 991. Models exclusive-purpose threshold. -/
def scientificResearchCorporationExemptionGate (verifiedApplicableVersion : Prop)
    (constitutedExclusivelyForResearchOrExperimentalDevelopment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (constitutedExclusivelyForResearchOrExperimentalDevelopment)

/-- I-3, s. 991.1. Models filing by statutory deadline. -/
def researchExemptCorporationReturnDeadline (verifiedApplicableVersion : Prop)
    (exemptUnder991 filesPrescribedForm : Prop) (fileDate filingDueDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (exemptUnder991 → filesPrescribedForm ∧ fileDate ≤ filingDueDate)

/-- I-3, s. 991.2. Models penalty entry trigger. -/
def researchFormFailurePenaltyScope (verifiedApplicableVersion : Prop)
    (corporationFailedPrescribedFormUnder991point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationFailedPrescribedFormUnder991point1)

/-- I-3, s. 992. Models the calculation context. -/
def researchGrossRevenueComputationScope (verifiedApplicableVersion : Prop)
    (determinesGrossRevenueForResearchExemption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesGrossRevenueForResearchExemption)

/-- I-3, s. 994. Models strict majority of verified issued voting capital. -/
def researchCorporationDeemedControlVoteThreshold (verifiedApplicableVersion : Prop)
    (issuedVotingCapital totalIssuedVotingCapital : Nat) : Prop :=
  verifiedApplicableVersion ∧ (totalIssuedVotingCapital < 2 * issuedVotingCapital)

/-- I-3, s. 995. Models one exemption category. -/
def agriculturalOrganizationOrTradeBoardExempt (verifiedApplicableVersion : Prop)
    (agriculturalOrganization orBoardOfTrade exempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agriculturalOrganization ∨ orBoardOfTrade → exempt)

/-- I-3, s. 996. Models threshold conditions for a verified qualifying organization. -/
def ordinaryNonProfitOrganizationExemption (verifiedApplicableVersion : Prop)
    (constitutedAndOperatedExclusivelyForNonprofit ministerConsidersNotCharity verifiedPrivateBenefitBoundary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (constitutedAndOperatedExclusivelyForNonprofit ∧ ministerConsidersNotCharity ∧ verifiedPrivateBenefitBoundary)

/-- I-3, s. 997. Models the qualifying activity trigger for special treatment. -/
def recreationalAssociationMainPurposeScope (verifiedApplicableVersion : Prop)
    (section996Entity mainPurposeMemberDiningRecreationOrSport : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section996Entity ∧ mainPurposeMemberDiningRecreationOrSport)

/-- I-3, s. 997.1. Models deadline once reporting conditions are verified. -/
def nonProfitInformationReturnDeadline (verifiedApplicableVersion : Prop)
    (coveredEntity statutoryReportingThresholdMet filed : Prop) (monthsAfterFiscalPeriod : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ statutoryReportingThresholdMet → filed ∧ monthsAfterFiscalPeriod ≤ 6)

/-- I-3, s. 998. Models one exempt type. -/
def employeeAssociationExemptionCategory (verifiedApplicableVersion : Prop)
    (associationUnderLabourCode exemptUnderParagraphA : Prop) : Prop :=
  verifiedApplicableVersion ∧ (associationUnderLabourCode → exemptUnderParagraphA)

/-- I-3, s. 998.1. Models purpose and scope of ownership inquiry. -/
def qualifyingCorporationShareAndRightScope (verifiedApplicableVersion : Prop)
    (appliesSection998ParagraphC2 determinesAllSharesAndAcquisitionRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesSection998ParagraphC2 ∧ determinesAllSharesAndAcquisitionRights)

/-- I-3, s. 999. Models explicit business income carveout. -/
def benefitSocietyLifeInsuranceIncomeNotExempt (verifiedApplicableVersion : Prop)
    (benevolentOrFraternalSociety lifeInsuranceBusinessIncome exempt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benevolentOrFraternalSociety ∧ lifeInsuranceBusinessIncome → ¬ exempt)

/-- I-3, s. 999.1. Models entity and status-change gateway. -/
def changeOfEntityExemptionScope (verifiedApplicableVersion : Prop)
    (corporationOrQualifyingPost2013Trust exemptionStatusChanges : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationOrQualifyingPost2013Trust ∧ exemptionStatusChanges)

/-- I-3, s. 999.2. Models scope of one definition branch. -/
def qualifiedDoneeFederalCategoryScope (verifiedApplicableVersion : Prop)
    (withinSpecifiedFederalQualifiedDoneeCategory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinSpecifiedFederalQualifiedDoneeCategory)

/-- I-3, s. 999.3. Models the municipal notice gateway. -/
def municipalQualifiedDoneeNoticeScope (verifiedApplicableVersion : Prop)
    (coveredMunicipality verifiedNoticeGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMunicipality ∧ verifiedNoticeGround)

/-- I-3, s. 999.3.1. Models scope of affected registrants. -/
def registeredDoneeNoticeScope (verifiedApplicableVersion : Prop)
    (coveredCharityAthleticOrJournalismOrganization verifiedNoticeGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCharityAthleticOrJournalismOrganization ∧ verifiedNoticeGround)

/-- I-3, s. 999.4. Models entry to notice consequences. -/
def doneeNoticeConsequencesScope (verifiedApplicableVersion : Prop)
    (issuedCoveredNotice statutoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuedCoveredNotice ∧ ¬ statutoryException)

/-- I-3, s. 999.5. Models federal suspension gateway. -/
def federalReceiptSuspensionRecognitionScope (verifiedApplicableVersion : Prop)
    (federalReceiptIssuanceAuthoritySuspendedUnderListedRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (federalReceiptIssuanceAuthoritySuspendedUnderListedRule)

/-- I-3, s. 1000. Models general filing requirement independent of demand. -/
def prescribedFiscalReturnFiling (verifiedApplicableVersion : Prop)
    (requiredFiler prescribesFormAndInformation returnFiled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredFiler ∧ prescribesFormAndInformation → returnFiled)

/-- I-3, s. 1000.1. Models attachment obligation for specified individuals. -/
def individualAdditionalReturnInformation (verifiedApplicableVersion : Prop)
    (individualWithin1000Subsection1B additionalRequiredInformationFiledWithReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualWithin1000Subsection1B → additionalRequiredInformationFiledWithReturn)

/-- I-3, s. 1000.2. Models trigger for additional taxpayer reporting. -/
def taxpayerPropertyDeductionReportingScope (verifiedApplicableVersion : Prop)
    (taxpayerDeductedAmountForListedProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerDeductedAmountForListedProperty)

/-- I-3, s. 1000.3. Models trigger for parallel partnership reporting. -/
def partnershipPropertyDeductionReportingScope (verifiedApplicableVersion : Prop)
    (partnershipDeductedAmountForListedProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnershipDeductedAmountForListedProperty)

/-- I-3, s. 1001. Models requirement independent of liability or earlier filing. -/
def fiscalReturnRequiredOnMinisterialDemand (verifiedApplicableVersion : Prop)
    (ministerMakesValidDemand personFilesRequiredReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerMakesValidDemand → personFilesRequiredReturn)

/-- I-3, s. 1002. Models responsible categories for statutory filing. -/
def personManagingEstateOrPropertyReturnsScope (verifiedApplicableVersion : Prop)
    (qualifyingAdministrator administersOrControlsCoveredProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAdministrator ∧ administersOrControlsCoveredProperty)

/-- I-3, s. 1003. Models gateway to special business-year return. -/
def businessSeparateFiscalReturnScope (verifiedApplicableVersion : Prop)
    (qualifiesBySection217point9point1OrAlternativeBusinessBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesBySection217point9point1OrAlternativeBusinessBranch)

/-- I-3, s. 1003.1. Models charity branch of the corporate definition. -/
def charitableCorporationWithinReturnExclusion (verifiedApplicableVersion : Prop)
    (registeredCharityThroughoutYear inSection1000Subsection1Category : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredCharityThroughoutYear → inSection1000Subsection1Category)

/-- I-3, s. 1003.2. Models scope of the disposition inquiry. -/
def propertyDispositionFilingDeemingScope (verifiedApplicableVersion : Prop)
    (dispositionUnderSpecifiedFilingProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dispositionUnderSpecifiedFilingProvisions)

/-- I-3, s. 1004. Models assessment estimate requirement. -/
def returnIncludesEstimatedPayableTax (verifiedApplicableVersion : Prop)
    (requiredToFileFiscalReturn estimatedTaxOnReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToFileFiscalReturn → estimatedTaxOnReturn)

/-- I-3, s. 1005. Models examination and assessment duty. -/
def ministerPromptReturnAssessment (verifiedApplicableVersion : Prop)
    (fiscalReturnReceived promptlyExamined assessmentMade : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fiscalReturnReceived → promptlyExamined ∧ assessmentMade)

/-- I-3, s. 1006. Models scope of loss determination and notice. -/
def ministerLossDeterminationScope (verifiedApplicableVersion : Prop)
    (ministerDeterminesEnumeratedLossType : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDeterminesEnumeratedLossType)

/-- I-3, s. 1006.1. Models jurisdictional trigger for notice. -/
def ministerAntiAvoidanceDeterminationNoticeScope (verifiedApplicableVersion : Prop)
    (determinesConsequencesUnder1079point10 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesConsequencesUnder1079point10)

/-- I-3, s. 1007. Models scope of applicable imported legal rules. -/
def assessmentImportedRuleScope (verifiedApplicableVersion : Prop)
    (specifiedAssessmentOrDetermination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedAssessmentOrDetermination)

/-- I-3, s. 1007.1. Models subject and time prerequisites. -/
def partnershipDeterminationAuthorityScope (verifiedApplicableVersion : Prop)
    (amountForPartnershipFiscalPeriod withinStatutoryTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountForPartnershipFiscalPeriod ∧ withinStatutoryTime)

/-- I-3, s. 1007.2. Models notice obligation. -/
def partnershipDeterminationNotice (verifiedApplicableVersion : Prop)
    (determinesUnder1007point1 sendsRequiredNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesUnder1007point1 → sendsRequiredNotice)

/-- I-3, s. 1007.3. Models continuation of validity despite membership mistake alone. -/
def nonmemberErrorNotSoleInvalidity (verifiedApplicableVersion : Prop)
    (coveredDetermination mistakenMembershipSoleGround invalid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDetermination ∧ mistakenMembershipSoleGround → ¬ invalid)

/-- I-3, s. 1007.4. Models triggering administrative act. -/
def partnershipDeterminationEffectScope (verifiedApplicableVersion : Prop)
    (determinesOrRedeterminesUnderStatute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesOrRedeterminesUnderStatute)

/-- I-3, s. 1007.5. Models threshold for special reassessment or determination. -/
def representedPartnerMembershipErrorScope (verifiedApplicableVersion : Prop)
    (determinationBasedOnRepresentedMembership contraryMembershipFact : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinationBasedOnRepresentedMembership ∧ contraryMembershipFact)

/-- I-3, s. 1007.6. Models basic waiver subject matter. -/
def partnershipDeterminationWaiverScope (verifiedApplicableVersion : Prop)
    (waiverConcernsPartnershipFiscalPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (waiverConcernsPartnershipFiscalPeriod)

/-- I-3, s. 1008. Models transmission requirement. -/
def assessmentNoticeAfterExamination (verifiedApplicableVersion : Prop)
    (examinesFiscalReturn sendsNoticeToFiler : Prop) : Prop :=
  verifiedApplicableVersion ∧ (examinesFiscalReturn → sendsNoticeToFiler)

/-- I-3, s. 1008.1. Models sending and receipt on availability with valid consent. -/
def digitalNoticeAssessmentSendingDeeming (verifiedApplicableVersion : Prop)
    (returnSentElectronically consentStillEffective : Prop) (availableDay presumedSendDay presumedReceiptDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (returnSentElectronically ∧ consentStillEffective → availableDay = presumedSendDay ∧ availableDay = presumedReceiptDay)

/-- I-3, s. 1009. Models independence of liability from assessment defects or omission. -/
def taxLiabilityIndependentOfAssessment (verifiedApplicableVersion : Prop)
    (missingOrIncorrectOrIncompleteAssessment liabilityAlteredOnlyOnThatBasis : Prop) : Prop :=
  verifiedApplicableVersion ∧ (missingOrIncorrectOrIncompleteAssessment → ¬ liabilityAlteredOnlyOnThatBasis)

/-- I-3, s. 1010. Models scope of core assessment power. -/
def taxInterestPenaltyDeterminationScope (verifiedApplicableVersion : Prop)
    (ministerDeterminesPartTaxInterestOrPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDeterminesPartTaxInterestOrPenalty)

/-- I-3, s. 1010.0.0.1. Models deduction trigger for limitation override. -/
def propertyDeductionReassessmentExceptionScope (verifiedApplicableVersion : Prop)
    (taxpayerOrPartnershipClaimedCoveredDeduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerOrPartnershipClaimedCoveredDeduction)

/-- I-3, s. 1010.0.0.2. Models actor boundary for limitation override. -/
def nonReitReassessmentExceptionScope (verifiedApplicableVersion : Prop)
    (taxpayerNotCoveredReit verifiedOtherStatutoryFacts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerNotCoveredReit ∧ verifiedOtherStatutoryFacts)

/-- I-3, s. 1010.0.1. Models linked-year reassessment trigger. -/
def relatedYearReassessmentAfterExpiryScope (verifiedApplicableVersion : Prop)
    (specificYearMustBeReassessed affectedOtherYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specificYearMustBeReassessed ∧ affectedOtherYear)

/-- I-3, s. 1010.0.2. Models gateway to limitation override. -/
def supportOrRelatedReassessmentExceptionScope (verifiedApplicableVersion : Prop)
    (taxpayerSubjectToCoveredAssessmentOrReassessment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerSubjectToCoveredAssessmentOrReassessment)

/-- I-3, s. 1010.0.3. Models triggering assessment gateway. -/
def outsideAuthorityAssessmentExceptionScope (verifiedApplicableVersion : Prop)
    (undergoesAssessmentOrReassessmentBySpecifiedAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (undergoesAssessmentOrReassessmentBySpecifiedAuthority)

/-- I-3, s. 1010.0.4. Models named credit gateway to the limitation exception. -/
def specifiedIndividualCreditAssessmentScope (verifiedApplicableVersion : Prop)
    (section766point2Or1029point8point50Applied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section766point2Or1029point8point50Applied)

/-- I-3, s. 1010.1. Models the six-month cutoff using verified elapsed period. -/
def reassessmentBarAfterWaiverRevocation (verifiedApplicableVersion : Prop)
    (waiverSoleBasis validRevocationFiled : Prop) (monthsAfterFiling : Nat) (permitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (waiverSoleBasis ∧ validRevocationFiled ∧ 6 < monthsAfterFiling → ¬ permitted)

/-- I-3, s. 1011. Models the restriction to verified statutory inclusion grounds. -/
def lateReassessmentInclusionLimit (verifiedApplicableVersion : Prop)
    (coveredLateReassessment amountIncluded eligibleWaiverOrOtherStatutoryGround : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredLateReassessment ∧ amountIncluded → eligibleWaiverOrOtherStatutoryGround)

/-- I-3, s. 1012. Models filed return and later adjustment gateways. -/
def laterTaxAmountAdjustmentScope (verifiedApplicableVersion : Prop)
    (requiredFiscalReturnFiled subsequentCoveredAmountClaimOrInclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredFiscalReturnFiled ∧ subsequentCoveredAmountClaimOrInclusion)

/-- I-3, s. 1012.1. Models eligible statutory amount classes. -/
def eligibleLaterAdjustmentAmountScope (verifiedApplicableVersion : Prop)
    (amountWithinVerifiedListedClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountWithinVerifiedListedClass)

/-- I-3, s. 1012.1.1. Models entry to special reading. -/
def specialLaterTaxAmountReadingScope (verifiedApplicableVersion : Prop)
    (section1012Applies coveredParagraphGOrHAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section1012Applies ∧ coveredParagraphGOrHAmount)

/-- I-3, s. 1012.1.1.1. Models the threshold for first corporate adjustment route. -/
def firstCorporateLaterCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (corporation section1012Inapplicable verifiedAffectedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ section1012Inapplicable ∧ verifiedAffectedAmount)

/-- I-3, s. 1012.1.1.2. Models threshold for second corporate adjustment route. -/
def secondCorporateLaterCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (corporation section1012Inapplicable verifiedAffectedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ section1012Inapplicable ∧ verifiedAffectedAmount)

/-- I-3, s. 1012.1.2. Models threshold for third corporate adjustment route. -/
def thirdCorporateLaterCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (corporation section1012Inapplicable verifiedAffectedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ section1012Inapplicable ∧ verifiedAffectedAmount)

/-- I-3, s. 1012.1.3. Models threshold for fourth corporate adjustment route. -/
def fourthCorporateLaterCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (corporation section1012Inapplicable verifiedAffectedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ section1012Inapplicable ∧ verifiedAffectedAmount)

/-- I-3, s. 1012.1.4. Models threshold for fifth corporate adjustment route. -/
def fifthCorporateLaterCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (corporation section1012Inapplicable verifiedAffectedAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ section1012Inapplicable ∧ verifiedAffectedAmount)

/-- I-3, s. 1012.2. Models return and affected income gates. -/
def laterTaxAdjustmentOfFiledYearScope (verifiedApplicableVersion : Prop)
    (filedUnder1000 coveredChangeToIncomeAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedUnder1000 ∧ coveredChangeToIncomeAmount)

/-- I-3, s. 1012.3. Models statutory redetermination duty once trigger established. -/
def ministerRedeterminesForSpecifiedDefinition (verifiedApplicableVersion : Prop)
    (coveredParagraphDApplication ministerRedeterminesTax : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredParagraphDApplication → ministerRedeterminesTax)

/-- I-3, s. 1012.4. Models gateway to special reassessment. -/
def corporateDeemedTaxPaymentReassessmentScope (verifiedApplicableVersion : Prop)
    (corporationFiledUnder1000 coveredAmountDeemedPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationFiledUnder1000 ∧ coveredAmountDeemedPaid)

/-- I-3, s. 1012.5. Models entry to special adjustment. -/
def formalDemandAdjustmentScope (verifiedApplicableVersion : Prop)
    (returnFiledUnder1000 formalDemandForCoveredAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnFiledUnder1000 ∧ formalDemandForCoveredAmount)

/-- I-3, s. 1014. Models general assessment presumption subject to legal review. -/
def assessmentPresumedBinding (verifiedApplicableVersion : Prop)
    (assessment subjectToChangeOrVacatur presumedBinding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assessment ∧ ¬ subjectToChangeOrVacatur → presumedBinding)

/-- I-3, s. 1015. Models default withholding trigger. -/
def statutoryWithholdingDuty (verifiedApplicableVersion : Prop)
    (makesCoveredPayment withholdingRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (makesCoveredPayment → withholdingRequired)

/-- I-3, s. 1015.0.0.1. Models scope of special withholding reading. -/
def withholdingEmploymentDutiesScope (verifiedApplicableVersion : Prop)
    (testedUnder1015SecondParagraphA verifiedCoveredBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (testedUnder1015SecondParagraphA ∧ verifiedCoveredBenefits)

/-- I-3, s. 1015.0.1. Models effect of verified exception. -/
def specifiedRemunerationWithholdingExclusion (verifiedApplicableVersion : Prop)
    (coveredRemunerationAndPeriod withholdingUnder1015 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredRemunerationAndPeriod → ¬ withholdingUnder1015)

/-- I-3, s. 1015.0.2. Models effect of verified service payment exception. -/
def specifiedServicesWithholdingExclusion (verifiedApplicableVersion : Prop)
    (coveredServicesPayment withholdingUnder1015 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredServicesPayment → ¬ withholdingUnder1015)

/-- I-3, s. 1015.0.3. Models scope of benefit rule. -/
def securitiesBenefitWithholdingScope (verifiedApplicableVersion : Prop)
    (deemedEmploymentSecurityBenefit underSpecifiedSections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedEmploymentSecurityBenefit ∧ underSpecifiedSections)

/-- I-3, s. 1015.0.4. Models error and verified eligibility gates for deeming. -/
def erroneousPayrollWithholdingDeemingScope (verifiedApplicableVersion : Prop)
    (excessAmountWithheld remunerationOverpaidThroughSpecifiedError furtherStatutoryConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (excessAmountWithheld ∧ remunerationOverpaidThroughSpecifiedError ∧ furtherStatutoryConditions)

/-- I-3, s. 1015.3. Models general recipient filing duty. -/
def recipientFurnishesPayrollReturn (verifiedApplicableVersion : Prop)
    (receivesCoveredRemuneration requiredReturnFurnishedToPayer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivesCoveredRemuneration → requiredReturnFurnishedToPayer)

/-- I-3, s. 1015.4. Models relevant parties and return type. -/
def recipientReplacementWithholdingReturnScope (verifiedApplicableVersion : Prop)
    (recipientUnder1015point3 prescribedReturnDueToPayer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recipientUnder1015point3 ∧ prescribedReturnDueToPayer)

/-- I-3, s. 1016. Models statutory threshold for adjustment. -/
def ministerUndueHardshipWithholdingScope (verifiedApplicableVersion : Prop)
    (ministerSatisfiedWithholdingWouldCauseUndueHardship : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerSatisfiedWithholdingWouldCauseUndueHardship)

/-- I-3, s. 1017. Models election and form gates. -/
def increaseWithholdingByElection (verifiedApplicableVersion : Prop)
    (taxpayerElects prescribedFormAndManner : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerElects ∧ prescribedFormAndManner)

/-- I-3, s. 1017.1. Models exclusion of joint election as a basis. -/
def pensionSplitElectionNotReliefBasis (verifiedApplicableVersion : Prop)
    (jointElectionMadeOrExpected solelyGroundForHardshipReduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (jointElectionMadeOrExpected → ¬ solelyGroundForHardshipReduction)

/-- I-3, s. 1017.2. Models gateway to transferred withholding. -/
def pensionSplitWithholdingCreditScope (verifiedApplicableVersion : Prop)
    (qualifyingTransferorAndTransferee jointElectionMade : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingTransferorAndTransferee ∧ jointElectionMade)

/-- I-3, s. 1017.3. Models statutory exclusion. -/
def deemedStockOptionBenefitNotReliefBasis (verifiedApplicableVersion : Prop)
    (deemedBenefitUnderListedSections treatedAsBasisForMinisterialDetermination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedBenefitUnderListedSections → ¬ treatedAsBasisForMinisterialDetermination)

/-- I-3, s. 1019. Models year-end scope trigger. -/
def beneficialEntitlementYearEndScope (verifiedApplicableVersion : Prop)
    (receivedAmountInApplicableYear anotherPersonBeneficiallyEntitledAtEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedAmountInApplicableYear ∧ anotherPersonBeneficiallyEntitledAtEnd)

/-- I-3, s. 1019.1. Models effect of qualifying income inclusion. -/
def excludedBeneficialEntitlementPayment (verifiedApplicableVersion : Prop)
    (verifiedPreviouslyIncludedAmount paymentRequiredUnder1019 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedPreviouslyIncludedAmount → ¬ paymentRequiredUnder1019)

/-- I-3, s. 1019.2. Models trigger and eligible receipt classes. -/
def beneficialEntitlementTaxPaymentDeemingScope (verifiedApplicableVersion : Prop)
    (paidUnder1019 relatesToDividendInterestOrProceeds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidUnder1019 ∧ relatesToDividendInterestOrProceeds)

/-- I-3, s. 1019.3. Models cross-reference for both defined terms. -/
def tipDivisionDefinitionIncorporation (verifiedApplicableVersion : Prop)
    (termsRegulatedEstablishmentAndTippableSale useSection42point6Meanings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (termsRegulatedEstablishmentAndTippableSale → useSection42point6Meanings)

/-- I-3, s. 1019.4. Models employee reporting duty. -/
def writtenTipReporting (verifiedApplicableVersion : Prop)
    (receivesOrBenefitsFromTips worksForRegulatedEstablishment reportsInWritingToEmployer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivesOrBenefitsFromTips ∧ worksForRegulatedEstablishment → reportsInWritingToEmployer)

/-- I-3, s. 1019.5. Models trigger for special period allocation. -/
def lateTipPayPeriodScope (verifiedApplicableVersion : Prop)
    (tipNotReceivedInSaleOrSpecifiedNextPayPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (tipNotReceivedInSaleOrSpecifiedNextPayPeriod)

/-- I-3, s. 1019.6. Models employer and amount gateway. -/
def tipWithholdingFromRemunerationScope (verifiedApplicableVersion : Prop)
    (employeeOfRegulatedEstablishment coveredTipWithholding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeOfRegulatedEstablishment ∧ coveredTipWithholding)

/-- I-3, s. 1019.7. Models one employer category for payment deeming. -/
def deemedPayrollPaymentForTipsScope (verifiedApplicableVersion : Prop)
    (employsIndividualWithinSection42point11 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employsIndividualWithinSection42point11)

/-- I-3, s. 1020. Models discretionary adjustment payment gateway. -/
def authorizedIntergovernmentalAdjustmentScope (verifiedApplicableVersion : Prop)
    (governmentAuthorizes paymentToCanadaOrOtherProvince qualifyingTaxYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAuthorizes ∧ paymentToCanadaOrOtherProvince ∧ qualifyingTaxYear)

/-- I-3, s. 1021. Models aggregate payment relation. -/
def intergovernmentalAdjustmentEqualsWithholdings (verifiedApplicableVersion : Prop)
    (verifiedTotalWithholdings aggregateAdjustment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (aggregateAdjustment = verifiedTotalWithholdings)

/-- I-3, s. 1022. Models residence and withholding gateways. -/
def quebecResidentInterprovincialWithholdingScope (verifiedApplicableVersion : Prop)
    (quebecResidentOnLastDay hadCoveredWithholdings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecResidentOnLastDay ∧ hadCoveredWithholdings)

/-- I-3, s. 1023. Models the non-Québec residence branch. -/
def otherProvinceResidentWithholdingScope (verifiedApplicableVersion : Prop)
    (residentInListedOtherProvinceAtYearEnd coveredQuebecWithholdings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentInListedOtherProvinceAtYearEnd ∧ coveredQuebecWithholdings)

/-- I-3, s. 1024. Models payer and recipient definition gates. -/
def adjustmentPaymentDefinitionScope (verifiedApplicableVersion : Prop)
    (paymentMadeByQuebec toCanadaOrSpecifiedOtherProvince : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentMadeByQuebec ∧ toCanadaOrSpecifiedOtherProvince)

/-- I-3, s. 1025. Models two-thirds instalment calculation before rounding. -/
def farmingFishingInstalmentAmount (verifiedApplicableVersion : Prop)
    (chiefIncomeSourceFarmingOrFishing : Prop) (verifiedTaxOrProvisionalBase instalment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (chiefIncomeSourceFarmingOrFishing ∧ 3 * instalment = 2 * verifiedTaxOrProvisionalBase)

/-- I-3, s. 1026. Models class and exemption boundary. -/
def ordinaryIndividualInstalmentScope (verifiedApplicableVersion : Prop)
    (individualOutsideFarmingFishingRule eligibleAfterSection1026point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualOutsideFarmingFishingRule ∧ eligibleAfterSection1026point1)

/-- I-3, s. 1026.0.1. Models outstanding tax after verified withholding and payments. -/
def individualYearEndTaxBalance (verifiedApplicableVersion : Prop)
    (taxPayable verifiedWithheldAndPrepaid stillDue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (stillDue = taxPayable - verifiedWithheldAndPrepaid)

/-- I-3, s. 1026.0.2. Models fixed threshold definition. -/
def individualInstalmentThreshold (verifiedApplicableVersion : Prop)
    (threshold : Nat) : Prop :=
  verifiedApplicableVersion ∧ (threshold = 1800)

/-- I-3, s. 1026.1. Models effect of verified exemption. -/
def individualInstalmentExceptionScope (verifiedApplicableVersion : Prop)
    (meetsVerifiedInstalmentExemption sections1025Or1026Apply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (meetsVerifiedInstalmentExemption → ¬ sections1025Or1026Apply)

/-- I-3, s. 1026.2. Models both ordinary provisions’ death-day cutoff. -/
def noInstalmentsOnOrAfterDeath (verifiedApplicableVersion : Prop)
    (deathDay ordinaryDueDay : Nat) (paymentRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deathDay ≤ ordinaryDueDay → ¬ paymentRequired)

/-- I-3, s. 1026.3. Models the estimate modification. -/
def estimatedTaxAdjustmentForInstalmentsScope (verifiedApplicableVersion : Prop)
    (computesAnnualInstalmentEstimate appliesPrescribedExclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesAnnualInstalmentEstimate → appliesPrescribedExclusion)

/-- I-3, s. 1027. Models corporate taxpayer and exception scope. -/
def corporateTaxPaymentsScope (verifiedApplicableVersion : Prop)
    (corporationSubjectToPartTax exceptionUnder1027point0point3 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationSubjectToPartTax ∧ ¬ exceptionUnder1027point0point3)

/-- I-3, s. 1027.0.1. Models status gateway. -/
def qualifiedCcpcInstalmentStatusScope (verifiedApplicableVersion : Prop)
    (ccpc meetsVerifiedQualifiedInstalmentConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ccpc ∧ meetsVerifiedQualifiedInstalmentConditions)

/-- I-3, s. 1027.0.2. Models measurement context. -/
def corporateInstalmentIncomeMeasurementScope (verifiedApplicableVersion : Prop)
    (calculatesIncomeUnder1027point0point1AOrB : Prop) : Prop :=
  verifiedApplicableVersion ∧ (calculatesIncomeUnder1027point0point1AOrB)

/-- I-3, s. 1027.0.3. Models antecedent payment-method trigger. -/
def quarterlyCorporateInstalmentTransitionScope (verifiedApplicableVersion : Prop)
    (usedSpecifiedCorporatePaymentSchedule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usedSpecifiedCorporatePaymentSchedule)

/-- I-3, s. 1027.4. Models historical definition year and qualification gate. -/
def historicalCorporateEligibleInstalmentDay (verifiedApplicableVersion : Prop)
    (dayIn2008 verifiedOtherInstalmentConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dayIn2008 ∧ verifiedOtherInstalmentConditions)

/-- I-3, s. 1027.5. Models replacement of the instalment deadline. -/
def historicalCorporateInstalmentDeferral (verifiedApplicableVersion : Prop)
    (eligibleInstalmentForQualifiedCorporation : Prop) (balanceDueDay deferredDueDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleInstalmentForQualifiedCorporation → deferredDueDay = balanceDueDay)

/-- I-3, s. 1029.6.0.0.1. Models source requirement. -/
def governmentAssistanceDefinitionScope (verifiedApplicableVersion : Prop)
    (assistanceFromGovernmentMunicipalityOrPublicAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assistanceFromGovernmentMunicipalityOrPublicAuthority)

/-- I-3, s. 1029.6.0.0.2. Models conditions and listed source for deemed payment. -/
def deemedTaxPaymentStatutoryScope (verifiedApplicableVersion : Prop)
    (listedCreditDivision statutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedCreditDivision ∧ statutoryConditionsMet)

/-- I-3, s. 1029.6.0.1. Models scope of general expenditure or cost rules. -/
def linkedExpenditureCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (coveredExpenditureOrCost specialProvisionOverrides : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpenditureOrCost ∧ ¬ specialProvisionOverrides)

end QuebecLaw.TaxationAct.Provisions5161To5370
