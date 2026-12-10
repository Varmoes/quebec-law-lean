import Std

namespace QuebecLaw.TaxAdministration.Provisions262To348

/-- A-6.002, s. 59.5.10. Models the amount for established liability using verified assessment chronology. -/
def section341PenaltyTier (verifiedApplicableVersion : Prop)
    (earlierQualifyingAssessment : Bool) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (penaltyDollars = (if earlierQualifyingAssessment then 50000 else 5000))

/-- A-6.002, s. 59.5.11. Models the three amount tiers for established liability. -/
def section342PenaltyTier (verifiedApplicableVersion : Prop)
    (earlierUnderSameSection earlierUnderSection59510 : Bool) (penaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (penaltyDollars = (if earlierUnderSameSection then 100000 else if earlierUnderSection59510 then 50000 else 10000))

/-- A-6.002, s. 59.5.12. Models the bar on another assessment for conduct preceding the first covered assessment. -/
def barAdditionalAssessmentForPriorAct (verifiedApplicableVersion : Prop)
    (earlierCoveredAssessment laterCoveredAssessmentAllowed : Prop) (actTime originalAssessmentTime : Nat) : Prop :=
  verifiedApplicableVersion ∧ (earlierCoveredAssessment ∧ actTime < originalAssessmentTime → ¬ laterCoveredAssessmentAllowed)

/-- A-6.002, s. 59.5.13. Models effect of vacation for sections 59.5.10–59.5.12. -/
def vacatedPenaltyDeemedNeverAssessed (verifiedApplicableVersion : Prop)
    (coveredPenaltyAssessmentVacated deemedNeverAssessed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPenaltyAssessmentVacated → deemedNeverAssessed)

/-- A-6.002, s. 59.5.14. Models inclusion of both entitlement types and connected persons. -/
def planningGrossEntitlementInclusions (verifiedApplicableVersion : Prop)
    (connectedContingentOrAbsoluteEntitlement ofPlannerOrNonArmLengthPerson includedInGrossEntitlements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (connectedContingentOrAbsoluteEntitlement ∧ ofPlannerOrNonArmLengthPerson → includedInGrossEntitlements)

/-- A-6.002, s. 59.5.15. Models the lesser-of computation with a doubled output to preserve exact half-dollar amounts. -/
def planningPenaltyCap (verifiedApplicableVersion : Prop)
    (totalAvoidedDuty grossEntitlements : Nat) (doubledPenaltyDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (doubledPenaltyDollars = min totalAvoidedDuty (2 * (100000 + grossEntitlements)))

/-- A-6.002, s. 59.6. Models restriction on overlapping penalties for the same matter. -/
def overlappingPenaltiesBar (verifiedApplicableVersion : Prop)
    (sameStatementOmissionOrAction firstGroupPenalty secondGroupPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sameStatementOmissionOrAction ∧ firstGroupPenalty → ¬ secondGroupPenalty)

/-- A-6.002, s. 60. Models the daily minimum for an established filing offence. -/
def dailyReturnFilingFineFloor (verifiedApplicableVersion : Prop)
    (defaultDays fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100 * defaultDays ≤ fineDollars)

/-- A-6.002, s. 60.1. Models ordinary first-tier fine range. -/
def firstSection341OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 25000)

/-- A-6.002, s. 60.2. Models ordinary first-tier fine range. -/
def firstSection342OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (25000 ≤ fineDollars ∧ fineDollars ≤ 500000)

/-- A-6.002, s. 60.3. Models first-tier fine range for an established listed offence. -/
def firstListedSection603OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (400 ≤ fineDollars ∧ fineDollars ≤ 5000)

/-- A-6.002, s. 60.4. Models first-tier fine range for an established listed offence. -/
def firstListedSection604OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (300 ≤ fineDollars ∧ fineDollars ≤ 5000)

/-- A-6.002, s. 60.5. Models minimum fine per day of established default. -/
def dailyTransportDuesFineFloor (verifiedApplicableVersion : Prop)
    (defaultDays fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (200 * defaultDays ≤ fineDollars)

/-- A-6.002, s. 61. Models the ordinary fine range. -/
def listedPayrollOffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (800 ≤ fineDollars ∧ fineDollars ≤ 10000)

/-- A-6.002, s. 61.0.0.1. Models the ordinary fine range. -/
def listedSection61001OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 100000)

/-- A-6.002, s. 61.0.0.2. Models protection for qualifying assumed employer obligations. -/
def coveredEmployerObligationPenaltyExclusion (verifiedApplicableVersion : Prop)
    (coveredEmployerObligation qualifyingThirdPartyUndertakingUnderMinisterialAgreement imposedPenaltyOrFine : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmployerObligation ∧ qualifyingThirdPartyUndertakingUnderMinisterialAgreement → ¬ imposedPenaltyOrFine)

/-- A-6.002, s. 61.0.1. Models ordinary fine range. -/
def unregisteredSalesOrTransportFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 25000)

/-- A-6.002, s. 61.1. Models gateways for the court’s discretionary remedial order. -/
def orderToRemedyConvictedFailure (verifiedApplicableVersion : Prop)
    (convictedUnderListedSections priorNotice properOrderToRemedyFailure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (convictedUnderListedSections ∧ priorNotice ∧ properOrderToRemedyFailure)

/-- A-6.002, s. 61.2. Models the ordinary fine range. -/
def listedSection612OffenceFine (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (800 ≤ fineDollars ∧ fineDollars ≤ 10000)

/-- A-6.002, s. 62. Models statutory base fine range. -/
def listedSection62OffenceBaseFineRange (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 1000000)

/-- A-6.002, s. 62.0.1. Models statutory base fine range. -/
def listedSection6201OffenceBaseFineRange (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 1000000)

/-- A-6.002, s. 62.1. Models statutory base fine range. -/
def listedSection621OffenceBaseFineRange (verifiedApplicableVersion : Prop)
    (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fineDollars ∧ fineDollars ≤ 1000000)

/-- A-6.002, s. 63. Models 125% to 200% range for a verified amount in the applicable branch. -/
def additionalDutyOrCreditFineRange (verifiedApplicableVersion : Prop)
    (verifiedRelevantAmount fine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (5 * verifiedRelevantAmount ≤ 4 * fine ∧ fine ≤ 2 * verifiedRelevantAmount)

/-- A-6.002, s. 64. Models the no-double-penalty restriction for specified convictions. -/
def coveredConvictionBarsSameConductPenalty (verifiedApplicableVersion : Prop)
    (coveredConviction sameActionOrEvasion listedPenaltyPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredConviction ∧ sameActionOrEvasion → ¬ listedPenaltyPermitted)

/-- A-6.002, s. 65. Models the Minister’s application gateway. -/
def ministerMaySeekContestationSuspension (verifiedApplicableVersion : Prop)
    (fiscalContestation listedProsecution substantiallySameFacts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fiscalContestation ∧ listedProsecution ∧ substantiallySameFacts)

/-- A-6.002, s. 66. Models the prohibition on suspension of sentence. -/
def noSuspendedSentenceInFiscalProceedings (verifiedApplicableVersion : Prop)
    (proceedingsUnderFiscalLaw sentenceSuspended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (proceedingsUnderFiscalLaw → ¬ sentenceSuspended)

/-- A-6.002, s. 67. Models the default that other fiscal recourses remain available. -/
def otherRecoursesPreserved (verifiedApplicableVersion : Prop)
    (oneFiscalRecourseTaken statutoryException otherRecourseAutomaticallyBarred : Prop) : Prop :=
  verifiedApplicableVersion ∧ (oneFiscalRecourseTaken ∧ ¬ statutoryException → ¬ otherRecourseAutomaticallyBarred)

/-- A-6.002, s. 68. Models the corporate participation gate. -/
def participantInCorporateFiscalOffence (verifiedApplicableVersion : Prop)
    (corporationGuilty directedAuthorizedAssentedAcquiescedOrParticipated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationGuilty ∧ directedAuthorizedAssentedAcquiescedOrParticipated)

/-- A-6.002, s. 68.0.1. Models party liability independently of the principal’s prosecution or conviction. -/
def aidingFiscalOffenceLiability (verifiedApplicableVersion : Prop)
    (aidedByActOrOmission coveredUnderlyingOffence liableAsParty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (aidedByActOrOmission ∧ coveredUnderlyingOffence → liableAsParty)

/-- A-6.002, s. 68.0.2. Models conditions for a discretionary costs order. -/
def costOrderAfterFiscalConviction (verifiedApplicableVersion : Prop)
    (coveredConviction ministerApplied amountSetByRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredConviction ∧ ministerApplied ∧ amountSetByRegulation)

/-- A-6.002, s. 68.1. Models the court application gateway. -/
def ministerSeeksClosureOrder (verifiedApplicableVersion : Prop)
    (coveredEstablishmentOrActivity qualifyingTitleIssue applicationToSuperiorCourtJudge : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEstablishmentOrActivity ∧ qualifyingTitleIssue ∧ applicationToSuperiorCourtJudge)

/-- A-6.002, s. 69. Models the default consent or statutory authorization rule. -/
def taxRecordDefaultConfidentiality (verifiedApplicableVersion : Prop)
    (taxRecordInformation consent authorizedUnderAct usedOrCommunicated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxRecordInformation ∧ ¬ consent ∧ ¬ authorizedUnderAct → ¬ usedOrCommunicated)

/-- A-6.002, s. 69.0.0.0.1. Models extension of confidentiality rules to eligible mandate information. -/
def confidentialityRulesExtendToAssignedMandate (verifiedApplicableVersion : Prop)
    (nonTaxRecordInformation heldByMinisterForCoveredMandate divisionAppliesWithModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonTaxRecordInformation ∧ heldByMinisterForCoveredMandate → divisionAppliesWithModifications)

/-- A-6.002, s. 69.0.0.1. Models public classification of fiscal title status. -/
def publicFiscalTitleStatus (verifiedApplicableVersion : Prop)
    (informationIsListedFiscalTitleStatus publicInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (informationIsListedFiscalTitleStatus → publicInformation)

/-- A-6.002, s. 69.0.0.2. Models own-record access as qualified by statutory restrictions. -/
def personAccessToOwnTaxRecord (verifiedApplicableVersion : Prop)
    (ownRecordInformation disclosureRestriction personCanAccess : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownRecordInformation ∧ ¬ disclosureRestriction → personCanAccess)

/-- A-6.002, s. 69.0.0.3. Models withholding of third-party information absent exceptions. -/
def thirdPartyInformationDisclosureRefusal (verifiedApplicableVersion : Prop)
    (recipientOwnTaxRecord reasonablyRevealsOtherPersonInformation otherPersonConsents qualifyingEnforcementNecessity disclosureRefused : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recipientOwnTaxRecord ∧ reasonablyRevealsOtherPersonInformation ∧ ¬ otherPersonConsents ∧ ¬ qualifyingEnforcementNecessity → disclosureRefused)

/-- A-6.002, s. 69.0.0.4. Models qualifying categories to exercise a person’s rights. -/
def representativeExercisesTaxRecordRights (verifiedApplicableVersion : Prop)
    (authorizedRepresentative statutoryAdministrationOrControlRole : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedRepresentative ∨ statutoryAdministrationOrControlRole)

/-- A-6.002, s. 69.0.0.5. Models the two limits on communication to a deemed processing representative. -/
def electronicFilingRepresentativeDisclosureLimit (verifiedApplicableVersion : Prop)
    (coveredFilingIntermediary disclosureToIntermediary directlyRelatedToTask necessaryForTask : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFilingIntermediary ∧ disclosureToIntermediary → directlyRelatedToTask ∧ necessaryForTask)

/-- A-6.002, s. 69.0.0.6. Models the closed scope of nonconsensual access. -/
def nonconsensualTaxRecordAccessRestriction (verifiedApplicableVersion : Prop)
    (taxRecordInformation noConsent noListedCaseOrConditions accessPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxRecordInformation ∧ noConsent ∧ noListedCaseOrConditions → ¬ accessPermitted)

/-- A-6.002, s. 69.0.0.7. Models limits on internal Agency use. -/
def nonconsensualInternalUseRestriction (verifiedApplicableVersion : Prop)
    (taxRecordInformation noConsent noEnumeratedPurpose internalUsePermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxRecordInformation ∧ noConsent ∧ noEnumeratedPurpose → ¬ internalUsePermitted)

/-- A-6.002, s. 69.0.0.8. Models the rule for qualifying separately established records. -/
def qualifyingProgramRecordException (verifiedApplicableVersion : Prop)
    (usedUnderParagraphBThroughB3 includedInRecordForSuchPurpose divisionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usedUnderParagraphBThroughB3 ∧ includedInRecordForSuchPurpose → ¬ divisionApplies)

/-- A-6.002, s. 69.0.0.9. Models explicit exclusion of advance rulings. -/
def advanceRulingExcludedFromCirculation (verifiedApplicableVersion : Prop)
    (advanceRuling circulationUnderThisSectionAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (advanceRuling → ¬ circulationUnderThisSectionAllowed)

/-- A-6.002, s. 69.0.0.10. Models priority of the Act’s communication conditions. -/
def strictStatutoryTaxRecordCommunication (verifiedApplicableVersion : Prop)
    (taxRecordInformation meetsSpecifiedCasesAndConditions communicationPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxRecordInformation ∧ communicationPermitted → meetsSpecifiedCasesAndConditions)

/-- A-6.002, s. 69.0.0.11. Models legal gateway for necessary disclosure to protect against a serious urgent risk. -/
def urgentSafetyDisclosureGates (verifiedApplicableVersion : Prop)
    (reasonableCauseSeriousRisk urgent appropriateRecipient necessaryInformationOnly : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableCauseSeriousRisk ∧ urgent ∧ appropriateRecipient ∧ necessaryInformationOnly)

/-- A-6.002, s. 69.0.0.12. Models the statutory authorization safeguards. -/
def judiciallyAuthorizedTaxRecordDisclosure (verifiedApplicableVersion : Prop)
    (authorizedEmployee eligibleRecipient judgeAuthorizes verifiedAffidavitAndOffenceThreshold : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedEmployee ∧ eligibleRecipient ∧ judgeAuthorizes ∧ verifiedAffidavitAndOffenceThreshold)

/-- A-6.002, s. 69.0.0.13. Models personnel scope of disclosure recipient access. -/
def qualifiedRecipientAccessToSharedInformation (verifiedApplicableVersion : Prop)
    (receivedThroughListedSection accessed qualified necessaryForFunction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedThroughListedSection ∧ accessed → qualified ∧ necessaryForFunction)

/-- A-6.002, s. 69.0.0.14. Models institutional disclosure purpose and recipient. -/
def policeDisclosureForFiscalEnforcement (verifiedApplicableVersion : Prop)
    (policeCommunicates fiscalApplicationOrEnforcement authorizedAgencyEmployee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (policeCommunicates ∧ fiscalApplicationOrEnforcement ∧ authorizedAgencyEmployee)

/-- A-6.002, s. 69.0.0.15. Models protective access exclusion. -/
def protectedCommunicationAccessBar (verifiedApplicableVersion : Prop)
    (coveredDisclosureOrWouldRevealIt statutoryException accessRightApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDisclosureOrWouldRevealIt ∧ ¬ statutoryException → ¬ accessRightApplies)

/-- A-6.002, s. 69.0.0.16. Models necessity in the ordinary fiscal-law branch. -/
def necessaryFiscalEnforcementDisclosure (verifiedApplicableVersion : Prop)
    (communicationNecessaryForFiscalApplicationOrEnforcement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (communicationNecessaryForFiscalApplicationOrEnforcement)

/-- A-6.002, s. 69.0.0.16.1. Models legal gate for sharing with a designated public body. -/
def designatedPublicBodyInformationGateway (verifiedApplicableVersion : Prop)
    (publicBodyReferredToInSection1214Order agencyIsDesignatedOfficialSource qualifyingPurpose necessaryInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicBodyReferredToInSection1214Order ∧ agencyIsDesignatedOfficialSource ∧ qualifyingPurpose ∧ necessaryInformation)

/-- A-6.002, s. 69.0.0.17. Models the threshold contract-purpose branch. -/
def agencyContractPurposeGate (verifiedApplicableVersion : Prop)
    (contractForSection69007Purpose informationDisclosureInvolved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractForSection69007Purpose ∧ informationDisclosureInvolved)

/-- A-6.002, s. 69.0.1. Models the International Fuel Tax Agreement recipient and purpose gateway. -/
def fuelTaxAgreementDisclosure (verifiedApplicableVersion : Prop)
    (eligibleAgreementRecipient communicationForAgreementPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAgreementRecipient ∧ communicationForAgreementPurpose)

/-- A-6.002, s. 69.0.2. Models the Minister’s duty for named items and designee. -/
def courtOrderedExaminationAccess (verifiedApplicableVersion : Prop)
    (validOrderUnderSection designatedPerson namedItems ministerAllowsExamination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validOrderUnderSection ∧ designatedPerson ∧ namedItems → ministerAllowsExamination)

/-- A-6.002, s. 69.0.3. Models statutory certification route to object. -/
def ministerialObjectionToOrderedDisclosure (verifiedApplicableVersion : Prop)
    (section6902Order relevantCertificationBeforeCompetentJudge : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section6902Order ∧ relevantCertificationBeforeCompetentJudge)

/-- A-6.002, s. 69.0.4. Models the authorized copying actors. -/
def copyItemsUnderExaminationOrder (verifiedApplicableVersion : Prop)
    (authorizedPoliceExamination copiedByAuthorizedOfficerOrAgencyEmployee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedPoliceExamination ∧ copiedByAuthorizedOfficerOrAgencyEmployee)

/-- A-6.002, s. 69.0.4.1. Models legal safeguards for disclosure under a missing-person order. -/
def missingPersonOrderCommunicationGate (verifiedApplicableVersion : Prop)
    (agencyEmployee officerNamedInVerifiedMissingPersonOrder requestedInformationWithinScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agencyEmployee ∧ officerNamedInVerifiedMissingPersonOrder ∧ requestedInformationWithinScope)

/-- A-6.002, s. 69.0.5. Models the agreement and purpose gateway. -/
def tobaccoOrFuelTaxAgreementDisclosure (verifiedApplicableVersion : Prop)
    (qualifyingAgreement recipientHoldsCollectionOfficerPermit communicationForAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAgreement ∧ recipientHoldsCollectionOfficerPermit ∧ communicationForAgreement)

/-- A-6.002, s. 69.1. Models required pairing of recipient and sole statutory purpose. -/
def listedRecipientPurposeLimitation (verifiedApplicableVersion : Prop)
    (communicatedWithoutConsent listedRecipient solelyForListedPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (communicatedWithoutConsent → listedRecipient ∧ solelyForListedPurpose)

/-- A-6.002, s. 69.1.1. Models both prior safeguards for covered communications. -/
def privacyAssessmentBeforeSpecifiedDisclosure (verifiedApplicableVersion : Prop)
    (coveredDisclosure privacyAssessmentSent governanceRulesSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDisclosure → privacyAssessmentSent ∧ governanceRulesSent)

/-- A-6.002, s. 69.2. Models scope and excluded agreement gate. -/
def qualifyingSection9AgreementDisclosure (verifiedApplicableVersion : Prop)
    (agreementUnderSection9SecondParagraph excludedAgreement disclosureForAgreementPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementUnderSection9SecondParagraph ∧ ¬ excludedAgreement ∧ disclosureForAgreementPurpose)

/-- A-6.002, s. 69.3. Models default purpose limitation with identity and consent boundaries. -/
def recipientSecondaryUseRestriction (verifiedApplicableVersion : Prop)
    (receivedUnder691Or692 solelyIdentificationInformation consent furtherActionOutsideAuthorizedCases : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnder691Or692 ∧ ¬ solelyIdentificationInformation ∧ ¬ consent → ¬ furtherActionOutsideAuthorizedCases)

/-- A-6.002, s. 69.4. Models the qualifying scope for the earnings partition and agreement branch. -/
def pensionEarningsPartitionDisclosure (verifiedApplicableVersion : Prop)
    (retirementBody qualifyingPensionPartitionOrAgreement coveredSourceInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retirementBody ∧ qualifyingPensionPartitionOrAgreement ∧ coveredSourceInformation)

/-- A-6.002, s. 69.4.1. Models designated role, source and purpose gates for communication to the public procurement authority. -/
def auditCommissionerPublicMarketsDisclosure (verifiedApplicableVersion : Prop)
    (authorizedAssociateCommissioner exercisingSpecifiedFunction coveredOrigin scopeOfPublicContractLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedAssociateCommissioner ∧ exercisingSpecifiedFunction ∧ coveredOrigin ∧ scopeOfPublicContractLaw)

/-- A-6.002, s. 69.4.2. Models legal institutional and necessity limits on communication. -/
def publicProtectorQualifiedDisclosure (verifiedApplicableVersion : Prop)
    (publicProtector qualifyingSource requiredForDisclosureAct eligibleRecipient necessaryForStatutoryFunction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicProtector ∧ qualifyingSource ∧ requiredForDisclosureAct ∧ eligibleRecipient ∧ necessaryForStatutoryFunction)

/-- A-6.002, s. 69.4.3. Models the municipal financial transfer publication route. -/
def municipalTransferUpdatePublicInformation (verifiedApplicableVersion : Prop)
    (minister annualMunicipalTransferUpdate informationUnderListedSubparagraph : Prop) : Prop :=
  verifiedApplicableVersion ∧ (minister ∧ annualMunicipalTransferUpdate ∧ informationUnderListedSubparagraph)

/-- A-6.002, s. 69.5. Models the first communication route. -/
def statisticsInstituteCommunication (verifiedApplicableVersion : Prop)
    (statisticsInstitute coveredOrigin conformsToStatisticsActSection28 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statisticsInstitute ∧ coveredOrigin ∧ conformsToStatisticsActSection28)

/-- A-6.002, s. 69.5.0.1. Models eligibility for the specified research communication route. -/
def researchStatisticsCommunicationGate (verifiedApplicableVersion : Prop)
    (statisticsInstitute qualifyingResearcherAttachedToPublicBody researchPurpose qualifyingInformationSource : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statisticsInstitute ∧ qualifyingResearcherAttachedToPublicBody ∧ researchPurpose ∧ qualifyingInformationSource)

/-- A-6.002, s. 69.5.1. Models institutional and purpose gates for International Registration Plan data. -/
def internationalRegistrationPlanCommunicationGate (verifiedApplicableVersion : Prop)
    (autoInsuranceAgency qualifyingIRPRecipient administrativePurpose qualifyingInformationSource : Prop) : Prop :=
  verifiedApplicableVersion ∧ (autoInsuranceAgency ∧ qualifyingIRPRecipient ∧ administrativePurpose ∧ qualifyingInformationSource)

/-- A-6.002, s. 69.5.2. Models the dispute purpose and agreement-based recipient conditions. -/
def comptrollerDisputeCommunicationGate (verifiedApplicableVersion : Prop)
    (comptroller designatedAgreementRecipient coveredInformation qualifyingRebateOrAuditDispute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (comptroller ∧ designatedAgreementRecipient ∧ coveredInformation ∧ qualifyingRebateOrAuditDispute)

/-- A-6.002, s. 69.5.3. Models gates for recording specified penalty information. -/
def publicMarketsIneligibilityRegisterEntry (verifiedApplicableVersion : Prop)
    (publicMarketsAuthority coveredInformation concernsListedPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicMarketsAuthority ∧ coveredInformation ∧ concernsListedPenalty)

/-- A-6.002, s. 69.5.4. Models the source, necessity and governmental purpose gates. -/
def officialSourceTransferGateway (verifiedApplicableVersion : Prop)
    (publicBodyOfficialSource necessaryForSpecifiedAdministrativeOrServicePurpose qualifyingProvenance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicBodyOfficialSource ∧ necessaryForSpecifiedAdministrativeOrServicePurpose ∧ qualifyingProvenance)

/-- A-6.002, s. 69.6. Models authorized onward recipient and purpose limits. -/
def recipientOnwardDisclosureGate (verifiedApplicableVersion : Prop)
    (obtainedUnder691Or692 specifiedRecipient solelyForStatutoryPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obtainedUnder691Or692 ∧ specifiedRecipient ∧ solelyForStatutoryPurpose)

/-- A-6.002, s. 69.7. Models the contract and source constraints. -/
def recipientContractorDisclosureGate (verifiedApplicableVersion : Prop)
    (sourceUnder691Or692 relatedAuthorizedContractPurpose disclosureInvolved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sourceUnder691Or692 ∧ relatedAuthorizedContractPurpose ∧ disclosureInvolved)

/-- A-6.002, s. 69.8. Models the mandatory written agreement where the rule applies. -/
def writtenAgreementForCoveredDisclosure (verifiedApplicableVersion : Prop)
    (verifiedCoveredRouteAndNoException communicationOccurs qualifyingWrittenAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredRouteAndNoException ∧ communicationOccurs → qualifyingWrittenAgreement)

/-- A-6.002, s. 69.9. Models evidentiary protection for specified officials. -/
def protectedTaxEvidenceDefault (verifiedApplicableVersion : Prop)
    (coveredOfficial taxRecordEvidence statutoryException maySummonOrTestify : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOfficial ∧ taxRecordEvidence ∧ ¬ statutoryException → ¬ maySummonOrTestify)

/-- A-6.002, s. 69.10. Models the minimum advance summons timing for the verified substitute-witness regime. -/
def taxEvidenceSubstituteWitnessNotice (verifiedApplicableVersion : Prop)
    (inCoveredCase specifiedOfficial summoned : Prop) (daysBeforeAppearance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (inCoveredCase ∧ specifiedOfficial ∧ summoned ∧ 30 ≤ daysBeforeAppearance)

/-- A-6.002, s. 69.11. Models safeguards for enumerated hearing categories. -/
def protectedTaxEvidenceInCamera (verifiedApplicableVersion : Prop)
    (coveredTaxEvidence allAffectedPersonsConsentException inCamera disclosureBan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTaxEvidence ∧ ¬ allAffectedPersonsConsentException → inCamera ∧ disclosureBan)

/-- A-6.002, s. 69.12. Models express procedural disapplication. -/
def penalProcedureArticle323Excluded (verifiedApplicableVersion : Prop)
    (coveredAgencyAuthorityEmployeeOrRecipient penalProcedureArticle323Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgencyAuthorityEmployeeOrRecipient → ¬ penalProcedureArticle323Applies)

/-- A-6.002, s. 70.1. Models annual notification to person concerned. -/
def annualCollectionNotice (verifiedApplicableVersion : Prop)
    (taxLawCollection annualNoticeToPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxLawCollection → annualNoticeToPerson)

/-- A-6.002, s. 71. Models core filing duty subject to verified exclusions. -/
def publicBodyNecessaryInformationFiling (verifiedApplicableVersion : Prop)
    (coveredPublicBody necessaryFiscalInformation requestedByMinister excludedInformation submitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicBody ∧ necessaryFiscalInformation ∧ requestedByMinister ∧ ¬ excludedInformation → submitted)

/-- A-6.002, s. 71.0.1. Models the optional agreement content cross-reference. -/
def collectionAgreementSpecifiedElements (verifiedApplicableVersion : Prop)
    (agreementForSection71 maySpecifySection698LettersAThroughF : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementForSection71 → maySpecifySection698LettersAThroughF)

/-- A-6.002, s. 71.0.2. Models express inclusion of information files within request scope. -/
def informationFileWithinRequestScope (verifiedApplicableVersion : Prop)
    (section71Request informationFileCanBeRequested : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section71Request → informationFileCanBeRequested)

/-- A-6.002, s. 71.0.3. Models plan and prior submission duties. -/
def utilizationPlanForInformationFile (verifiedApplicableVersion : Prop)
    (coveredInformationFileForComparisonPairingOrCrossMatching planPrepared submittedForCommissionOpinion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredInformationFileForComparisonPairingOrCrossMatching → planPrepared ∧ submittedForCommissionOpinion)

/-- A-6.002, s. 71.0.4. Models the ordinary or resumed sitting tabling deadline given a verified trigger. -/
def utilizationPlanTablingDeadline (verifiedApplicableVersion : Prop)
    (applicableClockTriggered requiredMaterialsTabled : Prop) (daysFromTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (applicableClockTriggered → requiredMaterialsTabled ∧ daysFromTrigger ≤ 30)

/-- A-6.002, s. 71.0.5. Models element-specific confidentiality. -/
def sensitiveUtilizationPlanElementConfidentiality (verifiedApplicableVersion : Prop)
    (likelyDisclosesProtectedMethodsSourcesPlansOrTaxInformation confidential : Prop) : Prop :=
  verifiedApplicableVersion ∧ (likelyDisclosesProtectedMethodsSourcesPlansOrTaxInformation → confidential)

/-- A-6.002, s. 71.0.6. Models annual reporting on qualifying use of information files. -/
def annualInformationFileActivitiesReport (verifiedApplicableVersion : Prop)
    (qualifyingAgencyFiscalYear annualReportSubmittedToCommission : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAgencyFiscalYear → annualReportSubmittedToCommission)

end QuebecLaw.TaxAdministration.Provisions262To348
