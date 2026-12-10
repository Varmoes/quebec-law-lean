import Std

namespace QuebecLaw.MunicipalPensionSustainability.Provisions038To074

/-- S-2.1.1, s. 38. Models the disqualifying financial and prior-role conflicts. -/
def arbitratorConflictBar (verifiedApplicableVersion : Prop)
    (pecuniaryInterest formerlyActedForParty eligible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pecuniaryInterest ∨ formerlyActedForParty → ¬ eligible)

/-- S-2.1.1, s. 39. Models selection from the list by agreement and ministerial appointment on disagreement. -/
def arbitratorSelection (verifiedApplicableVersion : Prop)
    (partiesAgree jointlySelectedListedArbitrator appointedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((partiesAgree → jointlySelectedListedArbitrator) ∧ (¬ partiesAgree → appointedByMinister))

/-- S-2.1.1, s. 40. Models the designation window for a party’s assessor. -/
def partyAssessorDesignation (verifiedApplicableVersion : Prop)
    (assessorDesignated : Prop) (daysSinceArbitratorAppointment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (assessorDesignated ∧ daysSinceArbitratorAppointment ≤ 15)

/-- S-2.1.1, s. 41. Models assignment of the assessor’s costs and fees. -/
def partyAssessorCosts (verifiedApplicableVersion : Prop)
    (partyBearsOwnAssessorCostsAndFees : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyBearsOwnAssessorCostsAndFees)

/-- S-2.1.1, s. 42. Models both categories of expert witness cost assignment. -/
def expertWitnessCosts (verifiedApplicableVersion : Prop)
    (partyOwnExpertCosts arbitratorSummonedExpertsCostsBorneByParties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partyOwnExpertCosts ∧ arbitratorSummonedExpertsCostsBorneByParties)

/-- S-2.1.1, s. 43. Models the six-month deadline after referral. -/
def arbitratorDecisionDeadline (verifiedApplicableVersion : Prop)
    (decisionRendered : Prop) (monthsFromReferral : Nat) : Prop :=
  verifiedApplicableVersion ∧ (decisionRendered ∧ monthsFromReferral ≤ 6)

/-- S-2.1.1, s. 44. Models the good-faith immunity within functions. -/
def goodFaithArbitratorImmunity (verifiedApplicableVersion : Prop)
    (officialAct goodFaith proceedingsMayBeBrought : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officialAct ∧ goodFaith → ¬ proceedingsMayBeBrought)

/-- S-2.1.1, s. 45. Models the subject matter eligible for agreement at any time. -/
def agreementDuringDispute (verifiedApplicableVersion : Prop)
    (concernsMatterInDispute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (concernsMatterInDispute)

/-- S-2.1.1, s. 46. Models immediate binding effect and appeal exclusion. -/
def arbitratorDecisionFinality (verifiedApplicableVersion : Prop)
    (decisionRendered binding appealAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (decisionRendered → binding ∧ ¬ appealAvailable)

/-- S-2.1.1, s. 47. Models the duty to send the Minister a copy. -/
def decisionCopyToMinister (verifiedApplicableVersion : Prop)
    (decisionCopySentToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (decisionCopySentToMinister)

/-- S-2.1.1, s. 48. Models the identified Civil Procedure chapters and the explicit exclusion. -/
def civilProcedureArbitrationIncorporation (verifiedApplicableVersion : Prop)
    (appliesAdaptedChaptersIIIAndV article643Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesAdaptedChaptersIIIAndV ∧ ¬ article643Applies)

/-- S-2.1.1, s. 49. Models the bar with its jurisdictional boundary. -/
def officialArbitratorReviewBar (verifiedApplicableVersion : Prop)
    (actingOfficially jurisdictionQuestion reviewOrInjunctionAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (actingOfficially ∧ ¬ jurisdictionQuestion → ¬ reviewOrInjunctionAvailable)

/-- S-2.1.1, s. 50. Models the duty following statutory transmission to the Minister. -/
def sendPlanAmendmentsForRegistration (verifiedApplicableVersion : Prop)
    (qualifyingAgreementOrDecisionSent amendmentsCommunicatedToRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAgreementOrDecisionSent → amendmentsCommunicatedToRetraiteQuebec)

/-- S-2.1.1, s. 51. Models required valuation content, reference date and transmission. -/
def amendedPlanActuarialValuation (verifiedApplicableVersion : Prop)
    (incorporatesAmendments dataAsAtDecember31Of2013 sentWithAmendments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incorporatesAmendments ∧ dataAsAtDecember31Of2013 ∧ sentWithAmendments)

/-- S-2.1.1, s. 52. Models notice and the committee’s revised-agreement request in the agreement branch. -/
def noncompliantAgreementRevisionRequest (verifiedApplicableVersion : Prop)
    (registrationRefusedForNoncompliance committeeInformed partiesNotified requestToAmendWithin30Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registrationRefusedForNoncompliance → committeeInformed ∧ partiesNotified ∧ requestToAmendWithin30Days)

/-- S-2.1.1, s. 53. Models continued application despite an agreement. -/
def collectiveAgreementDoesNotPrecludeAct (verifiedApplicableVersion : Prop)
    (agreementExists agreementPrecludesAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementExists → ¬ agreementPrecludesAct)

/-- S-2.1.1, s. 54. Models the ordinary strict majority of participating voters. -/
def singleAssociationSigningBallot (verifiedApplicableVersion : Prop)
    (secretBallot : Prop) (voters supporting : Nat) : Prop :=
  verifiedApplicableVersion ∧ (secretBallot ∧ supporting ≤ voters ∧ voters < 2 * supporting)

/-- S-2.1.1, s. 55. Models the objection threshold for the verified affected group. -/
def unrepresentedMemberObjectionGate (verifiedApplicableVersion : Prop)
    (arbitratorAuthorized : Prop) (affectedMembers objectingMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < affectedMembers ∧ objectingMembers ≤ affectedMembers ∧ (100 * objectingMembers < 30 * affectedMembers ∨ arbitratorAuthorized))

/-- S-2.1.1, s. 56. Models the effect on in-force collective agreements. -/
def decisionAmendsInForceCollectiveAgreement (verifiedApplicableVersion : Prop)
    (collectiveAgreementInForce coveredDecisionChangesItsTerms treatedAsAmendment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (collectiveAgreementInForce ∧ coveredDecisionChangesItsTerms → treatedAsAmendment)

/-- S-2.1.1, s. 57. Models the sitting obligation and deadline with a verified date. -/
def municipalFinancialSittingDeadline (verifiedApplicableVersion : Prop)
    (councilPresentsReportAtSitting : Prop) (sittingDateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (councilPresentsReportAtSitting ∧ sittingDateYYYYMMDD ≤ 20150119)

/-- S-2.1.1, s. 58. Models the compliance obligation for new plans. -/
def newMunicipalPlanCompliance (verifiedApplicableVersion : Prop)
    (municipalPlanCreatedAfter2013 divisionIIOfChapterIICompliant : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalPlanCreatedAfter2013 → divisionIIOfChapterIICompliant)

/-- S-2.1.1, s. 59. Models the municipal body’s interim liability from 1 January 2014. -/
def municipalInterimContributionIncrease (verifiedApplicableVersion : Prop)
    (qualifyingIncreaseBeforeAgreementOrDecision municipalBodyAssumesIncrease : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingIncreaseBeforeAgreementOrDecision → municipalBodyAssumesIncrease)

/-- S-2.1.1, s. 60. Models reference date for the valuation in negotiations under section 26. -/
def section26NegotiationActuarialReference (verifiedApplicableVersion : Prop)
    (section26Negotiations valuationFrom2014December31Data : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section26Negotiations → valuationFrom2014December31Data)

/-- S-2.1.1, s. 61. Models treatment of an existing stabilization fund. -/
def existingStabilizationFundDeeming (verifiedApplicableVersion : Prop)
    (fundAlreadyEstablished deemedEstablishedUnderSection7 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundAlreadyEstablished → deemedEstablishedUnderSection7)

/-- S-2.1.1, s. 62. Models retirement deeming for verified events in the 2014 transition window. -/
def transitionRetiredDeeming (verifiedApplicableVersion : Prop)
    (memberBeganPensionOrFiledApplicationInVerifiedPeriod deemedRetiredOn2013December31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberBeganPensionOrFiledApplicationInVerifiedPeriod → deemedRetiredOn2013December31)

/-- S-2.1.1, s. 63. Models validation of payments between the statutory base date and suspension. -/
def preSuspensionIndexationValidity (verifiedApplicableVersion : Prop)
    (paidInStatutoryInterval deemedValid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidInStatutoryInterval → deemedValid)

/-- S-2.1.1, s. 64. Models mandated plan provision for an additional designee from each group. -/
def additionalMemberDesignations (verifiedApplicableVersion : Prop)
    (governedPlan : Prop) (activeAdditional retiredBeneficiaryAdditional : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governedPlan → activeAdditional = 1 ∧ retiredBeneficiaryAdditional = 1)

/-- S-2.1.1, s. 65. Models review of qualifying member-funded past service redemption. -/
def serviceRedemptionReview (verifiedApplicableVersion : Prop)
    (fullyMemberFundedRedemptionFrom2014 qualifyingAgreementOrDecisionEffective committeeReviewed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fullyMemberFundedRedemptionFrom2014 ∧ qualifyingAgreementOrDecisionEffective → committeeReviewed)

/-- S-2.1.1, s. 66. Models exclusion subject to verified averaging terms. -/
def initialCityDeficiencyExcluded (verifiedApplicableVersion : Prop)
    (verifiedQualifyingMontrealOrQuebecCityInitialDeficiency countedInPlanDeficiency : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQualifyingMontrealOrQuebecCityInitialDeficiency → ¬ countedInPlanDeficiency)

/-- S-2.1.1, s. 67. Models the three statutory consequences for verified excess payments. -/
def municipalExcessAmortizationCredit (verifiedApplicableVersion : Prop)
    (qualifyingExcessPayments subtractedFrom2013Assets creditedToMunicipalShare createsPlanDebt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingExcessPayments → subtractedFrom2013Assets ∧ creditedToMunicipalShare ∧ ¬ createsPlanDebt)

/-- S-2.1.1, s. 68. Models the agency’s statutory directive subject. -/
def retirementAgencyDirectiveScope (verifiedApplicableVersion : Prop)
    (technicalDirectiveConcernsAdministration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (technicalDirectiveConcernsAdministration)

/-- S-2.1.1, s. 69. Models covered custodians and necessity criterion. -/
def retirementAgencyInformationPower (verifiedApplicableVersion : Prop)
    (pensionCommitteeOrMunicipalBody informationConsideredNecessary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pensionCommitteeOrMunicipalBody ∧ informationConsideredNecessary)

/-- S-2.1.1, s. 70. Models 20% per full month, capped at the prescribed base fee, before rounding. -/
def actuarialReportLateFee (verifiedApplicableVersion : Prop)
    (coveredLateReport : Prop) (prescribedBaseFee completeMonths fee : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredLateReport ∧ 5 * fee = min (completeMonths * prescribedBaseFee) (5 * prescribedBaseFee))

/-- S-2.1.1, s. 71. Models statutory priority within verified applicable scope. -/
def municipalPensionActPriority (verifiedApplicableVersion : Prop)
    (verifiedConflict actAppliesDespiteConflictingProvision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConflict → actAppliesDespiteConflictingProvision)

/-- S-2.1.1, s. 72. Models the statutory title in section 72. -/
def statutoryMinisterDesignation (verifiedApplicableVersion : Prop)
    (employmentAndSocialSolidarityMinisterResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employmentAndSocialSolidarityMinisterResponsible)

/-- S-2.1.1, s. 73. Models the report obligation and 1 December 2019 deadline with a verified date. -/
def implementationReportDeadline (verifiedApplicableVersion : Prop)
    (reportSubmittedToGovernment : Prop) (reportDateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reportSubmittedToGovernment ∧ reportDateYYYYMMDD ≤ 20191201)

end QuebecLaw.MunicipalPensionSustainability.Provisions038To074
