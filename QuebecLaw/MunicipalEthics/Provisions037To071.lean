namespace QuebecLaw.MunicipalEthics.Provisions037To071

/-- E-15.1.0.1, s. 27: Decision or ongoing inquiry update within 90 days after evidence and arguments. -/
def MunicipalEthicsCommissionNinetyDayNoticeDutySatisfied (decisionSentToMemberAndMunicipality inquiryOngoing progressAndExpectedDecisionDateCommunicatedToMember : Prop) (daysSinceEvidenceAndArguments : Nat) : Prop :=
  daysSinceEvidenceAndArguments ≤ 90 ∧ (decisionSentToMemberAndMunicipality ∨ (inquiryOngoing ∧ progressAndExpectedDecisionDateCommunicatedToMember))

/-- E-15.1.0.1, s. 28: Clerk submits Commission decision at next regular sitting. -/
def MunicipalEthicsDecisionTabledAtNextRegularSitting (clerkReceivedDecision submittedAtFirstRegularSittingAfterReceipt : Prop) : Prop :=
  clerkReceivedDecision ∧ submittedAtFirstRegularSittingAfterReceipt

/-- E-15.1.0.1, s. 29: Protection from compelled testimony or document production on official information. -/
def MunicipalEthicsCommissionMemberEvidenceCompulsionBar (memberOfCommission officialFunctionInformation requestConcernsTestimonyOrDocument : Prop) : Prop :=
  memberOfCommission ∧ officialFunctionInformation ∧ requestConcernsTestimonyOrDocument

/-- E-15.1.0.1, s. 30: Official-capacity bar subject to jurisdiction exception. -/
def MunicipalEthicsOfficialActionReviewOrInjunctionBar (commissionOrMember actingOfficially proposedReviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  commissionOrMember ∧ actingOfficially ∧ proposedReviewOrInjunction ∧ ¬ jurisdictionQuestion

/-- E-15.1.0.1, s. 31: One available sanction is a penalty of up to $4,000. -/
def MunicipalEthicsCouncilMemberPenaltyCeilingSatisfied (coveredViolation : Prop) (proposedPenaltyDollars : Nat) : Prop :=
  coveredViolation ∧ proposedPenaltyDollars ≤ 4000

/-- E-15.1.0.1, s. 31.1: Report participation to both recipients within thirty days. -/
def MunicipalEthicsSanctionTrainingReportTimely (participatedInRequiredProgram reportedToCommissionAndMunicipalClerk : Prop) (daysAfterParticipation : Nat) : Prop :=
  participatedInRequiredProgram ∧ reportedToCommissionAndMunicipalClerk ∧ daysAfterParticipation ≤ 30

/-- E-15.1.0.1, s. 32: Commission may enforce covered decision following written notice and sixty-day opportunity. -/
def MunicipalEthicsCommissionMayExecuteUnfulfilledDecision (coveredDecisionUnexecuted writtenNoticeSentToMemberAndMunicipality : Prop) (daysAfterNotice : Nat) : Prop :=
  coveredDecisionUnexecuted ∧ writtenNoticeSentToMemberAndMunicipality ∧ 60 ≤ daysAfterNotice

/-- E-15.1.0.1, s. 32.1: Suspension of 90 days or combined 90 days or more triggers referral. -/
def MunicipalEthicsSuspensionAttorneyGeneralReferralRequired (commissionImposedCouncilMemberSuspension : Prop) (totalSuspensionDays : Nat) : Prop :=
  commissionImposedCouncilMemberSuspension ∧ 90 ≤ totalSuspensionDays

/-- E-15.1.0.1, s. 33: Commission promotion documents drafted under appropriate vice-president's supervision. -/
def MunicipalEthicsCommissionMayPublishPromotionDocument (documentPromotesMunicipalEthicsAndGoodConduct supervisedByAssignedVicePresident : Prop) : Prop :=
  documentPromotesMunicipalEthicsAndGoodConduct ∧ supervisedByAssignedVicePresident

/-- E-15.1.0.1, s. 34: Former member deemed member for this chapter. -/
def MunicipalEthicsFormerCouncilMemberDeemedMember (formerCouncilMember : Prop) : Prop :=
  formerCouncilMember

/-- E-15.1.0.1, s. 35: Municipal payment of preventive advice on qualifying attestation. -/
def MunicipalEthicsPreventiveAdvicePaymentConditionsSatisfied (requestedPreventiveAdvice listedAdviser reasonableFees writtenAttestationIdentifiesMemberAndCertifiesConditions : Prop) : Prop :=
  requestedPreventiveAdvice ∧ listedAdviser ∧ reasonableFees ∧ writtenAttestationIdentifiesMemberAndCertifiesConditions

/-- E-15.1.0.1, s. 36: Inquiry or sanction does not prevent listed proceedings on same facts. -/
def MunicipalEthicsInquiryOrSanctionDoesNotPrecludeOtherProceedings (sameFacts underInquiryOrSanction coveredIncapacityOrDisqualificationProceeding : Prop) : Prop :=
  sameFacts ∧ underInquiryOrSanction ∧ coveredIncapacityOrDisqualificationProceeding

/-- E-15.1.0.1, s. 36.1: Civil liability protection for good-faith communication or cooperation. -/
def MunicipalEthicsGoodFaithReporterShieldedFromCivilLiability (goodFaith communicatedCoveredInformationOrCooperated : Prop) : Prop :=
  goodFaith ∧ communicatedCoveredInformationOrCooperated

/-- E-15.1.0.1, s. 36.2: Bar on reprisal for covered good-faith participation. -/
def MunicipalEthicsReprisalForGoodFaithDisclosureOrCooperationProhibited (goodFaith communicatedCoveredInformationOrCooperated tookReprisal : Prop) : Prop :=
  goodFaith ∧ communicatedCoveredInformationOrCooperated ∧ tookReprisal

/-- E-15.1.0.1, s. 36.3: Complaints to Commission available for believed reprisal. -/
def MunicipalEthicsReprisalComplaintAvailable (personBelievesReprisalTakenAgainstThem : Prop) : Prop :=
  personBelievesReprisalTakenAgainstThem

/-- E-15.1.0.1, s. 36.4: Covered persons may seek legal advice from Public Protector. -/
def MunicipalEthicsPublicProtectorLegalAdviceAvailable (coveredReporterOrIntendingReporter coveredCooperator believesTargetOfReprisal : Prop) : Prop :=
  coveredReporterOrIntendingReporter ∨ coveredCooperator ∨ believesTargetOfReprisal

/-- E-15.1.0.1, s. 36.5: Prompt referral of eligible information to body concerned. -/
def MunicipalEthicsCommissionInformationReferralDutyApplies (obtainedUnderDivisionI commissionConsidersInformationEligibleForListedReferral : Prop) : Prop :=
  obtainedUnderDivisionI ∧ commissionConsidersInformationEligibleForListedReferral

/-- E-15.1.0.1, s. 36.6: Fine ranges in dollars for covered offences, doubled for subsequent offence. -/
def municipalEthicsFalseReportOrReprisalFineRange (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let scale := if subsequentOffence then 2 else 1; if naturalPerson then (5000 * scale, 30000 * scale) else (15000 * scale, 250000 * scale)

/-- E-15.1.0.1, s. 36.7: Obstruction offence fine ranges in dollars, doubled for subsequent offence. -/
def municipalEthicsObstructionFineRange (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let scale := if subsequentOffence then 2 else 1; if naturalPerson then (5000 * scale, 30000 * scale) else (15000 * scale, 100000 * scale)

/-- E-15.1.0.1, s. 45: Historical adoption deadlines for absent compliant officer or employee code. -/
def municipalEthicsFirstCompliantCodeDeadline (employeeCode : Bool) : Nat :=
  if employeeCode then 20121202 else 20111202

/-- E-15.1.0.1, s. 46: Historical first tabling at last regular sitting of following year. -/
def MunicipalEthicsFirstDisclosureRegisterExtractTablingSatisfied (tabledAtLastRegularSittingOfYearAfterOfficerCodeCommenced : Prop) : Prop :=
  tabledAtLastRegularSittingOfYearAfterOfficerCodeCommenced

/-- E-15.1.0.1, s. 47: Covered historical members had to train before June 2, 2012. -/
def MunicipalEthicsHistoricalTrainingDeadlineApplies (termUnderwayOnDecember2Of2010 termBeginsBeforeDecember2Of2011 : Prop) : Prop :=
  termUnderwayOnDecember2Of2010 ∨ termBeginsBeforeDecember2Of2011

/-- E-15.1.0.1, s. 48: Replacement oath in absence of officer code at swearing-in. -/
def MunicipalEthicsHistoricalReplacementOathApplies (personBeingSwornIn noOfficerCodeInForce : Prop) : Prop :=
  personBeingSwornIn ∧ noOfficerCodeInForce

/-- E-15.1.0.1, s. 49: Incumbents swear prescribed oath within thirty days of code commencement. -/
def MunicipalEthicsIncumbentCodeCommencementOathTimely (termUnderwayAtCodeCommencement oathTaken : Prop) (daysAfterCommencement : Nat) : Prop :=
  termUnderwayAtCodeCommencement ∧ oathTaken ∧ daysAfterCommencement ≤ 30

/-- E-15.1.0.1, s. 50: Recurring four-year reporting after first scheduled 2014 report. -/
def MunicipalEthicsRecurringMinisterReportYear (year : Nat) : Prop :=
  2014 ≤ year ∧ (year - 2014) % 4 = 0

/-- E-15.1.0.1, s. 51: Archived wording for Act administration. -/
def municipalEthicsArchivedResponsibleMinister : String :=
  "Minister of Municipal Affairs, Regions and Land Occupancy"

end QuebecLaw.MunicipalEthics.Provisions037To071
