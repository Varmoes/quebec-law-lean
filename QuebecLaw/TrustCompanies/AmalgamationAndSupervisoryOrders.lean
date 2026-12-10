namespace QuebecLaw.TrustCompanies.AmalgamationAndSupervisoryOrders

def amalgamationReportRequired (applicationDocumentsAndFeesReceived : Prop) : Prop :=
  applicationDocumentsAndFeesReceived

def amalgamationReportCompliant (reasonsForGrantOrDenial section171Information : Prop) :
    Prop := reasonsForGrantOrDenial ∧ section171Information

def amalgamationReportMustBeSent (reportReady authorityDeterminesSuccessorWouldLackPriorActivities :
    Prop) : Prop :=
  reportReady ∧ ¬ authorityDeterminesSuccessorWouldLackPriorActivities

def ministerMayAllowAmalgamation (advisable : Prop) : Prop := advisable

def amalgamationDecisionDocumentCompliant (sentToAuthority sentToEveryAmalgamatingCorporation :
    Prop) : Prop :=
  sentToAuthority ∧ sentToEveryAmalgamatingCorporation

def registrarFilingCompliant (permissionReceived sameArticlesAsApplication
    permissionAccompaniesArticles : Prop) : Prop :=
  permissionReceived ∧ sameArticlesAsApplication ∧ permissionAccompaniesArticles

def successorRegulatedAt (certificateIssued : Prop) (certificateInstant consideredInstant :
    Nat) : Prop := certificateIssued ∧ certificateInstant ≤ consideredInstant

def certifiedCopyToAuthorityRequired (regulatedCorporationArticlesDeposited : Prop) : Prop :=
  regulatedCorporationArticlesDeposited

def domesticCessationGate (continuedOutsideQuebec everyTrustAndDepositAuthorizationRevocationFinal :
    Prop) : Prop :=
  continuedOutsideQuebec ∨ everyTrustAndDepositAuthorizationRevocationFinal

def domesticCessationEffective (fullRevocationFinalOfSingleAuthorizationOrLastOfTwo : Prop) :
    Prop := fullRevocationFinalOfSingleAuthorizationOrLastOfTwo

def corporationRevocationApplicationAllowed (shareholdersAuthorizeRevocation
    shareholdersAuthorizeRename newNameContainsReservedExpression : Prop) : Prop :=
  shareholdersAuthorizeRevocation ∧ shareholdersAuthorizeRename ∧
    ¬ newNameContainsReservedExpression

def shareholderAuthorizationCompliant (specialResolution directorOrOfficerAuthorizedToPrepareAndSign :
    Prop) : Prop :=
  specialResolution ∧ directorOrOfficerAuthorizedToPrepareAndSign

def dissolutionInstrumentLimitedToAuthorizations (section304DissolutionInstrument stillRegulated :
    Prop) : Prop :=
  section304DissolutionInstrument ∧ stillRegulated

def ministerMayRequestDocuments (usefulForMinisterialApplicationAssessment : Prop) : Prop :=
  usefulForMinisterialApplicationAssessment

def instructionsCompliant (written specificToAddressee priorNotification
    opportunityForObservations : Prop) : Prop :=
  written ∧ specificToAddressee ∧ priorNotification ∧ opportunityForObservations

def guidelinesCompliant (generalAndImpersonal copiedToMinisterBeforeBulletinPublication
    publishedInBulletin : Prop) : Prop :=
  generalAndImpersonal ∧ copiedToMinisterBeforeBulletinPublication ∧ publishedInBulletin

inductive SupervisoryCommunication where
  | guideline | instructions

inductive CommunicationSubject where
  | possibleMeasuresToSatisfyObligations | obligationsApplicableToAddressee
  deriving DecidableEq

def communicationSubject : SupervisoryCommunication → CommunicationSubject
  | .guideline => .possibleMeasuresToSatisfyObligations
  | .instructions => .obligationsApplicableToAddressee

def complianceOrderPermitted (authorityFindsDeficientPerformance
    authorizedCompanyOrThirdPersonActingForIt : Prop) : Prop :=
  authorityFindsDeficientPerformance ∧ authorizedCompanyOrThirdPersonActingForIt

def orderPriorNoticeCompliant (writtenSection5NoticeToContravener reasonsEffectiveDateAndObservationRight
    contravenerActsForCompany notifiedCompany : Prop) (daysBeforeOrder : Nat) : Prop :=
  writtenSection5NoticeToContravener ∧ reasonsEffectiveDateAndObservationRight ∧
    (contravenerActsForCompany → notifiedCompany) ∧ 15 ≤ daysBeforeOrder

def orderFormCompliant (reasonsStated servedOnAllCoveredPersons : Prop) : Prop :=
  reasonsStated ∧ servedOnAllCoveredPersons

def orderEffectiveDate (dateServed : Nat) (laterSpecified : Option Nat) : Nat :=
  max dateServed (laterSpecified.getD dateServed)

def provisionalOrderCompliant (authorityConsidersObservationDelayDetrimental
    statesReasons servedOnAffectedPerson : Prop) (validDays : Nat) : Prop :=
  authorityConsidersObservationDelayDetrimental ∧ statesReasons ∧
    servedOnAffectedPerson ∧ validDays ≤ 15

def provisionalOrderObservationsTimely (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 6

def authorityMayAmendOrRevoke (orderIssuedByAuthorityUnderAct : Prop) : Prop :=
  orderIssuedByAuthorityUnderAct

inductive PreservationOrderKind where
  | prohibitDisposalOfPropertyInPossession | prohibitWithdrawalOfPropertyHeldByAnother

def preservationOrderApplicationAllowed (_ : PreservationOrderKind)
    (forOrDuringInvestigation authorityInformedOfContraryDissolutionOrLiquidationOrIntention :
      Prop) : Prop :=
  forOrDuringInvestigation ∨ authorityInformedOfContraryDissolutionOrLiquidationOrIntention

def preservationOrderEffective (personOrGroupNotified : Prop) : Prop :=
  personOrGroupNotified

def defaultPreservationMonths : Nat := 12

def renewalNoticeCompliant (personOrGroupNotified : Prop) (daysBeforeHearing : Nat) :
    Prop := personOrGroupNotified ∧ 15 ≤ daysBeforeHearing

def tribunalMayRenew (requestedToBeHeard establishedInitialReasonsCeased : Prop) : Prop :=
  ¬ requestedToBeHeard ∨ ¬ establishedInitialReasonsCeased

def depositBoxNoticeRequired (namedInSection260Order providedBoxOrUseToThirdPerson : Prop) :
    Prop := namedInSection260Order ∧ providedBoxOrUseToThirdPerson

def depositBoxInventoryCompliant (authorizedPerson opensWithAuthorityAgentPresent
    inventoryInTriplicate copiesToAuthorityAndAffectedParty : Prop) : Prop :=
  authorizedPerson ∧ opensWithAuthorityAgentPresent ∧ inventoryInTriplicate ∧
    copiesToAuthorityAndAffectedParty

def clearingPropertyCovered (orderExpresslyCoversClearingHouseOrTransferAgentDeposits : Prop) :
    Prop := orderExpresslyCoversClearingHouseOrTransferAgentDeposits

def afterAcquiredPropertyCovered (otherwiseWithinOrderScope receivedAfterOrderEffective :
    Prop) : Prop := otherwiseWithinOrderScope ∧ receivedAfterOrderEffective

def namedInstitutionBranchCovered (branchOrAgencySpecified : Prop) : Prop :=
  branchOrAgencySpecified

def clarificationApplicationAvailable (directlyAffected doubtsSpecificPropertyCoverage : Prop) :
    Prop := directlyAffected ∧ doubtsSpecificPropertyCoverage

def amendmentOrRevocationApplicationCompliant (directlyAffected writtenReasonsFiledWithTribunal
    servedOnAuthority : Prop) (daysBeforeHearing : Nat) : Prop :=
  directlyAffected ∧ writtenReasonsFiledWithTribunal ∧ servedOnAuthority ∧ 15 ≤ daysBeforeHearing

def registerPublicationAvailable (registerPublishesOrCanPublishRightsInAffectedProperty
    registerOutsideQuebec foreignLawAllowsPublication : Prop) : Prop :=
  (¬ registerOutsideQuebec ∧ registerPublishesOrCanPublishRightsInAffectedProperty) ∨
    (registerOutsideQuebec ∧ foreignLawAllowsPublication)

def inspectionCostsOrderAvailable (namedInOrder inspectionOrInquiryEstablishedRelevantNoncompliance
    tariffsApplied : Prop) : Prop :=
  namedInOrder ∧ inspectionOrInquiryEstablishedRelevantNoncompliance ∧ tariffsApplied

def officerProhibitionAvailable (civilCode329Ground sanctionUnderAct : Prop)
    (years : Nat) : Prop :=
  (civilCode329Ground ∨ sanctionUnderAct) ∧ years ≤ 5

def tribunalMayLiftOfficerProhibition (personRequests tribunalConditionsMet : Prop) :
    Prop := personRequests ∧ tribunalConditionsMet

end QuebecLaw.TrustCompanies.AmalgamationAndSupervisoryOrders
