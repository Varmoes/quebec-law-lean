import Std

namespace QuebecLaw.HistoricalSupplementalPensions.Provisions001To097

/-- R-17, s. 1. Models the remuneration element of statutory office. -/
def officeIncludesPaidPositions (verifiedApplicableHistoricalVersion : Prop)
    (entitledToRemuneration coveredPosition : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (entitledToRemuneration ∧ coveredPosition)

/-- R-17, s. 2. Models employer-contribution scope and the verified deeming exception. -/
def employerContributionScope (verifiedApplicableHistoricalVersion : Prop)
    (employerRequiredToContribute deemedPartOfCoveredPlan : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (employerRequiredToContribute ∨ deemedPartOfCoveredPlan)

/-- R-17, s. 3. Models continued effect of independently contractual plan provisions. -/
def planTermsSurviveCollectiveAgreement (verifiedApplicableHistoricalVersion : Prop)
    (pensionProvisionsInCollectiveAgreement survivesExpiryOrCancellation : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (pensionProvisionsInCollectiveAgreement → survivesExpiryOrCancellation)

/-- R-17, s. 4. Models the establishment-based Québec employment test. -/
def employmentLocation (verifiedApplicableHistoricalVersion : Prop)
    (reportsToQuebecEstablishment noReportingEstablishment paidFromQuebecEstablishment : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (reportsToQuebecEstablishment ∨ (noReportingEstablishment ∧ paidFromQuebecEstablishment))

/-- R-17, s. 5. Models continuity despite amendment or replacement. -/
def similarLegislationDeclarationPersists (verifiedApplicableHistoricalVersion : Prop)
    (amendedOrReplaced noWithdrawal declarationRemainsValid : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (amendedOrReplaced ∧ noWithdrawal → declarationRemainsValid)

/-- R-17, s. 6. Models one statutory function of the Board. -/
def boardPromotesSupplementalPlans (verifiedApplicableHistoricalVersion : Prop)
    (promotesEstablishmentAndImprovementInQuebec : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (promotesEstablishmentAndImprovementInQuebec)

/-- R-17, s. 7. Models registration and standards certification prerequisites. -/
def registeredAndCertifiedBeforeEffect (verifiedApplicableHistoricalVersion : Prop)
    (planComesIntoForce priorRegistration priorCertification : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planComesIntoForce → priorRegistration ∧ priorCertification)

/-- R-17, s. 8. Models the existing-plan transition dates. -/
def legacyPlansCompliance (verifiedApplicableHistoricalVersion : Prop)
    (existedOn1965July15 compliesFrom1966January1 : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (existedOn1965July15 → compliesFrom1966January1)

/-- R-17, s. 9. Models prior Board approval of registered-plan amendments. -/
def registeredPlanAmendmentApproval (verifiedApplicableHistoricalVersion : Prop)
    (amendsRegisteredPlan boardApproval : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (amendsRegisteredPlan → boardApproval)

/-- R-17, s. 9.1. Models the 1988 prohibition subject to the contribution-allocation exception. -/
def surplusEntitlementAmendmentBar (verifiedApplicableHistoricalVersion : Prop)
    (from1988November15 coveredSurplusEntitlementAmendment contributionAllocationException permitted : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (from1988November15 ∧ coveredSurplusEntitlementAmendment ∧ ¬ contributionAllocationException → ¬ permitted)

/-- R-17, s. 10. Models the registration and certificate duty. -/
def registerCompliantPlan (verifiedApplicableHistoricalVersion : Prop)
    (prescribedApplication compliesWithStandards registered certificateIssued : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (prescribedApplication ∧ compliesWithStandards → registered ∧ certificateIssued)

/-- R-17, s. 11. Models proof by Board secretary certificate. -/
def registrationProof (verifiedApplicableHistoricalVersion : Prop)
    (secretaryCertificateAttestsRegistration provesRegistration : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (secretaryCertificateAttestsRegistration → provesRegistration)

/-- R-17, s. 12. Models the prescribed-case actuary certificate for either filing. -/
def actuaryCertificateRequirement (verifiedApplicableHistoricalVersion : Prop)
    (registrationOrAmendmentInPrescribedCase accompaniedByActuaryCertificate : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (registrationOrAmendmentInPrescribedCase → accompaniedByActuaryCertificate)

/-- R-17, s. 13. Models refusal, reasons and delivery. -/
def noncomplianceRefusal (verifiedApplicableHistoricalVersion : Prop)
    (noncompliant refused reasonedDecision sentRegisteredOrCertified : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (noncompliant → refused ∧ reasonedDecision ∧ sentRegisteredOrCertified)

/-- R-17, s. 16. Models the specified historical recourse bar. -/
def legacyActRecourseBar (verifiedApplicableHistoricalVersion : Prop)
    (existingPlanRegistered recourseBasedOnNoncomplianceWithCompaniesEmployeesPensionAct available : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (existingPlanRegistered ∧ recourseBasedOnNoncomplianceWithCompaniesEmployeesPensionAct → ¬ available)

/-- R-17, s. 17. Models the administrator’s reporting duty. -/
def administratorReporting (verifiedApplicableHistoricalVersion : Prop)
    (registeredPlan furnishedPrescribedInformation timelyAndPrescribedManner : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (registeredPlan → furnishedPrescribedInformation ∧ timelyAndPrescribedManner)

/-- R-17, s. 18. Models the 30-day response for requested administrator contact details. -/
def employerSyndicateDisclosureDeadline (verifiedApplicableHistoricalVersion : Prop)
    (coveredBoardRequest namesAndAddressesFurnished : Prop) (daysFromRequest : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (coveredBoardRequest → namesAndAddressesFurnished ∧ daysFromRequest ≤ 30)

/-- R-17, s. 19. Models deeming on authorized mail for sections 17–18. -/
def boardRequestDeemedMadeAtMailing (verifiedApplicableHistoricalVersion : Prop)
    (coveredRequestSentRegisteredOrCertified : Prop) (mailedDay deemedRequestDay : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (coveredRequestSentRegisteredOrCertified → deemedRequestDay = mailedDay)

/-- R-17, s. 20. Models the burden to show discharge. -/
def reportingComplianceProof (verifiedApplicableHistoricalVersion : Prop)
    (partyOwesSection17Or18Obligation partyBearsProof : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (partyOwesSection17Or18Obligation → partyBearsProof)

/-- R-17, s. 21. Models the responsible party for section 17 compliance. -/
def insuredPlanReporting (verifiedApplicableHistoricalVersion : Prop)
    (contributingEmployerOrFoundingProfessionalSyndicate underInsuredPlan compliesWithSection17 : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (contributingEmployerOrFoundingProfessionalSyndicate ∧ underInsuredPlan → compliesWithSection17)

/-- R-17, s. 22. Models the supervision trigger. -/
def boardInspection (verifiedApplicableHistoricalVersion : Prop)
    (boardDeemsInspectionNecessaryForAct : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (boardDeemsInspectionNecessaryForAct)

/-- R-17, s. 22.1. Models ordinary form and timely application for review. -/
def ordinaryBoardReviewApplication (verifiedApplicableHistoricalVersion : Prop)
    (interestedApplicant written briefGrounds : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (interestedApplicant ∧ written ∧ briefGrounds ∧ daysAfterNotification ≤ 60)

/-- R-17, s. 22.2. Models promptness, opportunity to respond, reasons and written notification. -/
def boardReviewProceduralDuties (verifiedApplicableHistoricalVersion : Prop)
    (withoutDelay observationsOpportunity reasonedDecision writtenNotice : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (withoutDelay ∧ observationsOpportunity ∧ reasonedDecision ∧ writtenNotice)

/-- R-17, s. 22.3. Models the 30-day contestation window. -/
def contestReviewAtAdministrativeTribunal (verifiedApplicableHistoricalVersion : Prop)
    (boardReviewDecision contestedBeforeTAQ : Prop) (daysAfterNotification : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (boardReviewDecision ∧ contestedBeforeTAQ ∧ daysAfterNotification ≤ 30)

/-- R-17, s. 23. Models the plan-set normal retirement age and ceiling. -/
def normalRetirementAgeLimit (verifiedApplicableHistoricalVersion : Prop)
    (setInPlan : Prop) (age : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (setInPlan ∧ age ≤ 70)

/-- R-17, s. 24. Models the administrator’s core written-explanation duty. -/
def writtenPlanExplanation (verifiedApplicableHistoricalVersion : Prop)
    (memberProvidedWrittenPlanTerms explanationOfRightsAndDuties : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (memberProvidedWrittenPlanTerms ∧ explanationOfRightsAndDuties)

/-- R-17, s. 25. Models inspection or copying at the Board. -/
def boardPlanAccess (verifiedApplicableHistoricalVersion : Prop)
    (memberOrMandatary prescribedConditions inspectAtBoardOrGetCopy : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (memberOrMandatary ∧ prescribedConditions → inspectAtBoardOrGetCopy)

/-- R-17, s. 25.1. Models duty to furnish the prescribed statement. -/
def memberBeneficiaryStatement (verifiedApplicableHistoricalVersion : Prop)
    (eligibleRecipient prescribedInformation prescribedTimingAndManner : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (eligibleRecipient → prescribedInformation ∧ prescribedTimingAndManner)

/-- R-17, s. 25.2. Models administrator deeming for the listed information obligations. -/
def insuredPlanAdministratorForInformation (verifiedApplicableHistoricalVersion : Prop)
    (coveredEmployerOrSyndicate insuredPlan deemedAdministratorForInformationSections : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (insuredPlan ∧ coveredEmployerOrSyndicate → deemedAdministratorForInformationSections)

/-- R-17, s. 26. Models continuing duty to comply while in force. -/
def continuingCompliance (verifiedApplicableHistoricalVersion : Prop)
    (planInForce conformsToStandards : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planInForce → conformsToStandards)

/-- R-17, s. 27. Models both revocation forms even after acceptance. -/
def beneficiaryRevocationForm (verifiedApplicableHistoricalVersion : Prop)
    (sentWritingToAdministrator byWill : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (sentWritingToAdministrator ∨ byWill)

/-- R-17, s. 28. Models the bar on assignment or alienation including additional voluntary contributions. -/
def planRightsNonassignability (verifiedApplicableHistoricalVersion : Prop)
    (coveredBenefitOrRefundRight transferable : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (coveredBenefitOrRefundRight → ¬ transferable)

/-- R-17, s. 29. Models protection for pre-1966 pension credits. -/
def preservePre1966Credits (verifiedApplicableHistoricalVersion : Prop)
    (amendmentCausedByQPPCommencement creditForPre1966RemunerationServiceOrMembership reduced : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (amendmentCausedByQPPCommencement ∧ creditForPre1966RemunerationServiceOrMembership → ¬ reduced)

/-- R-17, s. 30. Models prohibition on subsequent reduction through prescribed public-plan changes. -/
def publicPensionChangeNonReduction (verifiedApplicableHistoricalVersion : Prop)
    (supplementalPensionInPaymentOnOrAfter1975December9 reducedBecausePublicPensionChanged : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (supplementalPensionInPaymentOnOrAfter1975December9 → ¬ reducedBecausePublicPensionChanged)

/-- R-17, s. 30.1. Models the prohibition on specified coordination before age 65. -/
def earlyPublicPensionNonReduction (verifiedApplicableHistoricalVersion : Prop)
    (reducesOrPreventsBecauseOfCoveredEarlyRetirementPension permissiblePlanProvision : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (reducesOrPreventsBecauseOfCoveredEarlyRetirementPension → ¬ permissiblePlanProvision)

/-- R-17, s. 31. Models age and service or membership tests. -/
def ordinaryDeferredAnnuityEligibility (verifiedApplicableHistoricalVersion : Prop)
    (terminationOfEmploymentOrMembership : Prop) (age normalAge yearsContinuousService yearsMembership : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (terminationOfEmploymentOrMembership ∧ 45 ≤ age ∧ age < normalAge ∧ (10 ≤ yearsContinuousService ∨ 10 ≤ yearsMembership))

/-- R-17, s. 32. Models the amount floor against the verified statutory base. -/
def deferredAnnuityMinimum (verifiedApplicableHistoricalVersion : Prop)
    (normalAgePensionForQualifyingService deferredAnnuity : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (normalAgePensionForQualifyingService ≤ deferredAnnuity)

/-- R-17, s. 33. Models form restriction on section 31 annuity subject to other statutory rules. -/
def deferredAnnuityPaymentForm (verifiedApplicableHistoricalVersion : Prop)
    (duringMembersLifetime differentPaymentFormPermitted : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (duringMembersLifetime → ¬ differentPaymentFormPermitted)

/-- R-17, s. 34. Models the cash-payment threshold at normal retirement age. -/
def smallAnnuityCashPaymentGate (verifiedApplicableHistoricalVersion : Prop)
    (planProvidesCashPayment : Prop) (lifetimeMonthlyDollars : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planProvidesCashPayment ∧ lifetimeMonthlyDollars < 25)

/-- R-17, s. 35. Models the required contractual alternative minimum entitlement. -/
def terminationWithoutDeferredPensionMinimum (verifiedApplicableHistoricalVersion : Prop)
    (employmentOrMembershipTerminates noSection31DeferredPension refundOrQualifyingAnnuity : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (employmentOrMembershipTerminates ∧ noSection31DeferredPension → refundOrQualifyingAnnuity)

/-- R-17, s. 36. Models entitlement to the value of voluntary additional contributions. -/
def voluntaryContributionValueReturn (verifiedApplicableHistoricalVersion : Prop)
    (employmentOrMembershipTerminates paidVoluntaryContributions entitledToValue : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (employmentOrMembershipTerminates ∧ paidVoluntaryContributions → entitledToValue)

/-- R-17, s. 37. Models the reimbursement bar subject to the termination exception. -/
def noReimbursementDuringContinuingEmployment (verifiedApplicableHistoricalVersion : Prop)
    (membershipCeased employmentContinues postQualificationNonvoluntaryContributions section40Exception refundPaid : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (membershipCeased ∧ employmentContinues ∧ postQualificationNonvoluntaryContributions ∧ ¬ section40Exception → ¬ refundPaid)

/-- R-17, s. 38. Models timing and the plan option for alternate section 31 benefits. -/
def annuityAlternativeElectionTiming (verifiedApplicableHistoricalVersion : Prop)
    (planAllows verifiedAlternative electedBeforePaymentsBegin : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planAllows ∧ verifiedAlternative ∧ electedBeforePaymentsBegin)

/-- R-17, s. 39. Models the variable-annuity election conditions. -/
def publicBenefitLinkedAnnuityElection (verifiedApplicableHistoricalVersion : Prop)
    (planAllows electedBeforeNormalRetirementAge qualifyingPublicBenefitLink : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planAllows ∧ electedBeforeNormalRetirementAge ∧ qualifyingPublicBenefitLink)

/-- R-17, s. 40. Models immediate administrator notice when employer contributions cease. -/
def notifyBoardOfContributionCessation (verifiedApplicableHistoricalVersion : Prop)
    (employerCeasesSomeOrAllContributions boardAdvisedImmediately : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (employerCeasesSomeOrAllContributions → boardAdvisedImmediately)

/-- R-17, s. 41. Models proportional sharing among priority credits when insufficient funds are available, before rounding. -/
def proRataPriorityPensionCredits (verifiedApplicableHistoricalVersion : Prop)
    (insufficientForPriorityCredits : Prop) (credit fullPriorityCredits assetsAllocated awarded : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (insufficientForPriorityCredits ∧ 0 < fullPriorityCredits ∧ awarded * fullPriorityCredits = credit * assetsAllocated)

/-- R-17, s. 42. Models the triggering circumstance for the apportionment adjustment. -/
def unfundedInitialLiabilityAdjustment (verifiedApplicableHistoricalVersion : Prop)
    (initialUnfundedLiabilityRemainingAtTermination adjustmentRequired : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (initialUnfundedLiabilityRemainingAtTermination → adjustmentRequired)

/-- R-17, s. 43. Models full payment of credits before determining remaining assets. -/
def terminationSurplusAfterCredits (verifiedApplicableHistoricalVersion : Prop)
    (totalTermination allPensionCreditsPaid balanceDetermined : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (totalTermination ∧ balanceDetermined → allPensionCreditsPaid)

/-- R-17, s. 43.1. Models the post-cutoff direct payment prohibition subject to verified statutory permission. -/
def employerPaymentProhibition (verifiedApplicableHistoricalVersion : Prop)
    (from1988November15 governmentAuthorizedException retirementFundAssetPaidToEmployer : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (from1988November15 ∧ ¬ governmentAuthorizedException → ¬ retirementFundAssetPaidToEmployer)

/-- R-17, s. 43.2. Models the challenge route relying on unrebutted deemed intent to defraud the retirement fund. -/
def challengeProhibitedEmployerTransaction (verifiedApplicableHistoricalVersion : Prop)
    (interestedPerson administratorOrEmployerAct contraryToSection43point1OrOrder rebuttedPresumption : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (interestedPerson ∧ administratorOrEmployerAct ∧ contraryToSection43point1OrOrder ∧ ¬ rebuttedPresumption)

/-- R-17, s. 44. Models exclusion of voluntary pension credits. -/
def voluntaryCreditsOutsideDeferredRules (verifiedApplicableHistoricalVersion : Prop)
    (derivedFromVoluntaryAdditionalContributions sections31To33Apply : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (derivedFromVoluntaryAdditionalContributions → ¬ sections31To33Apply)

/-- R-17, s. 44.1. Models the basic payment delay trigger. -/
def delayWhileWorkingForSameEmployer (verifiedApplicableHistoricalVersion : Prop)
    (pastNormalRetirementAge worksForSameEmployer section44point2Exception delayed : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (pastNormalRetirementAge ∧ worksForSameEmployer ∧ ¬ section44point2Exception → delayed)

/-- R-17, s. 44.2. Models ordinary frequency and amount limits. -/
def ordinaryDelayedPensionWageCompensation (verifiedApplicableHistoricalVersion : Prop)
    (applicationsWithinTwelveMonths requestedAmount lostWages : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (applicationsWithinTwelveMonths ≤ 1 ∧ requestedAmount ≤ lostWages)

/-- R-17, s. 44.3. Models revaluation when delay ends. -/
def revalueUnpaidDelayedPension (verifiedApplicableHistoricalVersion : Prop)
    (paymentDelayed delayEnded unpaidAmountRevalued : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (paymentDelayed ∧ delayEnded → unpaidAmountRevalued)

/-- R-17, s. 44.4. Models requirement to use the prescribed actuarial equivalent. -/
def delayedPensionActuarialEquivalence (verifiedApplicableHistoricalVersion : Prop)
    (delayEnded usesVerifiedActuariallyEquivalentAmount : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (delayEnded → usesVerifiedActuariallyEquivalentAmount)

/-- R-17, s. 44.5. Models the value floor for additional pension from contributions during delay. -/
def minimumPensionFromDelayContributions (verifiedApplicableHistoricalVersion : Prop)
    (delayEmployeeContributionPension additionalPension : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (delayEmployeeContributionPension ≤ additionalPension)

/-- R-17, s. 44.6. Models deeming start of unpaid pension component on day before death. -/
def delayDeathDeemedCommencement (verifiedApplicableHistoricalVersion : Prop)
    (deathDuringDelay : Prop) (startDay deathDay : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (deathDuringDelay → startDay + 1 = deathDay)

/-- R-17, s. 45. Models mandatory retirement fund and treatment of contributions and returns. -/
def uninsuredPlanRetirementFund (verifiedApplicableHistoricalVersion : Prop)
    (uninsuredPlan maintainedFund receivesContributionsAndReturns : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (uninsuredPlan → maintainedFund ∧ receivesContributionsAndReturns)

/-- R-17, s. 46. Models conditions for Board intervention in an accumulated fund. -/
def boardInterventionForUnestablishedPlan (verifiedApplicableHistoricalVersion : Prop)
    (fundAccumulated planNotEstablishedInReasonableTime rightsConsideredJeopardizedAfterInquiry : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (fundAccumulated ∧ planNotEstablishedInReasonableTime ∧ rightsConsideredJeopardizedAfterInquiry)

/-- R-17, s. 47. Models liability for amounts required through termination. -/
def employerSolvencyLiabilityAtTermination (verifiedApplicableHistoricalVersion : Prop)
    (planTerminated requiredAmountsThroughTermination employerLiable : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (planTerminated ∧ requiredAmountsThroughTermination → employerLiable)

/-- R-17, s. 48. Models what an uninsured plan must specify. -/
def uninsuredAdministratorAppointmentTerms (verifiedApplicableHistoricalVersion : Prop)
    (uninsuredPlan methodOfAppointmentAndReplacement termSpecified : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (uninsuredPlan → methodOfAppointmentAndReplacement ∧ termSpecified)

/-- R-17, s. 49. Models the administrator classes and reserved delegation route. -/
def eligibleUninsuredPlanAdministrator (verifiedApplicableHistoricalVersion : Prop)
    (employerOrGroup qualifyingRetirementCommittee validDelegation : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (employerOrGroup ∨ qualifyingRetirementCommittee ∨ validDelegation)

/-- R-17, s. 50. Models the default trust-company delegation permission. -/
def delegateToRegisteredTrustCompany (verifiedApplicableHistoricalVersion : Prop)
    (planProvidesOtherwise registeredInQuebecOrSimilarProvince : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (¬ planProvidesOtherwise ∧ registeredInQuebecOrSimilarProvince)

/-- R-17, s. 51. Models trustee status and capacity. -/
def administratorHoldsFundAsTrustee (verifiedApplicableHistoricalVersion : Prop)
    (appointed holdsFundAsTrustee canSueAndBeSuedRegardingPlan : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (appointed → holdsFundAsTrustee ∧ canSueAndBeSuedRegardingPlan)

/-- R-17, s. 52. Models both administrator duties. -/
def fundManagementAndInvestmentStandards (verifiedApplicableHistoricalVersion : Prop)
    (compliantManagement compliantInvestment : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (compliantManagement ∧ compliantInvestment)

/-- R-17, s. 53. Models the default barring remuneration. -/
def defaultAdministratorNoRemuneration (verifiedApplicableHistoricalVersion : Prop)
    (planAuthorizesRemuneration administratorRemunerated : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (¬ planAuthorizesRemuneration → ¬ administratorRemunerated)

/-- R-17, s. 54. Models ordinary majority authority. -/
def defaultAdministratorMajority (verifiedApplicableHistoricalVersion : Prop)
    (planProvidesOtherwise : Prop) (supporting total : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (¬ planProvidesOtherwise ∧ supporting ≤ total ∧ total < 2 * supporting)

/-- R-17, s. 55. Models dissent deadline relevant to freedom from responsibility. -/
def timelyRecordedCommitteeDissent (verifiedApplicableHistoricalVersion : Prop)
    (recordedDissent : Prop) (daysSinceLearningOfDecision : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (recordedDissent ∧ daysSinceLearningOfDecision ≤ 3)

/-- R-17, s. 56. Models alternative grounds for discretionary trusteeship. -/
def boardTrusteeshipGround (verifiedApplicableHistoricalVersion : Prop)
    (unregistered failsStandards administratorReportingFailure : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (unregistered ∨ failsStandards ∨ administratorReportingFailure)

/-- R-17, s. 57. Models receipt deemed on mailing day. -/
def trusteeshipMailedNoticeDeeming (verifiedApplicableHistoricalVersion : Prop)
    (registeredOrCertified : Prop) (mailDay deemedReceiptDay : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (registeredOrCertified → deemedReceiptDay = mailDay)

/-- R-17, s. 58. Models territories for daily newspaper publication. -/
def publishTrusteeshipNotice (verifiedApplicableHistoricalVersion : Prop)
    (distributedInPrincipalPlaceAndLargestEmployeeMunicipalTerritories : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (distributedInPrincipalPlaceAndLargestEmployeeMunicipalTerritories)

/-- R-17, s. 59. Models protection for acts in good faith in office. -/
def curatorGoodFaithImmunity (verifiedApplicableHistoricalVersion : Prop)
    (withinDuties goodFaith personalProceedingsPermitted : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (withinDuties ∧ goodFaith → ¬ personalProceedingsPermitted)

/-- R-17, s. 60. Models continuing duties following acceptance. -/
def curatorDutyPeriod (verifiedApplicableHistoricalVersion : Prop)
    (appointmentAccepted released removed replaced mustPerformDuties : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (appointmentAccepted ∧ ¬ (released ∨ removed ∨ replaced) → mustPerformDuties)

/-- R-17, s. 61. Models protection for acts despite appointment defects. -/
def goodFaithActNotInvalidatedByAppointmentIrregularity (verifiedApplicableHistoricalVersion : Prop)
    (goodFaith appointmentIrregularity invalidatedOnThatBasis : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (goodFaith ∧ appointmentIrregularity → ¬ invalidatedOnThatBasis)

/-- R-17, s. 62. Models English archive designation template. -/
def curatorDesignationFormat (verifiedApplicableHistoricalVersion : Prop)
    (planName designation : String) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (designation = "curator to the " ++ planName)

/-- R-17, s. 63. Models the curator’s supplementary proposal authority. -/
def curatorProposeComplianceAmendment (verifiedApplicableHistoricalVersion : Prop)
    (appointmentEffective amendmentWouldConformToStandards : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (appointmentEffective ∧ amendmentWouldConformToStandards)

/-- R-17, s. 64. Models the immediate security obligation. -/
def curatorSecurityRequirement (verifiedApplicableHistoricalVersion : Prop)
    (appointmentEffective securityGivenImmediately approvedCashOrBond securityCoversAccountingAndPerformance : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (appointmentEffective → securityGivenImmediately ∧ approvedCashOrBond ∧ securityCoversAccountingAndPerformance)

/-- R-17, s. 65. Models duty to provide access. -/
def providePlanRecordsOnCuratorRequest (verifiedApplicableHistoricalVersion : Prop)
    (holderHasPlanDocuments curatorRequested availableToCurator : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (holderHasPlanDocuments ∧ curatorRequested → availableToCurator)

/-- R-17, s. 66. Models the Board’s substantive approval restriction. -/
def curatorAmendmentApprovalConstraint (verifiedApplicableHistoricalVersion : Prop)
    (boardApprovesProposedCuratorAmendment consideredInMembersInterest : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (boardApprovesProposedCuratorAmendment → consideredInMembersInterest)

/-- R-17, s. 67. Models purpose of seeking expert advice and pursuing proceedings. -/
def curatorExpertAndProceedingAuthority (verifiedApplicableHistoricalVersion : Prop)
    (necessaryForOfficeAndAdministration : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (necessaryForOfficeAndAdministration)

/-- R-17, s. 68. Models the specified payment method. -/
def curatorPaymentMethod (verifiedApplicableHistoricalVersion : Prop)
    (paymentByCurator chequeDrawnOnPlanAccount : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (paymentByCurator → chequeDrawnOnPlanAccount)

/-- R-17, s. 69. Models timing and form to avoid possible forfeiture of unrecorded rights on this ground. -/
def timelyAssertionOfUnrecordedRights (verifiedApplicableHistoricalVersion : Prop)
    (assertedInWritingToCurator : Prop) (monthsSinceNoticePublication : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (assertedInWritingToCurator ∧ monthsSinceNoticePublication ≤ 12)

/-- R-17, s. 70. Models plan liability for approved expenses absent the Board route. -/
def trusteeshipCostsDefault (verifiedApplicableHistoricalVersion : Prop)
    (approvedExpenses boardDecidesToPayOnRecommendation planPays : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (approvedExpenses ∧ ¬ boardDecidesToPayOnRecommendation → planPays)

/-- R-17, s. 71. Models deposit of monies owed to an untraceable payee. -/
def untraceablePayeeDepositedAmounts (verifiedApplicableHistoricalVersion : Prop)
    (moneyOwing addressUntraceable depositedWithPublicCurator : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (moneyOwing ∧ addressUntraceable → depositedWithPublicCurator)

/-- R-17, s. 72. Models the terminating effect of release. -/
def releaseEndsTrusteeship (verifiedApplicableHistoricalVersion : Prop)
    (boardGrantedRelease trusteeshipEnds : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (boardGrantedRelease → trusteeshipEnds)

/-- R-17, s. 73. Models administrator deeming under trusteeship. -/
def insuredPlanTrusteeshipAdministrator (verifiedApplicableHistoricalVersion : Prop)
    (insuredPlan employerOrCoveredFoundingSyndicate deemedAdministratorFor56To72 : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (insuredPlan ∧ employerOrCoveredFoundingSyndicate → deemedAdministratorFor56To72)

/-- R-17, s. 74. Models conditions for one intergovernmental agreement power. -/
def reciprocalAgreementAuthority (verifiedApplicableHistoricalVersion : Prop)
    (authorizedByGovernment verifiedSimilarLegislation reciprocalRegistrationOrInspection : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (authorizedByGovernment ∧ verifiedSimilarLegislation ∧ reciprocalRegistrationOrInspection)

/-- R-17, s. 75. Models one delegated regulatory subject. -/
def boardContributionFormulaRegulation (verifiedApplicableHistoricalVersion : Prop)
    (concernsContributionOrBenefitFormula : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (concernsContributionOrBenefitFormula)

/-- R-17, s. 76. Models the approval and publication gate for regulations outside the stated exception. -/
def ordinaryBoardRegulationCommencement (verifiedApplicableHistoricalVersion : Prop)
    (exceptionFor75LettersLOrM governmentApproved publishedInGazette comesIntoForce : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (¬ exceptionFor75LettersLOrM ∧ comesIntoForce → governmentApproved ∧ publishedInGazette)

/-- R-17, s. 77. Models maximum fines by offence count for a verified offence. -/
def historicalOffenceFineCeiling (verifiedApplicableHistoricalVersion : Prop)
    (offenceNumber fineDollars : Nat) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (0 < offenceNumber ∧ fineDollars ≤ (if offenceNumber = 1 then 250 else if offenceNumber = 2 then 1150 else 2300))

/-- R-17, s. 78. Models the basic participant gate for corporate offences. -/
def corporateParticipantOffence (verifiedApplicableHistoricalVersion : Prop)
    (corporationGuilty officerDirectorOrAgent directedAuthorizedAssentedAcquiescedOrParticipated : Prop) : Prop :=
  verifiedApplicableHistoricalVersion ∧ (corporationGuilty ∧ officerDirectorOrAgent ∧ directedAuthorizedAssentedAcquiescedOrParticipated)

end QuebecLaw.HistoricalSupplementalPensions.Provisions001To097
