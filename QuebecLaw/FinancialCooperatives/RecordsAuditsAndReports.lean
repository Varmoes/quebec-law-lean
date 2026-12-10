namespace QuebecLaw.FinancialCooperatives.RecordsAuditsAndReports

/-- Section 136. Five-year cheque and ten-year record retention, measured on the underlying item. -/
def retentionRequired
    (ageYears : Nat) (acceptedOrPaidCheque accountingRecord : Prop) : Prop :=
   (acceptedOrPaidCheque ∧ ageYears < 5) ∨ (accountingRecord ∧ ageYears < 10)

/-- Section 137. Offsite storage with authorization, suitable inspection access and technical assistance. -/
def offsiteBooksPermitted
    (contraryLaw memberCreditUnionAuthorizedByStandards federationAuthorizedByBylaws inspectableInQuebecDuringOfficeHours technicalAssistance : Prop) : Prop :=
  ¬ contraryLaw ∧ (memberCreditUnionAuthorizedByStandards ∨ federationAuthorizedByBylaws) ∧ inspectableInQuebecDuringOfficeHours ∧ technicalAssistance

/-- Section 137.1. Outside Québec storage triggers local quarterly verification books. -/
def quebecQuarterlyBooksRequired
    (recordsOutsideQuebec : Prop) : Prop :=
  recordsOutsideQuebec

/-- Section 137.2. Reproduction, preservation, integrity and accuracy safeguards. -/
def booksSafeguards
    (intelligibleTimelyReproduction reasonableLossOrDestructionPrecautions integrity detectionAndCorrection : Prop) : Prop :=
  intelligibleTimelyReproduction ∧ reasonableLossOrDestructionPrecautions ∧ integrity ∧ detectionAndCorrection

/-- Section 137.3. Evidentiary effect against cooperative or member absent contrary evidence. -/
def booksAreEvidence
    (againstCooperativeOrMember contraryEvidence : Prop) : Prop :=
  againstCooperativeOrMember ∧ ¬ contraryEvidence

/-- Section 138. Publicity for specified list by appropriate means. -/
def authorityMayPublicizeList
    (section132Subparagraph5List appropriateMeans : Prop) : Prop :=
  section132Subparagraph5List ∧ appropriateMeans

/-- Section 139. Annual audit subject to federated credit union exception. -/
def annualAuditRequired
    (cooperative creditUnionMemberOfFederation : Prop) : Prop :=
  cooperative ∧ ¬ creditUnionMemberOfFederation

/-- Section 141. Ordinary appointment and next meeting expiry. -/
def auditorOrdinaryAppointment
    (federationOrUnaffiliatedCreditUnion generalMeetingAppointedAtAnnualMeeting nextAnnualMeetingOccurred : Prop) : Prop :=
  federationOrUnaffiliatedCreditUnion ∧ generalMeetingAppointedAtAnnualMeeting ∧ ¬ nextAnnualMeetingOccurred

/-- Section 142. Authority’s appointment power upon audit or appointment default. -/
def authorityMayAppointAuditor
    (federationOrUnaffiliatedCreditUnion noRequiredAudit noCompliantAppointment : Prop) : Prop :=
  federationOrUnaffiliatedCreditUnion ∧ (noRequiredAudit ∨ noCompliantAppointment)

/-- Section 143. Professional membership and good standing. -/
def auditorProfessionallyQualified
    (recognizedAccountantsOrderMember inGoodStanding : Prop) : Prop :=
  recognizedAccountantsOrderMember ∧ inGoodStanding

/-- Section 144. Independence from appointing cooperative. -/
def auditorIndependent
    (officer manager employee member economicTiesWithOfficerOrManager : Prop) : Prop :=
  ¬ (officer ∨ manager ∨ employee ∨ member ∨ economicTiesWithOfficerOrManager)

/-- Section 145. Appointment terminates on loss of qualifications. -/
def appointmentTerminates
    (ceasedToQualify : Prop) : Prop :=
  ceasedToQualify

/-- Section 146. Superior Court dismissal application on section 143 or 144 defect. -/
def dismissalApplicationAvailable
    (authorityOrInterestedPerson failsProfessionalQualificationOrIndependence : Prop) : Prop :=
  authorityOrInterestedPerson ∧ failsProfessionalQualificationOrIndependence

/-- Section 147. Notice trigger for resignation or decision to propose early dismissal. -/
def authorityNoticeRequired
    (federationOrUnaffiliatedCreditUnion resigned proposedEarlyDismissal : Prop) : Prop :=
  federationOrUnaffiliatedCreditUnion ∧ (resigned ∨ proposedEarlyDismissal)

/-- Section 148. Cooperative must ensure disclosure of covered materials to auditor. -/
def auditorDisclosureRequired
    (requestWithinFunctions cooperativeOrControlledGroupOrConsolidatedGroup officerManagerEmployeeOrCustodian : Prop) : Prop :=
  requestWithinFunctions ∧ cooperativeOrControlledGroupOrConsolidatedGroup ∧ officerManagerEmployeeOrCustodian

/-- Section 149. Ordinary meeting power and extension for consolidated auditor to covered group targets. -/
def auditorMayRequireBoardMeeting
    (auditor ordinaryBoard consolidatedAuditor coveredGroupTarget : Prop) : Prop :=
  auditor ∧ (ordinaryBoard ∨ (consolidatedAuditor ∧ coveredGroupTarget))

/-- Section 150. Section 151 report submitted to board. -/
def reportRequiredToBoard
    (isSection151Report : Prop) : Prop :=
  isSection151Report

/-- Section 151. Audit standards, fair presentation and applicable accounting rules, other prescribed information and reservation explanations. -/
def ordinaryAuditReportContents
    (statesAuditStandards addressesFairPresentationAndAccountingRules providesPrescribedInformation reservations explainsReservations : Prop) : Prop :=
  statesAuditStandards ∧ addressesFairPresentationAndAccountingRules ∧ providesPrescribedInformation ∧ (reservations → explainsReservations)

/-- Section 152. Written report to board for unsatisfactory matters requiring rectification. -/
def rectificationReportRequired
    (concernsCooperative auditorViewsUnsatisfactory auditorViewsRectificationNeeded : Prop) : Prop :=
  concernsCooperative ∧ auditorViewsUnsatisfactory ∧ auditorViewsRectificationNeeded

/-- Section 153. Civil immunity for good-faith report under section 152. -/
def reportCivilImmunity
    (reportedUnder152 goodFaith : Prop) : Prop :=
  reportedUnder152 ∧ goodFaith

/-- Section 154. Meeting attendance and duty-related address. Secretary notice modeled separately. -/
def auditorMayAddressMeeting
    (cooperativeMeeting dutyRelatedMatter : Prop) : Prop :=
  cooperativeMeeting ∧ dutyRelatedMatter

/-- Section 155. Two directors or ten members and at least five days’ notice trigger attendance. -/
def auditorMustAttend
    (directors members noticeDays : Nat) (cooperativeMeeting : Prop) : Prop :=
  cooperativeMeeting ∧ (2 ≤ directors ∨ 10 ≤ members) ∧ 5 ≤ noticeDays

/-- Section 156. Immediate auditor notification and revised statements if necessary. -/
def officerCorrectionCompliant
    (officerOrManager awareOfErrorInReportedStatements immediatelyNotified revisedStatementsNecessary sentRevisions : Prop) : Prop :=
   (officerOrManager ∧ awareOfErrorInReportedStatements) → (immediatelyNotified ∧ (revisedStatementsNecessary → sentRevisions))

/-- Section 157. Material error notification and directors’ sixty-day amendment or notification route. -/
def materialErrorResponseCompliant
    (auditorAwareOfReportedError auditorConsidersMaterial eachDirectorInformed amendedPreparedAndPublished membersFederationAuthorityAdvised : Prop) (daysForDirectorResponse : Nat) : Prop :=
   (auditorAwareOfReportedError ∧ auditorConsidersMaterial) → (eachDirectorInformed ∧ daysForDirectorResponse ≤ 60 ∧ (amendedPreparedAndPublished ∨ membersFederationAuthorityAdvised))

/-- Section 158. Yearly statements audit and transmission to Authority and applicable federation. -/
def annualStatementsAuditCompliant
    (auditedAnnualStatements reportToAuthority federationApplicable reportToFederation : Prop) : Prop :=
  auditedAnnualStatements ∧ reportToAuthority ∧ (federationApplicable → reportToFederation)

/-- Section 159. Six annual statements audit report items. -/
def annualStatementsAuditReportContents
    (addressesAuditStandards opinionOnFairPresentation addressesDepositorPresentation addressesPrudentManagementConcerns addressesInsiderAndConflictPractices prescribedInformation : Prop) : Prop :=
  addressesAuditStandards ∧ opinionOnFairPresentation ∧ addressesDepositorPresentation ∧ addressesPrudentManagementConcerns ∧ addressesInsiderAndConflictPractices ∧ prescribedInformation

/-- Section 160. Special audit and restricted repeat or extension routes. -/
def authorityMayOrderAudit
    (specialAuditOfCooperative repeatOrExtendAnnualAudit federationOrUnaffiliatedCreditUnion : Prop) : Prop :=
  specialAuditOfCooperative ∨ (repeatOrExtendAnnualAudit ∧ federationOrUnaffiliatedCreditUnion)

/-- Section 161. December 31 fiscal year-end default subject to by-laws. -/
def december31FiscalYearEndDefault
    (bylawsSetDifferentDate : Prop) : Prop :=
  ¬ bylawsSetDifferentDate

/-- Section 162. Annual report financial-material branches for member credit union, federation and other cooperative. -/
def annualFinancialMaterial
    (memberCreditUnion federation statutoryFinancialReport consolidatedFinancialGroupStatements comparativeCooperativeStatements : Prop) : Prop :=
   (memberCreditUnion → statutoryFinancialReport) ∧ (federation → consolidatedFinancialGroupStatements) ∧ (¬ memberCreditUnion ∧ ¬ federation → comparativeCooperativeStatements)

/-- Section 136. Retention may use an admissible copy. -/
def retentionSatisfied (originalKept admissibleCopyKept : Prop) : Prop :=
  originalKept ∨ admissibleCopyKept

def destructionCompliant (creditUnion federationMember compliesWithFederationStandards
    compliesWithAuthorityInstructions : Prop) : Prop :=
  creditUnion → ((federationMember → compliesWithFederationStandards) ∧
    (¬ federationMember → compliesWithAuthorityInstructions))

/-- Sections 137 and 137.1. Notice and domestic books requirements. -/
def offsiteRetentionNoticeRequired (booksAndRegistersKeptOutsideHeadOffice : Prop) : Prop :=
  booksAndRegistersKeptOutsideHeadOffice

def quebecQuarterlyBooksCompliant (recordsOutsideQuebec atHeadOfficeOrBoardDesignatedQuebecPlace
    permitsQuarterlyAssessmentWithReasonableAccuracy : Prop) : Prop :=
  recordsOutsideQuebec →
    atHeadOfficeOrBoardDesignatedQuebecPlace ∧ permitsQuarterlyAssessmentWithReasonableAccuracy

/-- Section 141. Replacement is required on vacancy and allowed for absence or inability. -/
def boardMustReplaceAuditor (officeVacant : Prop) : Prop :=
  officeVacant

def boardMayAppointTemporaryAuditor (absent unableToAct : Prop) : Prop :=
  absent ∨ unableToAct

/-- Section 144. Disqualifications in the consolidated financial group. -/
def consolidatedAuditorIndependent (officerManagerOrEmployeeOfCoveredMember
    tiesWithOfficerOrManagerOfCoveredMember : Prop) : Prop :=
  ¬ (officerManagerOrEmployeeOfCoveredMember ∨ tiesWithOfficerOrManagerOfCoveredMember)

def auxiliaryCooperativeCovered (auxiliaryMembership foreignConstitution similarMission
    principalEstablishmentOutsideQuebec : Prop) : Prop :=
  auxiliaryMembership ∧ foreignConstitution ∧ similarMission ∧ principalEstablishmentOutsideQuebec

/-- Sections 142 and 160. Cooperative pays the Authority-appointed auditor. -/
def cooperativePaysAppointedAuditor (authorityAppointedUnder142Or160 : Prop) : Prop :=
  authorityAppointedUnder142Or160

/-- Section 147. Transmission within ten days after a qualifying event. -/
def authorityNoticeTimely (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 10

/-- Section 152. Forwarding duties for a contravention report. -/
def contraventionReportForwarded (matterDiscoveredDuringAudit auditorBelievesContravention
    creditUnion federation sentToAuthority sentToSupervisionBoard sentToEthicsBoard : Prop) :
    Prop :=
  (matterDiscoveredDuringAudit ∧ auditorBelievesContravention) →
    sentToAuthority ∧ (creditUnion → sentToSupervisionBoard) ∧ (federation → sentToEthicsBoard)

/-- Section 154. Notice of every meeting of the cooperative. -/
def secretaryMustNotifyAuditor (cooperativeMeeting : Prop) : Prop :=
  cooperativeMeeting

/-- Section 162. Other annual report items alongside the appropriate financial material. -/
def annualReportOtherContents (nameAndHeadOffice officerAndManagerNames memberCount restrictedCreditTotal
    participatingInterestApplies participatingInterestAndReturn auditorReportApplies auditorReport
    specialCommitteeReports bylawInformation authorityInformation : Prop) : Prop :=
  nameAndHeadOffice ∧ officerAndManagerNames ∧ memberCount ∧ restrictedCreditTotal ∧
    (participatingInterestApplies → participatingInterestAndReturn) ∧
    (auditorReportApplies → auditorReport) ∧ specialCommitteeReports ∧ bylawInformation ∧
    authorityInformation

end QuebecLaw.FinancialCooperatives.RecordsAuditsAndReports
