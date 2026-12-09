namespace QuebecLaw.CivilProcedure

def article120_designatedServerProof (drawnByBailiffDesignee nameCapacityAndAddressStated
    receiptSupportsCertificate recipientRefusedReceipt refusalRecorded : Prop) : Prop :=
  drawnByBailiffDesignee ∧ nameCapacityAndAddressStated ∧
    (receiptSupportsCertificate ∨ (recipientRefusedReceipt ∧ refusalRecorded))

def article120_alternativeNotificationGround
    (designeeCertificateShowsUnsuccessfulAttempt methodAppropriate : Prop) : Prop :=
  designeeCertificateShowsUnsuccessfulAttempt ∧ methodAppropriate

def article120_recordAuthorization
    (courtAuthorized recordedOnCertificate recordedOnDocument : Prop) : Prop :=
  courtAuthorized → recordedOnCertificate ∧ recordedOnDocument

def article121_personalServiceRequired (originatingApplication : Prop) (age : Nat)
    (pertainsToIntegrityStatusOrCapacity confinedAgainstWill identityUnknownOrUncertain : Prop) :
    Prop :=
  originatingApplication ∧
    ((14 ≤ age ∧ pertainsToIntegrityStatusOrCapacity) ∨ confinedAgainstWill ∨
      identityUnknownOrUncertain)

def article122_coResidentPartiesNotifyPersonally
    (resideTogether agreedAnotherMethod : Prop) : Prop :=
  resideTogether ∧ ¬ agreedAnotherMethod

inductive HealthSensitiveNotificationRecipient where
  | authorizedInstitutionPerson | personInChargeOfPlace | otherCourtDesignatedPerson

def article123_confidentialDeliveryAuthorizationGround
    (documentOtherThanOriginatingApplication personalNotificationRisksWorseningCondition
      protectedConfidentialForm : Prop) (_recipient : HealthSensitiveNotificationRecipient) : Prop :=
  documentOtherThanOriginatingApplication ∧ personalNotificationRisksWorseningCondition ∧
    protectedConfidentialForm

def article123_confinementApplicationExemptionGround
    (psychiatricConfinementApplication courtConsidersNotificationHarmfulToHealthOrSafety
      urgentSituation : Prop) : Prop :=
  psychiatricConfinementApplication ∧
    (courtConsidersNotificationHarmfulToHealthOrSafety ∨ urgentSituation)

inductive NaturalPersonAlternativeDelivery where
  | domicileOrResidence | businessOrWorkplace | technologyAtTransportWorkplace

def article124_naturalPersonAlternativeDeliveryAllowed
    (personalDeliveryUnavailable suitablePersonLivingOrWorkingAtHome
      homeDeliveryUnavailable leftWithPersonInChargeAtBusinessOrWorkplace
      workplaceIsMeansOfTransportation technologicalMeansNeeded : Prop) :
    NaturalPersonAlternativeDelivery → Prop
  | .domicileOrResidence => personalDeliveryUnavailable ∧ suitablePersonLivingOrWorkingAtHome
  | .businessOrWorkplace => personalDeliveryUnavailable ∧ homeDeliveryUnavailable ∧
    leftWithPersonInChargeAtBusinessOrWorkplace
  | .technologyAtTransportWorkplace => personalDeliveryUnavailable ∧
    workplaceIsMeansOfTransportation ∧ technologicalMeansNeeded

def article125_legalPersonNotification (leftAtHeadOffice headOfficeOutsideQuebec
    leftAtQuebecEstablishment suitableIntermediary personallyToOfficerDirectorOrAgent : Prop) :
    Prop :=
  ((leftAtHeadOffice ∨ (headOfficeOutsideQuebec ∧ leftAtQuebecEstablishment)) ∧
    suitableIntermediary) ∨ personallyToOfficerDirectorOrAgent

def article125_notificationToGroupWithoutPersonality (leftAtBusinessOrOffice suitableIntermediary
    personallyToPartnerMemberOrOfficer : Prop) : Prop :=
  (leftAtBusinessOrOffice ∧ suitableIntermediary) ∨ personallyToPartnerMemberOrOfficer

def article125_notificationToTrusteeLiquidatorOrBankruptcyTrustee
    (atDomicileOrWork personalDelivery suitableIntermediary : Prop) : Prop :=
  atDomicileOrWork ∧ (personalDelivery ∨ suitableIntermediary)

def article126_notifyQuebecAttorneyGeneral
    (appropriateQuebecOrMontrealLegalDepartmentOffice personInChargeEntrusted : Prop) : Prop :=
  appropriateQuebecOrMontrealLegalDepartmentOffice ∧ personInChargeEntrusted

def article127_notifySuccessionLiquidator
    (notifiedAsNaturalPerson liquidatorUnknownOrOutsideQuebec oneHeirNotified : Prop) : Prop :=
  notifiedAsNaturalPerson ∨ (liquidatorUnknownOrOutsideQuebec ∧ oneHeirNotified)

def article127_notifyCollectivePartyOfHeirsAndParticularLegatees
    (leftAtDeceasedLastDomicile domicileOutsideQuebecOrClosedOrNoFamilyPresent
      oneHeirOrParticularLegateeNotified : Prop) : Prop :=
  leftAtDeceasedLastDomicile ∨
    (domicileOutsideQuebecOrClosedOrNoFamilyPresent ∧ oneHeirOrParticularLegateeNotified)

def article128_designatedPersonOrPlaceNotification
    (addresseeDesignatedRecipient electedDomicile noQuebecDomicileResidenceOrEstablishment
      firmOfAddresseesLawyerOrNotary : Prop) : Prop :=
  addresseeDesignatedRecipient ∨ electedDomicile ∨
    (noQuebecDomicileResidenceOrEstablishment ∧ firmOfAddresseesLawyerOrNotary)

inductive BailiffVisitNoticePlacement where
  | mailboxOrExclusivePlace | conspicuousFallback | withBuildingOwnerAdministratorOrManager
  | technologicalMeans

def article129_noticePlacementAllowed (sealedAtDomicileResidenceOrEstablishment
    mailboxOrExclusivePlaceUnavailable : Prop) : BailiffVisitNoticePlacement → Prop
  | .mailboxOrExclusivePlace | .withBuildingOwnerAdministratorOrManager =>
    sealedAtDomicileResidenceOrEstablishment
  | .conspicuousFallback => sealedAtDomicileResidenceOrEstablishment ∧ mailboxOrExclusivePlaceUnavailable
  | .technologicalMeans => True

def article129_unsuccessfulAttemptNoticeDuty
    (couldNotDeliverToAddresseeOrIntermediary noticeGiven explainsFailedAttempt
      identifiesDocumentNotifierAndCollectionPlace : Prop) : Prop :=
  couldNotDeliverToAddresseeOrIntermediary →
    noticeGiven ∧ explainsFailedAttempt ∧ identifiesDocumentNotifierAndCollectionPlace

def article129_buildingRepresentativeCooperationDuty (cooperatesWithBailiff : Prop) : Prop :=
  cooperatesWithBailiff

def article130_mailAddressRequirement (sentToLastKnownResidentialAddress residenceUnknown
    sentToKnownWorkAddress : Prop) : Prop :=
  sentToLastKnownResidentialAddress ∨ (residenceUnknown ∧ sentToKnownWorkAddress)

def article130_registeredMail (deliveryOrReceiptRecorded : Prop) : Prop :=
  deliveryOrReceiptRecorded

def article131_registeredMailProof (carrierDeliveryOrReceiptNotice noSuchNotice
    senderDeclarationOfSendingAndDeliveryOrReceiptStatus : Prop) : Prop :=
  carrierDeliveryOrReceiptNotice ∨ (noSuchNotice ∧ senderDeclarationOfSendingAndDeliveryOrReceiptStatus)

inductive RegisteredMailNotificationDateSource where
  | receiptSignedByAddresseeOrCapableIntermediary (date : Nat)
  | applicableDeliveryNotice (date : Nat)

def article131_deemedNotificationDate : RegisteredMailNotificationDateSource → Nat
  | .receiptSignedByAddresseeOrCapableIntermediary date | .applicableDeliveryNotice date => date

inductive CourierNotificationRecipient where
  | addressee | representative | apparentlyCapableIntermediary

def article132_deliveryNotificationRequirements (courierOrOtherCarrier followedNotifierInstructions
    exchangedReceipt confidentialityProtected : Prop) : CourierNotificationRecipient → Prop
  | .addressee => courierOrOtherCarrier ∧ followedNotifierInstructions ∧ exchangedReceipt
  | .representative | .apparentlyCapableIntermediary =>
    courierOrOtherCarrier ∧ followedNotifierInstructions ∧ exchangedReceipt ∧ confidentialityProtected

def article132_presumedDeliveryDate (receiptDate : Nat) : Nat := receiptDate

def article133_technologicalNotificationRequirements
    (providedAddress publicDocumentReceiptAddress addressActiveAtSending
      partyWithoutLawyerOrNotary consents courtOrdered : Prop) : Prop :=
  (providedAddress ∨ publicDocumentReceiptAddress) ∧ addressActiveAtSending ∧
    (partyWithoutLawyerOrNotary → consents ∨ courtOrdered)

structure TransmissionSlipRequirements where
  natureOfDocument : Prop
  courtRecordNumber : Prop
  senderAndAddresseeNamesAndContactInformation : Prop
  placeDateHourAndMinute : Prop
  verificationOfTransmissionCompleteness : Prop

def article134_transmissionSlipComplete (byBailiff : Prop) (slip : TransmissionSlipRequirements) :
    Prop :=
  slip.natureOfDocument ∧ slip.courtRecordNumber ∧ slip.senderAndAddresseeNamesAndContactInformation ∧
    slip.placeDateHourAndMinute ∧ (¬ byBailiff → slip.verificationOfTransmissionCompleteness)

def article134_technologicalProof (transmissionSlipProduced noSlip senderAffidavit : Prop) : Prop :=
  transmissionSlipProduced ∨ (noSlip ∧ senderAffidavit)

def article134_slipFiledOnlyOnPartyRequest (filedWithCourtOffice requestedByParty : Prop) : Prop :=
  filedWithCourtOffice → requestedByParty

def article135_publicNoticeAuthorized (courtOrdered bailiffUnsuccessfullyAttemptedService
    bailiffRecordedFailure : Prop) : Prop :=
  courtOrdered ∨ (bailiffUnsuccessfullyAttemptedService ∧ bailiffRecordedFailure)

inductive PublicNoticePublicationForm where
  | website (days : Nat) | hardCopyNewspaperOnce

def article136_publicationRequirements (matchesMinisterialModel likelyToReachAddressee
    publishedInFrench : Prop) : PublicNoticePublicationForm → Prop
  | .website days => matchesMinisterialModel ∧ likelyToReachAddressee ∧ publishedInFrench ∧ 60 ≤ days
  | .hardCopyNewspaperOnce => matchesMinisterialModel ∧ likelyToReachAddressee ∧ publishedInFrench

def article136_additionalPublicationPermitted (circumstancesRequire : Prop) : Prop :=
  circumstancesRequire

def article137_publicNoticeOriginatingApplicationContents
    (directsDefendantToCourtOffice statesDeliveryPeriod mentionsOrderOrBailiffRequest : Prop) : Prop :=
  directsDefendantToCourtOffice ∧ statesDeliveryPeriod ∧ mentionsOrderOrBailiffRequest

def article137_daysToTakeDelivery (otherPeriodSpecified : Option Nat) : Nat :=
  otherPeriodSpecified.getD 30

def article138_publicNoticeProof (relevantExtractFiled publicationDateStated
    publicationMethodOrPlaceStated : Prop) : Prop :=
  relevantExtractFiled ∧ publicationDateStated ∧ publicationMethodOrPlaceStated

def article138_deemedPublicNoticeDate (deadlineToTakeDelivery : Nat) : Nat :=
  deadlineToTakeDelivery

inductive PleadingForService where
  | originatingApplication | witnessSubpoena | crossApplication | declarationOfIntervention
  | boundaryDeterminationNotice | injunctionOrOrderToActOrRefrain
  | appealNoticeOrLeaveOrRevocationApplication | executionNoticeOppositionOrAnnulment
  | serviceRequiredByCodeOrOtherLaw

inductive PublicOfficialOrBodyServiceException where
  | publicCurator | civilStatusRegistrar | landRegistrar | personalAndMovableRealRightsRegistrar
  | enterpriseRegistrar | agenceDuRevenuDuQuebec

def article139_applicationToListedImpleadedRecipientEligible
    (_recipient : PublicOfficialOrBodyServiceException) (applicationImpleadsRecipient : Prop) : Prop :=
  applicationImpleadsRecipient

def article139_serviceByBailiffRequired (pleading : PleadingForService)
    (applicationNotifiedToListedImpleadedRecipient bookSixTitleTwoPleading
      opposingPartyRepresentedByLawyer : Prop) : Prop :=
  ¬ applicationNotifiedToListedImpleadedRecipient ∧ ¬ bookSixTitleTwoPleading ∧
    match pleading with
    | .crossApplication => ¬ opposingPartyRepresentedByLawyer
    | _ => True

end QuebecLaw.CivilProcedure
