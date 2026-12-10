namespace QuebecLaw.EnergyBoard.MediationRules

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Scope of mediation for a consumer energy complaint. -/
def complaintWithinMediationScope (c : Context) (consumerComplaint againstElectricCarrierOrElectricOrNaturalGasDistributor : Prop) : Prop :=
  c.applicableEditionVerified ∧ (consumerComplaint ∧ againstElectricCarrierOrElectricOrNaturalGasDistributor)

/-- Section 2. Regulation governs the flexible and informal mediation process. -/
def mediationGovernedByRegulation (c : Context) (mediationUnderThisRegulation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (mediationUnderThisRegulation)

/-- Section 3. Parties may consent to suitable technology for the statutory conference. -/
def conferenceMayUseTechnology (c : Context) (conferenceCalledUnderSection100_0_1 suitableTechnology partiesConsent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (conferenceCalledUnderSection100_0_1 ∧ suitableTechnology ∧ partiesConsent)

/-- Section 4. Reasons for refusal transcribed in complaint decision. -/
def refusalReasonsMustBeRecorded (c : Context) (carrierOrDistributorUnwilling reasonsGiven : Prop) : Prop :=
  c.applicableEditionVerified ∧ (carrierOrDistributorUnwilling ∧ reasonsGiven)

/-- Section 5. Complaint suspension and mediator's summons within 15 days of written confirmation. -/
def ordinaryMediationStartComplies (c : Context) (writtenConfirmationReceived examinationSuspended designatedMediatorCalledParties : Prop) (daysAfterReceipt : Nat) : Prop :=
  c.applicableEditionVerified ∧ (writtenConfirmationReceived ∧ examinationSuspended ∧ designatedMediatorCalledParties ∧ daysAfterReceipt ≤ 15)

/-- Section 5. Written confirmation at the statutory conference allows an immediate
session before the designated mediator with consent of the parties. -/
def immediateMediationStartPermitted (c : Context)
    (writtenConfirmationAtConference examinationSuspended partiesConsent designatedMediator : Prop) : Prop :=
  c.applicableEditionVerified ∧ writtenConfirmationAtConference ∧ examinationSuspended ∧
    partiesConsent ∧ designatedMediator

/-- Section 6. Parties may consent to suitable technology for mediation sessions. -/
def mediationSessionMayUseTechnology (c : Context) (suitableTechnology partiesConsent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (suitableTechnology ∧ partiesConsent)

/-- Section 7. Core mediator duties and each party's opportunity to present its case. -/
def mediatorDutiesSatisfied (c : Context) (impartial diligent actsInGoodFaith fair eachPartyHeard : Prop) : Prop :=
  c.applicableEditionVerified ∧ (impartial ∧ diligent ∧ actsInGoodFaith ∧ fair ∧ eachPartyHeard)

/-- Section 8. Mediator may suspend session in interests of either or both parties. -/
def mediatorMaySuspendSession (c : Context) (servesInterestOfAtLeastOneParty : Prop) : Prop :=
  c.applicableEditionVerified ∧ (servesInterestOfAtLeastOneParty)

/-- Section 9. Written agreement signed with listed mediation terms. -/
def mediationAgreementFormComplies (c : Context) (partiesAgreeToMediate signed voluntaryTerms mediatorRole partyObligations confidentialityTerms : Prop) : Prop :=
  c.applicableEditionVerified ∧ (partiesAgreeToMediate ∧ signed ∧ voluntaryTerms ∧ mediatorRole ∧ partyObligations ∧ confidentialityTerms)

/-- Section 10. Good faith, transparency and active cooperation duties. -/
def partyDutiesSatisfied (c : Context) (goodFaith transparent activelyCooperates : Prop) : Prop :=
  c.applicableEditionVerified ∧ (goodFaith ∧ transparent ∧ activelyCooperates)

/-- Section 11. Confidentiality subject to party agreement or special legal provision. -/
def confidentialityDutyApplies (c : Context) (conductDuringMediation contraryPartyAgreement specialLegalProvision : Prop) : Prop :=
  c.applicableEditionVerified ∧ (conductDuringMediation ∧ ¬ (contraryPartyAgreement ∨ specialLegalProvision))

/-- Section 12. Consent for otherwise inadmissible mediation material requires writing and signatures. -/
def evidentiaryConsentFormComplies (c : Context) (inWriting signedByParties : Prop) : Prop :=
  c.applicableEditionVerified ∧ (inWriting ∧ signedByParties)

/-- Section 13. Written agreement statement signed and sent to Board, which ceases examination. -/
def settlementStatementComplies (c : Context) (settlementReached writtenStatement signedByMediator signedByParties sentByMediatorToBoard : Prop) : Prop :=
  c.applicableEditionVerified ∧ (settlementReached ∧ writtenStatement ∧ signedByMediator ∧ signedByParties ∧ sentByMediatorToBoard)

/-- Section 14. Written mediator notice before expiry for agreed extension. -/
def extensionNoticeComplies (c : Context) (noSettlement partiesAgreeToExtendForContinuedMediation mediatorSentWrittenNoticeToBoard beforeSuspensionEnds : Prop) : Prop :=
  c.applicableEditionVerified ∧ (noSettlement ∧ partiesAgreeToExtendForContinuedMediation ∧ mediatorSentWrittenNoticeToBoard ∧ beforeSuspensionEnds)

/-- Section 14. Without timely notice the Board resumes examination. -/
def boardResumesExamination (c : Context)
    (noSettlement suspensionExpired timelyWrittenNotice : Prop) : Prop :=
  c.applicableEditionVerified ∧ noSettlement ∧ suspensionExpired ∧ ¬ timelyWrittenNotice

/-- Section 15. Repeal of Division I of Chapter III of the Rules of Procedure. -/
def proceduralDivisionRepealed (c : Context) (instrument : String) (chapter division : Nat) : Prop :=
  c.applicableEditionVerified ∧ (instrument = "R-6.01, r. 4.1" ∧ chapter = 3 ∧ division = 1)

end QuebecLaw.EnergyBoard.MediationRules
