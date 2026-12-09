namespace QuebecLaw.CourtsOfJustice.JudicialCouncilEthicsAndInquiries

/-- Section 255.3. Appointment of Council personnel. -/
def staffAppointmentComplies (secretary appointmentUnderPublicServiceAct : Prop) : Prop :=
  ¬ secretary → appointmentUnderPublicServiceAct

/-- Section 256. Council functions. -/
def councilFunctionsPerformed (refresherPrograms ethicsCode complaintsExamined proceduralEfficiencyAndUniformity recommendationsToMinister lawfulExternalCooperation section112Appeals : Prop) : Prop :=
  refresherPrograms ∧ ethicsCode ∧ complaintsExamined ∧ proceduralEfficiencyAndUniformity ∧ recommendationsToMinister ∧ lawfulExternalCooperation ∧ section112Appeals

/-- Section 257. Council training and consultation duties. -/
def trainingDutiesComply (programsEstablished requiredDevelopmentProgram appropriatePersonsAndBodiesConsulted : Prop) : Prop :=
  programsEstablished ∧ requiredDevelopmentProgram ∧ appropriatePersonsAndBodiesConsulted

/-- Section 258. Preparation and application of programs. -/
def programPreparationComplies (needsDetermined programsPrepared applicationTermsFixed : Prop) : Prop :=
  needsDetermined ∧ programsPrepared ∧ applicationTermsFixed

/-- Section 259. Approval above government-set amounts. -/
def programSpendApprovedIfRequired (ministerApproved : Prop) (spend threshold : Nat) : Prop :=
  threshold < spend → ministerApproved

/-- Section 259.1. Annual reporting and tabling deadlines. -/
def trainingReportComplies (submittedByMarch31 priorYearImplementationCovered activityDescriptionsAndDates attendanceCounts assemblySittingAtReceipt : Prop) (daysFromReceipt daysFromResumption : Nat) : Prop :=
  submittedByMarch31 ∧ priorYearImplementationCovered ∧ activityDescriptionsAndDates ∧ attendanceCounts ∧ (assemblySittingAtReceipt → daysFromReceipt ≤ 15) ∧ (¬ assemblySittingAtReceipt → daysFromResumption ≤ 15)

/-- Section 260. Application of judicial ethics chapter. -/
def ethicsChapterApplies (judgeAppointedUnderAct presidingJusticeOfPeace : Prop) : Prop :=
  judgeAppointedUnderAct ∨ presidingJusticeOfPeace

/-- Section 261. Consultation, publication and approval. -/
def ethicsRegulationProcessComplies (consultationMeetingCalled adoptedByRegulation preApprovalGazettePublication governmentApproved gazetteCommencementOrLaterSpecified : Prop) (daysFromPublicationToSubmission : Nat) : Prop :=
  consultationMeetingCalled ∧ adoptedByRegulation ∧ preApprovalGazettePublication ∧ 30 ≤ daysFromPublicationToSubmission ∧ governmentApproved ∧ gazetteCommencementOrLaterSpecified

/-- Section 262. Ethics code content. -/
def ethicsCodeContentComplies (conductAndDuties derogatoryActsOrOmissions permittedUnpaidActivities : Prop) : Prop :=
  conductAndDuties ∧ derogatoryActsOrOmissions ∧ permittedUnpaidActivities

/-- Section 263. Receipt and examination of ethics complaints. -/
def complaintConsiderationComplies (allegesJudgeEthicsBreach councilReceivedAndExamined : Prop) : Prop :=
  allegesJudgeEthicsBreach → councilReceivedAndExamined

/-- Section 264. Complaint form and recipient. -/
def complaintFormComplies (written addressedToSecretary materialFactsAndRelevantCircumstances : Prop) : Prop :=
  written ∧ addressedToSecretary ∧ materialFactsAndRelevantCircumstances

/-- Section 265. Complaint examination and complainant recusal. -/
def complaintExaminationComplies (examined councilMemberFiled memberParticipated : Prop) : Prop :=
  examined ∧ (councilMemberFiled → ¬ memberParticipated)

/-- Section 266. Copy to judge. -/
def complaintCopyProvided (forwardedComplaintToJudge : Prop) : Prop :=
  forwardedComplaintToJudge

/-- Section 267. Reasons and notice on declining an inquiry. -/
def closureNotificationComplies (unjustifiedOrInsufficientForInquiry complainantAndJudgeNotified reasonsStated : Prop) : Prop :=
  unjustifiedOrInsufficientForInquiry → complainantAndJudgeNotified ∧ reasonsStated

/-- Section 268. Mandatory inquiry triggers. -/
def inquiryRequired (ministerFiledComplaint ministerRequestedUnderSpecifiedSection : Prop) : Prop :=
  ministerFiledComplaint ∨ ministerRequestedUnderSpecifiedSection

/-- Section 269. Ordinary inquiry committee and quorum. -/
def ordinaryCommitteeComplies (allCurrentMembers councilDesignatedChair : Prop) (members personsPresent : Nat) : Prop :=
  allCurrentMembers ∧ councilDesignatedChair ∧ members = 5 ∧ 3 ≤ personsPresent

/-- Section 269.1. Mixed inquiry committee composition. -/
def mixedCommitteeComplies (committeeDesignatedCurrentMemberAsChair : Prop) (currentMembers formerMembers : Nat) : Prop :=
  committeeDesignatedCurrentMemberAsChair ∧ currentMembers + formerMembers = 5 ∧ 3 ≤ currentMembers ∧ formerMembers ≤ 2

/-- Section 269.2. Former member’s oath. -/
def formerMemberOathComplies (scheduleIIIOath beforeChiefOrSeniorAssociateChief beforeTakingFunctions : Prop) : Prop :=
  scheduleIIIOath ∧ beforeChiefOrSeniorAssociateChief ∧ beforeTakingFunctions

/-- Section 269.3. Continued participation after membership ends. -/
def formerMemberMayContinue (ceasedCouncilMembership inquiryAlreadyUndertaken qualifyingCommittee : Prop) : Prop :=
  ceasedCouncilMembership ∧ inquiryAlreadyUndertaken ∧ qualifyingCommittee

/-- Section 269.4. Limits on former member remuneration. -/
def formerMemberRemunerationComplies (onlySection250RemunerationAndIndemnities : Prop) : Prop :=
  onlySection250RemunerationAndIndemnities

/-- Section 270. Necessary meetings convened by chair. -/
def committeeMeetingComplies (necessary chairConvenes : Prop) : Prop :=
  necessary ∧ chairConvenes

/-- Section 271. Inquiry communications and complaint-route deadline. -/
def inquiryCommunicationComplies (complaintOrMinisterRequestCopiedToJudge complaintRoute judgeAndComplainantCalled ministerNotified : Prop) (daysFromComplaintCommunication : Nat) : Prop :=
  complaintOrMinisterRequestCopiedToJudge ∧ (complaintRoute → judgeAndComplainantCalled ∧ daysFromComplaintCommunication ≤ 30 ∧ ministerNotified)

/-- Section 272. Inquiry hearing and witness rights. -/
def hearingParticipationComplies (heardPartiesAttorneysWitnesses examinationAndCrossExaminationAllowed : Prop) : Prop :=
  heardPartiesAttorneysWitnesses ∧ examinationAndCrossExaminationAllowed

/-- Section 273. Commissioner powers and imprisonment exception. -/
def inquiryPowersApply (commissionerPower ordersImprisonment : Prop) : Prop :=
  commissionerPower ∧ ¬ ordersImprisonment

/-- Section 274. Duty to disclose a ground for recusal. -/
def recusalDutiesComply (awareOfGround declaredGround : Prop) : Prop :=
  awareOfGround → declaredGround

end QuebecLaw.CourtsOfJustice.JudicialCouncilEthicsAndInquiries
