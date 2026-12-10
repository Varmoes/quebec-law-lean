namespace QuebecLaw.RemuneratedPassengerTransport.Provisions271To323

/-- Section 287. The amount is expressed in cents. -/
def tripDuesCents : Nat := 90

/-- Section 287. Ninety cents per covered trip and four exceptions, with collection timing supplied independently. -/
def tripDuesPayable
    (isTrip withinCollectionPeriod section148Contract section149Agreement section166ExemptService section150Carpool : Prop) : Prop :=
  isTrip ∧ withinCollectionPeriod ∧ ¬ (section148Contract ∨ section149Agreement ∨ section166ExemptService ∨ section150Carpool)

/-- Section 288. Covered taxi businesses and intermediaries have collection and reporting duties, including a nil-trip report. -/
def collectionAndReportingDuty
    (taxiBusinessRequiredToRegister personUnderSection288_1 : Prop) : Prop :=
  taxiBusinessRequiredToRegister ∨ personUnderSection288_1

/-- Section 288.1. Collection intermediary qualification. -/
def isCoveredCollectionIntermediary
    (operatorOrItsServiceSupplier electronicFareCollectionOnBehalf section37Agreement : Prop) : Prop :=
  operatorOrItsServiceSupplier ∧ electronicFareCollectionOnBehalf ∧ section37Agreement

/-- Section 288.2. Minister registers an existing covered QST registrant for dues. -/
def ministerRegistersExistingRegistrant
    (collectsUnderSection288 registeredUnderSpecifiedQSTDivision : Prop) : Prop :=
  collectsUnderSection288 ∧ registeredUnderSpecifiedQSTDivision

/-- Section 288.3. Qualifying unregistered service supplier must register. -/
def unregisteredServiceSupplierMustRegister
    (serviceSupplierUnderSection288_1 registeredUnderSpecifiedQSTDivision : Prop) : Prop :=
  serviceSupplierUnderSection288_1 ∧ ¬ registeredUnderSpecifiedQSTDivision

/-- Section 288.4. Conditions for written notice of intended registration. -/
def ministerMaySendRegistrationNotice
    (supplierNotRegistered hasReasonToBelieveRegistrationRequiredAndApplicationMissing : Prop) : Prop :=
  supplierNotRegistered ∧ hasReasonToBelieveRegistrationRequiredAndApplicationMissing

/-- Section 288.5. Supplier’s permitted responses to notice. -/
def supplierRespondsToNotice
    (receivedIntentionNotice appliedForRegistration establishedExemptionToMinister : Prop) : Prop :=
  receivedIntentionNotice ∧ (appliedForRegistration ∨ establishedExemptionToMinister)

/-- Section 288.6. Minister registration power after the 30-day notice interval. -/
def ministerMayRegisterAfterNotice
    (noticeSent appliedForRegistration ministerSatisfiedRegistrationNotRequired : Prop) (elapsedDays : Nat) : Prop :=
  noticeSent ∧ 30 < elapsedDays ∧ ¬ appliedForRegistration ∧ ¬ ministerSatisfiedRegistrationNotRequired

/-- Section 288.7. Cancellation is permitted if registration is unnecessary. -/
def ministerMayCancelRegistration
    (ministerSatisfiedRegistrationNotRequired : Prop) : Prop :=
  ministerSatisfiedRegistrationNotRequired

/-- Section 288.8. Notification where intermediary no longer collects the whole fare. -/
def taxiOperatorMustInformMinister
    (taxiBusiness fareNoLongerCollectedEntirelyOnItsBehalfByIntermediary : Prop) : Prop :=
  taxiBusiness ∧ fareNoLongerCollectedEntirelyOnItsBehalfByIntermediary

/-- Section 288.9. Earlier effect after publication is bounded by October 1, 2021. -/
def retroactiveDuesRegulationPermitted
    (published specifiesEarlierEffect : Prop) (effectDate publicationDate : Nat) : Prop :=
  published ∧ specifiesEarlierEffect ∧ 20211001 ≤ effectDate ∧ effectDate < publicationDate

/-- Section 288.10. Covered provisions constitute fiscal law and the dues are deemed duties. -/
def fiscalLawClassificationApplies
    (provisionIsSection287FirstParagraphOrSection288Through288_9 : Prop) : Prop :=
  provisionIsSection287FirstParagraphOrSection288Through288_9

/-- Section 289. Publication of the specified recovery notice ends collection. -/
def collectionCeasesOnQualifyingNotice
    (ministerialNoticePublishedInGazette certifiesStatutoryNetRecovery : Prop) : Prop :=
  ministerialNoticePublishedInGazette ∧ certifiesStatutoryNetRecovery

/-- Section 290. Temporary readings of ss. 134 and 137 depend on the notice window. -/
def temporaryDuesReadingsApply
    (section289NoticeAlreadyPublished : Prop) (date : Nat) : Prop :=
  20201010 ≤ date ∧ ¬ section289NoticeAlreadyPublished

/-- Section 291. The program-appropriation branch lasts from October 10, 2019 until exhaustion. -/
def fundingBridgeApplies
    (beforeAllocatedSumsExhausted : Prop) (date : Nat) : Prop :=
  20191010 ≤ date ∧ beforeAllocatedSumsExhausted

/-- Section 292. Deemed driver authorization commencing October 10, 2020. -/
def formerTaxiDriverDeemedAuthorized
    (heldDriverPermitOnOct9_2020 : Prop) (date : Nat) : Prop :=
  heldDriverPermitOnOct9_2020 ∧ 20201010 ≤ date

/-- Section 293. Deemed vehicle authorization commencing October 10, 2020. -/
def formerTaxiVehicleDeemedAuthorized
    (vehicleAttachedToPermitOnOct9_2020 : Prop) (date : Nat) : Prop :=
  vehicleAttachedToPermitOnOct9_2020 ∧ 20201010 ≤ date

/-- Section 294. Temporary S-6.01, s. 19 reading discards the issue-date phrase. -/
def temporaryTaxiReadingApplies
    (section255AlreadyInForce : Prop) (date : Nat) : Prop :=
  20191010 ≤ date ∧ ¬ section255AlreadyInForce

/-- Section 295. Statutory attachment of existing permit hypothec to compensation rights. -/
def taxiPermitHypothecAttachesToProgramRight
    (encumberedTaxiOwnerPermitOnOct9_2019 rightToQualifyingProgramPayment : Prop) : Prop :=
  encumberedTaxiOwnerPermitOnOct9_2019 ∧ rightToQualifyingProgramPayment

/-- Section 296. Commission and Société may agree on transition information and document sharing. -/
def commissionAndSocieteMayShareInformationByAgreement
    (forTransitionalMeasuresWithinPassengerTransportRoles : Prop) : Prop :=
  forTransitionalMeasuresWithinPassengerTransportRoles

/-- Section 297. Continuation of qualifying pilot projects before the statutory deadline. -/
def specifiedPilotContinues
    (pilotListedInSection297 terminatedEarlierByMinister : Prop) (date : Nat) : Prop :=
  pilotListedInSection297 ∧ ¬ terminatedEarlierByMinister ∧ date < 20201010

/-- Section 298. Written conversion notice to Minister and Commission by August 11, 2020. -/
def conversionNoticeTimely
    (qualifyingIntermediaryElectsConversion writtenNoticeWithComplianceMeasuresToBothRecipients : Prop) (date : Nat) : Prop :=
  qualifyingIntermediaryElectsConversion ∧ writtenNoticeWithComplianceMeasuresToBothRecipients ∧ date ≤ 20200811

/-- Section 299. Statutory conversion to authorized system beginning October 10, 2020. -/
def notifiedServiceBecomesAuthorizedSystem
    (noticeUnderSection298FirstParagraph : Prop) (date : Nat) : Prop :=
  noticeUnderSection298FirstParagraph ∧ 20201010 ≤ date

/-- Section 300. Preserves old Commission tariffs until replacement or repeal. -/
def priorTaxiRatesRemainInForce
    (commissionRatePredatesOct10_2020 replacedOrRepealedBySection95Rate : Prop) : Prop :=
  commissionRatePredatesOct10_2020 ∧ ¬ replacedOrRepealedBySection95Rate

/-- Section 301. Legacy permits are included for specified authorization references. -/
def legacyPermitIncludedInAuthorizationReading
    (coveredReference qualifyingLegacyTaxiPermit : Prop) : Prop :=
  coveredReference ∧ qualifyingLegacyTaxiPermit

/-- Section 302. Date scope of temporary wording substitutions, with the statutory end date treated separately. -/
def temporaryReadingPeriod
    (date : Nat) : Prop :=
  20191010 ≤ date ∧ date < 20201010

/-- Section 303. Reduced publication with a twenty-day floor for a first necessary regulation. -/
def firstRegulationShortPublicationAllowed
    (firstNecessaryRegulation : Prop) (days : Nat) : Prop :=
  firstNecessaryRegulation ∧ 20 ≤ days

/-- Section 304. Deadline for procedural amendment under T-12, s. 48. -/
def commissionProceduralRuleDeadline
    (commissionMakesSection48Amendment : Prop) (date : Nat) : Prop :=
  commissionMakesSection48Amendment ∧ date ≤ 20201010

/-- Section 305. Collective agreement cannot restrict designated special or shared taxi contracting. -/
def collectiveAgreementRestrictionIneffective
    (publicTransportBodyCollectiveAgreement restrictsQualifyingTaxiContract : Prop) : Prop :=
  publicTransportBodyCollectiveAgreement ∧ restrictsQualifyingTaxiContract

/-- Section 307. Allocation of the listed sections to the revenue portfolio and residual transport responsibility. -/
def revenuePortfolioAdministrates
    (section287FirstParagraphOrSection288Through288_10 : Prop) : Prop :=
  section287FirstParagraphOrSection288Through288_10

/-- Section 308. Temporary exemption with October 10, 2024 cutoff or earlier territorial end date. -/
def temporaryDutyExemptionApplies
    (qualifyingActorAndListedDuty exemptionExceptionApplies : Prop) (date : Nat) (earlierEndDate : Option Nat) : Prop :=
  qualifyingActorAndListedDuty ∧ ¬ exemptionExceptionApplies ∧ date < min 20241010 (earlierEndDate.getD 20241010)

/-- Section 309. Retroactive effect from June 12, 2018 for ss. 270–271. -/
def specifiedAmendmentsHaveEffect
    (sectionNumber date : Nat) : Prop :=
  (sectionNumber = 270 ∨ sectionNumber = 271) ∧ 20180612 ≤ date

end QuebecLaw.RemuneratedPassengerTransport.Provisions271To323
