namespace QuebecLaw.LandUsePlanning.Provisions361To405

/-- A-19.1, s. 117.2. Transfer or payment modes, including their combination. -/
def parkContributionModeAvailable (freeQualifyingTransfer prescribedPayment : Prop) : Prop :=
  freeQualifyingTransfer ∨ prescribedPayment

/-- A-19.1, s. 117.3. Calculation rule required for a covered bylaw. -/
def parkContributionBylawIncludesCalculation (coveredBylaw calculationRulesEstablished : Prop) : Prop :=
  coveredBylaw → calculationRulesEstablished

/-- A-19.1, s. 117.4. Ordinary combined value ceiling. -/
def ordinaryCombinedContributionWithinLimit (transferValue payment siteValue : Nat) : Prop :=
  10 * (transferValue + payment) ≤ siteValue

/-- A-19.1, s. 117.5. Qualified off-site agreement supersedes calculation and ceiling rules. -/
def offsiteTransferAgreementPrevails (qualifyingOffsiteAgreement : Prop) : Prop :=
  qualifyingOffsiteAgreement

/-- A-19.1, s. 117.6. Valuation at the application or plan receipt date. -/
def valuationUsesReceiptDate (receiptDay valuationDay : Nat) : Prop :=
  valuationDay = receiptDay

/-- A-19.1, s. 117.7. Tribunal contestation by municipality or owner. -/
def valuationContestationByProperParty (municipalityOrOwner contestedAppraisedValue : Prop) : Prop :=
  municipalityOrOwner ∧ contestedAppraisedValue

/-- A-19.1, s. 117.8. Service, filing and 30-day limit from issuance. -/
def valuationContestationFilingComplies (noticeServed proofAndRequiredDocumentsFiled : Prop) (daysAfterIssue : Nat) : Prop :=
  noticeServed ∧ proofAndRequiredDocumentsFiled ∧ daysAfterIssue ≤ 30

/-- A-19.1, s. 117.9. Each party’s reasoned estimate within 60 days. -/
def valuationEstimateStatementTimely (reasonedEstimateProvided : Prop) (daysAfterService : Nat) : Prop :=
  reasonedEstimateProvided ∧ daysAfterService ≤ 60

/-- A-19.1, s. 117.10. Burden assigned to the contesting party. -/
def contestingPartyBearsBurden (partyContests : Prop) : Prop :=
  partyContests

/-- A-19.1, s. 117.11. Reasoned confirmation or replacement valuation. -/
def tribunalValuationDecisionComplies (reasonsGiven confirmedAppraisal setAsideAndEstablishedValue : Prop) : Prop :=
  reasonsGiven ∧ (confirmedAppraisal ∨ setAsideAndEstablishedValue)

/-- A-19.1, s. 117.13. Excess contribution principal refunded to owner. -/
def municipalRefundPrincipal (contributionPaid correctedContribution : Nat) : Nat :=
  contributionPaid - correctedContribution

/-- A-19.1, s. 117.14. Shortfall principal owed by owner. -/
def ownerAdditionalPrincipal (contributionPaid correctedContribution : Nat) : Nat :=
  correctedContribution - contributionPaid

/-- A-19.1, s. 117.14.1. Compatible expropriation rules apply to the appraisal contestation. -/
def expropriationProcedureApplies (governsValuationContestation consistentWithSpecialSections : Prop) : Prop :=
  governsValuationContestation ∧ consistentWithSpecialSections

/-- A-19.1, s. 117.15. Use restriction while property or servitude belongs to municipality. -/
def transferredLandUseComplies (municipalityStillOwns parkOrPlaygroundOrNaturalArea : Prop) : Prop :=
  municipalityStillOwns → parkOrPlaygroundOrNaturalArea

/-- A-19.1, s. 117.16. Statutory exclusions from these three classifications. -/
def contributionExcludedClassifications : List String :=
  ["tax", "compensation", "mode of tariffing"]

/-- A-19.1, s. 117.16.1. Power to obtain land or sums for classified Education Act obligations. -/
def educationObligationContributionPower (complianceWithReferencedEducationObligation : Prop) : Prop :=
  complianceWithReferencedEducationObligation

/-- A-19.1, s. 118. Council’s authority over whole or part of its territory. -/
def buildingBylawTerritorialAuthority (municipalCouncil wholeOrPartOfItsTerritory : Prop) : Prop :=
  municipalCouncil ∧ wholeOrPartOfItsTerritory

/-- A-19.1, s. 118.1. Building bylaw authority for classified private seniors’ residences. -/
def seniorsResidenceStandardsAvailable (qualifyingPrivateSeniorsResidence specialStandardsWithinAuthority : Prop) : Prop :=
  qualifyingPrivateSeniorsResidence ∧ specialStandardsWithinAuthority

/-- A-19.1, s. 119. Building permit requirement under authorized bylaw. -/
def buildingPermitBylawAuthority (coveredProject coveredMunicipalBylaw : Prop) : Prop :=
  coveredProject ∧ coveredMunicipalBylaw

/-- A-19.1, s. 120. Ordinary issuance and conditional contaminated-land report gates. -/
def buildingPermitGate (bylawConformity documentsAndApprovals feePaid rehabilitationReportRequired reportFiled : Prop) : Prop :=
  bylawConformity ∧ documentsAndApprovals ∧ feePaid ∧ (rehabilitationReportRequired → reportFiled)

/-- A-19.1, s. 120.0.1. Written statement required before issuance. -/
def seniorsResidenceStatementBeforePermit (writtenStatementReceivedBeforeIssue : Prop) : Prop :=
  writtenStatementReceivedBeforeIssue

/-- A-19.1, s. 121. Issuance with conditional environmental plan and contaminated-land reporting. -/
def subdivisionPermitGate (bylawConformity documentsAndApprovals feePaid environmentalPlanRequired approvedEnvironmentalPlan rehabilitationReportRequired reportFiled : Prop) : Prop :=
  bylawConformity ∧ documentsAndApprovals ∧ feePaid ∧ (environmentalPlanRequired → approvedEnvironmentalPlan) ∧ (rehabilitationReportRequired → reportFiled)

/-- A-19.1, s. 122. Ordinary occupancy certificate conditions. -/
def occupancyCertificateGate (immovableConforms feePaid : Prop) : Prop :=
  immovableConforms ∧ feePaid

/-- A-19.1, s. 123. Scope of §§125–127 consultation with classified exceptions. -/
def publicPlanningConsultationApplies (coveredPlanningBylaw exemptUnorganizedTerritory soleProtectedHousingPurpose : Prop) : Prop :=
  coveredPlanningBylaw ∧ ¬ exemptUnorganizedTerritory ∧ ¬ soleProtectedHousingPurpose

/-- A-19.1, s. 123.1. First-paragraph exempt project objects. -/
def firstParagraphReferendumExemption (qualifyingCollectiveEquipment protectedHousingOrShelter cemeteryProject : Prop) : Prop :=
  qualifyingCollectiveEquipment ∨ protectedHousingOrShelter ∨ cemeteryProject

/-- A-19.1, s. 124. Required draft and transmission. -/
def planningDraftAdoptionAndTransmissionComply (draftAdopted sentToRequiredRecipients : Prop) : Prop :=
  draftAdopted ∧ sentToRequiredRecipients

/-- A-19.1, s. 125. Public meeting and authorized chair. -/
def planningMeetingRequiredProtocol (publicMeetingHeld presidedByMayorOrDesignee : Prop) : Prop :=
  publicMeetingHeld ∧ presidedByMayorOrDesignee

/-- A-19.1, s. 126. Posting and publication at least seven days before meeting. -/
def planningMeetingNoticeTimely (postedAndPublished : Prop) (daysBeforeMeeting : Nat) : Prop :=
  postedAndPublished ∧ 7 ≤ daysBeforeMeeting

/-- A-19.1, s. 127. Explanation and hearing duties. -/
def planningMeetingParticipationComplies (draftExplained allWhoWishToSpeakHeard : Prop) : Prop :=
  draftExplained ∧ allWhoWishToSpeakHeard

/-- A-19.1, s. 128. Second draft trigger after meeting. -/
def secondDraftRequired (publicMeetingHeld referendumProvisionInDraft : Prop) : Prop :=
  publicMeetingHeld ∧ referendumProvisionInDraft

/-- A-19.1, s. 129. Optional municipal summary. -/
def secondDraftSummaryAvailable (summaryProducedUnderMunicipalResponsibility : Prop) : Prop :=
  summaryProducedUnderMunicipalResponsibility

/-- A-19.1, s. 130. Request for voter approval through a classified application. -/
def referendumApplicationRouteAvailable (eligibleSecondDraftProvision statutoryApplicationRequirementsMet : Prop) : Prop :=
  eligibleSecondDraftProvision ∧ statutoryApplicationRequirementsMet

/-- A-19.1, s. 131. Qualified voter who would be on the affected referendum list. -/
def referendumApplicationSignerEligible (qualifiedVoter listedInZoneOrSector : Prop) : Prop :=
  qualifiedVoter ∧ listedInZoneOrSector

end QuebecLaw.LandUsePlanning.Provisions361To405
