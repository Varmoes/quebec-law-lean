namespace QuebecLaw.CivilProcedure

def article465_mayApplyToRevokeOrCorrectLetters
    (interestedPerson opposedIssuance raisesPreviouslyUnavailableGrounds : Prop) : Prop :=
  interestedPerson ∧ (¬ opposedIssuance ∨ raisesPreviouslyUnavailableGrounds)

def article466_mayIssueCertifiedCopy
    (requestedByInterestedPerson lettersContested applicationDisposedOf : Prop) : Prop :=
  requestedByInterestedPerson ∧ (lettersContested → applicationDisposedOf)

def article466_clerkIssuesReplacementLetters
    (correctedByJudgment clerkIssuedNewLettersReplacingOriginal : Prop) : Prop :=
  correctedByJudgment → clerkIssuedNewLettersReplacingOriginal

inductive RegistrationApplicationMeasure where
  | registration | correction | reduction | cancellation

inductive RegisteredRightsStatementBasis where
  | property | natureOfUniversality | grantorName

def article467_registrationSupportingStatementRequirements (_measure : RegistrationApplicationMeasure)
    (_basis : RegisteredRightsStatementBasis) (appropriateRegisteredRightsStated
      certifiedByRegistrar : Prop) : Prop :=
  appropriateRegisteredRightsStated ∧ certifiedByRegistrar

def article468_prescriptionApplicationEvidence
    (recentLandRightsStatementCertified immovableUnimmatriculatedOrPartOfLot cadastralCopyOrExtract
      surveyorPreparedTechnicalDescriptionAndPlan constructionPresent locationCertificateAttached :
      Prop) : Prop :=
  recentLandRightsStatementCertified ∧
    (immovableUnimmatriculatedOrPartOfLot → surveyorPreparedTechnicalDescriptionAndPlan) ∧
    (¬ immovableUnimmatriculatedOrPartOfLot → cadastralCopyOrExtract) ∧
    (constructionPresent → locationCertificateAttached)

def article468_courtMayOrderBoundaryDetermination
    (courtDeterminesOwnership planAccuracyContestedByAdjoiningOwners : Prop) : Prop :=
  courtDeterminesOwnership ∧ planAccuracyContestedByAdjoiningOwners

def article469_formalNoticeRequirements (requestAndReasonsGiven refersToDisturbanceDamageOrClaims
    immovablesDescribed proposedSurveyorNameAndContactGiven : Prop) : Prop :=
  requestAndReasonsGiven ∧ ¬ refersToDisturbanceDamageOrClaims ∧ immovablesDescribed ∧
    proposedSurveyorNameAndContactGiven

def article469_agreementDocumentationRequired (ownersAgreeAfterNoticeOnBoundaryAndSurveyor
    writtenReasonsDescriptionAndSurveyorIdentification : Prop) : Prop :=
  ownersAgreeAfterNoticeOnBoundaryAndSurveyor → writtenReasonsDescriptionAndSurveyorIdentification

def article469_noticeGiverMayApplyToCourt (noticeGiven noAgreement : Prop) : Prop :=
  noticeGiven ∧ noAgreement

def article470_reportRequirements (surveyorChosenByOwnersOrCourt underProfessionalOathAsExpert
    accountsForNecessaryOperations includesPlan statesOwnersContentions
    statesMostAccurateBoundaryInSurveyorsView : Prop) : Prop :=
  surveyorChosenByOwnersOrCourt ∧ underProfessionalOathAsExpert ∧
    accountsForNecessaryOperations ∧ includesPlan ∧ statesOwnersContentions ∧
    statesMostAccurateBoundaryInSurveyorsView

def article470_reportDeliveryRequirements (courtAppointed filedBeforeNotification
    copyNotifiedToOwners consequencesExplained : Prop) : Prop :=
  (courtAppointed → filedBeforeNotification) ∧ copyNotifiedToOwners ∧ consequencesExplained

def article470_equalExpertFeeShare (countOfOwners ownerShare totalFee : Nat) : Prop :=
  0 < countOfOwners ∧ countOfOwners * ownerShare = totalFee

def article471_acceptanceProcedure (ownersAccept signedWritingBeforeSurveyor
    requestedMarkersMinutesAndRegistration : Prop) : Prop :=
  ownersAccept → signedWritingBeforeSurveyor ∧ requestedMarkersMinutesAndRegistration

def article471_agreedBoundaryDeclaratoryBetweenParties : Prop := True

def article472_refusingOwnerMayApply (refusedReport withinOneMonthAfterNotification : Prop) : Prop :=
  refusedReport ∧ withinOneMonthAfterNotification

def article472_otherOwnerMaySeekHomologation
    (noApplicationWithinStrictMonth reportNotAccepted : Prop) : Prop :=
  noApplicationWithinStrictMonth ∧ reportNotAccepted

def article472_courtBoundaryOrders (courtRulesOrHomologates surveyedMarkersBeforeWitnessesOrdered
    preparationOfMinutesOrdered registrationOfMinutesAndJudgmentOrdered : Prop) : Prop :=
  courtRulesOrHomologates →
    surveyedMarkersBeforeWitnessesOrdered ∧ preparationOfMinutesOrdered ∧
      registrationOfMinutesAndJudgmentOrdered

def article472_judgmentDeclaratoryAgainstAll : Prop := True

def article472_executionProvedByRegistration (boundaryMarkingMinutesRegistered : Prop) : Prop :=
  boundaryMarkingMinutesRegistered

def article473_transfereeMayBeCompelledToContinue
    (transferredRightsInImmovableSubjectToBoundary duringProceeding : Prop) : Prop :=
  transferredRightsInImmovableSubjectToBoundary ∧ duringProceeding

def article474_mayOrderNonAdjoiningOwnersIntervention (couldAffectNonAdjoiningImmovable : Prop) :
    Prop :=
  couldAffectNonAdjoiningImmovable

def article474_surveyorMayRequestIntervention (appointedByParties couldAffectNonAdjoiningImmovable :
    Prop) : Prop :=
  appointedByParties ∧ couldAffectNonAdjoiningImmovable

def article475_boundaryMarkingAndMinutesCostShare (ownerBoundaryLength totalBoundaryLength
    ownerCostShare totalCosts : Nat) : Prop :=
  0 < totalBoundaryLength ∧ ownerCostShare * totalBoundaryLength = totalCosts * ownerBoundaryLength

inductive UndividedPartitionOrder where
  | partitionInKind | sale

def article476_partitionOrderGround (partitionApplicationGranted : Prop)
    (_order : UndividedPartitionOrder) : Prop :=
  partitionApplicationGranted

inductive PartitionExpertTask where
  | valuation | divideAndDistributeLots | sellAsCourtDetermines

def article476_partitionExpertMayBeAppointed (partitionApplicationGranted convenientDivisionAndDistribution :
    Prop) : PartitionExpertTask → Prop
  | .divideAndDistributeLots => partitionApplicationGranted ∧ convenientDivisionAndDistribution
  | .valuation | .sellAsCourtDetermines => partitionApplicationGranted

def article476_partitionExpertReportDuties (operationsCompleted preparedReport filedWithClerk
    copyDeliveredToCoOwners soughtHomologation : Prop) : Prop :=
  operationsCompleted → preparedReport ∧ filedWithClerk ∧ copyDeliveredToCoOwners ∧ soughtHomologation

def article476_mayContestHomologation (interestedPerson : Prop) : Prop := interestedPerson

def article476_drawingLotsProcedure (orderedOnHomologation designatedPersonConductedDrawing
    drawingMinutesFiled : Prop) : Prop :=
  orderedOnHomologation → designatedPersonConductedDrawing ∧ drawingMinutesFiled

def article477_dividedCoOwnershipApplicationNotification (syndicateNotified allCoOwnersInformedOfSubject :
    Prop) (daysAfterSyndicateNotification : Nat) : Prop :=
  syndicateNotified ∧ allCoOwnersInformedOfSubject ∧ daysAfterSyndicateNotification ≤ 5

def article478_privateAuthorityForOpeningLeasedBox (lesseeDeceased lesseeAuthorized
    liquidatorExists liquidatorAuthorized successorsAuthorized : Prop) : Prop :=
  (¬ lesseeDeceased ∧ lesseeAuthorized) ∨
    (lesseeDeceased ∧ ((liquidatorExists ∧ liquidatorAuthorized) ∨
      (¬ liquidatorExists ∧ successorsAuthorized)))

def article478_courtAuthorizationGround (potentialRightHoldersAllNotified
    adequateEffortsMadeToNotifyThem : Prop) : Prop :=
  potentialRightHoldersAllNotified ∨ adequateEffortsMadeToNotifyThem

def article478_courtConditionsRequirement (courtSetOpeningConditions conditionsMet : Prop) : Prop :=
  courtSetOpeningConditions → conditionsMet

def article478_minutesRequirements (lesseeDeceased notaryDrewMinutes bailiffDrewMinutes
    namesContentsAndRemovedPropertyRecorded : Prop) : Prop :=
  namesContentsAndRemovedPropertyRecorded ∧ (notaryDrewMinutes ∨ (¬ lesseeDeceased ∧ bailiffDrewMinutes))

def article479_advancePaymentRequirement (paidLessorBeforeOpening : Prop)
    (amountPaid openingAndRestorationCost : Nat) : Prop :=
  paidLessorBeforeOpening ∧ openingAndRestorationCost ≤ amountPaid

end QuebecLaw.CivilProcedure
