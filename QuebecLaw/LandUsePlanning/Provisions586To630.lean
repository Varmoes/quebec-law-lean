namespace QuebecLaw.LandUsePlanning.Provisions586To630

/-- Section 165.4. Minister may substitute regulation after ninety days of nonconformity with opinion. -/
def MinisterialSubstitutionBylawAvailable
    (amendedAccordingToMinisterialOpinion : Prop) (daysSinceReceipt : Nat) : Prop :=
  ¬ amendedAccordingToMinisterialOpinion ∧ 90 ≤ daysSinceReceipt

/-- Section 165.4.1. Agronomist-signed filing requirement. -/
def HogFacilityApplicationDocumentsSatisfied
    (coveredBuildingConversionOrExpansion agronomistSignedRequiredDocuments submittedWithApplication : Prop) : Prop :=
  coveredBuildingConversionOrExpansion → agronomistSignedRequiredDocuments ∧ submittedWithApplication

/-- Section 165.4.2. Thirty-day municipal admissibility notice. -/
def HogFacilityAdmissibilityNoticeSatisfied
    (applicationReceived admissibilityDecisionCommunicated : Prop) (daysAfterReceipt : Nat) : Prop :=
  applicationReceived → admissibilityDecisionCommunicated ∧ daysAfterReceipt ≤ 30

/-- Section 165.4.3. Notice to other interested municipality. -/
def InterestedMunicipalityNotified
    (otherMunicipalityQualifies municipalityNotified : Prop) : Prop :=
  otherMunicipalityQualifies → municipalityNotified

/-- Section 165.4.4. Fifteen-day transmittal with document required by applicable authorization status. -/
def EnvironmentalDecisionForwardedTimely
    (requiresEnvironmentalAuthorization : Bool) (authenticatedAuthorizationCopy writtenNoAuthorizationConfirmation : Prop) (daysFromIssuance : Nat) : Prop :=
  daysFromIssuance ≤ 15 ∧ (if requiresEnvironmentalAuthorization then authenticatedAuthorizationCopy else writtenNoAuthorizationConfirmation)

/-- Section 165.4.5. Meeting within thirty days of later triggering event on a common day scale. -/
def HogFacilityMeetingTimely
    (meetingHeld : Prop) (receiptDate admissibilityNoticeDate meetingDate : Nat) : Prop :=
  meetingHeld ∧ max receiptDate admissibilityNoticeDate ≤ meetingDate ∧ meetingDate ≤ max receiptDate admissibilityNoticeDate + 30

/-- Section 165.4.6. Date, time and place fixed by council or delegate. -/
def HogFacilityMeetingArrangementsAuthorized
    (fixedByCouncil fixedByCompetentDelegate : Prop) : Prop :=
  fixedByCouncil ∨ fixedByCompetentDelegate

/-- Section 165.4.7. Fifteen-day lead for posting, publication and required registered notices. -/
def HogFacilityMeetingPublicationTimely
    (postedAtMunicipalOffice publishedInAllApplicableTerritories sentByRegisteredMailToAllRequiredRecipients : Prop) (daysBeforeMeeting : Nat) : Prop :=
  postedAtMunicipalOffice ∧ publishedInAllApplicableTerritories ∧ sentByRegisteredMailToAllRequiredRecipients ∧ 15 ≤ daysBeforeMeeting

/-- Section 165.4.8. Presentation, public participation, responses and written comment access. -/
def HogFacilityConsultationParticipationSatisfied
    (applicantPresented citizensHeard responsibleActorsAnsweredQuestions writtenCommentsAcceptedAndWindowAnnounced : Prop) : Prop :=
  applicantPresented ∧ citizensHeard ∧ responsibleActorsAnsweredQuestions ∧ writtenCommentsAcceptedAndWindowAnnounced

/-- Section 165.4.9. Thirty-day adoption deadline with reasoned resolution. -/
def HogFacilityConsultationReportAdoptedTimely
    (reportAdopted resolutionStatesReasonsAndProposedConditions : Prop) (daysAfterCommentsClose : Nat) : Prop :=
  reportAdopted ∧ resolutionStatesReasonsAndProposedConditions ∧ daysAfterCommentsClose ≤ 30

/-- Section 165.4.10. Fifteen days to send report, authenticated resolution and conciliation notice. -/
def HogFacilityApplicantConsultationReportSentTimely
    (reportAndAuthenticatedResolutionSent conciliationRightNoticeSent : Prop) (daysAfterAdoption : Nat) : Prop :=
  reportAndAuthenticatedResolutionSent ∧ conciliationRightNoticeSent ∧ daysAfterAdoption ≤ 15

/-- Section 165.4.11. Municipal resolution and timely documents trigger RCM consultation. -/
def RegionalHogFacilityConsultationRequired
    (municipalResolutionPassed authenticatedResolutionAndAllApplicationDocumentsSentOnTimeByRegisteredMail : Prop) : Prop :=
  municipalResolutionPassed ∧ authenticatedResolutionAndAllApplicationDocumentsSentOnTimeByRegisteredMail

/-- Section 165.4.12. Regional meeting arrangements made by council or delegate. -/
def RegionalHogFacilityMeetingArrangementsAvailable
    (setByRegionalCouncil setByProperlyDelegatedSecretary : Prop) : Prop :=
  setByRegionalCouncil ∨ setByProperlyDelegatedSecretary

/-- Section 165.4.13. Noncompliance with an imposed statutory condition constitutes offence. -/
def HogFacilityPermitConditionOffence
    (enumeratedConditionImposed breached : Prop) : Prop :=
  enumeratedConditionImposed ∧ breached

/-- Section 165.4.14. Fifteen-day conciliation request and municipal copy. -/
def HogFacilityConciliationRequestTimely
    (requestSentToMinisterByRegisteredMail copyTimelySentToMunicipalityByRegisteredMail : Prop) (daysAfterNoticeSent : Nat) : Prop :=
  requestSentToMinisterByRegisteredMail ∧ copyTimelySentToMunicipalityByRegisteredMail ∧ daysAfterNoticeSent ≤ 15

/-- Section 165.4.15. Appointment within fifteen days given timely request and municipal copy. -/
def ConciliatorAppointmentDutySatisfied
    (timelyRequestReceived timelyCopyReceivedByMunicipality listedConciliatorAppointed : Prop) (daysAfterReceipt : Nat) : Prop :=
  timelyRequestReceived ∧ timelyCopyReceivedByMunicipality → listedConciliatorAppointed ∧ daysAfterReceipt ≤ 15

/-- Section 165.4.16. Report sent to both parties within thirty days with agreement status. -/
def ConciliatorReportTimely
    (sentToMunicipalityAndApplicant indicatesAgreementStatus : Prop) (daysAfterAppointment : Nat) : Prop :=
  sentToMunicipalityAndApplicant ∧ indicatesAgreementStatus ∧ daysAfterAppointment ≤ 30

/-- Section 165.4.17. Council determines permitted conditions or confirms agreement within thirty days. -/
def PostConciliationConditionsDecisionSatisfied
    (reportSubmitted partiesAgreed confirmsAgreement selectedPermittedConditions : Prop) (daysAfterSubmission : Nat) : Prop :=
  reportSubmitted → daysAfterSubmission ≤ 30 ∧ (partiesAgreed → confirmsAgreement) ∧ (¬ partiesAgreed → selectedPermittedConditions)

/-- Section 165.4.18. Agreement may alter terms for implementing existing condition. -/
def HogFacilityImplementationAgreementAvailable
    (partiesAreMunicipalityAndHolder modifiesImplementationOfExistingSection165Point4Point13Condition : Prop) : Prop :=
  partiesAreMunicipalityAndHolder ∧ modifiesImplementationOfExistingSection165Point4Point13Condition

/-- Section 165.4.19. Agreement permits covered monitoring and permit measures. -/
def HogFacilityFollowupAgreementAvailable
    (holderAndMunicipalityAgree eligibleFollowupOrAdditionalOrSubstitutedMeasure : Prop) : Prop :=
  holderAndMunicipalityAgree ∧ eligibleFollowupOrAdditionalOrSubstitutedMeasure

/-- Section 188. Ordinary deliberation and voting qualification. -/
def RegionalCouncilOrdinaryParticipationEligible
    (representativeOfMunicipalityInRCM inconsistentLegislation titleXXVFunction : Prop) : Prop :=
  representativeOfMunicipalityInRCM ∧ ¬ inconsistentLegislation ∧ ¬ titleXXVFunction

end QuebecLaw.LandUsePlanning.Provisions586To630
