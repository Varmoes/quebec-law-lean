namespace QuebecLaw.ProfessionalCode.DisciplinaryHearingsAndAppeals

/-- Section 144. Right to full defence and absence hearing. -/
def hearingSafeguardsComply (fullDefencePermitted respondentAbsentAtScheduledHearing hearingHeldInAbsence : Prop) : Prop :=
  fullDefencePermitted ∧ (hearingHeldInAbsence → respondentAbsentAtScheduledHearing)

/-- Section 145. Amendment and consent. -/
def complaintAmendmentAllowed (partyRightsSafeguarded entirelyNewUnrelatedComplaint unanimousConsent : Prop) : Prop :=
  partyRightsSafeguarded ∧ (entirelyNewUnrelatedComplaint → unanimousConsent)

/-- Section 146. Witness and document summonses. -/
def summonsDutyComplies (councilOrPartyDeemsUseful ordinarySummonsSignedBySecretary : Prop) : Prop :=
  councilOrPartyDeemsUseful → ordinarySummonsSignedBySecretary

/-- Section 147. Witness compulsion power. -/
def witnessCompulsionPower (compelsAttendanceOrAnswersOrPunishesRefusal ordersImprisonment : Prop) : Prop :=
  compelsAttendanceOrAnswersOrPunishesRefusal ∧ ¬ ordersImprisonment

/-- Section 148. Administration of the oath. -/
def oathAdministrationComplies (councilMemberAdministeredOathToPartiesAndWitnesses : Prop) : Prop :=
  councilMemberAdministeredOathToPartiesAndWitnesses

/-- Section 149. Compelled answers and use privilege. -/
def testimonySafeguardsComply (allQuestionsAnswered evidenceUsedAgainstWitnessInAdjudication : Prop) : Prop :=
  allQuestionsAnswered ∧ ¬ evidenceUsedAgainstWitnessInAdjudication

/-- Section 149.0.1. Presumption of irrelevance. -/
def factsPresumedIrrelevant (coveredMisconductComplaint statutoryFactCategory : Prop) : Prop :=
  coveredMisconductComplaint ∧ statutoryFactCategory

/-- Section 149.1. Referral of qualifying judicial decisions. -/
def priorDecisionReferralAllowed (syndicBringsComplaint qualifyingFindingOfGuilt syndicConsidersPracticeRelated : Prop) : Prop :=
  syndicBringsComplaint ∧ qualifyingFindingOfGuilt ∧ syndicConsidersPracticeRelated

/-- Section 150. Penalty timing and absent-party notice. -/
def penaltyTimingComplies (absentParty noticeServed : Prop) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 60 ∧ (absentParty → noticeServed)

/-- Section 151. Costs against private complainants under the council’s general costs power. -/
def privateComplainantCostAwardAllowed (acquittedOnAllCharges excessiveFrivolousOrClearlyUnfounded : Prop) : Prop :=
  acquittedOnAllCharges ∧ excessiveFrivolousOrClearlyUnfounded

/-- Section 152. Exclusive first-instance jurisdiction. -/
def exclusiveFirstInstanceJurisdiction (section116Offence noApplicableProvision derogatoryActOrIncompatibleActivityIssue : Prop) : Prop :=
  section116Offence ∨ (noApplicableProvision ∧ derogatoryActOrIncompatibleActivityIssue)

/-- Section 153. Register and waived-recording minutes. -/
def minutesComply (minutesAndDecisionInRegister recordingWaived waiverAndHearingSummaryRecorded : Prop) : Prop :=
  minutesAndDecisionInRegister ∧ (recordingWaived → waiverAndHearingSummaryRecorded)

/-- Section 154. Ordinary decision form. -/
def decisionFormComplies (majority written signedBySupportingMembers conclusions reasons applicablePublicationBanStated : Prop) : Prop :=
  majority ∧ written ∧ signedBySupportingMembers ∧ conclusions ∧ reasons ∧ applicablePublicationBanStated

/-- Section 154.1. Decision deadline. -/
def decisionTimely (daysUnderAdvisement : Nat) : Prop :=
  daysUnderAdvisement ≤ 90

/-- Section 156. Fine range per offence. -/
def fineAmountAllowed (subsequentOffence : Bool) (dollars : Nat) : Prop :=
  if subsequentOffence then 5000 ≤ dollars ∧ dollars ≤ 125000 else 2500 ≤ dollars ∧ dollars ≤ 62500

/-- Section 157. Actual and deemed service. -/
def decisionServiceComplies (partyPresent servedUnderProcedure : Prop) (daysAfterDecision : Nat) : Prop :=
  partyPresent ∨ (servedUnderProcedure ∧ daysAfterDecision ≤ 10)

/-- Section 158. Service triggers enforcement for specified serious penalties. -/
def permanentPenaltyEnforceable (coveredPermanentPenaltyOrRevocation servedOnRespondent : Prop) : Prop :=
  coveredPermanentPenaltyOrRevocation ∧ servedOnRespondent

/-- Section 158.1. Eligible fine remittance recommendation grounds. -/
def fineRemittanceRecommendationAllowed (qualifyingPrivateComplaintExpenses qualifyingVictimTherapeuticCare : Prop) : Prop :=
  qualifyingPrivateComplaintExpenses ∨ qualifyingVictimTherapeuticCare

/-- Section 159. Temporary striking off until reimbursement. -/
def orderReimbursementStrikingOffApplies (orderPaidEntitledPerson fullyReimbursedPrincipalInterestCosts boardSuspendedStrikingOff : Prop) : Prop :=
  orderPaidEntitledPerson ∧ ¬ fullyReimbursedPrincipalInterestCosts ∧ ¬ boardSuspendedStrikingOff

/-- Section 160. Recommendations for refresher training and interim limits. -/
def refresherTrainingRecommendationAllowed (councilStatedReason : Prop) : Prop :=
  councilStatedReason

/-- Section 161. Ordinary restoration petition. -/
def ordinaryRestorationPetitionAllowed (qualifyingPenaltyInForce excludedMisconductStrikingOff servedOnSyndic : Prop) (serviceDaysBeforeFiling : Nat) : Prop :=
  qualifyingPenaltyInForce ∧ ¬ excludedMisconductStrikingOff ∧ servedOnSyndic ∧ 10 ≤ serviceDaysBeforeFiling

/-- Section 161.0.1. Special restoration petition. -/
def misconductRestorationPetitionComplies (coveredStrikingOff servedAllRequiredRecipients appropriateBehaviour compliedWithFinalEnforceableDecision preventionMeasuresTaken : Prop) (daysBeforePenaltyEnds serviceDaysBeforeFiling : Nat) : Prop :=
  coveredStrikingOff ∧ daysBeforePenaltyEnds ≤ 45 ∧ servedAllRequiredRecipients ∧ 10 ≤ serviceDaysBeforeFiling ∧ appropriateBehaviour ∧ compliedWithFinalEnforceableDecision ∧ preventionMeasuresTaken

/-- Section 161.1. Clerical correction routes. -/
def clericalCorrectionAllowed (clericalError ownInitiative executionCommenced motionServed appealLodged : Prop) : Prop :=
  clericalError ∧ ((ownInitiative ∧ ¬ executionCommenced) ∨ (motionServed ∧ ¬ appealLodged))

/-- Section 162. Constitution of the Professions Tribunal. -/
def tribunalCompositionComplies (courtOfQuebecJudgesDesignated chairAndViceChairDesignated : Prop) (judges : Nat) : Prop :=
  courtOfQuebecJudgesDesignated ∧ chairAndViceChairDesignated ∧ judges = 11

/-- Section 162.1. Chair compensation parity. -/
def chairCompensationComplies (sameAdditionalPayAsAssociateChiefJudge sameExpenseAllowance : Prop) : Prop :=
  sameAdditionalPayAsAssociateChiefJudge ∧ sameExpenseAllowance

/-- Section 163. Merits panel size and continuation. -/
def meritsPanelComplies (oneJudgeCeasedDuringHearing : Prop) (judges : Nat) : Prop :=
  judges = 3 ∨ (oneJudgeCeasedDuringHearing ∧ judges = 2)

/-- Section 164. Ordinary appeal filing requirements. -/
def ordinaryAppealFilingComplies (applicationServed detailedGrounds correctCourtOffice : Prop) (daysSinceService : Nat) : Prop :=
  applicationServed ∧ detailedGrounds ∧ correctCourtOffice ∧ daysSinceService ≤ 30

/-- Section 165. Tribunal inquiry powers and imprisonment exception. -/
def tribunalInquiryPowersApply (commissionerPower ordersImprisonment : Prop) : Prop :=
  commissionerPower ∧ ¬ ordersImprisonment

/-- Section 166. Default suspensive effect and exceptions. -/
def appealSuspendsExecution (appealPending withinNonSuspensiveCategory tribunalOrderedOtherwise effectiveProvisionalExecutionOrder : Prop) : Prop :=
  appealPending ∧ (withinNonSuspensiveCategory → tribunalOrderedOtherwise) ∧ ¬ effectiveProvisionalExecutionOrder

end QuebecLaw.ProfessionalCode.DisciplinaryHearingsAndAppeals
