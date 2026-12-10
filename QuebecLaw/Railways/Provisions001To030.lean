namespace QuebecLaw.Railways.Provisions001To030

/-- C-14.1, s. 1. Québec railway jurisdiction and named entity/project exclusions. -/
def railwayActApplies (quebecLegislativeAuthority publicBodyActingWithinAct rem qualifyingMobiliteInfraQuebecProject : Prop) : Prop :=
  quebecLegislativeAuthority ∧ ¬ publicBodyActingWithinAct ∧ ¬ rem ∧ ¬ qualifyingMobiliteInfraQuebecProject

/-- C-14.1, s. 2. Thirty-metre ordinary right-of-way width cap with government authorization exception. -/
def ordinaryRightOfWayWidthWithinLimit (widthMeters : Nat) (governmentAuthorizedIncrease : Prop) : Prop :=
  widthMeters ≤ 30 ∨ governmentAuthorizedIncrease

/-- C-14.1, s. 3. Notice to landowners at least 48 hours before statutory entry. -/
def preEntryNoticeSatisfied (hoursPrior : Nat) (ownersNotified : Prop) : Prop :=
  ownersNotified ∧ 48 ≤ hoursPrior

/-- C-14.1, s. 4. Order ceases after five years without commencement, subject to government extension. -/
def expropriationOrderOrdinaryExpiry (fiveYearsElapsed railwayPutIntoOperation applicableGovernmentExtension : Prop) : Prop :=
  fiveYearsElapsed ∧ ¬ railwayPutIntoOperation ∧ ¬ applicableGovernmentExtension

/-- C-14.1, s. 5. Offer to government before permanent abandonment at acquisition price. -/
def permanentAbandonmentOfferSatisfied (offeredToGovernmentBeforeAbandonment : Prop) (offeredPrice paidPrice : Nat) : Prop :=
  offeredToGovernmentBeforeAbandonment ∧ offeredPrice = paidPrice

/-- C-14.1, s. 6. Required recipient before disposition or nonrailway use depends on whether railway operated. -/
def expropriatedLandOfferRecipientSatisfied (railwayInOperation : Bool) (offeredToGovernment offeredToExpropriatedParty : Prop) : Prop :=
  if railwayInOperation then offeredToGovernment else offeredToExpropriatedParty

/-- C-14.1, s. 7. Certificate required before railway activities, with own-site exception. -/
def railCarrierCertificateRequired (railCarrier exclusivelyOperatesWithinOwnCommercialOrIndustrialSite : Prop) : Prop :=
  railCarrier ∧ ¬ exclusivelyOperatesWithinOwnCommercialOrIndustrialSite

/-- C-14.1, s. 8. Coverage or solvency exemption, prescribed records and fees. -/
def certificateCoverageAndFilingGate (insuranceWithUndertaking validSolvencyExemption prescribedInformationFiled feesPaid : Prop) : Prop :=
  (insuranceWithUndertaking ∨ validSolvencyExemption) ∧ prescribedInformationFiled ∧ feesPaid

/-- C-14.1, s. 9. Reporting changes to Commission within 48 hours. -/
def competenceCertificateChangeReportedTimely (hoursElapsed : Nat) (changeReportedToCommission : Prop) : Prop :=
  changeReportedToCommission ∧ hoursElapsed ≤ 48

/-- C-14.1, s. 10. Opportunity for views plus statutory grounds for suspension or revocation. -/
def certificateAdverseActionGate (opportunityForViews falseOrErroneousInformation noLongerInsuredOrSolvent : Prop) : Prop :=
  opportunityForViews ∧ (falseOrErroneousInformation ∨ noLongerInsuredOrSolvent)

/-- C-14.1, s. 11. Tariff division applies to railway carriers offering paid services. -/
def tariffDivisionApplies (railCarrierOffersServicesForRemuneration : Prop) : Prop :=
  railCarrierOffersServicesForRemuneration

/-- C-14.1, s. 12. Seven-day individual response, 15-day joint tariff, and 48-hour fallback where applicable. -/
def tariffResponseDeadlinesSatisfied
    (singleCarrierRequest jointTariffAgreed jointTariffNotAgreedByDeadline : Prop)
    (singleRequestDays jointRequestDays fallbackHours : Nat) : Prop :=
  (singleCarrierRequest → singleRequestDays ≤ 7) ∧
    (jointTariffAgreed → jointRequestDays ≤ 15) ∧
    (jointTariffNotAgreedByDeadline → fallbackHours ≤ 48)

/-- C-14.1, s. 13. Commission may supply its collected information when requested in qualifying dispute resolution. -/
def commissionMayProvideDisputeInformation (divisionIVMediationOrArbitration requestReceived informationObtainedUnderSection13 : Prop) : Prop :=
  divisionIVMediationOrArbitration ∧ requestReceived ∧ informationObtainedUnderSection13

/-- C-14.1, s. 14. Carrier provides information required for studies, including confidential contracts. -/
def carrierInformationProductionRequired (requiredByCommissionForSection13 : Prop) : Prop :=
  requiredByCommissionForSection13

/-- C-14.1, s. 15. Confidential contract bar subject to dispute information exception. -/
def confidentialContractDisclosureProhibited (learnedForCoveredStatutoryPurpose section13Exception : Prop) : Prop :=
  learnedForCoveredStatutoryPurpose ∧ ¬ section13Exception

/-- C-14.1, s. 16. Written application and one of three dispute classes. -/
def writtenArbitrationReferralGate (writtenPartyApplicationToCommission coveredRailConnection multipleRailCarriers shipperWithNoAlternativeService : Prop) : Prop :=
  writtenPartyApplicationToCommission ∧ (coveredRailConnection ∨ multipleRailCarriers ∨ shipperWithNoAlternativeService)

/-- C-14.1, s. 17. Applicant supplies last offers to Commission. -/
def lastOffersFiled (sentOwnLastOffer sentOtherLastOfferIfAny : Prop) : Prop :=
  sentOwnLastOffer ∧ sentOtherLastOfferIfAny

/-- C-14.1, s. 18. Referral to mediation requires president’s assessment and consent. -/
def mediationReferralAllowed (presidentConsidersPartiesInterestsRequire partiesConsent : Prop) : Prop :=
  presidentConsidersPartiesInterestsRequire ∧ partiesConsent

/-- C-14.1, s. 19. Thirty-day mediation default with agreement exception. -/
def mediationDurationSatisfied (daysSinceAppointment : Nat) (partiesAgreedOtherwise : Prop) : Prop :=
  daysSinceAppointment ≤ 30 ∨ partiesAgreedOtherwise

/-- C-14.1, s. 20. Send mediation report and any signed agreement to president. -/
def mediationOutcomeTransmitted (reportSentToPresident agreementCopiedIfAny : Prop) : Prop :=
  reportSentToPresident ∧ agreementCopiedIfAny

/-- C-14.1, s. 21. Parties have ten days after notice to select arbitrator. -/
def arbitratorSelectionWindowOpen (daysAfterReceipt : Nat) (referralNoticeReceived : Prop) : Prop :=
  referralNoticeReceived ∧ daysAfterReceipt ≤ 10

/-- C-14.1, s. 22. Rail expertise, no interest and no prior party representation. -/
def arbitratorQualificationSatisfied (railExpert hasInterest representedParty : Prop) : Prop :=
  railExpert ∧ ¬ hasInterest ∧ ¬ representedParty

/-- C-14.1, s. 23. Replacement follows original appointment procedure. -/
def replacementUnderOriginalProcedureRequired (arbitratorUnableToAct : Prop) : Prop :=
  arbitratorUnableToAct

/-- C-14.1, s. 24. Public hearing default with in-camera order available. -/
def publicHearingRuleSatisfied (publicHearing arbitratorOrderedInCamera : Prop) : Prop :=
  publicHearing ∨ arbitratorOrderedInCamera

/-- C-14.1, s. 25. Power limitation for arbitrator despite Superior Court hearing powers. -/
def arbitratorCannotImposeImprisonment (purportsToImposeImprisonment : Prop) : Prop :=
  ¬ purportsToImposeImprisonment

/-- C-14.1, s. 26. Witness summons by signed written clerk’s order on request. -/
def witnessSummonsFormSatisfied (requestedByApplicablePartyOrArbitrator writtenOrderSignedByClerk : Prop) : Prop :=
  requestedByApplicablePartyOrArbitrator ∧ writtenOrderSignedByClerk

/-- C-14.1, s. 27. Applicant must provide written abandonment notice to arbitrator and clerk. -/
def arbitrationAbandonmentNoticeSatisfied (writtenNoticeToArbitrator writtenNoticeToClerk : Prop) : Prop :=
  writtenNoticeToArbitrator ∧ writtenNoticeToClerk

/-- C-14.1, s. 28. Clerk communicates arbitration documents to proper recipient. -/
def clerkDocumentCommunicationRequired (receivedForArbitration : Prop) : Prop :=
  receivedForArbitration

/-- C-14.1, s. 29. Sixty-day default award deadline. -/
def ordinaryAwardDeadlineSatisfied (daysSinceAppointment : Nat) : Prop :=
  daysSinceAppointment ≤ 60

/-- C-14.1, s. 30. Amendment of imposed offer requires section 32 grounds. -/
def imposedOfferAmendmentGate (offerBeingImposed section32Ground : Prop) : Prop :=
  offerBeingImposed ∧ section32Ground

end QuebecLaw.Railways.Provisions001To030
