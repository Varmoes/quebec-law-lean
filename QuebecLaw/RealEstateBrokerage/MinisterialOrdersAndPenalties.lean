namespace QuebecLaw.RealEstateBrokerage.MinisterialOrdersAndPenalties

def provisionalOrderAvailable (ministerConsidersObservationDelayUnderminesPublicInterest : Prop)
    (validDays : Nat) : Prop :=
  ministerConsidersObservationDelayUnderminesPublicInterest ∧ validDays ≤ 15

def provisionalOrderEffective (reasonsGiven served : Prop) : Prop := reasonsGiven ∧ served

def provisionalOrderObservationsTimely (daysAfterReceipt : Nat) : Prop := daysAfterReceipt ≤ 6

def ministerMayRevoke (orderUnderChapter : Prop) : Prop := orderUnderChapter

def ministerialInjunctionApplicationAvailable (matterRelatesToAct : Prop) : Prop :=
  matterRelatesToAct

def ministerMustGiveInjunctionSecurity : Bool := false

def substitutionOfPowersAvailable (failureOfResponsibility inadequatePublicProtectionOrNoncompliance
    organizationNotified opportunityForObservations : Prop) : Prop :=
  (failureOfResponsibility ∨ inadequatePublicProtectionOrNoncompliance) ∧
    organizationNotified ∧ opportunityForObservations

def substitutionAppealTimely (daysFromDecision : Nat) : Prop := daysFromDecision ≤ 30

inductive AdministrativeGround where
  | omittedRequiredInformationWithinDeadline | missingWrittenImmovableContract
  | duplicateImmovableContractNotGiven

def statutoryPenaltyAvailable (licenceHolder : Prop) (proved : AdministrativeGround → Prop) :
    Prop := licenceHolder ∧ ∃ ground, proved ground

def statutoryPenaltyDollars (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

def continuingFailureCount (days : Nat) : Option Nat :=
  if 1 < days then some days else none

def regulatoryPenaltyWithinCap (designatedUnderActRegulation : Prop) (naturalPerson : Bool)
    (dollars : Nat) : Prop :=
  designatedUnderActRegulation ∧ dollars ≤ statutoryPenaltyDollars naturalPerson

def noncomplianceNoticeCompliant (notifiedLicenceHolder urgesImmediateRemedy
    mentionsPenaltyPossibility : Prop) : Prop :=
  notifiedLicenceHolder ∧ urgesImmediateRemedy ∧ mentionsPenaltyPossibility

def administrativePenaltyPrescriptionOpen (withinTwoYearsFromFailure : Prop) : Prop :=
  withinTwoYearsFromFailure

def duplicatePenaltyBar (statementOfOffenceAlreadyServed sameFacts sameDay sameActProvision :
    Prop) : Prop :=
  statementOfOffenceAlreadyServed ∧ sameFacts ∧ sameDay ∧ sameActProvision

structure ClaimNoticeFields where
  amount : Prop
  reasons : Prop
  interestStartIfApplicable : Prop
  reviewRightAndDeadline : Prop
  tribunalContestRightAndDeadline : Prop
  recoveryProcedure : Prop
  licenceConsequencesOfNonpayment : Prop
  possiblePenalProceedingsIfApplicable : Prop

def claimNoticeCompliant (f : ClaimNoticeFields) : Prop :=
  f.amount ∧ f.reasons ∧ f.interestStartIfApplicable ∧ f.reviewRightAndDeadline ∧
    f.tribunalContestRightAndDeadline ∧ f.recoveryProcedure ∧ f.licenceConsequencesOfNonpayment ∧
    f.possiblePenalProceedingsIfApplicable

def defaultClaimInterestAccrues (unlessOtherwiseProvided : Prop) (daysAfterNotification : Nat) :
    Prop := unlessOtherwiseProvided ∧ 31 ≤ daysAfterNotification

def reviewApplicationTimely (writtenApplicationToOrganization : Prop) (daysAfterNotification :
    Nat) : Prop := writtenApplicationToOrganization ∧ daysAfterNotification ≤ 30

def reviewerProperlyDesignated (organizationDesignates differentAdministrativeAuthority :
    Prop) : Prop := organizationDesignates ∧ differentAdministrativeAuthority

def reviewProcedureCompliant (prompt opportunitiesForObservationsAndDocuments
    decisionOnRecordOrAlternativeDeemedNecessary : Prop) : Prop :=
  prompt ∧ opportunitiesForObservationsAndDocuments ∧ decisionOnRecordOrAlternativeDeemedNecessary

def reviewDecisionCompliant (clearConciseWritten reasons notified tribunalRightAndTimeLimit :
    Prop) : Prop := clearConciseWritten ∧ reasons ∧ notified ∧ tribunalRightAndTimeLimit

def reviewDecisionDeadlineReached (daysSinceReviewReceived : Nat)
    (applicableSubmissionWindowExpired : Option Bool) : Prop :=
  match applicableSubmissionWindowExpired with
  | none => 30 < daysSinceReviewReceived
  | some expired => expired = true

def lateReviewInterestSuspended (applicableDecisionPeriodExpired reviewDecisionRendered :
    Prop) : Prop :=
  applicableDecisionPeriodExpired ∧ ¬ reviewDecisionRendered

def tribunalContestTimely (licenceHolderAffected reviewConfirmsPenalty : Prop)
    (daysAfterReviewDecisionNotification : Nat) : Prop :=
  licenceHolderAffected ∧ reviewConfirmsPenalty ∧ daysAfterReviewDecisionNotification ≤ 60

inductive TribunalOutcome where
  | confirm | quash

def officerSolidarilyLiable (agencyDefault directorOrOfficer establishedDueCareAndDiligence :
    Prop) : Prop :=
  agencyDefault ∧ directorOrOfficer ∧ ¬ establishedDueCareAndDiligence

def hypothecSecuresPenalty (licenceHolderOwes orDirectorOrOfficerSolidarilyLiable
    debtorOwnsMovableOrImmovable : Prop) : Prop :=
  (licenceHolderOwes ∨ orDirectorOrOfficerSolidarilyLiable) ∧ debtorOwnsMovableOrImmovable

def agreementAvailable (debtorAndOrganizationAgree penaltyOwing : Prop) : Prop :=
  debtorAndOrganizationAgree ∧ penaltyOwing

def agreementOrPaymentAcknowledgesOtherPenaltyFacts : Bool := false

inductive RecoveryStage where
  | reviewPeriodExpired | tribunalContestPeriodExpired | finalConfirmation
  | organizationConsidersEvasionAttempt

def recoveryCertificateAvailable (stage : RecoveryStage) (notFullyPaidOrAgreementBreached :
    Prop) (daysAfterFinalConfirmation : Nat) : Prop :=
  notFullyPaidOrAgreementBreached ∧
    match stage with
    | .finalConfirmation => 30 ≤ daysAfterFinalConfirmation
    | _ => True

def recoveryCertificateContentsCompliant (debtorNameAddress debtAmount : Prop) : Prop :=
  debtorNameAddress ∧ debtAmount

def decisionEnforceableAsFinalJudgment (certificateFiledAtCompetentCourt
    finalDecisionCopyStatesDebtAmount : Prop) : Prop :=
  certificateFiledAtCompetentCourt ∧ finalDecisionCopyStatesDebtAmount

def recoveryChargeRequired (ministerialRegulationCaseAndConditions : Prop) : Prop :=
  ministerialRegulationCaseAndConditions

structure RegisterFields where
  impositionDate : Prop
  failureDateNatureAndProvisions : Prop
  agencyNameAndAddressIfApplicable : Prop
  individualMunicipalityAndEnterpriseIfApplicable : Prop
  penaltyAmount : Prop
  administrativeReviewRecords : Prop
  tribunalProceedingsIfKnown : Prop
  furtherCourtProceedingsIfKnown : Prop
  otherPublicInterestInformation : Prop

def penaltyRegisterCompliant (f : RegisterFields) : Prop :=
  f.impositionDate ∧ f.failureDateNatureAndProvisions ∧ f.agencyNameAndAddressIfApplicable ∧
    f.individualMunicipalityAndEnterpriseIfApplicable ∧ f.penaltyAmount ∧ f.administrativeReviewRecords ∧
    f.tribunalProceedingsIfKnown ∧ f.furtherCourtProceedingsIfKnown ∧ f.otherPublicInterestInformation

def registerInformationPublic (impositionDecisionFinal : Prop) : Prop := impositionDecisionFinal

structure FineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq

def generalOffence (contravenesAct specialProvisionGoverns : Prop) : Prop :=
  contravenesAct ∧ ¬ specialProvisionGoverns

def generalFine (naturalPerson : Bool) : FineRange :=
  if naturalPerson then ⟨2500, 62500⟩ else ⟨3500, 125000⟩

def brokerageOffence (contravenesSection2_1 unlicensedCoveredConduct
    statutoryExceptionOrSpecialAuthorization : Prop) : Prop :=
  contravenesSection2_1 ∨ (unlicensedCoveredConduct ∧ ¬ statutoryExceptionOrSpecialAuthorization)

def brokerageFine (naturalPerson : Bool) : FineRange :=
  if naturalPerson then ⟨3000, 150000⟩ else ⟨5000, 200000⟩

def remunerationPresumed (prosecutionProvedIntermediaryWasPartyToBrokerageContract :
    Prop) : Prop := prosecutionProvedIntermediaryWasPartyToBrokerageContract

def regulatoryOffenceFinePermitted (governmentDesignatesContravention : Prop)
    (naturalPerson : Bool) (range : FineRange) : Prop :=
  governmentDesignatesContravention ∧ range.minimum ≤ range.maximum ∧
    range.maximum ≤ (brokerageFine naturalPerson).maximum

def participantLiableToPrincipalPenalties (coveredPrincipalRepresentative
    knowinglyAuthorizedEncouragedAdvisedOrAllowed : Prop) : Prop :=
  coveredPrincipalRepresentative ∧ knowinglyAuthorizedEncouragedAdvisedOrAllowed

def repeatFine (range : FineRange) : FineRange := ⟨2 * range.minimum, 2 * range.maximum⟩

def sentencingFactorsConsidered (injuryConsidered benefitsConsidered : Prop) : Prop :=
  injuryConsidered ∧ benefitsConsidered

def organizationMayProsecute (offenceUnderAct : Prop) : Prop := offenceUnderAct

def fineBelongsToOrganization (organizationConductedProsecution : Prop) : Prop :=
  organizationConductedProsecution

def penalPrescriptionOpen (withinThreeYearsFromInvestigationOpening
    noMoreThanFiveYearsSinceOffence : Prop) : Prop :=
  withinThreeYearsFromInvestigationOpening ∧ noMoreThanFiveYearsSinceOffence

def openingCertificateConclusive (secretaryCertifiesDate contraryEvidence : Prop) : Prop :=
  secretaryCertifiesDate ∧ ¬ contraryEvidence

def interlocutoryInjunctionAvailable (continuesOrRepeatsDuringProceeding attorneyGeneralApplies
    authorizedOrganizationApplies : Prop) : Prop :=
  continuesOrRepeatsDuringProceeding ∧ (attorneyGeneralApplies ∨ authorizedOrganizationApplies)

def mandatoryFormRequired (contractOrActDesignatedByMinister : Prop) : Prop :=
  contractOrActDesignatedByMinister

def formEffectiveDate (gazettePublication : Nat) (ministerLaterDate : Option Nat) : Nat :=
  max gazettePublication (ministerLaterDate.getD gazettePublication)

def formAdoptionCompliant (preparedByOrganization approvedByMinister
    postedOnEffectiveDate madeAvailableToLicensees : Prop) : Prop :=
  preparedByOrganization ∧ approvedByMinister ∧ postedOnEffectiveDate ∧ madeAvailableToLicensees

def ministerMayPrepareForm (organizationMissesMinisterialDeadline : Prop) : Prop :=
  organizationMissesMinisterialDeadline

def governmentApprovalSubmissionRequired (organizationRegulation internalBylaw : Prop) :
    Prop := organizationRegulation ∧ ¬ internalBylaw

end QuebecLaw.RealEstateBrokerage.MinisterialOrdersAndPenalties
