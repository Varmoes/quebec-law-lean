import Std

namespace QuebecLaw.QuebecPensionPlan.SwitzerlandProtocolArrangement

/-- Schedule II, point 1(a). Models the voluntary insurance exception. -/
def voluntaryInsuranceException (verifiedApplicableScheduleText : Prop)
    (swissNational residesAbroad provisionConcernsVoluntaryOldAgeSurvivorDisabilityInsurance treatyArticle4Paragraph1Applies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (swissNational ∧ residesAbroad ∧ provisionConcernsVoluntaryOldAgeSurvivorDisabilityInsurance → ¬ treatyArticle4Paragraph1Applies)

/-- Schedule II, point 1(b). Models the exception for covered Swiss nationals working abroad for an employer in Switzerland who pays them. -/
def foreignWorkerInsuranceException (verifiedApplicableScheduleText : Prop)
    (swissNational worksAbroad employerInSwitzerland employerPays coveredSwissInsuranceProvision treatyArticle4Paragraph1Applies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (swissNational ∧ worksAbroad ∧ employerInSwitzerland ∧ employerPays ∧ coveredSwissInsuranceProvision → ¬ treatyArticle4Paragraph1Applies)

/-- Schedule II, point 1(c). Models the welfare allowance exception. -/
def welfareAllowanceException (verifiedApplicableScheduleText : Prop)
    (swissNational abroad swissWelfareAllowanceProvision treatyArticle4Paragraph1Applies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (swissNational ∧ abroad ∧ swissWelfareAllowanceProvision → ¬ treatyArticle4Paragraph1Applies)

/-- Schedule II, point 2. Models preservation of more favourable Swiss benefits law. -/
def moreAdvantageousSwissBenefitRule (verifiedApplicableScheduleText : Prop)
    (verifiedMoreAdvantageousSwissBenefitProvision treatyPrecludesItsApplication : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (verifiedMoreAdvantageousSwissBenefitProvision → ¬ treatyPrecludesItsApplication)

/-- Schedule II, point 3. Models exclusion of Québec salaried employment income in Swiss contribution calculation. -/
def excludeQuebecEmploymentIncome (verifiedApplicableScheduleText : Prop)
    (coveredByArticle6Paragraph1 salariedEmploymentInQuebec incomeCountedForSwissContribution : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (coveredByArticle6Paragraph1 ∧ salariedEmploymentInQuebec → ¬ incomeCountedForSwissContribution)

/-- Schedule II, point 4. Models the exemption for an accompanying spouse or child who does not work for gain in Switzerland. -/
def accompanyingFamilyExemptionInSwitzerland (verifiedApplicableScheduleText : Prop)
    (spouseOrChild accompaniesArticle7DetachmentInSwitzerland worksForGainInSwitzerland subjectToSwissLegislation : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (spouseOrChild ∧ accompaniesArticle7DetachmentInSwitzerland ∧ ¬ worksForGainInSwitzerland → ¬ subjectToSwissLegislation)

/-- Schedule II, point 5. Models continuing Swiss insurance for accompanying family without gainful work in Québec. -/
def accompanyingFamilyContinuesSwissInsuranceInQuebec (verifiedApplicableScheduleText : Prop)
    (spouseOrChild accompaniesArticle7DetachmentInQuebec worksForGainInQuebec remainsSwissInsured : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (spouseOrChild ∧ accompaniesArticle7DetachmentInQuebec ∧ ¬ worksForGainInQuebec → remainsSwissInsured)

/-- Schedule II, point 6. Models the two-month continuity rule for Article 11(2). -/
def shortAbsenceArticle11Continuity (verifiedApplicableScheduleText : Prop)
    (quebecNational residentInSwitzerland interruptedForArticle11 : Prop) (monthsAway : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (quebecNational ∧ residentInSwitzerland ∧ monthsAway ≤ 2 → ¬ interruptedForArticle11)

/-- Schedule II, point 7. Models disability insurance deeming and contribution duty for the verified category. -/
def deemedSwissDisabilityInsurance (verifiedApplicableScheduleText : Prop)
    (quebecNational notDomiciledInSwitzerland leftSwissWorkBecauseOfAccidentOrIllness rehabilitatedOrStaysUntilInsuredContingency deemedInsured contributesAsDomiciled : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (quebecNational ∧ notDomiciledInSwitzerland ∧ leftSwissWorkBecauseOfAccidentOrIllness ∧ rehabilitatedOrStaysUntilInsuredContingency → deemedInsured ∧ contributesAsDomiciled)

/-- Schedule II, point 8. Models three-month continuity and exclusion of Swiss-insurance-exempt periods for Article 13. -/
def article13SwissResidence (verifiedApplicableScheduleText : Prop)
    (quebecNational residentInSwitzerland interruptionForArticle13 exemptFromSwissInsurance periodCountsAsResidence : Prop) (monthsAwayInCalendarYear : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ ((quebecNational ∧ residentInSwitzerland ∧ monthsAwayInCalendarYear ≤ 3 → ¬ interruptionForArticle13) ∧ (quebecNational ∧ residentInSwitzerland ∧ exemptFromSwissInsurance → ¬ periodCountsAsResidence))

/-- Schedule II, point 9. Models the refund offset and absence of a refund-based bar. -/
def refundDoesNotBarExtraordinaryPension (verifiedApplicableScheduleText : Prop)
    (verifiedSwissRefund otherwiseEligible pensionBarredBecauseOfRefund : Prop) (refunded offset : Nat) : Prop :=
  verifiedApplicableScheduleText ∧ (verifiedSwissRefund ∧ otherwiseEligible → ¬ pensionBarredBecauseOfRefund ∧ offset = refunded)

/-- Schedule III, art. 1. Models interpretation according to treaty definitions. -/
def arrangementUsesTreatyDefinitions (verifiedApplicableScheduleText : Prop)
    (termUsed carriesTreatyMeaning : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (termUsed → carriesTreatyMeaning)

/-- Schedule III, art. 2. Models the named Swiss fund and Québec’s named or subsequently designated agency. -/
def liaisonAgencyDesignation (verifiedApplicableScheduleText : Prop)
    (quebecOfficeOrVerifiedDesignee swissCompensationFundInGeneva : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (quebecOfficeOrVerifiedDesignee ∧ swissCompensationFundInGeneva)

/-- Schedule III, art. 3. Models approval routes for administrative measures and forms. -/
def jointMeasuresAndForms (verifiedApplicableScheduleText : Prop)
    (agreedByCompetentAuthorities agreedByLiaisonAgencies authorityConsent : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (agreedByCompetentAuthorities ∨ (agreedByLiaisonAgencies ∧ authorityConsent))

/-- Schedule III, art. 4(1). Models issuance on request and certificate content. -/
def detachedWorkerCertificate (verifiedApplicableScheduleText : Prop)
    (treatyArticle7Paragraph1Applies requested issuedByAgencyOfApplicableLegislation certifiesContinuity : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (treatyArticle7Paragraph1Applies ∧ requested → issuedByAgencyOfApplicableLegislation ∧ certifiesContinuity)

/-- Schedule III, art. 4(2). Models designated issuers for the verified applicable party. -/
def certificateIssuer (verifiedApplicableScheduleText : Prop)
    (swissLawApplies : Bool) (issuedBySwissCompetentCompensationFund issuedByQuebecLiaison : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (if swissLawApplies then issuedBySwissCompetentCompensationFund else issuedByQuebecLiaison)

/-- Schedule III, art. 4(3). Models extension routing and decision communication. -/
def extensionRequestRouting (verifiedApplicableScheduleText : Prop)
    (extensionRequested sentToSendingTerritoryAuthority decisionMade communicatedToConcernedDomesticAgencies : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ ((extensionRequested → sentToSendingTerritoryAuthority) ∧ (decisionMade → communicatedToConcernedDomesticAgencies))

/-- Schedule III, art. 5(1). Models forwarding to the other party’s liaison agency. -/
def crossBorderBenefitApplicationForwarding (verifiedApplicableScheduleText : Prop)
    (receivedClaimUnderOtherLegislation forwardedToOtherLiaison : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (receivedClaimUnderOtherLegislation → forwardedToOtherLiaison)

/-- Schedule III, art. 5(2). Models the documentary transmission exemption for the shared case. -/
def certifiedApplicationSupportingDocuments (verifiedApplicableScheduleText : Prop)
    (coveredCivilStatusInformation certifiedAgainstOriginalDocuments certifiedFormSent supportingDocumentsTransmissionRequired : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (coveredCivilStatusInformation ∧ certifiedAgainstOriginalDocuments ∧ certifiedFormSent → ¬ supportingDocumentsTransmissionRequired)

/-- Schedule III, art. 5(3). Models Switzerland’s response to a Québec liaison request. -/
def swissCoverageStatement (verifiedApplicableScheduleText : Prop)
    (quebecLiaisonRequested swissLiaisonSendsPeriodsStatement : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (quebecLiaisonRequested → swissLiaisonSendsPeriodsStatement)

/-- Schedule III, art. 5(4). Models notice to the applicant when rights are determined. -/
def notifyApplicantOfDecision (verifiedApplicableScheduleText : Prop)
    (rightsDetermined applicantPromptlyNotifiedByApplicablePartyAgency : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (rightsDetermined → applicantPromptlyNotifiedByApplicablePartyAgency)

/-- Schedule III, art. 6. Models possible notice of other-party benefit eligibility. -/
def adviseOnOtherPartyBenefits (verifiedApplicableScheduleText : Prop)
    (treatyArticle19Case applicationUnderOwnLegislation advicePossible applicantAdvisedOfPotentialOtherBenefits : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (treatyArticle19Case ∧ applicationUnderOwnLegislation ∧ advicePossible → applicantAdvisedOfPotentialOtherBenefits)

/-- Schedule III, art. 7. Models annual exchange and required breakdown. -/
def annualPaymentStatistics (verifiedApplicableScheduleText : Prop)
    (annualStatisticsExchanged numberAndTotalByBenefitTypeIncluded : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (annualStatisticsExchanged ∧ numberAndTotalByBenefitTypeIncluded)

/-- Schedule III, art. 8(1). Models exchange without charge upon request. -/
def transmitAvailableDisabilityRecords (verifiedApplicableScheduleText : Prop)
    (requestByOtherParty availableDisabilityInformation sentFreeOfCharge : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (requestByOtherParty ∧ availableDisabilityInformation → sentFreeOfCharge)

/-- Schedule III, art. 8(2). Models administrative responsibility and costs for requested examinations. -/
def crossBorderExaminationAllocation (verifiedApplicableScheduleText : Prop)
    (requestedByPartyInstitution examinedPersonResidesInOtherTerritory arrangedByResidenceInstitution underOrganizersRules paidByRequestingInstitution : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (requestedByPartyInstitution ∧ examinedPersonResidesInOtherTerritory → arrangedByResidenceInstitution ∧ underOrganizersRules ∧ paidByRequestingInstitution)

/-- Schedule III, art. 8(3). Models the documented reimbursement trigger. -/
def yearEndExaminationReimbursement (verifiedApplicableScheduleText : Prop)
    (coveredExaminationExpenses annualDetailedStatementWithProof received reimbursementDue : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (coveredExaminationExpenses ∧ annualDetailedStatementWithProof ∧ received → reimbursementDue)

/-- Schedule III, art. 9. Models coterminous entry and duration. -/
def arrangementEntryAndTerm (verifiedApplicableScheduleText : Prop)
    (treatyEntry arrangementEntry : Nat) (sameDuration : Prop) : Prop :=
  verifiedApplicableScheduleText ∧ (treatyEntry = arrangementEntry ∧ sameDuration)

end QuebecLaw.QuebecPensionPlan.SwitzerlandProtocolArrangement
