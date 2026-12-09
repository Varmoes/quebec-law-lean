namespace QuebecLaw.CivilProcedure.HistoricalSmallClaimsMediationPilot

/-- Independently verify that the archived version applies. Dates use YYYYMMDD. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ 20150515 ≤ date ∧ date < 20180515

/-- Section 1. Pilot gate for consumer-contract small claims in Gatineau or Terrebonne, excluding covered professional fees. -/
def mediationRequired (verified : Prop) (date : Nat)
    (pilotDistrict qualifyingSmallClaim introducedOrTransferredInWindow professionalFeeCase : Prop) : Prop :=
  historicallyApplicable verified date ∧ (pilotDistrict ∧ qualifyingSmallClaim ∧ introducedOrTransferredInWindow ∧ ¬ professionalFeeCase)

/-- Section 2. Three express grounds for possible exemption. -/
def seriousExemptionReason (verified : Prop) (date : Nat)
    (orderPreventsPresence travelCostsExceedBenefits previouslyMediatedSameDispute : Prop) : Prop :=
  historicallyApplicable verified date ∧ (orderPreventsPresence ∨ travelCostsExceedBenefits ∨ previouslyMediatedSameDispute)

/-- Section 3. Written application within 20 days of notice. -/
def exemptionApplicationTimely (verified : Prop) (date : Nat)
    (daysFromClerkNotice : Nat) (writtenApplicationToCourt : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromClerkNotice ≤ 20 ∧ writtenApplicationToCourt)

/-- Section 4. Exemption cancels mandatory session and lets court hear case. -/
def hearingAvailableAfterExemption (verified : Prop) (date : Nat)
    (atLeastOnePartyExempted : Prop) : Prop :=
  historicallyApplicable verified date ∧ (atLeastOnePartyExempted)

/-- Section 5. Judge in chambers may revise clerk’s decision under exemption procedure. -/
def clerkDecisionReviewAvailable (verified : Prop) (date : Nat)
    (decisionConcernsMandatoryMediation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (decisionConcernsMandatoryMediation)

/-- Section 6. Mediator is advocate or notary certified by own order. -/
def mediatorEligible (verified : Prop) (date : Nat)
    (advocateOrNotary certifiedByOwnOrder : Prop) : Prop :=
  historicallyApplicable verified date ∧ (advocateOrNotary ∧ certifiedByOwnOrder)

/-- Section 7. District domicile, certification and interest for clerk’s list. -/
def mediatorListEligible (verified : Prop) (date : Nat)
    (certified domiciledInDistrict expressedInterestToProfessionalOrder : Prop) : Prop :=
  historicallyApplicable verified date ∧ (certified ∧ domiciledInDistrict ∧ expressedInterestToProfessionalOrder)

/-- Section 8. At most two mandates offered simultaneously to a mediator. -/
def simultaneousOfferCountValid (verified : Prop) (date : Nat)
    (offered : Nat) : Prop :=
  historicallyApplicable verified date ∧ (offered ≤ 2)

/-- Section 9. Mediator cannot transfer mandate and clerk reoffers on incapacity. -/
def mandateReturnProcedureSatisfied (verified : Prop) (date : Nat)
    (unable notifiedClerk clerkReoffered transferredByMediator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (¬ transferredByMediator ∧ (unable → (notifiedClerk ∧ clerkReoffered)))

/-- Section 10. Covered discipline notified by certifying order triggers replacement for an assigned mandate. -/
def clerkMustReplaceMediator (verified : Prop) (date : Nat)
    (notifiedByCertifyingOrder coveredDiscipline mandateAssigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (notifiedByCertifyingOrder ∧ coveredDiscipline ∧ mandateAssigned)

/-- Section 11. Noncompliance termination route with written notice and at least ten days for observations. -/
def clerkTerminationProcedureSatisfied (verified : Prop) (date : Nat)
    (noncompliance writtenNotice : Prop) (daysForObservations : Nat) : Prop :=
  historicallyApplicable verified date ∧ (noncompliance ∧ writtenNotice ∧ 10 ≤ daysForObservations)

/-- Section 12. Ministry pays fees and mediator cannot claim remuneration or cost reimbursement from parties. -/
def mediationFeePayerSatisfied (verified : Prop) (date : Nat)
    (ministryPays claimedPartyRemuneration soughtExpenseReimbursementFromParties : Prop) : Prop :=
  historicallyApplicable verified date ∧ (ministryPays ∧ ¬ claimedPartyRemuneration ∧ ¬ soughtExpenseReimbursementFromParties)

/-- Section 13. Conflict disclosure to parties and prompt written disclosure to clerk. -/
def conflictDisclosureSatisfied (verified : Prop) (date : Nat)
    (actualOrApparentConflictOrImpartialityConcern informedParties promptlyInformedClerkInWriting : Prop) : Prop :=
  historicallyApplicable verified date ∧ (actualOrApparentConflictOrImpartialityConcern → (informedParties ∧ promptlyInformedClerkInWriting))

/-- Section 14. Fairness and opportunity for each party to present its case. -/
def fairSessionSatisfied (verified : Prop) (date : Nat)
    (treatedPartiesFairly eachCanPresentCase : Prop) : Prop :=
  historicallyApplicable verified date ∧ (treatedPartiesFairly ∧ eachCanPresentCase)

/-- Section 15. Wait at least 30 minutes before noting default and cancelling. -/
def absenceCancellationAvailable (verified : Prop) (date : Nat)
    (minutesAfterScheduled : Nat) (partyAbsent : Prop) : Prop :=
  historicallyApplicable verified date ∧ (partyAbsent ∧ 30 ≤ minutesAfterScheduled)

/-- Section 16. Participation, good faith, transparency and cooperation duties. -/
def mediationParticipationSatisfied (verified : Prop) (date : Nat)
    (summoned participates goodFaith transparency activeCooperation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (summoned → (participates ∧ goodFaith ∧ transparency ∧ activeCooperation))

/-- Section 17. Consent, usefulness, non-expert role and mediator restrictions govern attendance. -/
def supportPersonMayAttend (verified : Prop) (date : Nat)
    (everyoneConsents useful neitherExpertNorAdviser mediatorRestrictsAttendance : Prop) : Prop :=
  historicallyApplicable verified date ∧ (everyoneConsents ∧ useful ∧ neitherExpertNorAdviser ∧ ¬ mediatorRestrictsAttendance)

/-- Section 18. Research, teaching, statistics or pilot evaluation route excluding personal information. -/
def secondaryInformationReleasePermitted (verified : Prop) (date : Nat)
    (authorizedPurpose revealsPersonalInformation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (authorizedPurpose ∧ ¬ revealsPersonalInformation)

/-- Section 19. Three exceptions to protection against compelled production of mediation documents. -/
def documentProductionException (verified : Prop) (date : Nat)
    (requiredByLaw lifeSafetyOrIntegrityAtStake neededForMediatorDefence : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requiredByLaw ∨ lifeSafetyOrIntegrityAtStake ∨ neededForMediatorDefence)

/-- Section 20. Access right barred despite A-2.1 section 9. -/
def mediationRecordAccessBarApplies (verified : Prop) (date : Nat)
    (documentInMediationRecord : Prop) : Prop :=
  historicallyApplicable verified date ∧ (documentInMediationRecord)

/-- Section 21. Thirty-day session deadline or justified granted 15-day extension. -/
def sessionHeldTimely (verified : Prop) (date : Nat)
    (daysFromConfirmation : Nat) (justifiedExtensionGranted : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromConfirmation ≤ 30 ∨ (justifiedExtensionGranted ∧ daysFromConfirmation ≤ 45))

/-- Section 22. Failure to agree the session time counts as nonparticipation. -/
def dateDisagreementIsNonparticipation (verified : Prop) (date : Nat)
    (failsToAgreeOnSessionTime : Prop) : Prop :=
  historicallyApplicable verified date ∧ (failsToAgreeOnSessionTime)

/-- Section 23. Mediator determines session place. -/
def sessionLocationSatisfied (verified : Prop) (date : Nat)
    (placeDeterminedByMediator : Prop) : Prop :=
  historicallyApplicable verified date ∧ (placeDeterminedByMediator)

/-- Section 24. Pre-process explanation of role and duties and agreement on rules and duration. -/
def mediationOpeningSatisfied (verified : Prop) (date : Nat)
    (beforeStart explainedRoleAndDuties negotiatedRulesAndDuration : Prop) : Prop :=
  historicallyApplicable verified date ∧ (beforeStart ∧ explainedRoleAndDuties ∧ negotiatedRulesAndDuration)

/-- Section 25. Disclose separate communication and obtain source party consent before sharing relevant information. -/
def separateCommunicationsSatisfied (verified : Prop) (date : Nat)
    (separateCommunication informedParties sharesRelevantInformationWithOther sourcePartyConsents : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((separateCommunication → informedParties) ∧ (sharesRelevantInformationWithOther → sourcePartyConsents))

/-- Section 26. Nonparticipation and report identifying the party open hearing route. -/
def nonparticipationReportOpensHearingRoute (verified : Prop) (date : Nat)
    (absentOrFailsToAgree reportFiledAndIdentifiesFaultyParty : Prop) : Prop :=
  historicallyApplicable verified date ∧ (absentOrFailsToAgree ∧ reportFiledAndIdentifiesFaultyParty)

/-- Section 27. Court may reduce or cancel interest when defaulting party is creditor. -/
def interestPenaltyAvailable (verified : Prop) (date : Nat)
    (mediatorRecordedNonparticipation faultyPartyIsCreditor : Prop) : Prop :=
  historicallyApplicable verified date ∧ (mediatorRecordedNonparticipation ∧ faultyPartyIsCreditor)

/-- Section 28. The ten-day clock applies to the mediator’s attestation.
The parties separately file a notice or signed agreement. -/
def settledSessionRequirementsSatisfied (verified : Prop) (date : Nat)
    (daysFromSessionToAttestation : Nat) (sentSignedAttestationToClerk filedSettlementNoticeOrAgreement : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromSessionToAttestation ≤ 10 ∧ sentSignedAttestationToClerk ∧ filedSettlementNoticeOrAgreement)

/-- Section 29. Ten-day report with facts, positions and legal questions before hearing route. -/
def unsettledSessionReportSatisfied (verified : Prop) (date : Nat)
    (daysFromSession : Nat) (sentReportToClerk factsPositionsAndLegalQuestionsIncluded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromSession ≤ 10 ∧ sentReportToClerk ∧ factsPositionsAndLegalQuestionsIncluded)

/-- Section 30. Consumer domicile or residence controls for covered small claims in both pilot districts. -/
def territorialJurisdictionSatisfied (verified : Prop) (date : Nat)
    (pilotDistrict consumerContractSmallClaim consumerDomicileOrResidence : Prop) : Prop :=
  historicallyApplicable verified date ∧ (pilotDistrict ∧ consumerContractSmallClaim ∧ consumerDomicileOrResidence)

/-- Section 31. Minister posts website notice on full or partial pilot suspension. -/
def ministerialSuspensionNoticeSatisfied (verified : Prop) (date : Nat)
    (ministerSuspends ministryWebsiteNotice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (ministerSuspends → ministryWebsiteNotice)

/-- Section 32. Small claims mediation regulation fills gaps to extent consistent. -/
def suppletiveProvisionApplies (verified : Prop) (date : Nat)
    (fromR06 compatibleWithPilotRules : Prop) : Prop :=
  historicallyApplicable verified date ∧ (fromR06 ∧ compatibleWithPilotRules)

end QuebecLaw.CivilProcedure.HistoricalSmallClaimsMediationPilot
