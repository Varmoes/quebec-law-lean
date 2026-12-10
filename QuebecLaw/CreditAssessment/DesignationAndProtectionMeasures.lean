namespace QuebecLaw.CreditAssessment.DesignationAndProtectionMeasures

inductive ProtectionMeasure where
  | freeze
  | alert
  | statement
  deriving DecidableEq

inductive CommunicationPurpose where
  | newCreditContract
  | increaseExistingCredit
  | longTermLeaseOfGoods
  | sequentialDistanceService
  | other
  deriving DecidableEq

inductive TribunalDisposition where
  | confirm
  | quash
  | other
  deriving DecidableEq

/-- Section 1. Supervision and control of agent practices and record-holder rights. -/
def statutoryScope
    (supervisesCommercialOrManagementPractices concernsRightsInAgentHeldRecord : Prop) : Prop :=
  supervisesCommercialOrManagementPractices ∨ concernsRightsInAgentHeldRecord

/-- Section 2. Credit assessment agent requires P-39.1 classification and AMF designation. -/
def creditAssessmentAgent
    (personalInformationAgentUnderSection70 designatedByAuthority : Prop) : Prop :=
  personalInformationAgentUnderSection70 ∧ designatedByAuthority

/-- Section 3. Significance test for designation, with revocation and prior hearing safeguards modeled below. -/
def designationRequired
    (personalInformationAgent authorityConsidersBusinessWithFinancialInstitutionsOrBanksSignificant : Prop) : Prop :=
  personalInformationAgent ∧ authorityConsidersBusinessWithFinancialInstitutionsOrBanksSignificant

/-- Section 4. Five classifications of authorized financial institution. -/
def authorizedFinancialInstitution
    (authorizedInsurer authorizedDepositInstitution financialServicesCooperative authorizedTrustCompany registeredDealerAdviserOrFundManager : Prop) : Prop :=
  authorizedInsurer ∨ authorizedDepositInstitution ∨ financialServicesCooperative ∨ authorizedTrustCompany ∨ registeredDealerAdviserOrFundManager

/-- Section 5. Attestation, agent notice, copies and required decision/effective timestamps. -/
def designationDocumentCompliant
    (notifiesAgent copiesToMinisterAndCommission identifiesDecisionDateAndTime identifiesDistinctEffectiveDateAndTime : Prop) : Prop :=
  notifiesAgent ∧ copiesToMinisterAndCommission ∧ identifiesDecisionDateAndTime ∧ identifiesDistinctEffectiveDateAndTime

/-- Section 6. Authority publishes decision in bulletin. -/
def bulletinPublicationCompliant
    (decisionPublishedInAuthorityBulletin : Prop) : Prop :=
  decisionPublishedInAuthorityBulletin

/-- Section 7. Thirty-day tribunal contestation; only confirmation or quashing modeled below. -/
def contestationAvailable
    (section3Decision financialMarketsAdministrativeTribunal : Prop) (daysAfterNotification : Nat) : Prop :=
  section3Decision ∧ financialMarketsAdministrativeTribunal ∧ daysAfterNotification ≤ 30

/-- Section 8. Three statutory protection measures may be revoked, and freeze alone may be suspended. -/
def suspensionAvailableForMeasure
    (measure : ProtectionMeasure) : Prop :=
  measure = .freeze

/-- Section 9. Security freeze bars record information and derivatives for four statutory purposes and requires freeze notice to affected third party. -/
def freezeCommunicationBar
    (activeFreeze coveredRecordInformation : Prop) (purpose : CommunicationPurpose) : Prop :=
  activeFreeze ∧ coveredRecordInformation ∧ purpose ≠ .other

/-- Section 10. Security alert gives third party notice of obligation and contact number; clearly shown on report/document; exception for legal nonconsensual release. -/
def securityAlertDutyMet
    (activeAlert coveredCommunication lawPermitsWithoutConsent section191ObligationNotified qualifyingTelephoneNumberNotified reportOrDocument noticeClearlyAppears : Prop) : Prop :=
  (activeAlert ∧ coveredCommunication ∧ ¬ lawPermitsWithoutConsent) → section191ObligationNotified ∧ qualifyingTelephoneNumberNotified ∧ (reportOrDocument → noticeClearlyAppears)

/-- Section 11. Communicate statement about relevant access or correction disagreement with covered information. -/
def explanatoryStatementDutyMet
    (activeStatement coveredThirdPartyCommunication statementCommunicated : Prop) : Prop :=
  (activeStatement ∧ coveredThirdPartyCommunication) → statementCommunicated

/-- Section 12. Revocation ends any measure; explanatory statement also ends at first qualifying resolution event. -/
def measureTerminates
    (measure : ProtectionMeasure) (revoked agreementEndsDisagreement commissionRefusesOrCeasesUnder52 finalDecisionEndsDisagreement : Prop) : Prop :=
  revoked ∨ (measure = .statement ∧ (agreementEndsDisagreement ∨ commissionRefusesOrCeasesUnder52 ∨ finalDecisionEndsDisagreement))

/-- Section 13. Rating and explanations, measures and revocation, and freeze suspension by prescribed procedure. -/
def recordRightAvailable
    (concernedByAgentHeldRecord subdivisionTwoProcedureMet : Prop) : Prop :=
  concernedByAgentHeldRecord ∧ subdivisionTwoProcedureMet

/-- Section 14. Rating similar to those ordinarily provided to asking lenders. -/
def creditRatingMeaning
    (similarToRatingsUsuallyCommunicatedToRequestingLenders : Prop) : Prop :=
  similarToRatingsUsuallyCommunicatedToRequestingLenders

/-- Section 15. Exercise is free except requesting placement of a freeze. -/
def freeExerciseRequired
    (statutoryRight freezePlacementRequest : Prop) : Prop :=
  statutoryRight ∧ ¬ freezePlacementRequest

/-- Section 16. Bars using exercise of statutory rights in producing rating or other personal information. -/
def exerciseInfluenceBar
    (producingCreditRatingOrOtherPersonalInformation considersExerciseOfStatutoryRight : Prop) : Prop :=
  producingCreditRatingOrOtherPersonalInformation ∧ considersExerciseOfStatutoryRight

/-- Section 17. Sent to agent with status proof; verbal route permitted except where statement must accompany. -/
def rightsRequestCompliant
    (sentToAgent proofOfSubjectRepresentativeOrParentalAuthority explanatoryStatementMustAccompany madeVerbally : Prop) : Prop :=
  sentToAgent ∧ proofOfSubjectRepresentativeOrParentalAuthority ∧ (explanatoryStatementMustAccompany → ¬ madeVerbally)

/-- Section 18. Reasonable fee when demanded accompanies placement request. -/
def freezeFeeSubmissionCompliant
    (freezePlacementRequest reasonableFeeDemanded feeSubmittedWithRequest : Prop) : Prop :=
  (freezePlacementRequest ∧ reasonableFeeDemanded) → feeSubmittedWithRequest

/-- Section 3. Revocation may be initiated by the Authority or by the agent's application. -/
def revocationRequired (authorityConsidersSignificanceInsufficient
    authorityOwnInitiative agentApplied : Prop) : Prop :=
  authorityConsidersSignificanceInsufficient ∧ (authorityOwnInitiative ∨ agentApplied)

def designationOrRevocationRefusalNoticeCompliant (designationOrRefusalOfRevocation
    section5Notice : Prop) (observationDaysAllowed : Nat) : Prop :=
  designationOrRefusalOfRevocation → section5Notice ∧ 10 ≤ observationDaysAllowed

/-- Section 7. Tribunal relief is restricted to confirmation or quashing. -/
def dispositionAllowed (disposition : TribunalDisposition) : Prop :=
  disposition = .confirm ∨ disposition = .quash

/-- Section 9. The third party must be informed of the freeze when it bars communication. -/
def freezeNoticeDutyMet (communicationBarredByFreeze thirdPartyNotified : Prop) : Prop :=
  communicationBarredByFreeze → thirdPartyNotified

end QuebecLaw.CreditAssessment.DesignationAndProtectionMeasures
