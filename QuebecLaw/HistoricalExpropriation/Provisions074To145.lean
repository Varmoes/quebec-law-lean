namespace QuebecLaw.HistoricalExpropriation.Provisions074To145

/-- Verify whether this version governs, including under E-25, ss. 243 or 245. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 53.1. Title on registration of transfer notice. -/
def titlePassesOnNoticeRegistration (context : ArchivedContext)
    (noticeRegisteredInLandRegister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (noticeRegisteredInLandRegister)

/-- Section 53.2. Prior service, provisional payment and 30- or 90-day waiting period. -/
def transferNoticeRegistrationRequirements (context : ArchivedContext)
    (servedBeforeRegistration provisionalIndemnityPaid fragmentationOfOwnership : Prop) (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (servedBeforeRegistration ∧ provisionalIndemnityPaid ∧ ((fragmentationOfOwnership ∧ 30 ≤ elapsedDays) ∨ (¬ fragmentationOfOwnership ∧ 90 ≤ elapsedDays)))

/-- Section 53.3. Offer and Schedule II text with 15-day minimum possession interval. -/
def noticeContentsAndPossessionDateComply (context : ArchivedContext)
    (indicatesSection46Offer reproducesScheduleII : Prop) (daysAfterRegistration : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (indicatesSection46Offer ∧ reproducesScheduleII ∧ 15 ≤ daysAfterRegistration)

/-- Section 53.4. Proof of payment or court deposit and proof of service required. -/
def registrationDocumentRequirements (context : ArchivedContext)
    (provesPaymentOrCourtDeposit provesServiceOnExpropriatedParty : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (provesPaymentOrCourtDeposit ∧ provesServiceOnExpropriatedParty)

/-- Section 53.5. Section 40.1 applies to transfer-notice service. -/
def section40_1ServiceRuleApplies (context : ArchivedContext)
    (servingNoticeOfTransferOfTitle : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (servingNoticeOfTransferOfTitle)

/-- Section 53.5.1. Deposit the registered notice with the Tribunal. -/
def registeredNoticeMustBeDeposited (context : ArchivedContext)
    (noticeRegistered : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (noticeRegistered)

/-- Section 53.6. Timely expedited application for noncompliance. -/
def superiorCourtMayBlockOrCancelNotice (context : ArchivedContext)
    (applicationMadeWithoutDelay failsSections53_2To53_4 : Prop) (daysFromNoticeToService : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (applicationMadeWithoutDelay ∧ failsSections53_2To53_4 ∧ daysFromNoticeToService ≤ 15)

/-- Section 53.7. Damages for injury caused by delay beyond sixty days. -/
def delayInRegistrationGivesDamagesClaim (context : ArchivedContext)
    (notRegisteredWithin60Days compensableClaimant injuredAsResult : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (notRegisteredWithin60Days ∧ compensableClaimant ∧ injuredAsResult)

/-- Section 53.8. Prior notice with possession date and Schedule II text for specified occupants. -/
def advancePossessionNoticeRequirements (context : ArchivedContext)
    (notifiedLesseeAndGoodFaithOccupant beforeRegistration indicatesPossessionDate reproducesScheduleII : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (notifiedLesseeAndGoodFaithOccupant ∧ beforeRegistration ∧ indicatesPossessionDate ∧ reproducesScheduleII)

/-- Section 53.9. Provisional payment or deposit before possession. -/
def possessionIndemnityConditionMet (context : ArchivedContext)
    (paidProvisionalIndemnityToCoveredOccupants depositedOnTheirBehalfInSuperiorCourt : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (paidProvisionalIndemnityToCoveredOccupants ∨ depositedOnTheirBehalfInSuperiorCourt)

/-- Section 53.10. Unidentified occupants generally cannot object based on nonpayment, except registered lessees. -/
def objectionForNonpaymentBarred (context : ArchivedContext)
    (lesseeOrGoodFaithOccupant registeredLease nameAndAddressProvidedUnderSection41 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (lesseeOrGoodFaithOccupant ∧ ¬ registeredLease ∧ ¬ nameAndAddressProvidedUnderSection41)

/-- Section 53.11. Seventy percent of greater of offer and applicable adjusted assessment or offer alone for fragmentation. -/
def ordinaryProvisionalIndemnityMeetsMinimum (context : ArchivedContext)
    (isFragmentation : Bool) (paid offer adjustedApplicableAssessment : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (70 * (if isFragmentation then offer else max offer adjustedApplicableAssessment) ≤ 100 * paid)

/-- Section 53.12. Three months’ rent for qualifying lessee or occupant. -/
def ordinaryOccupantProvisionalIndemnityMatches (context : ArchivedContext)
    (monthlyRent indemnity : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (indemnity = 3 * monthlyRent)

/-- Section 53.13. Summary fixing for covered operations on application. -/
def tribunalSummarilyFixesSpecialProvisionalIndemnity (context : ArchivedContext)
    (agriculturalBusinessOrIndustrialConcern expropriatingPartyApplied : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (agriculturalBusinessOrIndustrialConcern ∧ expropriatingPartyApplied)

/-- Section 53.14. Timely occupation request, serious reasons, urgency exception and six-month cap. -/
def superiorCourtMayAllowTemporaryOccupation (context : ArchivedContext)
    (qualifyingApplicant seriousReasons urgentDelayWouldCauseSeriousPrejudice withinSixCalendarMonths : Prop) (daysFromNoticeToService : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingApplicant ∧ seriousReasons ∧ ¬ urgentDelayWouldCauseSeriousPrejudice ∧ withinSixCalendarMonths ∧ daysFromNoticeToService ≤ 15)

/-- Section 53.15. Prompt municipal and school-tax authority notice after deposit. -/
def depositTriggersClerkNotice (context : ArchivedContext)
    (provisionalIndemnityDepositedInSuperiorCourt : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (provisionalIndemnityDepositedInSuperiorCourt)

/-- Section 53.16. Covered payment does not qualify as compensable advance repayment. -/
def creditorCannotClaimEarlyRepaymentCompensation (context : ArchivedContext)
    (paymentMadeToCreditorUnderAct : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (paymentMadeToCreditorUnderAct)

/-- Section 53.17. Forfeiture and resolutive clause effects extinguished at registration. -/
def titleRegistrationExtinguishesForfeitureClause (context : ArchivedContext)
    (noticeOfTransferRegistered : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (noticeOfTransferRegistered)

/-- Section 54. Expedited transfer based on urgency, absence of irreparable prejudice and provisional indemnity. -/
def urgentTransferMayBeAuthorized (context : ArchivedContext)
    (applicationByExpropriatingParty delayWouldCauseConsiderablePrejudice otherPartyIrreparablePrejudice provisionalIndemnityPaidOrDeposited : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (applicationByExpropriatingParty ∧ delayWouldCauseConsiderablePrejudice ∧ ¬ otherPartyIrreparablePrejudice ∧ provisionalIndemnityPaidOrDeposited)

/-- Section 54.1. Carries across specified s. 53.10–53.13 and 53.15–53.17 rules. -/
def designatedProvisionalProvisionAppliesToUrgentTransfer (context : ArchivedContext)
    (section54Case : Prop) (partNumber : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (section54Case ∧ ((10 ≤ partNumber ∧ partNumber ≤ 13) ∨ (15 ≤ partNumber ∧ partNumber ≤ 17)))

/-- Section 55. Alternative title transfer through registration of Tribunal order and supporting documents. -/
def titlePassesOnTribunalOrderRegistration (context : ArchivedContext)
    (unusedSection53_1And54 tribunalOrderRegistered clerkCertificateAccompanies requiredSection55DocumentsAccompany : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (unusedSection53_1And54 ∧ tribunalOrderRegistered ∧ clerkCertificateAccompanies ∧ requiredSection55DocumentsAccompany)

/-- Section 55.1. Fifteen days after s. 55 registration. -/
def registrationPossessionDelayMet (context : ArchivedContext)
    (section55Registration : Prop) (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (section55Registration ∧ 15 ≤ elapsedDays)

/-- Section 55.2. Discharge of registered real rights by registration of deposit receipt. -/
def registeredRightsDischarged (context : ArchivedContext)
    (registeredRealRights indemnityDepositedInSuperiorCourt depositReceiptRegistered : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (registeredRealRights ∧ indemnityDepositedInSuperiorCourt ∧ depositReceiptRegistered)

/-- Section 55.3. Deposit of balance where prior provisional deposit is insufficient. -/
def balanceMayBeDeposited (context : ArchivedContext)
    (usedSection53_15Or54_1 provisionalDepositInsufficientForSecuredDebt : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (usedSection53_15Or54_1 ∧ provisionalDepositInsufficientForSecuredDebt)

/-- Section 56. Application to a Superior Court judge when possession is resisted. -/
def expropriatorMayApplyForPossessionOrder (context : ArchivedContext)
    (resistanceToTakingPossession : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (resistanceToTakingPossession)

/-- Section 58. Property value and damage directly caused. -/
def ordinaryIndemnityMatches (context : ArchivedContext)
    (value directDamage indemnity : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (indemnity = value + directDamage)

/-- Section 59. Offsets resulting particular increase in value of remainder. -/
def remainingPropertyIncreaseOffsetApplies (context : ArchivedContext)
    (partialTaking qualifiesAsSingleOrAdjacentJointProperty increasedValueFromExpropriatorWorks : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (partialTaking ∧ qualifiesAsSingleOrAdjacentJointProperty ∧ increasedValueFromExpropriatorWorks)

/-- Section 60. Relocation order when feasible and cost-reducing. -/
def tribunalMayOrderStructureMoved (context : ArchivedContext)
    (canAppropriatelyMoveToNeighbouringLandOfEitherParty reducesExpropriationCost : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (canAppropriatelyMoveToNeighbouringLandOfEitherParty ∧ reducesExpropriationCost)

/-- Section 60.1. Expropriator must accompany request with an offer of sale. -/
def relocationApplicationRequiresOfferOfSale (context : ArchivedContext)
    (expropriatorRequestsMoveToOwnLand : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (expropriatorRequestsMoveToOwnLand)

/-- Section 60.2. Transfer by registering the qualifying order with the clerk’s certificate. -/
def relocationOrderRegistrationTransfersTitle (context : ArchivedContext)
    (qualifyingRelocationOrderRegistered clerkCertifiesCourtDeposit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingRelocationOrderRegistered ∧ clerkCertifiesCourtDeposit)

/-- Section 61. Power to order movement of qualifying associated structures beyond the right of way. -/
def associatedStructuresMayBeMoved (context : ArchivedContext)
    (coveredDependentOrJointStructures expropriatedPartyOwnsDestinationLand : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (coveredDependentOrJointStructures ∧ expropriatedPartyOwnsDestinationLand)

/-- Section 62. Provisional removal indemnity split equally before and immediately after removal. -/
def removalIndemnityHasEqualInstallments (context : ArchivedContext)
    (beforeRemoval afterRemoval total : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (beforeRemoval = afterRemoval ∧ total = beforeRemoval + afterRemoval)

/-- Section 63. Expropriator may carry out the move after default. -/
def expropriatorMayCarryOutOrderedMove (context : ArchivedContext)
    (qualifyingOrder unfulfilledWithinFixedTime : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingOrder ∧ unfulfilledWithinFixedTime)

/-- Section 64. Offer equivalent real property in lieu of some or all compensation. -/
def mayOfferReplacementImmovable (context : ArchivedContext)
    (expropriatorOwnsReplacement canRestorePriorPosition reducesTotalCost : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (expropriatorOwnsReplacement ∧ canRestorePriorPosition ∧ reducesTotalCost)

/-- Section 65. Application to take remaining land after partial taking in the qualifying cases. -/
def remainingLandMayBeTakenOnApplication (context : ArchivedContext)
    (partOfImmovableTaken remainderNoLongerSuitable seriouslyJeopardizesFarm : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (partOfImmovableTaken ∧ (remainderNoLongerSuitable ∨ seriouslyJeopardizesFarm))

/-- Section 66. Direct damage is the basis for qualifying lessees or occupants. -/
def lesseeIndemnityBasedOnDirectDamage (context : ArchivedContext)
    (lesseeOrGoodFaithOccupant directlyCausedDamage : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (lesseeOrGoodFaithOccupant ∧ directlyCausedDamage)

/-- Section 67. Residential lump sum or higher amount proven. -/
def residentialOccupantIndemnityMatches (context : ArchivedContext)
    (monthlyRent movingCosts provenDamage indemnity : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (indemnity = max (3 * monthlyRent + movingCosts) provenDamage)

/-- Section 67.1. No claim against expropriator for entrants after owner received notice. -/
def postNoticeOccupantCannotClaimFromExpropriator (context : ArchivedContext)
    (newLesseeOrGoodFaithOccupant afterOwnerReceivedNotice : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (newLesseeOrGoodFaithOccupant ∧ afterOwnerReceivedNotice)

/-- Section 68. Restitution of excess provisional indemnity. -/
def overpaymentRestitutionMatches (context : ArchivedContext)
    (final provisional restitution : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (final < provisional ∧ restitution = provisional - final)

/-- Section 69. Building restrictions during reserve, with repairs excepted. -/
def activeReserveProhibitsWorks (context : ArchivedContext)
    (reserveInForce constructionImprovementOrAddition repairs : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (reserveInForce ∧ constructionImprovementOrAddition ∧ ¬ repairs)

/-- Section 70. Exclude post-establishment improvements during reserve from valuation. -/
def postReserveImprovementOmittedFromValuation (context : ArchivedContext)
    (improvementConstructionOrAddition establishedDuringReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (improvementConstructionOrAddition ∧ establishedDuringReserve)

/-- Section 71. No reserve on State-domain property. -/
def statePropertyIneligibleForReserve (context : ArchivedContext)
    (immovableWithinDomainOfState : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (immovableWithinDomainOfState)

/-- Section 72. The reserve must specify purposes. -/
def reserveSpecifiesPurpose (context : ArchivedContext)
    (purposesSpecified : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (purposesSpecified)

/-- Section 73. Initial term and renewal term each two years. -/
def ordinaryReserveTermMatches (context : ArchivedContext)
    (durationYears : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (durationYears = 2)

/-- Section 75. Reservation authority mirrors expropriation authorization. -/
def mayEstablishReserveWithinExpropriationPower (context : ArchivedContext)
    (authorizedToExpropriate sameExtentPurposeAndAuthorizations : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (authorizedToExpropriate ∧ sameExtentPurposeAndAuthorizations)

/-- Section 76. Transfer to qualified recipient with conditional Government approval and real-right formalities. -/
def reserveBenefitTransferRequirements (context : ArchivedContext)
    (transfereeCouldReserveForSamePurpose governmentAuthorizationRequired governmentAuthorized immovableTransferFormalitiesMet : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (transfereeCouldReserveForSamePurpose ∧ (¬ governmentAuthorizationRequired ∨ governmentAuthorized) ∧ immovableTransferFormalitiesMet)

/-- Section 77. Ordinary exclusivity for reserve holder. -/
def ordinaryReservedPropertyExpropriatorEligible (context : ArchivedContext)
    (establishedOrAcquiredReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (establishedOrAcquiredReserve)

/-- Section 77.1. Government, Minister or State mandatary may acquire or expropriate even for another purpose. -/
def stateActorMayAcquireOrExpropriateReservedProperty (context : ArchivedContext)
    (governmentMinisterOrStateMandatary : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (governmentMinisterOrStateMandatary)

/-- Section 78. Two-year waiting period after previous reserve. -/
def newReserveWaitingPeriodMet (context : ArchivedContext)
    (atLeastTwoCalendarYearsAfterExpiry : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (atLeastTwoCalendarYearsAfterExpiry)

/-- Section 79. Service to owner and real-right holder with prescribed particulars. -/
def publicReserveServiceRequirements (context : ArchivedContext)
    (noticeContainsSection40Particulars servedOnOwnerAndRealRightHolder : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (noticeContainsSection40Particulars ∧ servedOnOwnerAndRealRightHolder)

/-- Section 79.1. Owner’s 15-day particulars deadline. -/
def ownerParticularsTimely (context : ArchivedContext)
    (providedSection41Particulars : Prop) (daysFromService : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (providedSection41Particulars ∧ daysFromService ≤ 15)

/-- Section 79.2. Reserve takes effect upon registration. -/
def reserveTakesEffectUponRegistration (context : ArchivedContext)
    (registeredUnderSection42 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (registeredUnderSection42)

/-- Section 80. Cancellation for want of authority or unremedied defect. -/
def reserveMayBeCancelled (context : ArchivedContext)
    (establisherLacksAuthority defectiveProcedure remedied : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (establisherLacksAuthority ∨ (defectiveProcedure ∧ ¬ remedied))

/-- Section 81. Judgment must be registered. -/
def reserveJudgmentMustBeRegistered (context : ArchivedContext)
    (judgmentMaintainsOrCancelsReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (judgmentMaintainsOrCancelsReserve)

/-- Section 81.1. Give lessee and good-faith occupant notice of the registration and judgment. -/
def reserveEventMustBeNotifiedToOccupants (context : ArchivedContext)
    (reserveRegistered judgmentMaintainsOrCancelsReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (reserveRegistered ∨ judgmentMaintainsOrCancelsReserve)

/-- Section 81.2. Renewal by registration and prior service. -/
def renewalRequirementsMet (context : ArchivedContext)
    (renewalRegistered servedOnOwnerAndRealRightHolder : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (renewalRegistered ∧ servedOnOwnerAndRealRightHolder)

/-- Section 83. Person who placed reserve may abandon by service and filing. -/
def reserveAbandoned (context : ArchivedContext)
    (byPersonWhoEstablishedReserve declarationServedOnOwner filedInLandRegister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (byPersonWhoEstablishedReserve ∧ declarationServedOnOwner ∧ filedInLandRegister)

/-- Section 83.1. Three lapse triggers and corresponding event dates. -/
def reserveLapses (context : ArchivedContext)
    (abandonmentRegistered termEnded expropriationNoticeRegistered : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (abandonmentRegistered ∨ termEnded ∨ expropriationNoticeRegistered)

/-- Section 83.2. Notify lessee and good-faith occupant of expiry. -/
def reserveExpiryMustBeNotified (context : ArchivedContext)
    (reserveExpired : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (reserveExpired)

/-- Section 84. Cancellation at request and after verification of expiry. -/
def registrarMustCancelExpiredReserve (context : ArchivedContext)
    (termExpired interestedPersonRequests registrarVerifiesExpiry : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (termExpired ∧ interestedPersonRequests ∧ registrarVerifiesExpiry)

/-- Section 85. Qualifying applicant may claim actual direct loss after expiry. -/
def reserveIndemnityApplicationAvailable (context : ArchivedContext)
    (reserveExpired qualifyingApplicant actualDirectDamageFromReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (reserveExpired ∧ qualifyingApplicant ∧ actualDirectDamageFromReserve)

/-- Section 86. Fifteen-day filing following service. -/
def reserveIndemnityFilingTimely (context : ArchivedContext)
    (requiredNoticeAndPlanWithDescriptionFiled : Prop) (daysFromApplicationService : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (requiredNoticeAndPlanWithDescriptionFiled ∧ daysFromApplicationService ≤ 15)

/-- Section 87. Tribunal exclusive jurisdiction over reserve indemnities. -/
def tribunalHasExclusiveReserveIndemnityJurisdiction (context : ArchivedContext)
    (fixingIndemnityForReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (fixingIndemnityForReserve)

/-- Section 88. Expropriation valuation rules apply with adaptations. -/
def adaptedIndemnityRulesApplyToReserve (context : ArchivedContext)
    (fixingIndemnityForReserve : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (fixingIndemnityForReserve)

/-- Section 89. Homologation on either party’s request. -/
def reserveIndemnityOrderMayBeHomologated (context : ArchivedContext)
    (tribunalOrderFixesReserveIndemnity eitherPartyRequests : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (tribunalOrderFixesReserveIndemnity ∧ eitherPartyRequests)

/-- Section 89.1. Certified deposit and prior notice in the relevant district. -/
def homologationDepositRequirements (context : ArchivedContext)
    (homologationRequired certifiedCopyDepositedInProperDistrict otherPartiesServedPriorNotice : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (homologationRequired ∧ certifiedCopyDepositedInProperDistrict ∧ otherPartiesServedPriorNotice)

/-- Section 89.2. No appeal from a homologated order. -/
def appealUnavailable (context : ArchivedContext)
    (orderHomologated : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (orderHomologated)

/-- Section 90. Minister of Transport administers Titles II and III. -/
def transportMinisterResponsibleForTitlesIIAndIII (context : ArchivedContext)
    (actorIsMinisterOfTransport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actorIsMinisterOfTransport)

end QuebecLaw.HistoricalExpropriation.Provisions074To145
