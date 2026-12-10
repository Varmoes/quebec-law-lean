namespace QuebecLaw.HealthInformation.OversightInvestigationsAndReview

/-- Section 116. Entry and inspection powers. -/
def inspectionEntryAuthorized (authorizedInspector premisesWhereBodyConductsActivities reasonableTime inInspectionFunction : Prop) : Prop :=
  authorizedInspector ∧ premisesWhereBodyConductsActivities ∧ reasonableTime ∧ inInspectionFunction

/-- Section 117. Identification and authority certificate. -/
def inspectorDutyComplies (requestedIdentification producedIdentityAndCertificate : Prop) : Prop :=
  requestedIdentification → producedIdentityAndCertificate

/-- Section 118. Designation for penal investigation. -/
def penalInvestigationDesignationAvailable (commissionDesignated matterConcernsApplicationOfActOrRegulations : Prop) : Prop :=
  commissionDesignated ∧ matterConcernsApplicationOfActOrRegulations

/-- Section 119. Investigator credentials and immunity. -/
def penalInvestigatorDutyComplies (designatedUnder118 requestedIdentification producedIdentityAndCertificate : Prop) : Prop :=
  designatedUnder118 ∧ requestedIdentification → producedIdentityAndCertificate

/-- Section 120. Administrative investigation and anonymous complaint. -/
def administrativeInvestigationAvailable (ownInitiativeOrComplaint matterConcernsInformationProtectionOrBodyPractice : Prop) : Prop :=
  ownInitiativeOrComplaint ∧ matterConcernsInformationProtectionOrBodyPractice

/-- Section 121. Anti-reprisal safeguards. -/
def reprisalProhibited (reprisal forGoodFaithComplaintOrCooperation threat toDissuadeComplaintOrCooperation : Prop) : Prop :=
  (reprisal ∧ forGoodFaithComplaintOrCooperation) ∨ (threat ∧ toDissuadeComplaintOrCooperation)

/-- Section 122. Formal demand and compliance deadline. -/
def formalDemandTriggersDuty (commissionFormalDemand appropriatelyNotified verifiesCompliance reasonableSpecifiedTime : Prop) : Prop :=
  commissionFormalDemand ∧ appropriatelyNotified ∧ verifiesCompliance ∧ reasonableSpecifiedTime

/-- Section 123. Confidentiality incident orders and emergency exception. -/
def confidentialityIncidentOrderAvailable (incidentBroughtToCommission protectsGrantedRights priorOpportunityToSubmitObservations urgentActionOrIrreparableInjury : Prop) : Prop :=
  incidentBroughtToCommission ∧ protectsGrantedRights ∧ (priorOpportunityToSubmitObservations ∨ urgentActionOrIrreparableInjury)

/-- Section 124. Recommendations and orders after investigation. -/
def postInvestigationRemedyAvailable (nonAdversarialInvestigationCompleted offeredBodyOpportunityToSubmitObservations measureProtectsInformation reasonableSpecifiedTime : Prop) : Prop :=
  nonAdversarialInvestigationCompleted ∧ offeredBodyOpportunityToSubmitObservations ∧ measureProtectsInformation ∧ reasonableSpecifiedTime

/-- Section 125. Duty to furnish implementation information. -/
def bodyInformationDutyApplies (body commissionRequestedInformationOnImplementation : Prop) : Prop :=
  body ∧ commissionRequestedInformationOnImplementation

/-- Section 126. Investigation powers and immunity. -/
def investigativeCommissionerPowerApplies (commissionMemberOrEntrustedInvestigator powersOfPublicInquiryCommissioner powerToOrderImprisonment : Prop) : Prop :=
  commissionMemberOrEntrustedInvestigator ∧ powersOfPublicInquiryCommissioner ∧ ¬ powerToOrderImprisonment

/-- Section 127. Enforceability of oversight orders. -/
def oversightOrderEnforceable (orderIssuedByOversightDivision section147ConditionsMet : Prop) : Prop :=
  orderIssuedByOversightDivision ∧ section147ConditionsMet

/-- Section 128. Judicial contestation, deadlines and service. -/
def oversightOrderChallengeComplies (directlyInterested contestedOversightOrder filedInCourtOfQuebec specifiedQuestions servedCommissionAndOtherApplicableParties : Prop) (daysFromNotificationToFiling daysFromFilingToService : Nat) : Prop :=
  directlyInterested ∧ contestedOversightOrder ∧ filedInCourtOfQuebec ∧ specifiedQuestions ∧ servedCommissionAndOtherApplicableParties ∧ daysFromNotificationToFiling ≤ 30 ∧ daysFromFilingToService ≤ 10

/-- Section 129. Adjudicative officials. -/
def adjudicativePowerAssigned (chair adjudicativeViceChair assignedAdjudicativeMember : Prop) : Prop :=
  chair ∨ adjudicativeViceChair ∨ assignedAdjudicativeMember

/-- Section 130. Proportionality for parties and Commission. -/
def proceduralProportionalityComplies (partyActionsPleadingsAndEvidenceProportionate commissionManagementAndOrdersProportionate properAdministrationOfJusticeConsidered : Prop) : Prop :=
  partyActionsPleadingsAndEvidenceProportionate ∧ commissionManagementAndOrdersProportionate ∧ properAdministrationOfJusticeConsidered

/-- Section 131. Single member adjudicative powers. -/
def memberMayExercisePowerAlone (commissionMember : Prop) (sectionNumber : Nat) : Prop :=
  commissionMember ∧ sectionNumber ∈ [132, 134, 135, 146, 149]

/-- Section 132. Review grounds, filing deadline and relief. -/
def reviewApplicationTimely (eligibleAccessRectificationOrModeDecision commissionGrantedReliefForReasonableCause : Prop) (daysFromDecisionOrResponseExpiry : Nat) : Prop :=
  eligibleAccessRectificationOrModeDecision ∧ (daysFromDecisionOrResponseExpiry ≤ 30 ∨ commissionGrantedReliefForReasonableCause)

/-- Section 133. Written application, brief grounds and notice. -/
def reviewApplicationFormalitiesComply (written briefReasons statedBodyNotifiedByCommission : Prop) : Prop :=
  written ∧ briefReasons ∧ statedBodyNotifiedByCommission

/-- Section 134. Authority to disregard abusive or disruptive requests. -/
def disregardRequestAuthorizationAvailable (obviouslyAbusiveByNumberRepetitionOrSystematicNature processingCouldSeriouslyInterfere : Prop) (daysFromMostRecentRequest : Nat) : Prop :=
  (obviouslyAbusiveByNumberRepetitionOrSystematicNature ∨ processingCouldSeriouslyInterfere) ∧ daysFromMostRecentRequest ≤ 30

/-- Section 135. Refusal or cessation and leave restrictions. -/
def frivolousMatterRefusalAvailable (reasonableCauseFrivolousOrBadFaithOrClearlyPurposeless : Prop) : Prop :=
  reasonableCauseFrivolousOrBadFaithOrClearlyPurposeless

/-- Section 136. Staff assistance with review application. -/
def reviewDraftingAssistanceRequired (interestedPersonNeedsAssistance : Prop) : Prop :=
  interestedPersonNeedsAssistance

/-- Section 137. Review examination and observations where agreement impossible. -/
def reviewObservationDutyApplies (commissionOfOpinionAgreementImpossible : Prop) : Prop :=
  commissionOfOpinionAgreementImpossible

/-- Section 138. Procedure and proof regulation. -/
def procedureRegulationComplies (regulationMade promotesAccessibilityQualityAndPromptness timeFromFilingToHearingSpecified submittedToGovernmentForApproval : Prop) : Prop :=
  regulationMade ∧ promotesAccessibilityQualityAndPromptness ∧ timeFromFilingToHearingSpecified ∧ submittedToGovernmentForApproval

/-- Section 139. Information required for examination. -/
def informationDemandForReviewAvailable (commissionConsidersInformationNecessaryForExamination : Prop) : Prop :=
  commissionConsidersInformationNecessaryForExamination

/-- Section 140. Use of technological means and in-person exception. -/
def technologicalMeansAvailableForProceeding (meansAvailableToParties meansAvailableToCommission : Prop) : Prop :=
  meansAvailableToParties ∧ meansAvailableToCommission

/-- Section 141. Burden of proof for contested rectification. -/
def bodyHasRectificationBurden (rectificationContested obtainedDirectlyFromSubject obtainedWithSubjectConsent : Prop) : Prop :=
  rectificationContested ∧ ¬ obtainedDirectlyFromSubject ∧ ¬ obtainedWithSubjectConsent

/-- Section 142. Written reasoned decision and proof of receipt. -/
def decisionFormComplies (written reasonsGiven copySentByMeansProvingReceiptDate : Prop) : Prop :=
  written ∧ reasonsGiven ∧ copySentByMeansProvingReceiptDate

/-- Section 143. Review powers and protective orders. -/
def reviewProtectiveOrderAvailable (withinCommissionJurisdiction consideredAppropriateToProtectPartyRights : Prop) : Prop :=
  withinCommissionJurisdiction ∧ consideredAppropriateToProtectPartyRights

/-- Section 144. Review timeliness, extension and removal. -/
def reviewDecisionTimingComplies (withinThreeMonthsOfAdvisement validChairExtensionForSeriousReasons : Prop) : Prop :=
  withinThreeMonthsOfAdvisement ∨ validChairExtensionForSeriousReasons


/-- Section 121. Specified adverse employment measures trigger a presumption of reprisal. -/
def employmentReprisalPresumed
    (demotion suspension dismissal transfer otherDisciplinaryMeasureAdverselyAffectsEmployment :
      Prop) : Prop :=
  demotion ∨ suspension ∨ dismissal ∨ transfer ∨ otherDisciplinaryMeasureAdverselyAffectsEmployment

/-- Section 128. Only the urgent judicial exception suspends execution on a contestation. -/
def contestationStaysExecution
    (judgeOrderedStay motionHeardAndJudgedUrgently urgencyOrSeriousIrreparableRisk : Prop) : Prop :=
  judgeOrderedStay ∧ motionHeardAndJudgedUrgently ∧ urgencyOrSeriousIrreparableRisk

end QuebecLaw.HealthInformation.OversightInvestigationsAndReview
