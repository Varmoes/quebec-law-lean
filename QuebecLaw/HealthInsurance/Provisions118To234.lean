import Std

namespace QuebecLaw.HealthInsurance.Provisions118To234

/-- A-29, s. 38. Models the default six-month limit with the arbitration interval excluded. -/
def ordinaryBoardRecourseLimitation (verifiedApplicableVersion : Prop)
    (otherPeriodSpecified : Prop) (elapsedExcludingArbitration sixMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ otherPeriodSpecified ∧ elapsedExcludingArbitration ≤ sixMonths)

/-- A-29, s. 38.1. Models the payment prohibitions for defective insured claims and Board payments for non-insured services. -/
def dispenserPaymentProhibition (verifiedApplicableVersion : Prop)
    (paymentFromBoard insuredService notProvided noncompliantTariffsOrConditions falselyDescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((insuredService ∧ (notProvided ∨ noncompliantTariffsOrConditions ∨ falselyDescribed)) ∨ (paymentFromBoard ∧ ¬ insuredService))

/-- A-29, s. 38.2. Models the tribunal contest deadline. -/
def dispenserContestDeadline (verifiedApplicableVersion : Prop)
    (notificationDay filingDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notificationDay ≤ filingDay ∧ filingDay ≤ notificationDay + 60)

/-- A-29, s. 38.3. Models refund or refusal for the tariff-compliance branch. -/
def tariffNoncomplianceRecoveryGate (verifiedApplicableVersion : Prop)
    (boardBelievesTariffOrConditionNoncompliance paymentClaimedOrObtainedWithin60Months : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardBelievesTariffOrConditionNoncompliance ∧ paymentClaimedOrObtainedWithin60Months)

/-- A-29, s. 38.4. Models the certificate issuance gate for an uncontested dispenser debt. -/
def uncontestedDispenserRecoveryCertificate (verifiedApplicableVersion : Prop)
    (contestPeriodExpired decisionNotContested noRefusalOrCompensationAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contestPeriodExpired ∧ decisionNotContested ∧ noRefusalOrCompensationAvailable)

/-- A-29, s. 38.5. Models the 10% charge with the $50 floor and $10,000 cap for exact whole-dollar results. -/
def dispenserRecoveryCharge (verifiedApplicableVersion : Prop)
    (coveredDebt notAdministrativePenalty recoveryMeasureUsed : Prop) (outstandingDollars chargeDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredDebt ∧ notAdministrativePenalty ∧ recoveryMeasureUsed ∧ 10 * chargeDollars = max 500 (min 100000 outstandingDollars))

/-- A-29, s. 38.6. Models when section 22.5 applies to a dispenser. -/
def dispenserOffenceStatementIncorporation (verifiedApplicableVersion : Prop)
    (dispenser statementOfOffenceServed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dispenser ∧ statementOfOffenceServed)

/-- A-29, s. 38.7. Models institutional disapplication of sections 38.1–38.5. -/
def excludedDispenserEntities (verifiedApplicableVersion : Prop)
    (santeQuebec institution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (santeQuebec ∨ institution)

/-- A-29, s. 41. Models the committee minimum for each professional class. -/
def revisoryCommitteeMinimum (verifiedApplicableVersion : Prop)
    (committeesForClass : Nat) : Prop :=
  verifiedApplicableVersion ∧ (1 ≤ committeesForClass)

/-- A-29, s. 42. Models the composition count and maximum appointment term. -/
def revisoryCommitteeSizeAndTerm (verifiedApplicableVersion : Prop)
    (members termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (members = 7 ∧ termYears ≤ 2)

/-- A-29, s. 43. Models the bar on prosecution for a member’s official good-faith acts. -/
def revisoryCommitteeMemberProtection (verifiedApplicableVersion : Prop)
    (member officialActInDuties goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (member ∧ officialActInDuties ∧ goodFaith)

/-- A-29, s. 44. Models allocation of compensation and administrative costs. -/
def revisoryCommitteePaymentAllocation (verifiedApplicableVersion : Prop)
    (governmentFixedCompensation boardPaysCompensation boardAssumesAdministrationExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentFixedCompensation ∧ boardPaysCompensation ∧ boardAssumesAdministrationExpenses)

/-- A-29, s. 45. Models staff appointment responsibilities. -/
def revisoryCommitteeStaffAppointment (verifiedApplicableVersion : Prop)
    (governmentAppointedSecretary committeeAppointedOtherNecessaryStaff : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppointedSecretary ∧ committeeAppointedOtherNecessaryStaff)

/-- A-29, s. 46. Models the quorum and presiding officer requirement. -/
def revisoryCommitteeQuorum (verifiedApplicableVersion : Prop)
    (votingMembers : Nat) (chairPresentOrViceChairIfChairUnavailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (3 ≤ votingMembers ∧ chairPresentOrViceChairIfChairUnavailable)

/-- A-29, s. 47. Models the mandatory referral gateway. -/
def excessiveServicesReferral (verifiedApplicableVersion : Prop)
    (boardBelievesUnjustifiedAndExcessive paymentWithinPrior60Months : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardBelievesUnjustifiedAndExcessive ∧ paymentWithinPrior60Months)

/-- A-29, s. 48. Models required production of relevant documents or information on request. -/
def revisoryDocumentProductionDuty (verifiedApplicableVersion : Prop)
    (healthProfessionalSanteQuebecOrInstitution committeeRequested relevantToReferral : Prop) : Prop :=
  verifiedApplicableVersion ∧ (healthProfessionalSanteQuebecOrInstitution ∧ committeeRequested ∧ relevantToReferral)

/-- A-29, s. 49. Models the referral, study and reasons requirements. -/
def revisoryRecommendationCore (verifiedApplicableVersion : Prop)
    (referredUnder47 reviewed substantiated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (referredUnder47 ∧ reviewed ∧ substantiated)

/-- A-29, s. 50. Models the 30-day obligation to issue a reasoned decision. -/
def substantiatedBoardDecisionDeadline (verifiedApplicableVersion : Prop)
    (recommendationReceipt decisionDay : Nat) (substantiated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (substantiated ∧ recommendationReceipt ≤ decisionDay ∧ decisionDay ≤ recommendationReceipt + 30)

/-- A-29, s. 51. Models the uncontested recovery certificate gate. -/
def uncontestedProfessionalDebtCertificate (verifiedApplicableVersion : Prop)
    (timeToProceedExpired noTribunalProceedingBrought : Prop) : Prop :=
  verifiedApplicableVersion ∧ (timeToProceedExpired ∧ noTribunalProceedingBrought)

/-- A-29, s. 51.1. Models when payment may be suspended on repeat referral. -/
def professionalPaymentSuspensionGate (verifiedApplicableVersion : Prop)
    (referredToCommittee priorSection50DecisionWithin60Months priorDecisionNoLongerContestable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (referredToCommittee ∧ priorSection50DecisionWithin60Months ∧ priorDecisionNoLongerContestable)

/-- A-29, s. 52. Models the interval of suspended prescription pending review or tribunal disposition. -/
def prescriptionSuspendedDuringReview (verifiedApplicableVersion : Prop)
    (insuredServicePaymentRecourse referredUnder47 relevantDecisionOrTribunalDispositionReached : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insuredServicePaymentRecourse ∧ referredUnder47 ∧ ¬ relevantDecisionOrTribunalDispositionReached)

/-- A-29, s. 52.1. Models interest commencing on the 45th day after notification. -/
def boardDebtInterestStart (verifiedApplicableVersion : Prop)
    (notificationDay interestStartDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (interestStartDay = notificationDay + 45)

/-- A-29, s. 53. Models the annual reporting period and deadline. -/
def committeeAnnualReportDeadline (verifiedApplicableVersion : Prop)
    (reportDay march31 : Nat) (precedingCalendarYearCovered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportDay ≤ march31 ∧ precedingCalendarYearCovered)

/-- A-29, s. 54. Models the scope of exclusive arbitration jurisdiction. -/
def agreementDisputeArbitrationJurisdiction (verifiedApplicableVersion : Prop)
    (disputeFromAgreementInterpretationOrApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disputeFromAgreementInterpretationOrApplication)

/-- A-29, s. 54.1. Models appointment and payment responsibilities. -/
def arbitrationClerkResponsibility (verifiedApplicableVersion : Prop)
    (appointedByMinister remunerationByBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appointedByMinister ∧ remunerationByBoard)

/-- A-29, s. 55. Models disqualifying conflicts and the oath prerequisite. -/
def arbitratorConflictAndOath (verifiedApplicableVersion : Prop)
    (pecuniaryInterest previouslyActedInDispute swornBeforeActing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ pecuniaryInterest ∧ ¬ previouslyActedInDispute ∧ swornBeforeActing)

/-- A-29, s. 56. Models core hearing rights. -/
def arbitrationHearingProtections (verifiedApplicableVersion : Prop)
    (partiesConvened hearingOpportunity witnessExaminationOpportunity argumentOpportunity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partiesConvened ∧ hearingOpportunity ∧ witnessExaminationOpportunity ∧ argumentOpportunity)

/-- A-29, s. 57. Models the imprisonment exception to judicial powers over sittings. -/
def arbitrationPresidentPowerLimit (verifiedApplicableVersion : Prop)
    (powerOverSitting wouldOrderImprisonment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (powerOverSitting ∧ ¬ wouldOrderImprisonment)

/-- A-29, s. 58. Models witness summons formalities. -/
def arbitrationWitnessSummons (verifiedApplicableVersion : Prop)
    (applicationByPartiesOrCouncil writtenOrder signedByClerk : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationByPartiesOrCouncil ∧ writtenOrder ∧ signedByClerk)

/-- A-29, s. 59. Models when civil-procedure compulsion may be used. -/
def summonedWitnessCompulsionGate (verifiedApplicableVersion : Prop)
    (dulySummoned refusesAttendance refusesTestimony : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dulySummoned ∧ (refusesAttendance ∨ refusesTestimony))

/-- A-29, s. 60. Models the payer criterion for witness indemnities and allowances. -/
def witnessPaymentResponsibility (verifiedApplicableVersion : Prop)
    (partySummonedWitness partyExaminedWitness : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partySummonedWitness ∨ partyExaminedWitness)

/-- A-29, s. 61. Models award reasons and signing requirements in the ordinary case. -/
def arbitrationAwardForm (verifiedApplicableVersion : Prop)
    (reasoned signedByPresident severalMembers assentingMembersSigned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasoned ∧ signedByPresident ∧ (severalMembers → assentingMembersSigned))

/-- A-29, s. 62. Models the gateway for homologation and enforcement. -/
def homologationGate (verifiedApplicableVersion : Prop)
    (arbitrationAward partyRequested competentCourt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (arbitrationAward ∧ partyRequested ∧ competentCourt)

/-- A-29, s. 63. Models the permitted administrative communication to a provider. -/
def providerInvoicingInformationScope (verifiedApplicableVersion : Prop)
    (recipientProvidedInsuredService concernsThatService necessaryForInvoicingFollowUp : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recipientProvidedInsuredService ∧ concernsThatService ∧ necessaryForInvoicingFollowUp)

/-- A-29, s. 64. Models the revenue-minister disclosure gate. -/
def mandatoryRevenueMinisterDisclosure (verifiedApplicableVersion : Prop)
    (quebecOrCanadianRevenueMinisterRequested listedInformation necessaryForResponsibleAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecOrCanadianRevenueMinisterRequested ∧ listedInformation ∧ necessaryForResponsibleAct)

/-- A-29, s. 65. Models one class of permitted information transfers to listed professional recipients. -/
def professionalOrderInformationSharing (verifiedApplicableVersion : Prop)
    (obtainedToAdministerAct coveredOrderOrCommitteeRecipient : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obtainedToAdministerAct ∧ coveredOrderOrCommitteeRecipient)

/-- A-29, s. 65.0.0.0.1. Models the privacy prohibition subject to consent and lawful compulsion. -/
def immigrationStatusInformationBar (verifiedApplicableVersion : Prop)
    (collectedUnderAct useDisclosureOrConfirmation forImmigrationStatus consent validCompulsoryProcess : Prop) : Prop :=
  verifiedApplicableVersion ∧ (collectedUnderAct ∧ useDisclosureOrConfirmation ∧ forImmigrationStatus ∧ ¬ consent ∧ ¬ validCompulsoryProcess)

/-- A-29, s. 65.0.0.1. Models mandatory notice of conviction to the member’s order. -/
def professionalOrderNoticeAfterConviction (verifiedApplicableVersion : Prop)
    (offenceUnderActOrRegulation foundGuilty memberOfOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (offenceUnderActOrRegulation ∧ foundGuilty ∧ memberOfOrder)

/-- A-29, s. 65.0.3. Models the trigger for release as provided by the cited information sharing Act. -/
def informationReleaseUnderSharingAct (verifiedApplicableVersion : Prop)
    (releaseProvidedForByP9_0001 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (releaseProvidedForByP9_0001)

/-- A-29, s. 65.0.4. Models both statutory purposes for use of information. -/
def boardInformationUseDuty (verifiedApplicableVersion : Prop)
    (obtainedToAdministerAct purposeUnderR5SixthParagraphOf2 purposeUnderA2_2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obtainedToAdministerAct ∧ (purposeUnderR5SixthParagraphOf2 ∨ purposeUnderA2_2))

/-- A-29, s. 65.0.5. Models the duty to furnish required material before an applicable service is provided. -/
def preServiceEligibilityVerification (verifiedApplicableVersion : Prop)
    (agreementPhysician serviceUnder3_1_e requiredDocumentsSentBeforeProviding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementPhysician ∧ serviceUnder3_1_e ∧ requiredDocumentsSentBeforeProviding)

/-- A-29, s. 65.2. Models the limited eligibility-communication branch. -/
def reciprocityCertificateDisclosureGate (verifiedApplicableVersion : Prop)
    (applicationUnderQualifyingReciprocityAgreement eligibilityDeterminationPurpose tellsDesignatedImmigrationMinistryEligibility : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationUnderQualifyingReciprocityAgreement ∧ eligibilityDeterminationPurpose ∧ tellsDesignatedImmigrationMinistryEligibility)

/-- A-29, s. 66.1. Models the mandatory group profile release subject to de-identification of names and addresses. -/
def groupPracticeProfileRelease (verifiedApplicableVersion : Prop)
    (officialRecipientRequested coveredGroupProfile namesOrAddressesIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officialRecipientRequested ∧ coveredGroupProfile ∧ ¬ namesOrAddressesIncluded)

/-- A-29, s. 67. Models the statutory disclosure gate for information outside the R-22.1 information class. -/
def authorizedBodyDisclosureGate (verifiedApplicableVersion : Prop)
    (healthAndSocialServicesBody authorizedToReceive obtainedForActsAdministeredByBoard nonHealthAndSocialServicesInformation necessaryForStatutoryPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (healthAndSocialServicesBody ∧ authorizedToReceive ∧ obtainedForActsAdministeredByBoard ∧ nonHealthAndSocialServicesInformation ∧ necessaryForStatutoryPurpose)

/-- A-29, s. 68. Models the fee assessment branch of the limited disclosure duty. -/
def professionalFeeInformationDuty (verifiedApplicableVersion : Prop)
    (agreementHealthProfessional neededToEvaluateInsuredFeesOrPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementHealthProfessional ∧ neededToEvaluateInsuredFeesOrPayment)

/-- A-29, s. 68.1. Models reporting remuneration totals to the Board. -/
def aggregateRemunerationDisclosure (verifiedApplicableVersion : Prop)
    (coveredPublicBodyOrUniversity ceoOfBoardRequested coversAgreementProfessionalsOrActivityClass : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPublicBodyOrUniversity ∧ ceoOfBoardRequested ∧ coversAgreementProfessionalsOrActivityClass)

/-- A-29, s. 68.2. Models forwarding qualifying residential care names for issuance of a card without photo or signature. -/
def residentialCareNameDisclosure (verifiedApplicableVersion : Prop)
    (ministryOrSanteQuebec boardRequested contributoryPlanResident : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministryOrSanteQuebec ∧ boardRequested ∧ contributoryPlanResident)

/-- A-29, s. 69. Models paragraph a and the Board consultation or recommendation gate. -/
def governmentPrescriptiveAuthority (verifiedApplicableVersion : Prop)
    (consultedBoard boardRecommended prescribedMatterUnderAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((consultedBoard ∨ boardRecommended) ∧ prescribedMatterUnderAct)

/-- A-29, s. 69.0.1.1. Models the Conseil du trésor’s specified regulation-making authority. -/
def treasuryBoardRegulatoryAuthority (verifiedApplicableVersion : Prop)
    (consultedBoard orRecommendedByBoard coversSection19Paragraph8Or9 : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((consultedBoard ∨ orRecommendedByBoard) ∧ coversSection19Paragraph8Or9)

/-- A-29, s. 69.0.2. Models the trigger excluding Regulations Act sections 8 and 17. -/
def regulationPublicationExceptions (verifiedApplicableVersion : Prop)
    (regulationUnder69_0_1_1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationUnder69_0_1_1)

/-- A-29, s. 69.2. Models the Minister’s authority to designate understaffed territories or practice locations. -/
def understaffingRegulationScope (verifiedApplicableVersion : Prop)
    (territoryOrPracticeLocation ministerConsidersUnderstaffed tookProfessionalActivityTypeIntoAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (territoryOrPracticeLocation ∧ ministerConsidersUnderstaffed ∧ tookProfessionalActivityTypeIntoAccount)

/-- A-29, s. 70. Models the basic issue gate for the section 70 claim booklet, read with section 71.2. -/
def assistanceClaimBookletGateway (verifiedApplicableVersion : Prop)
    (eligibleTitleTwoProgram receivesSpecifiedLegacyAllowance onlyLegalAidSpecialBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((eligibleTitleTwoProgram ∨ receivesSpecifiedLegacyAllowance) ∧ ¬ onlyLegalAidSpecialBenefits)

/-- A-29, s. 71. Models the age gate of the older-adult booklet. -/
def olderAdultClaimBookletAgeGate (verifiedApplicableVersion : Prop)
    (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (60 ≤ age ∧ age < 65)

/-- A-29, s. 71.1. Models the Title II booklet eligibility gate with section 71.2. -/
def titleTwoClaimBookletGateway (verifiedApplicableVersion : Prop)
    (titleTwoAssistanceEligible onlyLegalAidSpecialBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (titleTwoAssistanceEligible ∧ ¬ onlyLegalAidSpecialBenefits)

/-- A-29, s. 71.2. Models the exception to the booklet issuance duties in sections 70, 71 and 71.1. -/
def legalAidOnlyBookletException (verifiedApplicableVersion : Prop)
    (onlyLegalAidSpecialBenefitsAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (onlyLegalAidSpecialBenefitsAvailable)

/-- A-29, s. 72. Models the regulation-making subject matter of paragraph b. -/
def boardRegulatesMandataryFeeClaims (verifiedApplicableVersion : Prop)
    (mandataryActsForHealthProfessional feeClaimOrRelatedDocumentation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mandataryActsForHealthProfessional ∧ feeClaimOrRelatedDocumentation)

/-- A-29, s. 72.1. Models the prerequisites for Board regulations about specified property and services. -/
def boardCoveredPropertyRegulatoryScope (verifiedApplicableVersion : Prop)
    (propertyOrServiceUnder3Paragraph5Through8 governmentRegulationUnder3Paragraph9 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyOrServiceUnder3Paragraph5Through8 ∧ governmentRegulationUnder3Paragraph9)

/-- A-29, s. 74. Models the direct receipt prohibition including excessive or unjustified services. -/
def knowingUnauthorizedBenefitsBar (verifiedApplicableVersion : Prop)
    (knows obtainedOrReceivedFromBoard unauthorizedOrExcessiveOrUnjustified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (knows ∧ obtainedOrReceivedFromBoard ∧ unauthorizedOrExcessiveOrUnjustified)

/-- A-29, s. 74.1. Models the offence gate for threats or reprisals linked to protected conduct. -/
def reprisalOffenceGate (verifiedApplicableVersion : Prop)
    (threatIntimidationOrReprisal dueToComplianceExerciseOfRightOrReporting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (threatIntimidationOrReprisal ∧ dueToComplianceExerciseOfRightOrReporting)

/-- A-29, s. 76. Models the residual penalty, its applicability and ordinary fine range. -/
def residualOffenceFine (verifiedApplicableVersion : Prop)
    (contravenedActOrRegulations noOtherPenaltySpecified : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contravenedActOrRegulations ∧ noOtherPenaltySpecified ∧ 250 ≤ fineDollars ∧ fineDollars ≤ 2500)

/-- A-29, s. 76.1. Models concurrent one-year awareness and five-year outer offence limits. -/
def penalProceedingsTimeLimits (verifiedApplicableVersion : Prop)
    (awareDay filingDay oneYearFromAwareness fiveYearsFromOffence : Nat) : Prop :=
  verifiedApplicableVersion ∧ (awareDay ≤ filingDay ∧ filingDay ≤ oneYearFromAwareness ∧ filingDay ≤ fiveYearsFromOffence)

/-- A-29, s. 77. Models ordinary duration for first and subsequent qualifying convictions. -/
def ordinaryCriminalConvictionNonparticipation (verifiedApplicableVersion : Prop)
    (finalQualifyingCriminalConviction ordinaryBranch : Prop) (subsequentConviction : Bool) (months : Nat) : Prop :=
  verifiedApplicableVersion ∧ (finalQualifyingCriminalConviction ∧ ordinaryBranch ∧ months = (if subsequentConviction then 12 else 6))

/-- A-29, s. 77.0.1. Models the general six-month discretionary order gateway. -/
def discretionaryNonparticipationGate (verifiedApplicableVersion : Prop)
    (referredMatter section50DecisionWithin60Months noRecourseAgainstDecisionOnSecondMatter : Prop) (months : Nat) : Prop :=
  verifiedApplicableVersion ∧ (referredMatter ∧ section50DecisionWithin60Months ∧ noRecourseAgainstDecisionOnSecondMatter ∧ months = 6)

/-- A-29, s. 77.1. Models the presumption that the professional signed the fee document. -/
def mandatarySignaturePresumption (verifiedApplicableVersion : Prop)
    (proceedingsUnderAct statementOfFeesOrDemand signedByAuthorizedMandatary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (proceedingsUnderAct ∧ statementOfFeesOrDemand ∧ signedByAuthorizedMandatary)

/-- A-29, s. 77.1.1. Models the duty to issue a written non-participation order on qualifying notice. -/
def noticeTriggersNonparticipationOrder (verifiedApplicableVersion : Prop)
    (coveredNoticeUnderG1_021OrS4_2OrS5 receivedByBoard coversPhysicianOrDentist : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredNoticeUnderG1_021OrS4_2OrS5 ∧ receivedByBoard ∧ coversPhysicianOrDentist)

/-- A-29, s. 77.2. Models the territorial and undertaking prerequisites to a discretionary premium. -/
def premiumGrantTerritoryGate (verifiedApplicableVersion : Prop)
    (professionalAgreesToServeInsuredPersons ministerRecognizesTerritoryUnderserved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (professionalAgreesToServeInsuredPersons ∧ ministerRecognizesTerritoryUnderserved)

/-- A-29, s. 77.3. Models the jury’s statutory eligibility gate. -/
def premiumApplicantEligibility (verifiedApplicableVersion : Prop)
    (domiciledInQuebec permitFromProfessionalOrder memberInGoodStanding signedPrescribedEngagement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (domiciledInQuebec ∧ permitFromProfessionalOrder ∧ memberInGoodStanding ∧ signedPrescribedEngagement)

/-- A-29, s. 77.4. Models the required jury and examination purpose. -/
def premiumExaminationPurpose (verifiedApplicableVersion : Prop)
    (regulatedJury examinesAbilityToFulfilEngagement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulatedJury ∧ examinesAbilityToFulfilEngagement)

/-- A-29, s. 77.5. Models both documents the jury submits. -/
def premiumJuryReporting (verifiedApplicableVersion : Prop)
    (writtenExaminationReportToMinister eligibleApplicantsListedByPriority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenExaminationReportToMinister ∧ eligibleApplicantsListedByPriority)

/-- A-29, s. 77.6. Models the Board’s annual reporting duty for this division. -/
def premiumAnnualDisclosure (verifiedApplicableVersion : Prop)
    (annualReport separateDetailedIncentiveActivityAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualReport ∧ separateDetailedIncentiveActivityAccount)

/-- A-29, s. 77.7. Models same-fiscal-year Board payment of granted premiums. -/
def premiumPaymentWithinFiscalYear (verifiedApplicableVersion : Prop)
    (grantFiscalYear paymentFiscalYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (grantFiscalYear = paymentFiscalYear)

/-- A-29, s. 88. Models the qualifying engagement for a discretionary scholarship. -/
def serviceScholarshipGrantScope (verifiedApplicableVersion : Prop)
    (agreesToFurnishInsuredServices professionalSubjectToAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreesToFurnishInsuredServices ∧ professionalSubjectToAgreement)

/-- A-29, s. 89. Models the ministerial eligibility prerequisites. -/
def serviceScholarshipApplicantRequirements (verifiedApplicableVersion : Prop)
    (quebecDomicile officialLanguageWorkingKnowledge enrolledInHealthScienceProgram signedPrescribedEngagement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecDomicile ∧ officialLanguageWorkingKnowledge ∧ enrolledInHealthScienceProgram ∧ signedPrescribedEngagement)

/-- A-29, s. 90. Models exemption from seizure for service scholarships. -/
def serviceScholarshipUnseizable (verifiedApplicableVersion : Prop)
    (sumPaidAsServiceScholarship : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sumPaidAsServiceScholarship)

/-- A-29, s. 91. Models the ordinary six-month reimbursement requirement. -/
def scholarReimbursementDeadline (verifiedApplicableVersion : Prop)
    (qualifyingAbandonmentOrFailure sixCalendarMonthsSatisfied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAbandonmentOrFailure ∧ sixCalendarMonthsSatisfied)

/-- A-29, s. 92. Models appointment and minimum number of jury members. -/
def serviceScholarshipJuryMinimum (verifiedApplicableVersion : Prop)
    (juryMembers : Nat) (appointedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (3 ≤ juryMembers ∧ appointedByMinister)

/-- A-29, s. 93. Models the report and ranked-list workflow. -/
def serviceScholarshipRankingProcess (verifiedApplicableVersion : Prop)
    (jurySentWrittenReport ministerRankedQualifiedApplicants : Prop) : Prop :=
  verifiedApplicableVersion ∧ (jurySentWrittenReport ∧ ministerRankedQualifiedApplicants)

/-- A-29, s. 94. Models the Board’s separate annual activity reporting duty for the scholarship division. -/
def serviceScholarshipAnnualReport (verifiedApplicableVersion : Prop)
    (separateDetailedAnnualAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (separateDetailedAnnualAccount)

/-- A-29, s. 95. Models project scope for the discretionary scholarship. -/
def researchScholarshipGrantScope (verifiedApplicableVersion : Prop)
    (researchInQuebec inHealthSciences : Prop) : Prop :=
  verifiedApplicableVersion ∧ (researchInQuebec ∧ inHealthSciences)

/-- A-29, s. 96. Models the Fonds de recherche eligibility factors. -/
def researchScholarshipApplicantRequirements (verifiedApplicableVersion : Prop)
    (quebecDomicile officialLanguageWorkingKnowledge conductsHealthScienceResearchForUniversityOrInstitution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecDomicile ∧ officialLanguageWorkingKnowledge ∧ conductsHealthScienceResearchForUniversityOrInstitution)

/-- A-29, s. 97. Models jury composition minimum and appointment source. -/
def researchJuryAppointmentGate (verifiedApplicableVersion : Prop)
    (members : Nat) (ministerAppointedFromFundList : Prop) : Prop :=
  verifiedApplicableVersion ∧ (3 ≤ members ∧ ministerAppointedFromFundList)

/-- A-29, s. 98. Models the two-stage reporting duty. -/
def researchJuryAndFundReporting (verifiedApplicableVersion : Prop)
    (writtenJuryReportToFund fundSentRecommendedEligibleCandidates : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenJuryReportToFund ∧ fundSentRecommendedEligibleCandidates)

/-- A-29, s. 99. Models the allowed post purpose and excluded institutional expense. -/
def researchScholarshipUseRestriction (verifiedApplicableVersion : Prop)
    (establishesAndMaintainsResearchPost paysInstitutionOperatingCosts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishesAndMaintainsResearchPost ∧ ¬ paysInstitutionOperatingCosts)

/-- A-29, s. 100. Models the three-year maximum. -/
def researchScholarshipMaximumYears (verifiedApplicableVersion : Prop)
    (years : Nat) : Prop :=
  verifiedApplicableVersion ∧ (years ≤ 3)

/-- A-29, s. 101. Models exemption from seizure of research scholarship payments. -/
def researchScholarshipUnseizable (verifiedApplicableVersion : Prop)
    (sumPaidAsResearchScholarship : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sumPaidAsResearchScholarship)

/-- A-29, s. 102. Models the bar on holding more than one scholarship simultaneously. -/
def simultaneousResearchScholarshipLimit (verifiedApplicableVersion : Prop)
    (concurrentScholarships : Nat) : Prop :=
  verifiedApplicableVersion ∧ (concurrentScholarships ≤ 1)

/-- A-29, s. 103. Models the 0.4% annual payment ceiling. -/
def researchScholarshipFundingCeiling (verifiedApplicableVersion : Prop)
    (precedingFiscalProfessionalRemuneration boardPayment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (250 * boardPayment ≤ precedingFiscalProfessionalRemuneration)

/-- A-29, s. 104. Models required fund reporting on this division. -/
def researchScholarshipFundAnnualAccount (verifiedApplicableVersion : Prop)
    (annualReportToMinister containsSeparateDetailedDivisionAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualReportToMinister ∧ containsSeparateDetailedDivisionAccount)

/-- A-29, s. 104.1. Models the public-order gateway for considering a contrary private term. -/
def healthInsuranceActIsPublicOrder (verifiedApplicableVersion : Prop)
    (contraryPrivateTerm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contraryPrivateTerm)

/-- A-29, s. 105. Models the named minister responsible for applying the Act. -/
def healthMinisterAdministersAct (verifiedApplicableVersion : Prop)
    (actorIsMinisterOfHealthAndSocialServices : Prop) : Prop :=
  verifiedApplicableVersion ∧ (actorIsMinisterOfHealthAndSocialServices)

end QuebecLaw.HealthInsurance.Provisions118To234
