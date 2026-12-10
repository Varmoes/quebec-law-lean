import QuebecLaw.CitiesAndTowns.Provisions526To560

namespace QuebecLaw.MunicipalCode.Provisions496To540


/-- Section 418. Three authorized attestors for required written notice copies. -/
def writtenNoticeCopyAttested
    (noticeGiver supervisingMunicipalClerkTreasurer municipalAccessOfficer : Prop) : Prop :=
  noticeGiver ∨ supervisingMunicipalClerkTreasurer ∨ municipalAccessOfficer

/-- Section 419. Original and certificate filed in municipal archives by notice giver. -/
def originalWrittenNoticeFiledProperly
    (hasPublicationOrNotificationCertificate filedTogetherByNoticeGiver inMunicipalArchives : Prop) : Prop :=
  hasPublicationOrNotificationCertificate ∧ filedTogetherByNoticeGiver ∧ inMunicipalArchives

/-- Section 420. Required contents, oath and association with original notice. -/
def noticeCertificateCompliant
    (nameCapacityAndSignature statedMethod statedPlaceDayAndHour swornByOfficeOrSpecialOath attachedToOriginalOrWrittenOnIt : Prop) : Prop :=
  nameCapacityAndSignature ∧ statedMethod ∧ statedPlaceDayAndHour ∧ swornByOfficeOrSpecialOath ∧ attachedToOriginalOrWrittenOnIt

/-- Section 421. Sworn affirmation replaces certificate for contested oral special notice. -/
def oralNoticeAffirmationCompliant
    (verbalSpecialNotice contested swornByNoticeGiver containsNoticeObject : Prop) : Prop :=
  verbalSpecialNotice ∧ contested → swornByNoticeGiver ∧ containsNoticeObject

/-- Section 422. Appointment by filed special notice for all municipal purposes. -/
def absentRatepayerAgentAppointmentAllowed
    (ownerOfLandOrRatepayer domiciledOutsideMunicipality specialNoticeFiledInMunicipalOffice : Prop) : Prop :=
  ownerOfLandOrRatepayer ∧ domiciledOutsideMunicipality ∧ specialNoticeFiledInMunicipalOffice

/-- Section 423. Reliance on insufficiency, informality or absent publication or notification barred by acquiescence or sufficient knowledge. -/
def noticeDefectUnavailable
    (acquiescedInRequirement sufficientlyAcquaintedWithTenorOrObject : Prop) : Prop :=
  acquiescedInRequirement ∨ sufficientlyAcquaintedWithTenorOrObject

/-- Section 424. Special notice language and writing gate, with default language helper. -/
def specialNoticeFormCompliant
    (lawRequiresWriting isWritten languageRequirementMet : Prop) : Prop :=
  (lawRequiresWriting → isWritten) ∧ languageRequirementMet

/-- Section 425. Written special notice personal, family or employee delivery. -/
def writtenSpecialNoticeDeliveryCompliant
    (copyLeftPersonally atDomicileWithReasonableFamilyMember atBusinessWithEmployee : Prop) : Prop :=
  copyLeftPersonally ∨ atDomicileWithReasonableFamilyMember ∨ atBusinessWithEmployee

/-- Section 426. Distinguishes local agent route from registered mail when no local agent. -/
def absentPartyWrittenNoticeCompliant
    (localAgentAppointed deliveredToAgentAsResident registeredEnvelopeLodgedLocallyAddressedToRecipientOrAgent : Prop) : Prop :=
  (localAgentAppointed ∧ deliveredToAgentAsResident) ∨ (¬ localAgentAppointed ∧ registeredEnvelopeLodgedLocallyAddressedToRecipientOrAgent)

/-- Section 427. Verbal notice sender and recipient routes. -/
def verbalSpecialNoticeDeliveryCompliant
    (givenByRequiredPersonOrOnTheirBehalf personallyToAddressee atDomicileToReasonableFamilyMember atBusinessToEmployee : Prop) : Prop :=
  givenByRequiredPersonOrOnTheirBehalf ∧ (personallyToAddressee ∨ atDomicileToReasonableFamilyMember ∨ atBusinessToEmployee)

/-- Section 428. 7 a.m.–7 p.m., including holidays generally, with stricter business-day exclusions. -/
def specialNoticeTimeCompliant
    (businessEstablishment workingDay excludedSaturdayDecember26OrJanuary2 : Prop) (minuteOfDay : Nat) : Prop :=
  420 ≤ minuteOfDay ∧ minuteOfDay ≤ 1140 ∧ (businessEstablishment → workingDay ∧ ¬ excludedSaturdayDecember26OrJanuary2)

/-- Section 429. Substitute posting of written notice on a door. -/
def doorPostingNoticeAllowed
    (writtenSpecialNoticeAtDomicileOrBusiness doorsClosed noQualifiedRecipient copyAffixedToDoor : Prop) : Prop :=
  writtenSpecialNoticeAtDomicileOrBusiness ∧ (doorsClosed ∨ noQualifiedRecipient) ∧ copyAffixedToDoor

/-- Section 430. Exclude day of special notice in elapsed period. -/
def specialNoticeElapsedDays
    (notificationDay evaluationDay elapsedDays : Nat) : Prop :=
  notificationDay ≤ evaluationDay ∧ elapsedDays = evaluationDay - notificationDay

/-- Section 431. Writing and two posting locations or default municipal office and another public place. -/
def ordinaryLocalPublicNoticeCompliant
    (written councilFixedLocations postedAtBothPrescribedLocations postedAtMunicipalOfficeAndOtherPublicPlace : Prop) : Prop :=
  written ∧ ((councilFixedLocations ∧ postedAtBothPrescribedLocations) ∨ (¬ councilFixedLocations ∧ postedAtMunicipalOfficeAndOtherPublicPlace))

/-- Section 432. Council may select one posting locality in contiguous territory. -/
def contiguousPostingLocationAllowed
    (oneOfPostingLocalities selectedByCouncil inContiguousLocalMunicipality : Prop) : Prop :=
  oneOfPostingLocalities ∧ selectedByCouncil ∧ inContiguousLocalMunicipality

/-- Section 433. Regional notice follows local posting, with clerk order and certificate provisions. -/
def regionalNoticePostingCompliant
    (addressedToLocalMunicipalInhabitants sameLocalitiesAndMannerAsLocalNotice : Prop) : Prop :=
  addressedToLocalMunicipalInhabitants → sameLocalitiesAndMannerAsLocalNotice

/-- Section 433.1. Online publication by-law mode prevails subject to required regulatory standard. -/
def internetNoticeBylawHasPriority
    (bylawInForce prescribesInternetPublication applicableRegulatoryRequirementsMet : Prop) : Prop :=
  bylawInForce ∧ prescribesInternetPublication ∧ applicableRegulatoryRequirementsMet

/-- Section 433.2. Article 433.1 by-law may be amended but may not be repealed. -/
def noticeBylawChangeAllowed
    (article433OneBylaw proposedAmendment proposedRepeal : Prop) : Prop :=
  article433OneBylaw ∧ proposedAmendment ∧ ¬ proposedRepeal

/-- Section 433.3. Government minimum standards may vary by municipality group and require adoption by deadline. -/
def governmentNoticeMinimumStandardsCompliant
    (governmentRegulation measuresPromoteCompleteCoherentAndAdaptedInformation : Prop) : Prop :=
  governmentRegulation ∧ measuresPromoteCompleteCoherentAndAdaptedInformation

/-- Section 433.4. Substitute regulation deemed council by-law where statutory time missed. -/
def ministerialSubstituteNoticeRegulationAllowed
    (municipalityMissedPrescribedTime madeByMinisterInItsPlace : Prop) : Prop :=
  municipalityMissedPrescribedTime ∧ madeByMinisterInItsPlace

/-- Section 434. Seven clear days unless otherwise provided. -/
def publicNoticeLeadTimeCompliant
    (statutoryExceptionApplies : Prop) (clearDays : Nat) : Prop :=
  statutoryExceptionApplies ∨ 7 ≤ clearDays

/-- Section 435. Default elapsed period excludes ordinary publication day. -/
def publicNoticeElapsedDays
    (publicationDay evaluationDay elapsedDays : Nat) (exceptionProvided : Prop) : Prop :=
  ¬ exceptionProvided → publicationDay ≤ evaluationDay ∧ elapsedDays = evaluationDay - publicationDay

/-- Section 436. Ordinary public notice equally binds nonresident proprietors and ratepayers. -/
def publicNoticeBindsNonresident
    (ownerOrRatepayer domiciledOutsideTerritory exceptionProvided : Prop) : Prop :=
  ownerOrRatepayer ∧ domiciledOutsideTerritory ∧ ¬ exceptionProvided

/-- Section 437. One-to-eight dollar fine per wilful offence against a document publicly posted under Code. -/
def postedDocumentDefacementFineCompliant
    (wilfulDestructionDamageOrDefacement publiclyPostedUnderCode : Prop) (fineDollars : Nat) : Prop :=
  wilfulDestructionDamageOrDefacement ∧ publiclyPostedUnderCode ∧ 1 ≤ fineDollars ∧ fineDollars ≤ 8

/-- Section 437.1. Bulletin substitution, distribution and minimum frequency, subject to named exclusions. -/
def municipalBulletinSubstitutionAllowed
    (newspaperPublicationRequired namedStatutoryExclusion compliantBulletin : Prop) : Prop :=
  newspaperPublicationRequired ∧ ¬ namedStatutoryExclusion ∧ compliantBulletin

/-- Section 437.2. Council may establish subscription and publish information documents. -/
def municipalInformationBylawAllowed
    (subscriptionServiceWithRates municipalInformationDocuments : Prop) : Prop :=
  subscriptionServiceWithRates ∨ municipalInformationDocuments

/-- Section 437.3. 90-day access restriction for qualifying unauthorized activity, with reasons and notification, effective on notice to owner or operator. -/
def unauthorizedActivityAccessBanCompliant
    (publiclyAccessiblePremises activityLacksRequiredAuthorization dangerToPersonsOrSeriousOrIrreparablePropertyDamage councilReasonedDecisionWithEvidence delinquentNotified ownerOrOperatorNotified : Prop) (durationDays : Nat) : Prop :=
  publiclyAccessiblePremises ∧ activityLacksRequiredAuthorization ∧ dangerToPersonsOrSeriousOrIrreparablePropertyDamage ∧ councilReasonedDecisionWithEvidence ∧ delinquentNotified ∧ ownerOrOperatorNotified ∧ durationDays ≤ 90

/-- Section 437.4. Ten-day Court of Québec contest and no automatic stay. -/
def accessBanContestAvailable
    (aggrievedDelinquentOwnerOrOperator appliedToCourtOfQuebec : Prop) (daysAfterNotification : Nat) : Prop :=
  aggrievedDelinquentOwnerOrOperator ∧ appliedToCourtOfQuebec ∧ daysAfterNotification ≤ 10

/-- Section 437.5. Court of Québec cancellation under two grounds and liquor procedure exclusion. -/
def permitCancellationProceedingAvailable
    (localCouncilApplicant municipalPermitUsedAtPubliclyAccessiblePremises qualifyingDangerOrPublicTranquilityDisturbance liquorPermitProcedureAvailable : Prop) : Prop :=
  localCouncilApplicant ∧ municipalPermitUsedAtPubliclyAccessiblePremises ∧ qualifyingDangerOrPublicTranquilityDisturbance ∧ ¬ liquorPermitProcedureAvailable

/-- Section 437.6. Interim suspension in danger-ground proceeding, reasons, record and notification. -/
def interimPermitSuspensionEffective
    (proceedingUnder437FiveFirstGround councilOrder reasonedDecision supportingRecordsAttached filedInCourtRecord holderNotified : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.interimSuspensionOrderEffective proceedingUnder437FiveFirstGround councilOrder reasonedDecision supportingRecordsAttached filedInCourtRecord holderNotified

/-- Section 437.7. Court may consider enumerated disturbance and unlawful conduct factors. -/
def publicTranquilityFactorMayBeConsidered
    (publicTranquilityAtIssueUnder437FiveSecondGround qualifyingDisturbanceOrFailureToPreventUnlawfulConduct : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.publicTranquilityFactorMayBeConsidered publicTranquilityAtIssueUnder437FiveSecondGround qualifyingDisturbanceOrFailureToPreventUnlawfulConduct

/-- Section 437.8. After cancellation, court may prohibit new authorization or access for up to 12 months with early lifting. -/
def postCancellationRestrictionAvailable
    (courtCancelledPermitCertificateOrAuthorization appliedByCouncil premisesCoveredByCancellation : Prop) (months : Nat) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.postCancellationRestrictionAvailable courtCancelledPermitCertificateOrAuthorization appliedByCouncil premisesCoveredByCancellation months

/-- Section 437.9. Posting of council or court decision at affected premises and notice of potential fine. -/
def permitDecisionPostingCompliant
    (coveredDecision postedAtPremises postedNoticeOfPenalty : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.permitDecisionPostingCompliant coveredDecision postedAtPremises postedNoticeOfPenalty

/-- Section 437.10. Two offence ranges doubled for subsequent offence. -/
def permitViolationFineCompliant
    (continuesProhibitedUse unauthorizedUnexcusedPresence subsequentOffence : Prop) (fineDollars : Nat) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.permitViolationFineCompliant continuesProhibitedUse unauthorizedUnexcusedPresence subsequentOffence fineDollars

/-- Section 438. Resolution for powers under this title. -/
def municipalPowerExerciseFormCompliant
    (exerciseUnderTitle byResolution : Prop) : Prop :=
  exerciseUnderTitle → byResolution

/-- Section 439. Appointment of notice officer without displacing other officer authority. -/
def specialNoticeOfficerAppointmentAllowed
    (municipality appointedByResolution : Prop) : Prop :=
  municipality ∧ appointedByResolution

/-- Section 440. Census by resolution for whole or part of territory. -/
def municipalCensusOrderedCompliantly
    (municipality byResolution appliesToInhabitantsOfWholeOrPartOfTerritory : Prop) : Prop :=
  municipality ∧ byResolution ∧ appliesToInhabitantsOfWholeOrPartOfTerritory

/-- Section 445. Ordinary route express nullity conditions and alternate regional notice route. -/
def ordinaryBylawAvoidsExpressNullity
    (priorNoticeOfMotion properDraftFilingOrSpecialActCompliance adoptionAtDistinctSitting objectUnchanged : Prop) (daysAfterLaterPreAdoptionSitting : Nat) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.bylawAvoidsStatedNullityGrounds priorNoticeOfMotion properDraftFilingOrSpecialActCompliance adoptionAtDistinctSitting objectUnchanged daysAfterLaterPreAdoptionSitting

/-- Section 446. Original signatures and approval-before-publication certificate gate. -/
def bylawOriginalAuthentic
    (signedByCouncilHeadOrPresidingOfficer signedByClerkTreasurer : Prop) : Prop :=
  signedByCouncilHeadOrPresidingOfficer ∧ signedByClerkTreasurer

/-- Section 447. Regional clerk sends certified copy to every local municipality where in force. -/
def regionalBylawCopyTransmissionCompliant
    (regionalBylawInForce certifiedCopyPromptlySentToAllCoveredLocalMunicipalities : Prop) : Prop :=
  regionalBylawInForce → certifiedCopyPromptlySentToAllCoveredLocalMunicipalities

/-- Section 448. Dual entries, signatures and posting date annotation. -/
def municipalBylawRegisterCompliant
    (enteredInMinutesAndRegister mayorSigned clerkTreasurerCountersigned publicationNoticePostingDateNoted : Prop) : Prop :=
  enteredInMinutesAndRegister ∧ mayorSigned ∧ clerkTreasurerCountersigned ∧ publicationNoticePostingDateNoted

/-- Article 424. A recipient who speaks exactly one of French and English
receives the notice in that language. Otherwise, either language is permitted. -/
def specialNoticeLanguageCompliant (speaksFrench speaksEnglish givenInFrench givenInEnglish :
    Prop) : Prop :=
  (speaksFrench ∧ ¬ speaksEnglish → givenInFrench) ∧
  (speaksEnglish ∧ ¬ speaksFrench → givenInEnglish) ∧
  ((speaksFrench ∧ speaksEnglish) ∨ (¬ speaksFrench ∧ ¬ speaksEnglish) →
    givenInFrench ∨ givenInEnglish)

/-- Article 433. A written regional order with requisite copies requires posting
and transmission of the certificate without delay. -/
def regionalNoticeClerkCompliance (orderedByLetter sufficientCopiesTransmitted
    postedAsRequired certificateSentWithoutDelay : Prop) : Prop :=
  orderedByLetter ∧ sufficientCopiesTransmitted → postedAsRequired ∧ certificateSentWithoutDelay

/-- Article 437.1. A compliant bulletin is delivered free of charge on time,
distributed on request, and meets the applicable publication schedule. -/
def municipalBulletinCompliant (deliveredFreeToAllAddressesByPublicationDate sentOnRequest
    bylawScheduleSpecified metBylawSchedule : Prop) (issuesPerYear : Nat) : Prop :=
  deliveredFreeToAllAddressesByPublicationDate ∧ sentOnRequest ∧
  ((bylawScheduleSpecified ∧ metBylawSchedule) ∨
    (¬ bylawScheduleSpecified ∧ 8 ≤ issuesPerYear))

/-- Article 437.3. A decision takes effect when the owner or operator is notified. -/
def unauthorizedActivityBanEffective (issuedDecision ownerOrOperatorNotified : Prop) : Prop :=
  issuedDecision ∧ ownerOrOperatorNotified

/-- Article 437.3. Prohibition must be lifted before expiry if authorized or no longer required. -/
def unauthorizedActivityBanMustLift (authorizationGranted councilFindsChangedUseNeedsNoAuthorization :
    Prop) : Prop :=
  authorizationGranted ∨ councilFindsChangedUseNeedsNoAuthorization

/-- Article 437.4. Contest only suspends decision on a judicial order. -/
def accessBanContestSuspendsDecision (applicationFiled judgeOrderedSuspension : Prop) : Prop :=
  applicationFiled ∧ judgeOrderedSuspension

/-- Article 445. Alternate RCM council or board-of-delegates route. -/
def alternativeRegionalBylawNoticeCompliant (regionalCouncilOrBoardOfDelegates
    sentToMembersByRegisteredMail postedAtRegionalOffice : Prop)
    (mailLeadDays postingLeadDays : Nat) : Prop :=
  regionalCouncilOrBoardOfDelegates ∧ sentToMembersByRegisteredMail ∧
    postedAtRegionalOffice ∧ 10 ≤ mailLeadDays ∧ 10 ≤ postingLeadDays

/-- Article 446. The certificate with dates accompanies the approved original. -/
def municipalBylawPublicationApprovalGate (requiresApproval receivedAllApprovals
    datedCertificateSignedByHeadAndClerkTreasurer : Prop) : Prop :=
  QuebecLaw.CitiesAndTowns.Provisions526To560.bylawPublicationApprovalGate requiresApproval
    receivedAllApprovals datedCertificateSignedByHeadAndClerkTreasurer

end QuebecLaw.MunicipalCode.Provisions496To540
