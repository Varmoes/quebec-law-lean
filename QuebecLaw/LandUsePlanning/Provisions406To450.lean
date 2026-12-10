namespace QuebecLaw.LandUsePlanning.Provisions406To450

inductive ConformityDisposition where
  | approve | withhold | refuseOpinion
  deriving DecidableEq

/-- Section 132. Required public notice contents after second draft. -/
def secondDraftPublicNoticeCompliant
    (statutorilyPublished identifiesDraft givesObjectOrFreeSummary explainsSignatureEntitlementAndValidity explainsInterestedPersonsAndLegalPersonRules givesZoneLocationInformation warnsOfNoApplicationEffect givesConsultationLogistics : Prop) : Prop :=
  statutorilyPublished ∧ identifiesDraft ∧ givesObjectOrFreeSummary ∧ explainsSignatureEntitlementAndValidity ∧ explainsInterestedPersonsAndLegalPersonRules ∧ givesZoneLocationInformation ∧ warnsOfNoApplicationEffect ∧ givesConsultationLogistics

/-- Section 133. Eight-day receipt, subject and origin, twelve signatures above twenty-one interested persons, otherwise majority. -/
def referendumApplicationValid
    (interestedPersons signatures daysAfterPublication : Nat) (clearlyStatesProvisionAndZoneOrSector adaptedElectionRulesMet : Prop) : Prop :=
  clearlyStatesProvisionAndZoneOrSector ∧ adaptedElectionRulesMet ∧ signatures ≤ interestedPersons ∧ daysAfterPublication ≤ 8 ∧ (if 21 < interestedPersons then 12 ≤ signatures else interestedPersons < 2 * signatures)

/-- Section 134. Adoption after hearing without referendum provisions, including separate nonreferendum matters despite second draft. -/
def ordinaryAdoptionPermitted
    (publicHearingHeld onlyNonReferendumProvisions relatesToMattersInOriginalDraft : Prop) : Prop :=
  publicHearingHeld ∧ onlyNonReferendumProvisions ∧ relatesToMattersInOriginalDraft

/-- Section 135. Second draft unchanged absent applications, otherwise separate uncontested portion. -/
def uncontestedProvisionsAdoptionCompliant
    (hasValidApplication unchangedWholeSecondDraft adoptsUncontestedProvisionsOnly withdrawalRequiredChangesOnly : Prop) : Prop :=
   (hasValidApplication → adoptsUncontestedProvisionsOnly ∧ withdrawalRequiredChangesOnly) ∧ (¬ hasValidApplication → unchangedWholeSecondDraft)

/-- Section 136. Contested provisions kept apart with only separation-related changes, subject to same-electorate rule. -/
def contestedProvisionAdoptionCompliant
    (validApplication separateFromUncontestedBylaw separateFromOtherContestedProvisionsOrSection137Applies changesOnlyToRemoveExcludedProvisions : Prop) : Prop :=
  validApplication → separateFromUncontestedBylaw ∧ separateFromOtherContestedProvisionsOrSection137Applies ∧ changesOnlyToRemoveExcludedProvisions

/-- Section 136.0.1. Replacement by-law subject to all qualified voters and adjusted period starts. -/
def replacementBylawVoterApprovalCompliant
    (replacementUnder110TenOne approvedByAllQualifiedVotersThroughApplicableProcedure : Prop) : Prop :=
  replacementUnder110TenOne → approvedByAllQualifiedVotersThroughApplicableProcedure

/-- Section 136.1. Affected electorate selected by underlying section 130 application type. -/
def separateBylawElectorateCompliant
    (separateBylawUnder136 applicableSection130ParagraphKnown submittedToCorrectStatutoryElectorate : Prop) : Prop :=
  separateBylawUnder136 → applicableSection130ParagraphKnown ∧ submittedToCorrectStatutoryElectorate

/-- Section 137. Multiple contested provisions may be grouped only for identical electorate. -/
def contestedProvisionsMayBeCombined
    (eachWouldRequireSameQualifiedVoterGroup : Prop) : Prop :=
  eachWouldRequireSameQualifiedVoterGroup

/-- Section 137.1. Sections 137.2–137.8 apply where RCM plan in force. -/
def rcmConformityProcessApplies
    (rcmPlanInForceInMunicipalTerritory : Prop) : Prop :=
  rcmPlanInForceInMunicipalTerritory

/-- Section 137.2. Transmission of adopted by-law with branches for voter approval and compulsory early transmission. -/
def adoptedPlanningBylawTransmissionCompliant
    (promptCertifiedBylawAndResolutionSentToRcm voterApprovalRequired sentAfterVoterApproval councilChoosesAdoptionTransmission periodsDelayedUnder136ZeroOne sentAfterAdoption informedRcmOfVoterApprovalRequirement : Prop) : Prop :=
  promptCertifiedBylawAndResolutionSentToRcm ∧ (voterApprovalRequired → ((sentAfterVoterApproval ∧ ¬ periodsDelayedUnder136ZeroOne) ∨ (sentAfterAdoption ∧ (councilChoosesAdoptionTransmission ∨ periodsDelayedUnder136ZeroOne) ∧ informedRcmOfVoterApprovalRequirement)))

/-- Section 137.3. RCM approval, withholding or opinion-refusal and 120-day decision clock. -/
def conformityDispositionCompliant
    (daysAfterTransmission : Nat) (conforms failureToMakeConcordanceAmendment proposedAmendmentAddressesConcordanceFailure prescribedPublicInterestNecessity : Prop) (disposition : ConformityDisposition) : Prop :=
  daysAfterTransmission ≤ 120 ∧ (if disposition = .refuseOpinion then failureToMakeConcordanceAmendment ∧ ¬ proposedAmendmentAddressesConcordanceFailure ∧ ¬ prescribedPublicInterestNecessity else (¬ failureToMakeConcordanceAmendment ∨ proposedAmendmentAddressesConcordanceFailure ∨ prescribedPublicInterestNecessity) ∧ ((disposition = .approve ∧ conforms) ∨ (disposition = .withhold ∧ ¬ conforms)))

/-- Section 137.4. Commission application after withholding or missing opinion, except statutory default, with 15-day deadline. -/
def commissionAssessmentApplicationCompliant
    (approvalWithheldOrNoTimelyOpinion concordanceDefaultException certifiedResolutionAndBylawNotifiedToCommission certifiedResolutionNotifiedToRcm : Prop) (daysAfterApplicableTrigger : Nat) : Prop :=
  approvalWithheldOrNoTimelyOpinion ∧ ¬ concordanceDefaultException ∧ certifiedResolutionAndBylawNotifiedToCommission ∧ certifiedResolutionNotifiedToRcm ∧ daysAfterApplicableTrigger ≤ 15

/-- Section 137.4.0.1. Cured concordance default permits resending by resolution. -/
def bylawMayBeResent
    (councilResolution curedFailureLeadingToRefusal sendingConformsToAdapted137Two : Prop) : Prop :=
  councilResolution ∧ curedFailureLeadingToRefusal ∧ sendingConformsToAdapted137Two

/-- Section 137.4.1. Adopt the unobjectionable portion alone or alongside separate contentious portion. -/
def withheldBylawMayBeSeparated
    (rcmWithheld approvalAssessmentAlternative removesOnlyWithholdingElements optionalContestedPartContainsOnlyWithholdingElements : Prop) : Prop :=
  rcmWithheld ∧ approvalAssessmentAlternative ∧ removesOnlyWithholdingElements ∧ optionalContestedPartContainsOnlyWithholdingElements

/-- Section 137.5. Commission assessment within sixty days and notice to both levels. -/
def commissionAssessmentCompliant
    (daysAfterReceipt : Nat) (assessmentGiven copiedToMunicipalityAndRcm : Prop) : Prop :=
  daysAfterReceipt ≤ 60 ∧ assessmentGiven ∧ copiedToMunicipalityAndRcm

/-- Section 137.6. Mandatory replacement request after adverse assessment or no timely application. -/
def rcmMustRequestReplacement
    (municipalityOwesConcordanceBylaw adverseAssessment noTimelyAssessmentApplication : Prop) : Prop :=
  municipalityOwesConcordanceBylaw ∧ (adverseAssessment ∨ noTimelyAssessmentApplication)

/-- Section 137.7. Sections 124–133 disapplied for narrowly conforming replacement. -/
def replacementBylawConsultationExempt
    (rcmRequestedReplacementUnder137Six differencesOnlyForConformity : Prop) : Prop :=
  rcmRequestedReplacementUnder137Six ∧ differencesOnlyForConformity

/-- Section 137.8. RCM substitution, deemed municipal adoption and RCM approval with expenses reimbursable. -/
def rcmMaySubstituteConcordanceBylaw
    (municipalityMissedApplicableConcordanceDeadline : Prop) : Prop :=
  municipalityMissedApplicableConcordanceDeadline

/-- Section 137.15. Effective on conformity certificate or later prescribed date, plus deemed conformity and public notice. -/
def conformingBylawEffectiveDate
    (certificateDate effectiveDate : Nat) (laterDateProvided : Prop) : Prop :=
  effectiveDate = certificateDate ∨ (certificateDate < effectiveDate ∧ laterDateProvided)

/-- Section 137.16. Municipal commencement law where no plan, and replacement chronology guard. -/
def unplannedMunicipalityCommencementCompliant
    (noMetropolitanOrRcmPlan section123Bylaw appliesMunicipalCommencementLaw replacementUnder110TenOne replacementNotEarlierThanRevisedPlanningProgram : Prop) : Prop :=
   ((noMetropolitanOrRcmPlan ∧ section123Bylaw) → appliesMunicipalCommencementLaw) ∧ (replacementUnder110TenOne → replacementNotEarlierThanRevisedPlanningProgram)

/-- Section 137.17. Prompt certified copy and date notice to RCM, with substituted by-law exception. -/
def effectiveBylawTransmissionCompliant
    (alreadyEffective adoptedByRcmUnder137Eight promptCertifiedCopyAndCommencementNoticeSent : Prop) : Prop :=
   (alreadyEffective ∧ ¬ adoptedByRcmUnder137Eight) → promptCertifiedCopyAndCommencementNoticeSent

/-- Section 145.1. Council may regulate minor zoning/subdivision exemptions excluding use and occupancy density. -/
def minorExemptionBylawAllowed
    (advisoryPlanningCommittee zoningOrSubdivisionProvisions concernsUseOrOccupationDensity : Prop) : Prop :=
  advisoryPlanningCommittee ∧ zoningOrSubdivisionProvisions ∧ ¬ concernsUseOrOccupationDensity

/-- Section 145.2. Planning-program objectives required, with bar for specified safety/health/environment/welfare restricted contexts. -/
def minorExemptionPlanningScopePermitted
    (respectsPlanningProgramAims speciallyRestrictedPlace coveredRestrictionProvision : Prop) : Prop :=
  respectsPlanningProgramAims ∧ ¬ (speciallyRestrictedPlace ∧ coveredRestrictionProvision)

/-- Section 145.3. Procedure and fees, identified zones and eligible provisions must be prescribed. -/
def minorExemptionBylawContentsCompliant
    (providesProcedureAndFees identifiesEligibleZones listsEligibleBylawProvisions : Prop) : Prop :=
  providesProcedureAndFees ∧ identifiesEligibleZones ∧ listsEligibleBylawProvisions

/-- Section 145.4. Serious prejudice and protected interests gate. Agricultural inconvenience alone may be allowed. -/
def minorExemptionGrantGate
    (enablingBylawInForce seriousPrejudice interferesWithNeighbourOwnership increasesSafetyOrHealthRisk harmsEnvironmentOrGeneralWellBeing : Prop) : Prop :=
  enablingBylawInForce ∧ seriousPrejudice ∧ ¬ (interferesWithNeighbourOwnership ∨ increasesSafetyOrHealthRisk ∨ harmsEnvironmentOrGeneralWellBeing)

/-- Section 145.5. Minor exemption can extend to qualifying work in progress or completed. -/
def minorExemptionMayCoverExistingWork
    (workInProgressOrCompleted buildingPermitAuthorized workDoneInGoodFaith : Prop) : Prop :=
  workInProgressOrCompleted ∧ buildingPermitAuthorized ∧ workDoneInGoodFaith

/-- Section 145.6. Fifteen-day published notice, applicant cost and requisite disclosure. -/
def minorExemptionNoticeCompliant
    (daysBeforeCouncilSitting : Nat) (publishedUnderMunicipalLaw atApplicantExpense givesSittingDetails natureAndConsequences immovableAddressOrCadastre statesInterestedPersonsMayBeHeard : Prop) : Prop :=
  15 ≤ daysBeforeCouncilSitting ∧ publishedUnderMunicipalLaw ∧ atApplicantExpense ∧ givesSittingDetails ∧ natureAndConsequences ∧ immovableAddressOrCadastre ∧ statesInterestedPersonsMayBeHeard

/-- Section 145.7. Committee advice and applicant notice, and RCM transmission for special places. -/
def minorExemptionDecisionCompliant
    (committeeAdviceReceived councilResolution sentCopyToApplicant specialRestrictedPlace transmittedToRcm : Prop) : Prop :=
  committeeAdviceReceived ∧ councilResolution ∧ sentCopyToApplicant ∧ (specialRestrictedPlace → transmittedToRcm)

/-- Section 145.8. Permit or certificate issued after certified resolution and applicable conditions are met. -/
def permitAfterExemptionRequired
    (certifiedCouncilResolutionPresented requirementsExceptExemptedProvisionsMet conditionsDueAtApplicationMet : Prop) : Prop :=
  certifiedCouncilResolutionPresented ∧ requirementsExceptExemptedProvisionsMet ∧ conditionsDueAtApplicationMet

/-- Section 145.9. Enabling by-law may require zone development program on planning by-law amendment application. -/
def comprehensiveProgramBylawAllowed
    (advisoryPlanningCommittee amendmentApplicationConcernsZone : Prop) : Prop :=
  advisoryPlanningCommittee ∧ amendmentApplicationConcernsZone

/-- Section 132. Additional detail if the notice identifies the provision and its object. -/
def describedProvisionNoticeDetailCompliant (describesCoveredProvisionObject
    namesApplicableZonesAndMentionsContiguousZones separateZoneDeemingApplies
    identifiesSeparateZoneProvisions : Prop) : Prop :=
  describesCoveredProvisionObject →
    namesApplicableZonesAndMentionsContiguousZones ∧
      (separateZoneDeemingApplies → identifiesSeparateZoneProvisions)

/-- Section 134. The ordinary adoption duty does not apply when a second draft is required. -/
def ordinaryAdoptionDutyApplies (hearingHeld secondDraftRequired : Prop) : Prop :=
  hearingHeld ∧ ¬ secondDraftRequired

/-- Section 136.0.1. Start the adjusted statutory periods the day after the applicable event. -/
def replacementVoterClockStarts (applicableTriggerDay startDay : Nat) : Prop :=
  startDay = applicableTriggerDay + 1

/-- Sections 136.0.1, 137.3 and 137.5. The window runs from the applicable refusal or assessment. -/
def newReplacementBylawWithinWindow (daysAfterApplicableRefusalOrAdverseAssessment : Nat) :
    Prop :=
  daysAfterApplicableRefusalOrAdverseAssessment ≤ 90

inductive ReferendumApplicationOrigin where
  | paragraphTwo | paragraphThree | paragraphFour | paragraphFive | paragraphSix

/-- Section 136.1. Legal voter geography by originating paragraph of section 130. -/
def statutoryElectorateMatched (origin : ReferendumApplicationOrigin)
    (allQualifiedVoters groupOrTerritoryZones affectedOriginAndContiguousZones
      applicableZoneAndValidContiguousZones applicableSectorAndValidContiguousAreas : Prop) : Prop :=
  match origin with
  | .paragraphTwo => allQualifiedVoters
  | .paragraphThree => groupOrTerritoryZones
  | .paragraphFour => affectedOriginAndContiguousZones
  | .paragraphFive => applicableZoneAndValidContiguousZones
  | .paragraphSix => applicableSectorAndValidContiguousAreas

/-- Section 137.2. Notify the RCM of the date of subsequent deemed voter approval. -/
def subsequentVoterApprovalNoticeCompliant (approvalDeemed noticeWithDatePromptlySent : Prop) :
    Prop :=
  approvalDeemed → noticeWithDatePromptlySent

/-- Sections 137.3 and 137.5. Certificate depends on conformity, voter approval where required,
and the planning-program revision certificate for a statutory replacement by-law. -/
def conformityCertificateIssuable (approvedOrPositiveAssessment voterApprovalNeeded
    subsequentApprovalNoticeReceived replacementUnder110TenOne revisionCertificateIssued :
    Prop) : Prop :=
  approvedOrPositiveAssessment ∧ (voterApprovalNeeded → subsequentApprovalNoticeReceived) ∧
    (replacementUnder110TenOne → revisionCertificateIssued)

/-- Section 137.4.1. Contested part may go to Commission and retains referendum electorate. -/
def separatedBylawApprovalCompliant (contestedProvisionsPreviouslyTriggeredReferendum
    submittedToSameQualifiedVoters : Prop) : Prop :=
  contestedProvisionsPreviouslyTriggeredReferendum → submittedToSameQualifiedVoters

/-- Section 137.6. Replacement period runs from transmission of certified RCM resolution. -/
def replacementPeriodCompliant (daysFromCertifiedResolutionSent : Nat) : Prop :=
  45 ≤ daysFromCertifiedResolutionSent

/-- Section 137.8. RCM must issue and transmit certified substitution documents. -/
def substitutionFollowUpCompliant (certificateIssued certifiedBylawResolutionAndCertificateSent
    expensesReimbursed : Prop) : Prop :=
  certificateIssued ∧ certifiedBylawResolutionAndCertificateSent ∧ expensesReimbursed

/-- Section 145.7. Non-exempt RCM reviews qualifying special-place exemptions within ninety days. -/
def rcmExemptionReviewAvailable (specialRestrictedPlace cityExcludedFromReview
    rcmConsidersSafetyHealthEnvironmentalOrWelfareRiskOrHarm : Prop)
    (daysAfterReceipt : Nat) : Prop :=
  specialRestrictedPlace ∧ ¬ cityExcludedFromReview ∧
    rcmConsidersSafetyHealthEnvironmentalOrWelfareRiskOrHarm ∧ daysAfterReceipt ≤ 90

def rcmDisallowanceAvailable (reviewAvailable cannotReduceRiskOrHarm : Prop) : Prop :=
  reviewAvailable ∧ cannotReduceRiskOrHarm

def specialPlaceExemptionEffective (noticeRcmDeclinesReview conditionsResolutionInForce
    reviewPeriodExpiredWithoutIntervention : Prop) : Prop :=
  noticeRcmDeclinesReview ∨ conditionsResolutionInForce ∨ reviewPeriodExpiredWithoutIntervention

end QuebecLaw.LandUsePlanning.Provisions406To450
