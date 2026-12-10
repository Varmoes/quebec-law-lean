namespace QuebecLaw.Expropriation.Provisions001To063


/-- Section 1. Part governs authorized Québec expropriation of immovable rights. -/
def partOneExpropriationScope
    (rightInImmovable authorizedByQuebecLaw : Prop) : Prop :=
  rightInImmovable ∧ authorizedByQuebecLaw

/-- Section 2. Unqualified activities means actions carried on in immovable, including listed personal and organizational uses. -/
def activitiesInImmovableDefinition
    (actionsCarriedOnInImmovable : Prop) : Prop :=
  actionsCarriedOnInImmovable

/-- Section 3. Movable rights included where accessory or used in covered activities on property. -/
def movablesMayBeExpropriated
    (expropriationOfImmovableRights movableAccessory usedInCoveredExpropriatedPartyActivity : Prop) : Prop :=
  expropriationOfImmovableRights ∧ (movableAccessory ∨ usedInCoveredExpropriatedPartyActivity)

/-- Section 4. Default prior Government decision/authorization subject to statutory exceptions. -/
def generalPriorGovernmentAuthorizationGate
    (governmentPriorDecisionOrAuthorization firstParagraphException : Prop) : Prop :=
  governmentPriorDecisionOrAuthorization ∨ firstParagraphException

/-- Section 5. Prior project permissions generally separate from power to expropriate. -/
def projectPermitsSeparateFromTaking
    (projectPermitOrPreconditionOnly : Prop) : Prop :=
  projectPermitOrPreconditionOnly

/-- Section 6. Only specified State actors or reserve maker may acquire right when reserve exists. -/
def reservedImmovableExpropriationGate
    (immovableUnderReserve qualifiedGovernmentActorOrReserveMaker : Prop) : Prop :=
  immovableUnderReserve → qualifiedGovernmentActorOrReserveMaker

/-- Section 7. Expropriator may acquire right for restoration or replacement in lieu of payment on statutory grounds. -/
def inKindIndemnityAcquisitionGate
    (reducesTotalCost inLieuOfIndemnity eligibleReplacementRight : Prop) : Prop :=
  reducesTotalCost ∧ inLieuOfIndemnity ∧ eligibleReplacementRight

/-- Section 8. Before service, cadastral extract or plan filed according to lot status. -/
def priorTribunalCadastralFiling
    (wholeLotInRenewedCadastre : Bool) (extractFiled plansFiled : Prop) : Prop :=
  if wholeLotInRenewedCadastre then extractFiled else plansFiled

/-- Section 9. Core notice description/right and conditional dismemberment fields. -/
def expropriationNoticeCoreContents
    (describesImmovable identifiesRight dismemberment coveredDismembermentDetails : Prop) : Prop :=
  describesImmovable ∧ identifiesRight ∧ (dismemberment → coveredDismembermentDetails)

/-- Section 10. Detailed declaration identifies final amount and applicable component breakdown. -/
def detailedIndemnityAmountDeclared
    (indicatesFinalAmount brokenDownByApplicableCompensationItems : Prop) : Prop :=
  indicatesFinalAmount ∧ brokenDownByApplicableCompensationItems

/-- Section 11. Offer of expropriator-owned right for relocation/restoration reflected in detailed declaration. -/
def replacementRightOfferDeclarationGate
    (inKindOfferForRelocationOrRestoration detailedDeclarationIdentifiesOffer : Prop) : Prop :=
  inKindOfferForRelocationOrRestoration → detailedDeclarationIdentifiesOffer

/-- Section 12. Expropriated party forwards lease information within 30 days. -/
def leaseInformationForwardingGate
    (writtenAgreementsExist sentAgreements sentNamesAndAddressesAndRequiredDetails : Prop) (daysAfterExpropriation : Nat) : Prop :=
  daysAfterExpropriation ≤ 30 ∧ (writtenAgreementsExist → sentAgreements) ∧ (¬ writtenAgreementsExist → sentNamesAndAddressesAndRequiredDetails)

/-- Section 13. Expropriated natural person provides birth date within 30 days of request for movable rights registry consultation. -/
def movableExpropriationBirthDateTransmission
    (movablesIncluded expropriatedNaturalPerson requestMade : Prop) (elapsedDays : Nat) : Prop :=
  movablesIncluded ∧ expropriatedNaturalPerson ∧ requestMade ∧ elapsedDays ≤ 30

/-- Section 14. Notice to vacate served within 30 days of lease/occupant information. -/
def vacancyNoticeServiceTimely
    (section12InformationReceived servesLesseeOrGoodFaithOccupant : Prop) (daysAfterReceipt : Nat) : Prop :=
  section12InformationReceived ∧ servesLesseeOrGoodFaithOccupant ∧ daysAfterReceipt ≤ 30

/-- Section 15. Notice and filing plan registered within thirty days. -/
def expropriationNoticeRegistrationTimely
    (noticeAndCadastreExtractOrPlanRegistered : Prop) (daysAfterExpropriation : Nat) : Prop :=
  noticeAndCadastreExtractOrPlanRegistered ∧ daysAfterExpropriation ≤ 30

/-- Section 16. Transfer registration barred in covered challenge unless application discontinued or refusal final. -/
def transferRegistrationDuringCancellationGate
    (cancellationApplication pendingApplicationDiscontinued refusalFinal : Prop) : Prop :=
  ¬ cancellationApplication ∨ pendingApplicationDiscontinued ∨ refusalFinal

/-- Section 17. Challenge right and seek cancellation within 30 days in proper district. -/
def contestRightToExpropriateFilingGate
    (filedInSuperiorCourtOfImmovableDistrict : Prop) (daysAfterExpropriation : Nat) : Prop :=
  filedInSuperiorCourtOfImmovableDistrict ∧ daysAfterExpropriation ≤ 30

/-- Section 18. Clerk notifies Tribunal promptly and qualifying granted judgment served on parties. -/
def challengeJudgmentDispatchGate
    (tribunalNotifiedWithoutDelay applicationGranted commandsDoOrNot partiesServed : Prop) : Prop :=
  tribunalNotifiedWithoutDelay ∧ ((applicationGranted ∧ commandsDoOrNot) → partiesServed)

/-- Section 19. Leave required and appellant brief filed/notified within 15 days of appeal notice filing. -/
def challengeJudgmentAppealGate
    (leaveFromCourtOfAppealJudge briefFiledAndNotified : Prop) (daysAfterNoticeOfAppealFiled : Nat) : Prop :=
  leaveFromCourtOfAppealJudge ∧ briefFiledAndNotified ∧ daysAfterNoticeOfAppealFiled ≤ 15

/-- Section 20. Expropriator files final invalidating judgment with registrar within thirty days. -/
def invalidatingJudgmentRegistrationGate
    (finalJudgmentInvalidatesAndCancels filedWithLandRegistrar : Prop) (daysAfterFinalJudgment : Nat) : Prop :=
  finalJudgmentInvalidatesAndCancels ∧ filedWithLandRegistrar ∧ daysAfterFinalJudgment ≤ 30

/-- Section 21. Successful challenge can support damages for procedure in indemnity proceeding. -/
def invalidTakingDamagesClaimGate
    (challengeGranted divestedParty claimWithinIndemnityProceeding : Prop) : Prop :=
  challengeGranted ∧ divestedParty ∧ claimWithinIndemnityProceeding

/-- Section 22. At least 100% declared market value for expropriated party. Separate three-month rent floor for qualifying residential occupants. -/
def initialExpropriatedPartyIndemnityFloor
    (declaredMarketValue initialAward : Nat) : Prop :=
  declaredMarketValue ≤ initialAward

/-- Section 23. Notice itemizes initial indemnity or states none. -/
def initialIndemnityNoticeGate
    (entitledToAmount : Bool) (noticeItemizesAmount noticeSaysNone : Prop) : Prop :=
  if entitledToAmount then noticeItemizesAmount else noticeSaysNone

/-- Section 24. Further provisional amount to enable continued activity before proceeding taken under advisement. -/
def additionalProvisionalIndemnityGate
    (beforeTakenUnderAdvisement ownInitiativeOrRequested supportsContinuationOfActivities : Prop) : Prop :=
  beforeTakenUnderAdvisement ∧ ownInitiativeOrRequested ∧ supportsContinuationOfActivities

/-- Section 25. Notice itemizes additional indemnity or states none. -/
def additionalIndemnityNoticeGate
    (entitledToAmount : Bool) (noticeItemizesAmount noticeSaysNone : Prop) : Prop :=
  if entitledToAmount then noticeItemizesAmount else noticeSaysNone

/-- Section 26. Default waiting periods of six, two and four months for listed cases. -/
def ordinaryVacancyMinimum
    (residenceOfLesseeOrGoodFaithOccupant dismemberment : Bool) (monthsSinceExpropriation : Nat) : Prop :=
  (if residenceOfLesseeOrGoodFaithOccupant then 6 else if dismemberment then 2 else 4) ≤ monthsSinceExpropriation

/-- Section 27. Expropriator can set earlier vacancy with consent in writing from all divested parties. -/
def earlierVacancyDateGate
    (beforeOriginalVacancyDate writtenConsentOfAllDivestedParties : Prop) : Prop :=
  beforeOriginalVacancyDate ∧ writtenConsentOfAllDivestedParties

/-- Section 28. May postpone vacancy date at any time. -/
def postponementByExpropriatingPartyGate
    (expropriatingParty postponesVacancyDate : Prop) : Prop :=
  expropriatingParty ∧ postponesVacancyDate

/-- Section 29. Register changed date notice with written consents if applicable. -/
def vacancyDateChangeRegistrationGate
    (dateChangedUnder27Or28 noticeRegistered consentRequired consentDocumentsAccompany : Prop) : Prop :=
  dateChangedUnder27Or28 ∧ noticeRegistered ∧ (consentRequired → consentDocumentsAccompany)

/-- Section 30. Tribunal may order broader taking when remainder no longer supports highest and best use at expropriation. -/
def remainderExpropriationGate
    (partialTaking inabilityToUseRemainderForHighestAndBestUse applicationWithinIndemnityProceeding otherPartyNotified : Prop) : Prop :=
  partialTaking ∧ inabilityToUseRemainderForHighestAndBestUse ∧ applicationWithinIndemnityProceeding ∧ otherPartyNotified

/-- Section 31. Expropriator may discontinue totally or partially before transfer with written consent. -/
def consensualDiscontinuanceGate
    (priorToTransfer expropriatedPartyConsentsInWriting : Prop) : Prop :=
  priorToTransfer ∧ expropriatedPartyConsentsInWriting

/-- Section 32. File discontinuance notice and certified registration at Tribunal, which takes note. -/
def consensualDiscontinuanceTribunalFiling
    (noticeFiled certifiedRegistrationStatementFiled : Prop) : Prop :=
  noticeFiled ∧ certifiedRegistrationStatementFiled

/-- Section 33. Expropriator notifies all divested parties with certified registration material. -/
def noticeOfDiscontinuanceToDivestedParties
    (noticeSentToDivestedParties certifiedRegistrationStatementIncluded : Prop) : Prop :=
  noticeSentToDivestedParties ∧ certifiedRegistrationStatementIncluded

/-- Section 34. Discontinuance damages application and notification within six months. -/
def discontinuanceDamagesClaimTiming
    (claimWithinIndemnityProceeding expropriatorNotified : Prop) (monthsSinceNotice : Nat) : Prop :=
  claimWithinIndemnityProceeding ∧ expropriatorNotified ∧ monthsSinceNotice ≤ 6

/-- Section 35. Tribunal may authorize pre-registration discontinuance on served application. -/
def tribunalDiscontinuanceApplicationGate
    (withinIndemnityProceeding beforeTransferNoticeRegistration servedOnExpropriatedParty : Prop) : Prop :=
  withinIndemnityProceeding ∧ beforeTransferNoticeRegistration ∧ servedOnExpropriatedParty

/-- Section 36. File resulting authorizing decision after appeal/review instead of earlier disposition. -/
def discontinuanceAppellateDecisionRegistration
    (appealOrReviewDecisionAuthorizesDiscontinuance filedResultingDecisionWithRegistrar : Prop) : Prop :=
  appealOrReviewDecisionAuthorizesDiscontinuance ∧ filedResultingDecisionWithRegistrar

/-- Section 37. Tribunal considers damage from failure to request registration within two months. -/
def registrationDelayDamagesConsideration
    (registrationNotRequestedWithinTwoMonths damagesCausedByDelay : Prop) : Prop :=
  registrationNotRequestedWithinTwoMonths ∧ damagesCausedByDelay

/-- Section 38. Registered transfer notice sets holder change at stated vacancy date. -/
def ordinaryTransferEffectiveDate
    (registeredNotice : Prop) (recordedVacancyDate transferDate : Nat) : Prop :=
  registeredNotice ∧ transferDate = recordedVacancyDate

/-- Section 39. File transfer notice and applicable intention notice within 30 days of registration. -/
def transferTribunalFilingTimely
    (filedTransferNoticeAndApplicablePriorNotice : Prop) (daysAfterRegistration : Nat) : Prop :=
  filedTransferNoticeAndApplicablePriorNotice ∧ daysAfterRegistration ≤ 30

/-- Section 40. Superior Court can prohibit or cancel registration for section 38 breach on timely application. -/
def transferRegistrationChallengeGate
    (section38NotComplied applicationPromptlyFiledInSuperiorCourt servedOnExpropriator : Prop) (daysAfterTransferNoticeService : Nat) : Prop :=
  section38NotComplied ∧ applicationPromptlyFiledInSuperiorCourt ∧ servedOnExpropriator ∧ daysAfterTransferNoticeService ≤ 15

/-- Section 41. Possession normally after payment/deposit or no-entitlement notice, with uninformed/unregistered exception. -/
def possessionOfLeasedPremisesGate
    (initialIndemnityPaidOrDeposited noticeSaysNoEntitlement notInformedUnder12 leaseRegistered : Prop) : Prop :=
  initialIndemnityPaidOrDeposited ∨ noticeSaysNoEntitlement ∨ (notInformedUnder12 ∧ ¬ leaseRegistered)

/-- Section 42. Court may allow temporary possession for serious reasons without opposing urgent serious prejudice. -/
def continuedPossessionOrderGate
    (divestedPartyApplies seriousReasons delayWouldSeriouslyPrejudiceExpropriatorThroughUrgency : Prop) : Prop :=
  divestedPartyApplies ∧ seriousReasons ∧ ¬ delayWouldSeriouslyPrejudiceExpropriatorThroughUrgency

/-- Section 43. Urgent Court transfer route with prejudice guards and payment or statutory exception. -/
def urgentTransferOrderGate
    (servedOnDivestedParties urgencyWithConsiderablePrejudice noIrremediablePrejudiceToDivested priorIndemnityPaidOrDeposited statutoryPaymentException : Prop) : Prop :=
  servedOnDivestedParties ∧ urgencyWithConsiderablePrejudice ∧ noIrremediablePrejudiceToDivested ∧ (priorIndemnityPaidOrDeposited ∨ statutoryPaymentException)

/-- Section 44. Expropriator may seek Superior Court eviction with service unless waived. -/
def evictionApplicationGate
    (occupantDidNotVacateAtTransfer serviceOrJudicialWaiver : Prop) : Prop :=
  occupantDidNotVacateAtTransfer ∧ serviceOrJudicialWaiver

/-- Section 45. Indemnity proceeding brought by expropriation notice filing. -/
def indemnityProceedingBroughtByFiling
    (noticeOfExpropriationFiledAtTribunal : Prop) : Prop :=
  noticeOfExpropriationFiledAtTribunal

/-- Section 46. Required four items filed within 30 days of land registration. -/
def registeredNoticeRecordCompleteness
    (duplicate certificateOfService certifiedRegistration initialDeclaration : Prop) (daysAfterRegistration : Nat) : Prop :=
  duplicate ∧ certificateOfService ∧ certifiedRegistration ∧ initialDeclaration ∧ daysAfterRegistration ≤ 30

/-- Section 47. Expropriated party response sent to both recipients within two months. -/
def expropriatedPartyResponseTimely
    (responseSentToTribunalAndExpropriator : Prop) (monthsAfterExpropriation : Nat) : Prop :=
  responseSentToTribunalAndExpropriator ∧ monthsAfterExpropriation ≤ 2

/-- Section 48. Notice duplicate, service proof and declaration filed within 30 days of notice service. -/
def vacancyNoticeRecordFilingTimely
    (duplicate serviceCertificate initialDeclaration : Prop) (daysAfterService : Nat) : Prop :=
  duplicate ∧ serviceCertificate ∧ initialDeclaration ∧ daysAfterService ≤ 30

/-- Section 49. Lessee/good-faith occupant responds within two months of service. -/
def lesseeOccupantResponseTimely
    (responseSentToTribunalAndExpropriator : Prop) (monthsAfterVacancyNoticeService : Nat) : Prop :=
  responseSentToTribunalAndExpropriator ∧ monthsAfterVacancyNoticeService ≤ 2

/-- Section 50. Four-month declaration filing and notification period, with party-specific trigger. -/
def divestedDetailedDeclarationTimely
    (filedAndNotified : Prop) (monthsFromExpropriationOrVacancyNotice : Nat) : Prop :=
  filedAndNotified ∧ monthsFromExpropriationOrVacancyNotice ≤ 4

/-- Section 51. Expropriator may file amended declaration within eight months of applicable trigger. -/
def ordinaryAmendedOfferFilingGate
    (filedAmendedDetailedDeclaration : Prop) (monthsFromExpropriationOrVacancyService : Nat) : Prop :=
  filedAmendedDetailedDeclaration ∧ monthsFromExpropriationOrVacancyService ≤ 8

/-- Section 52. Ordinary amendment/withdrawal before decision under stated alternatives. -/
def ordinaryDeclarationAmendOrWithdrawGate
    (beforeTribunalDecision doesNotDelayProceeding notContraryToInterestsOfJustice : Prop) : Prop :=
  beforeTribunalDecision ∧ (doesNotDelayProceeding ∨ notContraryToInterestsOfJustice)

/-- Section 53. Tribunal may extend §§50–52 when justified on permitted application. -/
def tribunalDeadlineExtensionGate
    (circumstancesWarrant noticedApplication raisedAtCaseManagement : Prop) : Prop :=
  circumstancesWarrant ∧ (noticedApplication ∨ raisedAtCaseManagement)

/-- Section 54. Named tribunal officer/member convenes conciliation on specified date. -/
def conciliationSessionConvocationGate
    (authorizedTribunalActor partiesConvenedOnSpecifiedDate : Prop) : Prop :=
  authorizedTribunalActor ∧ partiesConvenedOnSpecifiedDate

/-- Section 55. Expert disclosure normally four months for burdened party and three for other party unless consent. -/
def expertEvidenceDisclosureGate
    (partiesConsent disclosedToOtherPartyAndTribunal : Prop) (bearsBurden : Bool)
      (monthsBeforeHearing : Nat) : Prop :=
  partiesConsent ∨ (disclosedToOtherPartyAndTribunal ∧ (if bearsBurden then 4 else 3) ≤ monthsBeforeHearing)

/-- Section 56. Hearing date ordinarily after communication, or at least two months after Tribunal disclosure order deadline. -/
def hearingSchedulingGate
    (allRequestedDocumentsCommunicated tribunalOrderedDisclosure : Prop) (monthsBetweenOrderDeadlineAndHearing : Nat) : Prop :=
  allRequestedDocumentsCommunicated ∨ (tribunalOrderedDisclosure ∧ 2 ≤ monthsBetweenOrderDeadlineAndHearing)

/-- Section 57. Tribunal may on own initiative order correction of specified errors before decision. -/
def tribunalMayCorrectPleadingError
    (beforeDecision coveredClericalFormExpressionOrCalculationError : Prop) : Prop :=
  beforeDecision ∧ coveredClericalFormExpressionOrCalculationError

/-- Section 58. Enhanced procedure triggered by filed declaration of at least $500,000 despite later reduction. -/
def enhancedProcedureOrdinaryTrigger
    (originalFiledDeclaration : Nat) : Prop :=
  500000 ≤ originalFiledDeclaration

/-- Section 59. Representation generally required for enumerated procedural actors, subject to exceptions. -/
def ordinaryLegalRepresentationRequirement
    (inListedClass naturalPersonDivestedParty statutoryOrganizationExemption classSpecificException : Prop) : Prop :=
  inListedClass ∧ ¬ naturalPersonDivestedParty ∧ ¬ statutoryOrganizationExemption ∧ ¬ classSpecificException

/-- Section 60. Enhanced timetable specifies filing limits where declaration deadlines extended or declarations amended. -/
def enhancedTimetableDeclarationTerms
    (deadlineExtendedOrAmendmentRequired containsDeclarationFilingDeadlines : Prop) : Prop :=
  deadlineExtendedOrAmendmentRequired → containsDeclarationFilingDeadlines

/-- Section 61. Listed witness or eligible consent/authorization route, with minor/incapacity exclusion. -/
def prehearingExamineeEligibility
    (listedPerson otherPersonBothConsents tribunalAuthorizes minorOrIncapable : Prop) : Prop :=
  ¬ minorOrIncapable ∧ (listedPerson ∨ otherPersonBothConsents ∨ tribunalAuthorizes)

/-- Section 62. Examination limited to indemnity facts/evidence or document communication and timetable terms. -/
def oralExaminationScopeAndTimetable
    (indemnityFactsOrEvidence documentCommunication listedInTimetable followsTimetableTerms : Prop) : Prop :=
  (indemnityFactsOrEvidence ∨ documentCommunication) ∧ listedInTimetable ∧ followsTimetableTerms

/-- Section 63. Applies first paragraph of CCP article 226 and articles 227–228. -/
def ccpDirectPrehearingReference
    (articleNumber : Nat) (firstParagraph : Prop) : Prop :=
  (articleNumber = 226 ∧ firstParagraph) ∨ articleNumber = 227 ∨ articleNumber = 228

/-- Section 22. Initial provisional indemnity for a lessee or occupant in good faith
    whose residence is part of the immovable. -/
def initialResidentialOccupantIndemnityFloor (residenceInImmovable : Prop)
    (monthlyRent initialAward : Nat) : Prop :=
  residenceInImmovable ∧ 3 * monthlyRent ≤ initialAward

end QuebecLaw.Expropriation.Provisions001To063
