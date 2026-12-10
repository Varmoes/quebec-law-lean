namespace QuebecLaw.StateDomainLands.Provisions027To052

-- Sections 19–25.2
def stateDomainDeclarationPublicationGate (ministerHasAuthority civilCodeConditionsMet : Prop) :
    Prop :=
  ministerHasAuthority ∧ civilCodeConditionsMet

def stateDomainDeclarationRegistrationFree (presentedAtLandRegistry : Prop) : Prop :=
  presentedAtLandRegistry

def subsequentCadastralOperationNoticeComplies (advanceDays : Nat)
    (declarationRegistered everyListedRecipientNotified registeredMail correctAddresses : Prop) :
    Prop :=
  declarationRegistered ∧ 30 ≤ advanceDays ∧ everyListedRecipientNotified ∧ registeredMail ∧
    correctAddresses

def stateLandUsePlanComplies (departmentsCooperated policyDirectionsSet applicationZonesAndPurposes
    otherActsUsesIntegrated : Prop) : Prop :=
  departmentsCooperated ∧ policyDirectionsSet ∧ applicationZonesAndPurposes ∧ otherActsUsesIntegrated

def initialLandUsePlanApprovalComplies (section251Exception governmentApproved : Prop) : Prop :=
  section251Exception ∨ governmentApproved

def coveredPlanningPlanSubmissionGate (proposedPlanTransmitted relevantAmendmentApplication
    ninetyDaysAfterPlanningPlanAdoption amendedPlanningPlanInForce
    municipalityDidNotFollowUp ninetyDaysAfterApplicationTransmitted : Prop) : Prop :=
  proposedPlanTransmitted ∧
    (relevantAmendmentApplication →
      amendedPlanningPlanInForce ∨ (municipalityDidNotFollowUp ∧ ninetyDaysAfterApplicationTransmitted)) ∧
    (¬ relevantAmendmentApplication → ninetyDaysAfterPlanningPlanAdoption)

def regionalTerritoryPlanSubmissionGate (requiredOpinionTransmittalsPerformed
    intentToRespondNotified ninetyDayPeriodExpired oneHundredEightyDayPeriodExpired
    writtenApproval : Prop) : Prop :=
  requiredOpinionTransmittalsPerformed ∧
    (intentToRespondNotified → oneHundredEightyDayPeriodExpired ∨ writtenApproval) ∧
    (¬ intentToRespondNotified → ninetyDayPeriodExpired)

def landUseAmendmentComplies (relevantMinistersCollaborated section251Exception
    governmentApproved : Prop) : Prop :=
  relevantMinistersCollaborated ∧ (section251Exception ∨ governmentApproved)

def proposedAmendmentSubmissionGate (allRequiredCouncilsOrBodiesNotified
    oneHundredTwentyDayPeriodExpired allRequiredApprovalsReceived : Prop) : Prop :=
  allRequiredCouncilsOrBodiesNotified ∧
    (oneHundredTwentyDayPeriodExpired ∨ allRequiredApprovalsReceived)

def approvalAndConsultationException (ministerIntegratesStateLandUseEstablishedUnderOtherAct :
    Prop) : Prop :=
  ministerIntegratesStateLandUseEstablishedUnderOtherAct

def planInformationRequestWithinScope (ministerConsidersNecessaryForPreparationOrAmendment
    listedRecipient : Prop) : Prop :=
  ministerConsidersNecessaryForPreparationOrAmendment ∧ listedRecipient

-- Sections 26–29
def stateDomainRegisterComplies (publicRegisterEstablishedAndUpdated primaryFieldsIncluded
    supplementalDataAvailable supplementalDataIncluded : Prop) : Prop :=
  publicRegisterEstablishedAndUpdated ∧ primaryFieldsIncluded ∧
    (supplementalDataAvailable → supplementalDataIncluded)

def stateDomainImmediateRegistrationDue (listedActor coveredDeed section28Case : Prop) : Prop :=
  listedActor ∧ coveredDeed ∧ ¬ section28Case

def stateDomainRegistryInformationTransferDue (publishedStateAcquisitionOrAlienation
    otherStateDeedOnJointList : Prop) : Prop :=
  publishedStateAcquisitionOrAlienation ∨ otherStateDeedOnJointList

def stateDomainRegisterFeeOrderWithinScope (setsFeeForListedRegistryService : Prop) : Prop :=
  setsFeeForListedRegistryService

-- Sections 34–40
def statePropertySaleOrGrantGate (stateDomain ministerHasAuthority compliesWithRegulations : Prop) :
    Prop :=
  stateDomain ∧ ministerHasAuthority ∧ compliesWithRegulations

def miningLandSurfaceSaleGate (miningActRightGranted coveredLeaseOrConcession thirdPerson
    surfaceRightsRequiredForMiningByHolder : Prop) : Prop :=
  miningActRightGranted ∧
    (coveredLeaseOrConcession → thirdPerson → ¬ surfaceRightsRequiredForMiningByHolder)

def restrictiveClauseAmendmentPower (restrictiveClause purchaserOrSuccessorRequested : Prop) :
    Prop :=
  restrictiveClause ∧ purchaserOrSuccessorRequested

def saleRestrictionExpiresByTime (yearsAfterSale : Nat)
    (saleBeforeNovember292024 clausePreviouslyWaivedByMinister : Prop) : Prop :=
  30 ≤ yearsAfterSale ∧ ¬ (saleBeforeNovember292024 ∧ clausePreviouslyWaivedByMinister)

def stateLandSaleFormComplies (lettersPatent notarialDeedEnMinute : Prop) : Prop :=
  lettersPatent ∨ notarialDeedEnMinute

def gratuitousTransferGate (ministerHasAuthority authorizedEducationHealthSocialOrIncidentalUse
    regulatedPublicUtilityUse instrumentFormComplies specifiedUseInInstrument : Prop) : Prop :=
  ministerHasAuthority ∧ (authorizedEducationHealthSocialOrIncidentalUse ∨ regulatedPublicUtilityUse) ∧
    instrumentFormComplies ∧ specifiedUseInInstrument

def gratuitousTransferIrrevocable (yearsAfterSection37Transfer : Nat)
    (section37Transfer municipalityPublicRoadTransfer lettersPatentIssued : Prop) : Prop :=
  (section37Transfer ∧ 30 ≤ yearsAfterSection37Transfer) ∨
    (municipalityPublicRoadTransfer ∧ lettersPatentIssued)

def gratuitousRestrictionsExpire (yearsAfterTransfer : Nat) (section37Transfer : Prop) : Prop :=
  section37Transfer ∧ 30 ≤ yearsAfterTransfer

def assigneeDifferentUseNoticeRequired (wishesUseOtherThanLettersPatentUse : Prop) : Prop :=
  wishesUseOtherThanLettersPatentUse

def gratuitousTransferUseSubstitutionAvailable (requestByAssignee replacementUseSection37 : Prop) :
    Prop :=
  requestByAssignee ∧ replacementUseSection37

def nonSection37ClauseAmendmentOrWaiverAvailable (nonSection37Use assigneeRequested
    section34RegulationConditionsAndPrice : Prop) : Prop :=
  nonSection37Use ∧ assigneeRequested ∧ section34RegulationConditionsAndPrice

end QuebecLaw.StateDomainLands.Provisions027To052
