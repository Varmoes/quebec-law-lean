namespace QuebecLaw.LandUsePlanning.Provisions316To360

/-- A-19.1, s. 109. Municipal authority to amend planning program through prescribed procedure. -/
def planningProgramAmendmentWithinPower (municipalCouncil followsDivisionProcedure : Prop) : Prop :=
  municipalCouncil ∧ followsDivisionProcedure

/-- A-19.1, s. 109.1. Initial draft and certified dispatch to two recipient classes. -/
def draftPlanningAmendmentDispatchComplies (draftAdopted certifiedDraftAndResolution sentToContiguousMunicipalities sentToRcm : Prop) : Prop :=
  draftAdopted ∧ certifiedDraftAndResolution ∧ sentToContiguousMunicipalities ∧ sentToRcm

/-- A-19.1, s. 109.2. Chairing and date, place and time authority. -/
def planningPublicMeetingArrangementsComply (mayorOrDesignatedCouncilMemberPresides settingsByCouncilOrAuthorizedClerk : Prop) : Prop :=
  mayorOrDesignatedCouncilMemberPresides ∧ settingsByCouncilOrAuthorizedClerk

/-- A-19.1, s. 109.3. Fifteen-day notice with posting and publication. -/
def planningMeetingNoticeTimingComplies (daysBeforeMeeting : Nat) (postingAndPublicationCompleted : Prop) : Prop :=
  15 ≤ daysBeforeMeeting ∧ postingAndPublicationCompleted

/-- A-19.1, s. 109.4. Explanation and opportunity to be heard. -/
def planningMeetingConductComplies (draftAndConsequencesExplained willingPersonsAndBodiesHeard : Prop) : Prop :=
  draftAndConsequencesExplained ∧ willingPersonsAndBodiesHeard

/-- A-19.1, s. 109.5. Post-meeting adoption by majority of council members. -/
def planningAmendmentAdoptionComplies (afterPublicMeeting majorityOfCouncilMembers : Prop) : Prop :=
  afterPublicMeeting ∧ majorityOfCouncilMembers

/-- A-19.1, s. 109.6. Post-adoption certified copy transmission when RCM plan is in force. -/
def rcmAmendmentTransmissionRequired (rcmPlanInForce byLawAdopted : Prop) : Prop :=
  rcmPlanInForce ∧ byLawAdopted

/-- A-19.1, s. 109.7. Conformity grounds subject to failure-to-act gate. -/
def rcmAmendmentApprovalGrounds (conformingToObjectives conformsToComplementaryDocument noFailureOrStatutoryException : Prop) : Prop :=
  conformingToObjectives ∧ conformsToComplementaryDocument ∧ noFailureOrStatutoryException

/-- A-19.1, s. 109.8. Commission referral after withheld approval or lapse. -/
def commissionReferralAvailable (approvalWithheld noOpinionWithinStatutoryPeriod : Prop) : Prop :=
  approvalWithheld ∨ noOpinionWithinStatutoryPeriod

/-- A-19.1, s. 109.8.0.1. Resubmission by resolution after remedy. -/
def rcmAmendmentResubmissionPermitted (remediedFailure councilResolution : Prop) : Prop :=
  remediedFailure ∧ councilResolution

/-- A-19.1, s. 109.8.1. Severance route after refusal. -/
def municipalByLawSplitPermitted (approvalWithheld undisputedElementsSeparated disputedElementsSeparatelyIfAdopted : Prop) : Prop :=
  approvalWithheld ∧ undisputedElementsSeparated ∧ disputedElementsSeparatelyIfAdopted

/-- A-19.1, s. 109.9. Sixty-day assessment deadline. -/
def commissionConformityAssessmentTimely (daysSinceReceipt : Nat) : Prop :=
  daysSinceReceipt ≤ 60

/-- A-19.1, s. 109.10. RCM replacement request on two triggering outcomes. -/
def replacementRequestRequired (requiredConcordanceByLaw negativeAssessment noTimelyAssessmentApplication : Prop) : Prop :=
  requiredConcordanceByLaw ∧ (negativeAssessment ∨ noTimelyAssessmentApplication)

/-- A-19.1, s. 109.11. Procedure exemption for conformity-only replacement. -/
def narrowReplacementProcedureException (requestedUnder109_10 onlyChangesForConformity : Prop) : Prop :=
  requestedUnder109_10 ∧ onlyChangesForConformity

/-- A-19.1, s. 109.12. Substitute RCM adoption after missed statutory deadline. -/
def rcmMayAdoptInMunicipalitysPlace (concordanceByLawRequired municipalityMissedApplicableDeadline : Prop) : Prop :=
  concordanceByLawRequired ∧ municipalityMissedApplicableDeadline

/-- A-19.1, s. 110. Conformity certificate triggers force under existing RCM plan. -/
def municipalAmendmentInForceUnderRcmPlan (rcmPlanInForce certificateIssued : Prop) : Prop :=
  rcmPlanInForce ∧ certificateIssued

/-- A-19.1, s. 110.1. Municipal governing statute determines commencement absent RCM plan. -/
def municipalGoverningActControlsCommencement (noRcmPlanInForce : Prop) : Prop :=
  noRcmPlanInForce

/-- A-19.1, s. 110.2. Dispatch and exception when RCM itself adopted the by-law. -/
def effectiveByLawDispatchComplies (certifiedCopyAndDateNotice sentToContiguousMunicipalities rcmAdoptedInMunicipalitysPlace sentToRcm : Prop) : Prop :=
  certifiedCopyAndDateNotice ∧ sentToContiguousMunicipalities ∧ (rcmAdoptedInMunicipalitysPlace ∨ sentToRcm)

/-- A-19.1, s. 110.3. Ninety-day summary by publication or all-address distribution. -/
def effectiveByLawSummaryComplies (daysAfterForce : Nat) (summaryWithRequiredDetails publishedLocally transmittedToAllAddresses : Prop) : Prop :=
  daysAfterForce ≤ 90 ∧ summaryWithRequiredDetails ∧ (publishedLocally ∨ transmittedToAllAddresses)

/-- A-19.1, s. 110.3.1. Adapted revision procedure cross-references. -/
def planningRevisionImports (designatedSection109_1Through109_8_0_1 section109_9 designatedSection110Through110_3 : Prop) : Prop :=
  designatedSection109_1Through109_8_0_1 ∨ section109_9 ∨ designatedSection110Through110_3

/-- A-19.1, s. 110.3.2. Additional certified dispatch to territorially connected school bodies. -/
def schoolBodyRevisionCopiesRequired (section109_1Applies schoolTerritoryOverlaps : Prop) : Prop :=
  section109_1Applies ∧ schoolTerritoryOverlaps

/-- A-19.1, s. 110.4. Different deadlines for revision and amendment. -/
def planningConcordanceDeadlineMet (daysAfterForce : Nat) (revision : Bool) : Prop :=
  if revision then daysAfterForce ≤ 180 else daysAfterForce ≤ 90

/-- A-19.1, s. 110.10.1. Replacement adoption window on pain of nullity. -/
def replacementZoningTimingComplies (atOrAfterRevisionAdopted within180DaysAfterRevisionInForce : Prop) : Prop :=
  atOrAfterRevisionAdopted ∧ within180DaysAfterRevisionInForce

/-- A-19.1, s. 111. Two planning actions enabling interim control. -/
def municipalInterimControlProcessAvailable (draftAdopted resolutionOfIntentionToAdoptDraftSoon : Prop) : Prop :=
  draftAdopted ∨ resolutionOfIntentionToAdoptDraftSoon

/-- A-19.1, s. 112. Prohibition authority subject to statutory exceptions. -/
def interimProhibitionWithinScope (coveredActivity statutoryException : Prop) : Prop :=
  coveredActivity ∧ ¬ statutoryException

/-- A-19.1, s. 112.1. Permit route in the same resolution subject to conditions. -/
def interimProhibitionMayBeLifted (sameResolutionProvidesPermit compliesWithPermitConditions : Prop) : Prop :=
  sameResolutionProvidesPermit ∧ compliesWithPermitConditions

/-- A-19.1, s. 112.2. Interim by-law power and permitted special rules. -/
def interimControlByLawWithinScope (exercises112Or112_1 prescribesAuthorizedSpecialRules : Prop) : Prop :=
  exercises112Or112_1 ∨ prescribesAuthorizedSpecialRules

/-- A-19.1, s. 112.3. Dispatch requirements when an interim control by-law takes effect. -/
def effectiveInterimByLawDispatchComplies (certifiedCopyAndDateNotice sentToRcm sentToContiguousMunicipalities : Prop) : Prop :=
  certifiedCopyAndDateNotice ∧ sentToRcm ∧ sentToContiguousMunicipalities

/-- A-19.1, s. 112.4. Dispatch also applies after amendment or repeal. -/
def interimByLawChangeImportsDispatchDuty (amendsInterimControlByLaw repealsInterimControlByLaw : Prop) : Prop :=
  amendsInterimControlByLaw ∨ repealsInterimControlByLaw

/-- A-19.1, s. 112.5. Permit and certificate constraint for interim-controlled activities. -/
def ordinaryAuthorizationBarApplies (prohibitedUnderInterimRules needsInterimPermitOrCertificate obtainedInterimAuthorization : Prop) : Prop :=
  prohibitedUnderInterimRules ∨ (needsInterimPermitOrCertificate ∧ ¬ obtainedInterimAuthorization)

/-- A-19.1, s. 112.6. Ordinary lapse or earlier of later deadline and related by-law commencement. -/
def interimResolutionLapseDate (normalExpiry extendedExpiry byLawForceDate : Nat) (relatedByLawAdoptedWithinNinetyDays : Bool) : Nat :=
  if relatedByLawAdoptedWithinNinetyDays then min extendedExpiry byLawForceDate else normalExpiry

/-- A-19.1, s. 112.7. Later of two live dates for lapse absent prior repeal. -/
def interimByLawLapseDate (lastConcordanceByLawDate nonconcordanceDeterminationDate : Nat) : Nat :=
  max lastConcordanceByLawDate nonconcordanceDeterminationDate

/-- A-19.1, s. 112.8. Conflict rule displacing certain municipal prohibitions. -/
def interimProhibitionDisplaced (municipalRuleProhibits sameActivityAndTerritory responsibleBodyAuthorizesByPermit : Prop) : Prop :=
  municipalRuleProhibits ∧ sameActivityAndTerritory ∧ responsibleBodyAuthorizesByPermit

/-- A-19.1, s. 113. Territorial and subject-matter authority for zoning by-laws. -/
def zoningByLawScopePermitted (coversMunicipalTerritoryOrPart concernsEnumeratedZoningSubject : Prop) : Prop :=
  coversMunicipalTerritoryOrPart ∧ concernsEnumeratedZoningSubject

/-- A-19.1, s. 114. Temporary approval bar for proposed prohibited works or uses. -/
def zoningMotionApprovalBar (noticeOfMotionFiled prohibitedByProposedByLaw statutoryFreezeStillActive : Prop) : Prop :=
  noticeOfMotionFiled ∧ prohibitedByProposedByLaw ∧ statutoryFreezeStillActive

/-- A-19.1, s. 115. Territorial and subject-matter authority for subdivision by-laws. -/
def subdivisionByLawScopePermitted (coversMunicipalTerritoryOrPart concernsEnumeratedSubdivisionSubject : Prop) : Prop :=
  coversMunicipalTerritoryOrPart ∧ concernsEnumeratedSubdivisionSubject

/-- A-19.1, s. 116. Building permits subject to applicable local conditions. -/
def buildingPermitConditionsComply (coveredMunicipalByLaw prescribedConditionsMet : Prop) : Prop :=
  coveredMunicipalByLaw ∧ prescribedConditionsMet

/-- A-19.1, s. 117. Temporary permit restriction under a pending subdivision by-law. -/
def subdivisionMotionFreezeApplies (noticeOfMotionFiled prohibitedByProposedByLaw statutoryFreezeStillActive : Prop) : Prop :=
  noticeOfMotionFiled ∧ prohibitedByProposedByLaw ∧ statutoryFreezeStillActive

/-- A-19.1, s. 117.1. Cadastral approval prerequisites for parks, play areas or natural areas. -/
def parksConditionForCadastralOperationPermitted (coveredParkOrNaturalAreaPurpose section117_2Prerequisite : Prop) : Prop :=
  coveredParkOrNaturalAreaPurpose ∧ section117_2Prerequisite

end QuebecLaw.LandUsePlanning.Provisions316To360
