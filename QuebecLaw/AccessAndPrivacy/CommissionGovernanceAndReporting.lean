namespace QuebecLaw.AccessAndPrivacy.CommissionGovernanceAndReporting

/-- Section 104. Commission membership, oversight expertise and adjudication minimum. -/
def commissionCompositionComplies (requiredLeadershipAndOversightExpertise fullTime : Prop) (members adjudicationMembers : Nat) : Prop :=
  requiredLeadershipAndOversightExpertise ∧ fullTime ∧ 6 ≤ members ∧ 2 ≤ adjudicationMembers ∧ adjudicationMembers ≤ members

/-- Section 104.1. Prior selection under regulation. -/
def advanceSelectionComplies (selectedBeforeAppointment underNationalAssemblyOfficeRegulation : Prop) : Prop :=
  selectedBeforeAppointment ∧ underNationalAssemblyOfficeRegulation

/-- Section 105. Fixed term, holdover, renewal and supernumerary service. -/
def memberTermComplies (fixedTerm : Prop) (termYears : Nat) : Prop :=
  fixedTerm ∧ termYears ≤ 5

/-- Section 106. Schedule B oath. -/
def memberOathComplies (scheduleBOath beforePresidentOfAssembly beforeEnteringOffice : Prop) : Prop :=
  scheduleBOath ∧ beforePresidentOfAssembly ∧ beforeEnteringOffice

/-- Section 107. Dismissal resolution approved by at least two-thirds. -/
def memberDismissalAuthorized (assemblyResolution : Prop) (affirmativeVotes totalAssemblyMembers : Nat) : Prop :=
  assemblyResolution ∧ 0 < totalAssemblyMembers ∧ affirmativeVotes ≤ totalAssemblyMembers ∧ 2 * totalAssemblyMembers ≤ 3 * affirmativeVotes

/-- Section 108. Appointment of acting chair or vice-chair. -/
def actingLeadershipAuthorized (assemblyPresidentDesignates requisiteConsentAndConsultation eligibleCommissionMember leadershipAbsentUnableOrVacant : Prop) : Prop :=
  assemblyPresidentDesignates ∧ requisiteConsentAndConsultation ∧ eligibleCommissionMember ∧ leadershipAbsentUnableOrVacant

/-- Section 109. Temporary vacancy appointment and ratification. -/
def temporaryVacancyAppointmentAvailable (assemblyPresidentAppoints requiredConsentAndConsultation vacancy ordinaryProcedureUnavailableDueToAssemblyStatus : Prop) : Prop :=
  assemblyPresidentAppoints ∧ requiredConsentAndConsultation ∧ vacancy ∧ ordinaryProcedureUnavailableDueToAssemblyStatus

/-- Section 110. Chair’s administration and management duties. -/
def chairManagementDutiesComply (managedAffairs memberParticipationFostered workAssignedAndCoordinated ethicalStandardsObserved professionalDevelopmentPromoted : Prop) : Prop :=
  managedAffairs ∧ memberParticipationFostered ∧ workAssignedAndCoordinated ∧ ethicalStandardsObserved ∧ professionalDevelopmentPromoted

/-- Section 110.0.1. Delegation to vice-chair. -/
def chairDelegationAvailable (chairDelegates recipientIsViceChair powerOrDutyBelongsToChair : Prop) : Prop :=
  chairDelegates ∧ recipientIsViceChair ∧ powerOrDutyBelongsToChair

/-- Section 110.0.2. Vice-chair functions. -/
def viceChairDutiesComply (assistsAndAdvisesChair administrativeFunctionsUnderChairAuthority : Prop) : Prop :=
  assistsAndAdvisesChair ∧ administrativeFunctionsUnderChairAuthority

/-- Section 110.1. Internal and ethics regulations. -/
def managementAndEthicsRegulationComplies (adoptedInternalManagementAndEthicsRulesByRegulation ethicsRulesPublishedInGazette : Prop) : Prop :=
  adoptedInternalManagementAndEthicsRulesByRegulation ∧ ethicsRulesPublishedInGazette

/-- Section 111. Appointments under the Public Service Act. -/
def staffAppointmentComplies (secretaryOrOtherStaff selectedUnderPublicServiceAct : Prop) : Prop :=
  secretaryOrOtherStaff → selectedUnderPublicServiceAct

/-- Section 112. Conflicting interests and exception. -/
def conflictingInterestForfeitureApplies (memberDirectOrIndirectConflictingInterest acquiredBySuccessionOrGift promptlyRenouncedOrDisposed : Prop) : Prop :=
  memberDirectOrIndirectConflictingInterest ∧ ¬ (acquiredBySuccessionOrGift ∧ promptlyRenouncedOrDisposed)

/-- Section 113. Immunity for official acts in good faith. -/
def goodFaithOfficialActImmunity (memberOrStaff officialActInExerciseOfDuties goodFaith : Prop) : Prop :=
  memberOrStaff ∧ officialActInExerciseOfDuties ∧ goodFaith

/-- Section 114. Jurisdiction exception for review or injunction. -/
def jurisdictionalReviewExceptionApplies (commissionOrMemberActingOfficially questionOfJurisdiction : Prop) : Prop :=
  commissionOrMemberActingOfficially ∧ questionOfJurisdiction

/-- Section 115. Head office location and Gazette notice. -/
def headOfficeComplies (inVilleDeQuebec governmentDeterminedSite noticeOfSiteOrChangePublishedInGazette : Prop) : Prop :=
  inVilleDeQuebec ∧ governmentDeterminedSite ∧ noticeOfSiteOrChangePublishedInGazette

/-- Section 116. Authentication of Commission documents and copies. -/
def commissionDocumentAuthentic (emanatesFromCommission certifiedByMemberOrSecretary : Prop) : Prop :=
  emanatesFromCommission ∧ certifiedByMemberOrSecretary

/-- Section 117. Fiscal year-end. -/
def commissionFiscalYearEnds (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 118. Annual reporting date and mandatory subjects. -/
def annualReportComplies (sentToResponsibleMinisterByJune30 concernsPrecedingFiscalYear addressesComplianceAndEnforcementMeans coversOtherNamedActsAndReferredSubjects : Prop) : Prop :=
  sentToResponsibleMinisterByJune30 ∧ concernsPrecedingFiscalYear ∧ addressesComplianceAndEnforcementMeans ∧ coversOtherNamedActsAndReferredSubjects

/-- Section 119. Thirty-day tabling deadline. -/
def annualReportTablingTimely (assemblySittingAtReceipt : Prop) (daysFromReceipt daysFromOpeningOrResumption : Nat) : Prop :=
  (assemblySittingAtReceipt → daysFromReceipt ≤ 30) ∧ (¬ assemblySittingAtReceipt → daysFromOpeningOrResumption ≤ 30)

/-- Section 119.1. Designation and sixty-day committee study. -/
def reportCommitteeReviewComplies (committeeDesignatedAsSoonAsPossible examinedReport : Prop) (daysFromTabling : Nat) : Prop :=
  committeeDesignatedAsSoonAsPossible ∧ examinedReport ∧ daysFromTabling ≤ 60


/-- Section 104. Appointment requires a Prime Minister motion and the statutory voting threshold. -/
def appointmentResolutionComplies (primeMinisterMotion assemblyResolution assignsDivisionExceptChair : Prop)
    (affirmativeVotes totalAssemblyMembers : Nat) : Prop :=
  primeMinisterMotion ∧ assemblyResolution ∧ assignsDivisionExceptChair ∧
    0 < totalAssemblyMembers ∧ affirmativeVotes ≤ totalAssemblyMembers ∧
    2 * totalAssemblyMembers ≤ 3 * affirmativeVotes

/-- Section 108. When the office is vacant, the acting appointment is capped at 18 months. -/
def actingTermComplies (officeVacant limitedToAbsenceOrInability : Prop)
    (durationMonths : Nat) : Prop :=
  (officeVacant → durationMonths ≤ 18) ∧ (¬ officeVacant → limitedToAbsenceOrInability)

/-- Section 109. Without ratification the appointment ends when the 30-day period expires. -/
def temporaryAppointmentContinues (ratified : Prop) (daysSinceResumption : Nat) : Prop :=
  ratified ∨ daysSinceResumption < 30

end QuebecLaw.AccessAndPrivacy.CommissionGovernanceAndReporting
