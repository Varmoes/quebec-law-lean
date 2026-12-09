namespace QuebecLaw.AdministrativeJustice.EvidenceDecisionsAndAppeal

/-- Section 138. Tribunal may subject admission of evidence to prior communication rules. -/
def admissionMayBeConditional
    (priorCommunicationRule : Prop) : Prop :=
  priorCommunicationRule

/-- Section 139. Discretionary refusal for irrelevant evidence or evidence unlikely to advance justice. -/
def evidenceRefusalAvailable
    (relevant advancesInterestsOfJustice : Prop) : Prop :=
  ¬ relevant ∨ ¬ advancesInterestsOfJustice

/-- Section 140. Unpublished implementing instrument must be pleaded unless law provides otherwise. -/
def unpublishedInstrumentMustBePleaded
    (statutoryInstrument publishedAsRequired lawProvidesOtherwise : Prop) : Prop :=
  statutoryInstrument ∧ ¬ publishedAsRequired ∧ ¬ lawProvidesOtherwise

/-- Section 141. Notice of generally recognized facts or opinions and information within member or division specialization. -/
def specializedJudicialNoticeRequired
    (generallyRecognizedFact specializedOpinionOrInformation : Prop) : Prop :=
  generallyRecognizedFact ∨ specializedOpinionOrInformation

/-- Section 142. Observe party-response obligation for member-noticed grounds, subject to statutory fact and waiver exceptions. -/
def noticedGroundReliancePermitted
    (noticedFactUnder140 partiesHadOpportunityOrWaived : Prop) : Prop :=
  noticedFactUnder140 ∨ partiesHadOpportunityOrWaived

/-- Section 143. Written record and notice to parties on knowledge of valid recusal cause. -/
def recusalDisclosureSatisfied
    (knowsValidCause writtenInRecord partiesAdvised : Prop) : Prop :=
  knowsValidCause → (writtenInRecord ∧ partiesAdvised)

/-- Section 144. Prompt pre-decision recusal application based on good reason and addressed to president. -/
def recusalApplicationGate
    (madeBeforeDecision actedPromptly goodReasonBelievesCause directedToPresident : Prop) : Prop :=
  madeBeforeDecision ∧ actedPromptly ∧ goodReasonBelievesCause ∧ directedToPresident

/-- Section 145. Multi-member decision by majority of those who heard the matter. -/
def multiMemberMajority
    (supporters heardMatter : Nat) : Prop :=
  supporters ≤ heardMatter ∧ heardMatter < 2 * supporters

/-- Section 146. Decision within three months of advisement or proper extension. -/
def decisionDeadlineSatisfied
    (withinThreeMonths presidentGrantedExtension sufficientReason withinExtension : Prop) : Prop :=
  withinThreeMonths ∨ (presidentGrantedExtension ∧ sufficientReason ∧ withinExtension)

/-- Section 147. Remaining members who heard matter may decide if quorum remains. -/
def remainingMembersMayDecide
    (matterWithdrawn remainingHearingMembersConstituteQuorum : Prop) : Prop :=
  matterWithdrawn ∧ remainingHearingMembersConstituteQuorum

/-- Section 148. Section 147 applies to undecided case when original member leaves office. -/
def withdrawalRulesApplyOnDeparture
    (memberHeardMatter unresolvedWhenCeasedOffice : Prop) : Prop :=
  memberHeardMatter ∧ unresolvedWhenCeasedOffice

/-- Section 149. Authorized decision maker may rely on oral hearing record with parties’ consent. -/
def oralRecordRelianceAvailable
    (eligibleSubstitute partiesConsent relevantOralRecord : Prop) : Prop :=
  eligibleSubstitute ∧ partiesConsent ∧ relevantOralRecord

/-- Section 150. Authorized replacement may sign minute of decision given at hearing if original cannot sign. -/
def substituteSignatureAvailable
    (originalUnableOrCeased cannotSignDecisionMinute authorizedDesignation : Prop) : Prop :=
  originalUnableOrCeased ∧ cannotSignDecisionMinute ∧ authorizedDesignation

/-- Section 151. Decision states in-camera or restricted disclosure, publication or dissemination order expressly. -/
def protectiveOrderRecorded
    (coveredProtectiveOrder expresslyStatedInDecision : Prop) : Prop :=
  coveredProtectiveOrder → expresslyStatedInDecision

/-- Section 152. Send decision copies to parties and other recipients prescribed by law. -/
def decisionCopyDistributionSatisfied
    (sentToEveryParty sentToOtherStatutoryRecipients : Prop) : Prop :=
  sentToEveryParty ∧ sentToOtherStatutoryRecipients

/-- Section 153. Original member may correct clerical error, with authorized substitute upon party application if unavailable. -/
def clericalCorrectionPermitted
    (clericalError originalMemberActs originalUnavailable partyApplies designatedSubstituteActs : Prop) : Prop :=
  clericalError ∧ ((originalMemberActs ∧ ¬ originalUnavailable) ∨ (originalUnavailable ∧ partyApplies ∧ designatedSubstituteActs))

/-- Section 154. Review or revocation for qualifying new fact, inability to be heard, or invalidating defect with different decision makers on that ground. -/
def decisionReviewGround
    (application qualifyingNewFact sufficientReasonNotHeard invalidatingDefect distinctDecisionMakers : Prop) : Prop :=
  application ∧ (qualifyingNewFact ∨ sufficientReasonNotHeard ∨ (invalidatingDefect ∧ distinctDecisionMakers))

/-- Section 155. Reasonable-time motion to secretariat identifies decision, grounds and required information. -/
def reviewMotionFiled
    (filedAtSecretariat withinReasonableTime decisionAndGroundsStated proceduralAdditionalInformation : Prop) : Prop :=
  filedAtSecretariat ∧ withinReasonableTime ∧ decisionAndGroundsStated ∧ proceduralAdditionalInformation

/-- Section 156. Decision enforceable on notice according to its terms. -/
def decisionExecutoryUnderTerms
    (partiesReceivedCopyOrAdvised conditionsMet : Prop) : Prop :=
  partiesReceivedCopyOrAdvised ∧ conditionsMet

/-- Section 157. Contravention of executory decision or order is contempt ground. -/
def contemptGround
    (decisionOrOrderExecutory contravened : Prop) : Prop :=
  decisionOrOrderExecutory ∧ contravened

/-- Section 158. Textual bar on review or injunction with jurisdiction exception. -/
def privativeClauseBarsRelief
    (againstTribunalOrOfficialMember judicialReviewOrInjunction questionOfJurisdiction : Prop) : Prop :=
  againstTribunalOrOfficialMember ∧ judicialReviewOrInjunction ∧ ¬ questionOfJurisdiction

/-- Section 159. Appeal to Court of Québec for two named fields, with leave and irrespective of amount. -/
def courtOfQuebecAppealAvailable
    (immovablePropertyDivision agriculturalLandProtection leaveGranted oughtBeSubmitted : Prop) : Prop :=
  (immovablePropertyDivision ∨ agriculturalLandProtection) ∧ leaveGranted ∧ oughtBeSubmitted

/-- Section 160. File in location of property within 30 days, or valid inability-to-act extension, with specified materials. -/
def leaveFilingSatisfied
    (daysSinceDecision : Nat) (properCourtOffice decisionCopy contestationDocumentsRequired contestationDocumentsAttached unableToAct extendedAndWithinExtension : Prop) : Prop :=
  properCourtOffice ∧ decisionCopy ∧ (contestationDocumentsRequired → contestationDocumentsAttached) ∧ (daysSinceDecision ≤ 30 ∨ (unableToAct ∧ extendedAndWithinExtension))

/-- Section 161. Serve and file leave motion with presentation notice, conclusions and summary grounds. -/
def leaveApplicationServiceSatisfied
    (presentationNotice servedAdverseParty filedInCourtOffice conclusionsAndSummaryGrounds : Prop) : Prop :=
  presentationNotice ∧ servedAdverseParty ∧ filedInCourtOffice ∧ conclusionsAndSummaryGrounds

end QuebecLaw.AdministrativeJustice.EvidenceDecisionsAndAppeal
