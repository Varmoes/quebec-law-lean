namespace QuebecLaw.VoluntaryRetirementSavings.Provisions001To088

/-- Verify the applicable legal edition and the provision’s scope in the case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Captures statutory framework for voluntary retirement savings. -/
def planFramework (c : Context)
    (voluntaryPlan establishedOrAdministeredInScope : Prop)
    : Prop :=
  c.sectionApplies "1" ∧
    (voluntaryPlan ∧ establishedOrAdministeredInScope)

/-- Section 2. Captures fiscal-law membership gate. -/
def individualMembershipPermitted (c : Context)
    (fiscalContributionPermitted fiscalTransferPermitted : Prop)
    : Prop :=
  c.sectionApplies "2" ∧
    (fiscalContributionPermitted ∨ fiscalTransferPermitted)

/-- Section 3. Captures registration with Retraite Québec. -/
def planRegistrationRequired (c : Context)
    (planOrAmendment : Prop)
    : Prop :=
  c.sectionApplies "3" ∧
    (planOrAmendment)

/-- Section 4. Captures prescribed plan text contents. -/
def planTextComplies (c : Context)
    (prescribedInformationIncluded : Prop)
    : Prop :=
  c.sectionApplies "4" ∧
    (prescribedInformationIncluded)

/-- Section 5. Captures complete filing acknowledgement. -/
def completeApplicationAcknowledgementComplies (c : Context)
    (meetsActRequirements receiptAcknowledged dateShown : Prop)
    : Prop :=
  c.sectionApplies "5" ∧
    (meetsActRequirements → receiptAcknowledged ∧ dateShown)

/-- Section 6. Captures discretionary refusal and right to observations. -/
def registrationMayBeRefused (c : Context)
    (opportunityToSubmitObservations rqConsidersNonconforming : Prop)
    : Prop :=
  c.sectionApplies "6" ∧
    (opportunityToSubmitObservations ∧ rqConsidersNonconforming)

/-- Section 7. Captures notice and plan number. -/
def registrationActionsComply (c : Context)
    (planRegistered amendmentRegistered administratorNotified planNumberAssigned : Prop)
    : Prop :=
  c.sectionApplies "7" ∧
    (((planRegistered ∨ amendmentRegistered) → administratorNotified) ∧ (planRegistered → planNumberAssigned))

/-- Section 8. Captures exception to registration-date effectiveness. -/
def earlierEffectiveDatePermitted (c : Context)
    (prescribedException : Prop)
    : Prop :=
  c.sectionApplies "8" ∧
    (prescribedException)

/-- Section 9. Captures limited evidentiary effect. -/
def registrationInsufficientToProveConformity (c : Context)
    (soleConformityEvidenceRegistration : Prop)
    : Prop :=
  c.sectionApplies "9" ∧
    (soleConformityEvidenceRegistration)

/-- Section 10. Captures revocation of a nonconforming part. -/
def nonconformingRegistrationMayBeRevoked (c : Context)
    (partOfPlanOrAmendmentNonconforming opportunityToSubmitObservations : Prop)
    : Prop :=
  c.sectionApplies "10" ∧
    (partOfPlanOrAmendmentNonconforming ∧ opportunityToSubmitObservations)

/-- Section 11. Captures revocation by operation of law. -/
def planRegistrationRevokedByLaw (c : Context)
    (neverHadMembers authorizationRevokedOrCancelled : Prop)
    : Prop :=
  c.sectionApplies "11" ∧
    (neverHadMembers ∧ authorizationRevokedOrCancelled)

/-- Section 12. Captures one registered plan per administrator. -/
def registeredPlanCountPermitted (c : Context)
    (planCount : Nat)
    : Prop :=
  c.sectionApplies "12" ∧
    (planCount ≤ 1)

/-- Section 13. Captures absence of effect for incompatible provisions. -/
def incompatibleTermIneffective (c : Context)
    (incompatibleWithAct : Prop)
    : Prop :=
  c.sectionApplies "13" ∧
    (incompatibleWithAct)

/-- Section 14. Captures AMF authorization and eligible entity classes. -/
def administrationAuthorizationGate (c : Context)
    (amfAuthorized authorizedLifeInsurer authorizedTrustCompany registeredInvestmentFundManager : Prop)
    : Prop :=
  c.sectionApplies "14" ∧
    (amfAuthorized ∧ (authorizedLifeInsurer ∨ authorizedTrustCompany ∨ registeredInvestmentFundManager))

/-- Section 15. Captures management capacity, care, honesty, fairness and best-interest duties. -/
def administratorStandardOfCare (c : Context)
    (managesAsPropertyOfAnother reasonablePrudence reasonableDiligence reasonableSkill honest fair actsInBestInterest : Prop)
    : Prop :=
  c.sectionApplies "15" ∧
    (managesAsPropertyOfAnother ∧ reasonablePrudence ∧ reasonableDiligence ∧ reasonableSkill ∧ honest ∧ fair ∧ actsInBestInterest)

/-- Section 15.1. Captures written policy trigger. -/
def writtenFundInvestmentPolicyRequired (c : Context)
    (hasVariablePaymentLifePensionFund : Prop)
    : Prop :=
  c.sectionApplies "15.1" ∧
    (hasVariablePaymentLifePensionFund)

/-- Section 15.2. Captures permitted titling. -/
def fundInvestmentTitlingComplies (c : Context)
    (depositOrInvestmentOfFundAssets inFundName forFundAccount : Prop)
    : Prop :=
  c.sectionApplies "15.2" ∧
    (depositOrInvestmentOfFundAssets → inFundName ∨ forFundAccount)

/-- Section 16. Captures ongoing plan conformity responsibility. -/
def administratorConformityDuty (c : Context)
    (administratorManagesPlan planConformsToAct : Prop)
    : Prop :=
  c.sectionApplies "16" ∧
    (administratorManagesPlan → planConformsToAct)

/-- Section 17. Captures contract contents and registered plan conformity. -/
def planContractComplies (c : Context)
    (matchesPriorRegisteredPlan containsPrescribedInformation : Prop)
    : Prop :=
  c.sectionApplies "17" ∧
    (matchesPriorRegisteredPlan ∧ containsPrescribedInformation)

/-- Section 18. Captures free contract copy. -/
def contractCopyProvidedComplies (c : Context)
    (partyIsEmployerOrIndividual copyProvided freeOfCharge : Prop)
    : Prop :=
  c.sectionApplies "18" ∧
    (partyIsEmployerOrIndividual → copyProvided ∧ freeOfCharge)

/-- Section 19. Captures notice package and deadline. -/
def employeeEnrollmentNoticeComplies (c : Context)
    (daysAfterApplicableEvent : Nat)
    (writtenConfirmation writtenSummary deathBeneficiaryForm : Prop)
    : Prop :=
  c.sectionApplies "19" ∧
    (daysAfterApplicableEvent ≤ 30 ∧ writtenConfirmation ∧ writtenSummary ∧ deathBeneficiaryForm)

/-- Section 20. Captures destruction time limit for personal information supplied by employer about opt-outs. -/
def optOutPersonalInformationDestructionTimely (c : Context)
    (daysAfterSection49NoticeReceipt : Nat)
    : Prop :=
  c.sectionApplies "20" ∧
    (daysAfterSection49NoticeReceipt ≤ 60)

/-- Section 21. Captures limits on refusal to subscribe. -/
def refusalGroundPermitted (c : Context)
    (prescribedRefusalGround : Prop)
    : Prop :=
  c.sectionApplies "21" ∧
    (prescribedRefusalGround)

/-- Section 22. Captures same-conditions rule. -/
def planOfferingConditionsComply (c : Context)
    (sameConditionsForAllParticipatingEmployersAndIndividualMembers : Prop)
    : Prop :=
  c.sectionApplies "22" ∧
    (sameConditionsForAllParticipatingEmployersAndIndividualMembers)

/-- Section 23. Captures inducement restriction subject to regulations. -/
def administratorInducementProhibited (c : Context)
    (inducementGivenOfferedOrAgreed toSecurePlanContract regulationPermits : Prop)
    : Prop :=
  c.sectionApplies "23" ∧
    (inducementGivenOfferedOrAgreed ∧ toSecurePlanContract ∧ ¬ regulationPermits)

/-- Section 24. Captures filing timing, form and attachments. -/
def annualStatementTimely (c : Context)
    (withinSixMonthsOfPlanYearEnd suppliedForm requiredAttachments : Prop)
    : Prop :=
  c.sectionApplies "24" ∧
    (withinSixMonthsOfPlanYearEnd ∧ suppliedForm ∧ requiredAttachments)

/-- Section 24.1. Captures duty to communicate name and last-known address. -/
def untraceablePersonDisclosureRequired (c : Context)
    (untraceable entitledToRefundBenefitOrTransfer : Prop)
    : Prop :=
  c.sectionApplies "24.1" ∧
    (untraceable ∧ entitledToRefundBenefitOrTransfer)

/-- Section 25. Captures required default option. -/
def defaultInvestmentOptionComplies (c : Context)
    (includesDefault meetsPrescribedCriteria : Prop)
    : Prop :=
  c.sectionApplies "25" ∧
    (includesDefault ∧ meetsPrescribedCriteria)

/-- Section 26. Captures exceptions to unilateral change restriction. -/
def investmentChoiceChangePermitted (c : Context)
    (memberRequests priorWrittenNotice prescribedCircumstancesAndManner : Prop)
    : Prop :=
  c.sectionApplies "26" ∧
    (memberRequests ∨ (priorWrittenNotice ∧ prescribedCircumstancesAndManner))

/-- Section 26.1. Captures designated short-period pension amount exception. -/
def investmentOptionsException (c : Context)
    (paidOrTransferredForSection70_1Pension payableWithinShortPeriod : Prop)
    : Prop :=
  c.sectionApplies "26.1" ∧
    (paidOrTransferredForSection70_1Pension ∧ payableWithinShortPeriod)

/-- Section 27. Captures low-cost criterion. -/
def lowCostPlanRequirementMet (c : Context)
    (meetsPrescribedLowCostCriteria : Prop)
    : Prop :=
  c.sectionApplies "27" ∧
    (meetsPrescribedLowCostCriteria)

/-- Section 28. Captures filing, form and fee. -/
def authorizationApplicationComplies (c : Context)
    (eligibleSection14Person filedWithAmf prescribedForm prescribedFeesPaid : Prop)
    : Prop :=
  c.sectionApplies "28" ∧
    (eligibleSection14Person ∧ filedWithAmf ∧ prescribedForm ∧ prescribedFeesPaid)

/-- Section 29. Captures grant conditions. -/
def authorizationGrantRequired (c : Context)
    (requiredDocumentsAndInformation feesPaid amfConsidersCapableOfCompliance : Prop)
    : Prop :=
  c.sectionApplies "29" ∧
    (requiredDocumentsAndInformation ∧ feesPaid ∧ amfConsidersCapableOfCompliance)

/-- Section 29.1. Captures compliance undertaking authority. -/
def authorizationUndertakingPermitted (c : Context)
    (amfConsidersNecessaryForCompliance : Prop)
    : Prop :=
  c.sectionApplies "29.1" ∧
    (amfConsidersNecessaryForCompliance)

/-- Section 30. Captures no fixed term. -/
def authorizationHasIndeterminateTerm (c : Context)
    (authorizationGrantedByAmf : Prop)
    : Prop :=
  c.sectionApplies "30" ∧
    (authorizationGrantedByAmf)

/-- Section 31. Captures one continuing condition. -/
def maintenanceInsuranceRequirement (c : Context)
    (maintainsPrescribedLiabilityInsurance : Prop)
    : Prop :=
  c.sectionApplies "31" ∧
    (maintainsPrescribedLiabilityInsurance)

/-- Section 31.1. Captures own-initiative review. -/
def ownInitiativeReviewPermitted (c : Context)
    (amfGrantedAuthorization considersReviewNecessaryForCompliance : Prop)
    : Prop :=
  c.sectionApplies "31.1" ∧
    (amfGrantedAuthorization ∧ considersReviewNecessaryForCompliance)

/-- Section 31.2. Captures withdrawal application contents. -/
def reviewApplicationComplies (c : Context)
    (conditionOrRestrictionSpecified reasonsProvided otherRequiredInformationIncluded : Prop)
    : Prop :=
  c.sectionApplies "31.2" ∧
    (conditionOrRestrictionSpecified ∧ reasonsProvided ∧ otherRequiredInformationIncluded)

/-- Section 31.3. Captures permissible condition for withdrawal. -/
def withdrawalUndertakingPermitted (c : Context)
    (amfConsidersNecessaryForCompliance : Prop)
    : Prop :=
  c.sectionApplies "31.3" ∧
    (amfConsidersNecessaryForCompliance)

/-- Section 31.4. Captures enumerated disposition categories. -/
def reviewDispositionAuthorized (c : Context)
    (authorizationReviewed maintainsAddsWithdrawsRevokesOrSuspends : Prop)
    : Prop :=
  c.sectionApplies "31.4" ∧
    (authorizationReviewed ∧ maintainsAddsWithdrawsRevokesOrSuspends)

/-- Section 32. Captures statutory ground and discretionary nature. -/
def noncomplianceMayGroundSuspensionOrRevocation (c : Context)
    (administratorNoncompliantWithAct : Prop)
    : Prop :=
  c.sectionApplies "32" ∧
    (administratorNoncompliantWithAct)

/-- Section 33. Captures limited continuation during suspension. -/
def suspendedPlanAdministrationPermitted (c : Context)
    (suspensionInEffect determinedConditionsAndRestrictionsMet offeringToNewEmployerOrIndividual : Prop)
    : Prop :=
  c.sectionApplies "33" ∧
    (suspensionInEffect ∧ determinedConditionsAndRestrictionsMet ∧ ¬ offeringToNewEmployerOrIndividual)

/-- Section 34. Captures revocation after failure to cure. -/
def uncuredSuspendedAuthorizationRevoked (c : Context)
    (authorizationSuspended correctionsNotTakenBeforeDeadline : Prop)
    : Prop :=
  c.sectionApplies "34" ∧
    (authorizationSuspended ∧ correctionsNotTakenBeforeDeadline)

/-- Section 35. Captures both automatic revocation triggers. -/
def authorizationRevokedAfterRegistrationRevocation (c : Context)
    (neverHadMembers revokedOnAdministratorApplication revokedUnder93 : Prop)
    : Prop :=
  c.sectionApplies "35" ∧
    ((neverHadMembers ∧ revokedOnAdministratorApplication) ∨ revokedUnder93)

/-- Section 36. Captures cancellation triggers. -/
def authorizationCancelledByLaw (c : Context)
    (noRegistrationFilingWithin90Days registrationRefused : Prop)
    : Prop :=
  c.sectionApplies "36" ∧
    (noRegistrationFilingWithin90Days ∨ registrationRefused)

/-- Section 37. Captures immediate notice duty from Retraite Québec to AMF. -/
def retirementAgencyNoticeRequired (c : Context)
    (eventUnder35or36 : Prop)
    : Prop :=
  c.sectionApplies "37" ∧
    (eventUnder35or36)

/-- Section 38. Captures revocation and reauthorization process trigger. -/
def amalgamationAuthorizationProcedureApplies (c : Context)
    (administratorsAmalgamated : Prop)
    : Prop :=
  c.sectionApplies "38" ∧
    (administratorsAmalgamated)

/-- Section 39. Captures automatic timing and loss of applicable underlying status. -/
def authorizationRevokedUponLossOfQualifyingStatus (c : Context)
    (applicableInsurerTrustCompanyOrManagerStatusLost : Prop)
    : Prop :=
  c.sectionApplies "39" ∧
    (applicableInsurerTrustCompanyOrManagerStatusLost)

/-- Section 40. Captures bulletin publication duty. -/
def amfBulletinPublicationRequired (c : Context)
    (amfAuthorizationDecisionUnderAct : Prop)
    : Prop :=
  c.sectionApplies "40" ∧
    (amfAuthorizationDecisionUnderAct)

/-- Section 40.1. Captures AMF notice to Retraite Québec. -/
def rqNoticeOfAuthorizationChangeRequired (c : Context)
    (conditionsOrRestrictionsAttachedOrWithdrawn : Prop)
    : Prop :=
  c.sectionApplies "40.1" ∧
    (conditionsOrRestrictionsAttachedOrWithdrawn)

/-- Section 41. Captures selected AMF register fields. -/
def authorizedAdministratorRegisterComplies (c : Context)
    (namesIncluded officesIncluded restrictionsIncluded : Prop)
    : Prop :=
  c.sectionApplies "41" ∧
    (namesIncluded ∧ officesIncluded ∧ restrictionsIncluded)

/-- Section 42. Captures non-insurer dealer or exempt-person channel, including the no-advice exception. -/
def nonInsurerIntermediationRequired (c : Context)
    (administratorNotInsurer suppliedToEmployerOrIndividual adviceRequestedOrGiven : Prop)
    : Prop :=
  c.sectionApplies "42" ∧
    (administratorNotInsurer ∧ suppliedToEmployerOrIndividual ∧ adviceRequestedOrGiven)

/-- Section 43. Captures exclusion of Securities Act and distribution legislation for employer’s provision. -/
def workplaceProvisionExclusion (c : Context)
    (employerProvidingPlanToEmployee : Prop)
    : Prop :=
  c.sectionApplies "43" ∧
    (employerProvidingPlanToEmployee)

/-- Section 44. Captures exclusive classes who may advise on option choice. -/
def investmentOptionAdviceAuthorized (c : Context)
    (insuranceOfPersonsRepresentative registeredSecuritiesDealer registrationExempt : Prop)
    : Prop :=
  c.sectionApplies "44" ∧
    (insuranceOfPersonsRepresentative ∨ registeredSecuritiesDealer ∨ registrationExempt)

/-- Section 45. Captures individual eligibility. -/
def eligibleEmployee (c : Context)
    (age : Nat)
    (statutoryEmploymentScope oneYearUninterruptedService : Prop)
    : Prop :=
  c.sectionApplies "45" ∧
    (18 ≤ age ∧ statutoryEmploymentScope ∧ oneYearUninterruptedService)

/-- Section 46. Captures deemed section 17 contract. -/
def groupArrangementDeemedContract (c : Context)
    (agreementWithProfessionalOrderAssociationOrGroup employeesCanJoinGroupSubscribedPlan : Prop)
    : Prop :=
  c.sectionApplies "46" ∧
    (agreementWithProfessionalOrderAssociationOrGroup ∧ employeesCanJoinGroupSubscribedPlan)

/-- Section 47. Captures advance written notice. -/
def employerAdvanceNoticeTimely (c : Context)
    (daysBeforeSubscription : Nat)
    (writtenToEachEmployee : Prop)
    : Prop :=
  c.sectionApplies "47" ∧
    (30 ≤ daysBeforeSubscription ∧ writtenToEachEmployee)

/-- Section 48. Captures automatic enrollment and exception. -/
def automaticEnrollmentRequired (c : Context)
    (employerSubscribed eligibleEmployee section45EmployeeException belowFiveAndAllOptedOut : Prop)
    : Prop :=
  c.sectionApplies "48" ∧
    (employerSubscribed ∧ eligibleEmployee ∧ ¬ section45EmployeeException ∧ ¬ belowFiveAndAllOptedOut)

/-- Section 49. Captures notice retention and administrator notification. -/
def optOutEmployerResponseComplies (c : Context)
    (daysAfterOptOut : Nat)
    (noticeRetainedDuringEmployment administratorNotifiedInWriting : Prop)
    : Prop :=
  c.sectionApplies "49" ∧
    (daysAfterOptOut ≤ 30 ∧ noticeRetainedDuringEmployment ∧ administratorNotifiedInWriting)

/-- Section 50. Captures employer transfer costs. -/
def planSwitchTransferCostsRequired (c : Context)
    (employerChangesPlans : Prop)
    : Prop :=
  c.sectionApplies "50" ∧
    (employerChangesPlans)

/-- Section 51. Captures allocation limited to plan administrator acts or omissions. -/
def administratorActsExcludedFromEmployerLiability (c : Context)
    (liabilityClaimBasedOnAdministratorActOrOmission : Prop)
    : Prop :=
  c.sectionApplies "51" ∧
    (liabilityClaimBasedOnAdministratorActOrOmission)

/-- Section 52. Captures employer’s information duty. -/
def administratorInformationMustBeProvided (c : Context)
    (administratorRequiresDocumentsOrInformationForLegalCompliance : Prop)
    : Prop :=
  c.sectionApplies "52" ∧
    (administratorRequiresDocumentsOrInformationForLegalCompliance)

/-- Section 53. Captures notice deadline for member’s employment termination. -/
def employmentTerminationNoticeTimely (c : Context)
    (daysFromTermination : Nat)
    : Prop :=
  c.sectionApplies "53" ∧
    (daysFromTermination ≤ 30)

/-- Section 54. Captures employer-side inducement prohibition. -/
def employerInducementProhibited (c : Context)
    (inducementDemandedAcceptedOfferedOrAgreed directedAtPlanContract regulationPermits : Prop)
    : Prop :=
  c.sectionApplies "54" ∧
    (inducementDemandedAcceptedOfferedOrAgreed ∧ directedAtPlanContract ∧ ¬ regulationPermits)

/-- Section 55. Captures workplace-member initial deadline. -/
def employeeInitialContributionDeterminationTimely (c : Context)
    (daysAfterApplicableNotice : Nat)
    : Prop :=
  c.sectionApplies "55" ∧
    (daysAfterApplicableNotice ≤ 60)

/-- Section 56. Captures workplace frequency limit. -/
def memberContributionChangeCountPermitted (c : Context)
    (employerProvidedPlan employerAllowsMore : Prop)
    (changesIn12Months : Nat)
    : Prop :=
  c.sectionApplies "56" ∧
    (¬ employerProvidedPlan ∨ changesIn12Months ≤ 2 ∨ employerAllowsMore)

/-- Section 57. Captures reduction gate and 30-day period. -/
def employerContributionReductionComplies (c : Context)
    (contraryAgreementClause sentWrittenNoticeBoth : Prop)
    (daysAfterSending : Nat)
    : Prop :=
  c.sectionApplies "57" ∧
    (¬ contraryAgreementClause ∧ sentWrittenNoticeBoth ∧ 30 ≤ daysAfterSending)

/-- Section 58. Captures start trigger. -/
def payrollContributionCollectionStarts (c : Context)
    (firstPayAfter61stDayFromSection19Notice : Prop)
    : Prop :=
  c.sectionApplies "58" ∧
    (firstPayAfter61stDayFromSection19Notice)

/-- Section 59. Captures following-month deadline using serial validated calendar months. -/
def remittanceTimely (c : Context)
    (collectionMonth remittanceMonth remittanceDay lastDayOfNextMonth : Nat)
    : Prop :=
  c.sectionApplies "59" ∧
    (collectionMonth ≤ remittanceMonth ∧ (remittanceMonth = collectionMonth ∨ (remittanceMonth = collectionMonth + 1 ∧ remittanceDay ≤ lastDayOfNextMonth)))

/-- Section 60. Captures interest trigger. -/
def interestOwedOnLateContributions (c : Context)
    (contributionsDue missedSection59Deadline : Prop)
    : Prop :=
  c.sectionApplies "60" ∧
    (contributionsDue ∧ missedSection59Deadline)

/-- Section 61. Captures matching transfer or refund duty. -/
def lateContributionDispositionRequired (c : Context)
    (contributionPaidAfterAccountTransferOrRefund : Prop)
    : Prop :=
  c.sectionApplies "61" ∧
    (contributionPaidAfterAccountTransferOrRefund)

/-- Section 62. Captures deemed trust regardless of segregation. -/
def contributionsHeldInTrust (c : Context)
    (contributionsOrAccruedInterest notYetRemitted : Prop)
    : Prop :=
  c.sectionApplies "62" ∧
    (contributionsOrAccruedInterest ∧ notYetRemitted)

/-- Section 63. Captures Retraite Québec notice and measures reporting. -/
def unremittedContributionNoticeTimely (c : Context)
    (daysAfterSection59Deadline : Nat)
    (nonRemittanceReported measuresReported : Prop)
    : Prop :=
  c.sectionApplies "63" ∧
    (daysAfterSection59Deadline ≤ 60 ∧ nonRemittanceReported ∧ measuresReported)

/-- Section 64. Captures both accounts for each member. -/
def memberBookAccountsComply (c : Context)
    (keepsLockedInAccount keepsNotLockedInAccount : Prop)
    : Prop :=
  c.sectionApplies "64" ∧
    (keepsLockedInAccount ∧ keepsNotLockedInAccount)

/-- Section 65. Captures account routing for verified employer or member contributions. -/
def contributionCreditingComplies (c : Context)
    (employerContribution creditedLockedIn : Prop)
    : Prop :=
  c.sectionApplies "65" ∧
    ((employerContribution ∧ creditedLockedIn) ∨ (¬ employerContribution ∧ ¬ creditedLockedIn))

/-- Section 66. Captures absolute inter-account transfer rule. -/
def interAccountTransferProhibited (c : Context)
    (betweenSameMemberLockedAndNotLockedAccounts : Prop)
    : Prop :=
  c.sectionApplies "66" ∧
    (betweenSameMemberLockedAndNotLockedAccounts)

/-- Section 67. Captures transfer grounds including independent member. -/
def lockedInTransferPermitted (c : Context)
    (employmentTerminated employerEstablishesCoveredPlanOrAccount section68Case noEmployerSubscribed regulatedDestinationChosen : Prop)
    (age : Nat)
    : Prop :=
  c.sectionApplies "67" ∧
    (regulatedDestinationChosen ∧ (employmentTerminated ∨ 55 ≤ age ∨ employerEstablishesCoveredPlanOrAccount ∨ section68Case ∨ noEmployerSubscribed))

/-- Section 68. Captures one refund route. -/
def lockedInRefundForShortenedLifeExpectancy (c : Context)
    (doctorCertifiesDisabilityReducesLifeExpectancy : Prop)
    : Prop :=
  c.sectionApplies "68" ∧
    (doctorCertifiesDisabilityReducesLifeExpectancy)

/-- Section 69. Captures deadline on valid request. -/
def notLockedInDispositionTimely (c : Context)
    (daysAfterRequest : Nat)
    (entitledToRequestedRefundOrTransfer : Prop)
    : Prop :=
  c.sectionApplies "69" ∧
    (entitledToRequestedRefundOrTransfer ∧ daysAfterRequest ≤ 60)

/-- Section 70. Captures election age, plan option and regulation limits. -/
def variableBenefitElectionPermitted (c : Context)
    (planProvidesOption prescribedConditionsAndTime : Prop)
    (age : Nat)
    : Prop :=
  c.sectionApplies "70" ∧
    (planProvidesOption ∧ prescribedConditionsAndTime ∧ 55 ≤ age)

/-- Section 70.1. Captures eligibility gateway. -/
def variablePaymentLifePensionApplicationGate (c : Context)
    (planAllows memberUnderChapterIVDivisionIII meetsRegulatoryAndPlanConditions : Prop)
    : Prop :=
  c.sectionApplies "70.1" ∧
    (planAllows ∧ memberUnderChapterIVDivisionIII ∧ meetsRegulatoryAndPlanConditions)

/-- Section 70.2. Captures beneficiary classes. -/
def fundBeneficiaryStatus (c : Context)
    (section70_1MemberSumsTransferred survivingSpouseOfMemberBeneficiary qualifyingSuccessor : Prop)
    : Prop :=
  c.sectionApplies "70.2" ∧
    (section70_1MemberSumsTransferred ∨ survivingSpouseOfMemberBeneficiary ∨ qualifyingSuccessor)

/-- Section 70.3. Captures asset separation. -/
def fundSeparationComplies (c : Context)
    (separateFromOtherPlanAssets : Prop)
    : Prop :=
  c.sectionApplies "70.3" ∧
    (separateFromOtherPlanAssets)

/-- Section 70.4. Captures valuation dependence on regulation. -/
def fundValuationComplies (c : Context)
    (valuationFollowsPrescribedRules : Prop)
    : Prop :=
  c.sectionApplies "70.4" ∧
    (valuationFollowsPrescribedRules)

/-- Section 70.5. Captures inter-fund transfer gate. -/
def interFundTransferPermitted (c : Context)
    (fundCount : Nat)
    (prescribedCaseAndTransferTermsMet : Prop)
    : Prop :=
  c.sectionApplies "70.5" ∧
    (1 < fundCount ∧ prescribedCaseAndTransferTermsMet)

/-- Section 70.6. Captures mandatory 10-year option. -/
def requiredGuaranteeOffered (c : Context)
    (offersTenYearPaymentGuarantee : Prop)
    : Prop :=
  c.sectionApplies "70.6" ∧
    (offersTenYearPaymentGuarantee)

/-- Section 70.7. Captures regulation-governed purchase, payment and adjustment. -/
def fundPensionDeterminationComplies (c : Context)
    (purchaseAmount paymentAndAdjustmentFollowRegulation : Prop)
    : Prop :=
  c.sectionApplies "70.7" ∧
    (purchaseAmount ∧ paymentAndAdjustmentFollowRegulation)

/-- Section 70.8. Captures three application routes for a covered fund. -/
def fundWindingUpSubdivisionApplies (c : Context)
    (planTerminated rqOrderedPrescribedCase rqAuthorizedRequestedPlanAmendment : Prop)
    : Prop :=
  c.sectionApplies "70.8" ∧
    (planTerminated ∨ rqOrderedPrescribedCase ∨ rqAuthorizedRequestedPlanAmendment)

/-- Section 45, second and third paragraphs. The count is verified at December 31. -/
def employerMustSubscribeNextYear (c : Context) (eligibleEmployeeCount : Nat)
    (quebecHeadOfficeInternationalGovernmentalOrganization
      allEligibleEmployeesCoveredByStatutoryExceptions : Prop) : Prop :=
  c.sectionApplies "45" ∧ 5 ≤ eligibleEmployeeCount ∧
    ¬ quebecHeadOfficeInternationalGovernmentalOrganization ∧
    ¬ allEligibleEmployeesCoveredByStatutoryExceptions

/-- Section 48. Deadline for a case in which enrollment is required. -/
def requiredEnrollmentTimely (c : Context) (requiredToEnroll : Prop)
    (elapsedDays : Nat) : Prop :=
  c.sectionApplies "48" ∧ requiredToEnroll ∧ elapsedDays ≤ 30

/-- Section 68(2). The declared 12-month income and refund-year maximum pensionable earnings
are expressed in the same exact monetary unit. -/
def lockedInRefundOnDisabilityAndIncome (c : Context)
    (certifiedDisabilityWithoutLifeExpectancyOpinion memberFiledIncomeStatement : Prop)
    (income refundYearMaximumPensionableEarnings : Nat) : Prop :=
  c.sectionApplies "68" ∧ certifiedDisabilityWithoutLifeExpectancyOpinion ∧
    memberFiledIncomeStatement ∧ 5 * income ≤ 2 * refundYearMaximumPensionableEarnings

/-- Section 68(4). Residence status has the meaning given under the Taxation Act. -/
def lockedInRefundForNonResidence (c : Context)
    (deemedNotResidedInCanadaUnderTaxationActForAtLeastTwoYears : Prop) : Prop :=
  c.sectionApplies "68" ∧ deemedNotResidedInCanadaUnderTaxationActForAtLeastTwoYears

/-- Section 70.6(2). Amount floor for a pension resulting from the survivor option. -/
def survivorPensionOptionAmountComplies (c : Context)
    (spouseConsentedBeforeMemberPaymentBegan : Prop) (memberAmount survivorAmount : Nat) : Prop :=
  c.sectionApplies "70.6" ∧ (spouseConsentedBeforeMemberPaymentBegan ∨
    3 * memberAmount ≤ 5 * survivorAmount)

end QuebecLaw.VoluntaryRetirementSavings.Provisions001To088
