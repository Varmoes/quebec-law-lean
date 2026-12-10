namespace QuebecLaw.LevisCharter.Provisions121To178

/-- The archived version must govern the historical event. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 102. Sector assessment-unit aggregate decrease under a city-fixed percentage cap. -/
def propertyTaxDecreaseWithinLimit (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (cut cityCap : Nat) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (cut ≤ cityCap)

/-- Section 102.1. Sector business-tax revenue decrease under a city-fixed percentage cap. -/
def businessTaxDecreaseWithinLimit (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (cut cityCap : Nat) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (cut ≤ cityCap)

/-- Section 102.2. Supplement gate and territory-wide percentage cap. -/
def supplementMeetsDecreaseLimit (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (usedSection102 usedSection102_1 : Prop) (cut cityCap : Nat) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (¬ usedSection102 ∧ ¬ usedSection102_1 ∧ cut ≤ cityCap)

/-- Section 102.3. Sector-by-sector choice of taxation powers. -/
def differentSectorTaxPowersAllowed (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (oneSectorUsesPower otherSectorUsesPowerDifferentlyOrNotAtAll : Prop) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (oneSectorUsesPower ∧ otherSectorUsesPowerDifferentlyOrNotAtAll)

/-- Section 102.5. Earlier sector tax and absence of a citywide tax. -/
def sectorBusinessTaxAvailable (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (imposedCitywide imposedInSector2001 imposedInSector2002 : Prop) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (¬ imposedCitywide ∧ imposedInSector2001 ∧ imposedInSector2002)

/-- Section 102.6. Sector and assessment-unit group threshold for credit program. -/
def creditProgramUnitScope (context : ArchivedContext)
    (fiscalApplicationWithinSection148Sunset : Prop) (unitSituatedInSector unitBelongsToSection244_31Group : Prop) : Prop :=
  context.applicableVersionVerified ∧ fiscalApplicationWithinSection148Sunset ∧
    (unitSituatedInSector ∧ unitBelongsToSection244_31Group)

/-- Section 103. Selected O-9 labour rules apply to amalgamation and transfers. -/
def labourTransferScope (context : ArchivedContext)
    (charterAmalgamation transferFromMunicipalOrSupramunicipalBodyToCity : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (charterAmalgamation ∨ transferFromMunicipalOrSupramunicipalBodyToCity)

/-- Section 104. Five to seven members and minister-designated chair from among them. -/
def transitionCommitteeMembership (context : ArchivedContext)
    (members : Nat) (membersAndChairDesignatedByMinister chairIsMember : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (5 ≤ members ∧ members ≤ 7 ∧ membersAndChairDesignatedByMinister ∧ chairIsMember)

/-- Section 105. Amalgamated municipal councillors barred from committee. -/
def transitionCommitteeMemberBarred (context : ArchivedContext)
    (sitsOnAmalgamatedMunicipalCouncil : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (sitsOnAmalgamatedMunicipalCouncil)

/-- Section 106. Committee binds only itself when acting in its own name. -/
def committeeActsForItself (context : ArchivedContext)
    (actsInOwnName : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actsInOwnName)

/-- Section 107. Minister determines member remuneration and allowances. -/
def ministerSetsMemberPay (context : ArchivedContext)
    (ministerDeterminesRemunerationAndAllowances : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerDeterminesRemunerationAndAllowances)

/-- Section 108. Basic signature condition for documents binding the committee. -/
def committeeSignatureCondition (context : ArchivedContext)
    (signedByChair signedByAuthorizedPersonnel : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (signedByChair ∨ signedByAuthorizedPersonnel)

/-- Section 109. Approved and certified minutes are authentic. -/
def committeeMinutesAuthentic (context : ArchivedContext)
    (approvedByCommittee certifiedByChairOrAuthorizedPersonnel : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (approvedByCommittee ∧ certifiedByChairOrAuthorizedPersonnel)

/-- Section 110. Ministerial appointment of secretary. -/
def secretaryAppointmentCondition (context : ArchivedContext)
    (ministerAppointed : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerAppointed)

/-- Section 111. Power to hire necessary employees. -/
def committeeMayHireRequiredEmployees (context : ArchivedContext)
    (employeesRequiredForResponsibilities : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (employeesRequiredForResponsibilities)

/-- Section 112. Protection against proceedings for a good-faith official act. -/
def goodFaithOfficialActProtected (context : ArchivedContext)
    (memberEmployeeOrRepresentative officialActInFunctions goodFaith : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (memberEmployeeOrRepresentative ∧ officialActInFunctions ∧ goodFaith)

/-- Section 113. Ministerial borrowing approval and prescribed terms. -/
def committeeBorrowingCondition (context : ArchivedContext)
    (ministerApproved followsApprovedInterestAndConditions : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerApproved ∧ followsApprovedInterestAndConditions)

/-- Section 114. Committee classified as a municipal body for A-2.1. -/
def committeeClassifiedAsMunicipalBody (context : ArchivedContext) : Prop :=
  context.applicableVersionVerified

/-- Section 115. Default end of mandate and dissolution on January 1, 2002. -/
def defaultDissolutionOnJan1_2002 (context : ArchivedContext)
    (section9OrderProvidesOtherwise : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (¬ section9OrderProvidesOtherwise)

/-- Section 116. Transition mission centred on cooperation and citizens. -/
def transitionMissionScope (context : ArchivedContext)
    (worksWithSection5MunicipalOrBodyStaff facilitatesTransitionForCitizens : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (worksWithSection5MunicipalOrBodyStaff ∧ facilitatesTransitionForCitizens)

/-- Section 117. Majority quorum for committee meetings. -/
def committeeMeetingHasQuorum (context : ArchivedContext)
    (present members : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (present ≤ members ∧ members < 2 * present)

/-- Section 118. Public information duty subject to s. 124 confidentiality. -/
def publicInformationDuty (context : ArchivedContext)
    (duringTerm committeeConsidersInformationRelevant confidentialityAllowsRelease : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (duringTerm ∧ committeeConsidersInformationRelevant ∧ confidentialityAllowsRelease)

/-- Section 119. Authority to adopt operational by-laws. -/
def committeeMayAdoptInternalBylaws (context : ArchivedContext) : Prop :=
  context.applicableVersionVerified

/-- Section 120. Power to form a subcommittee on particular matters. -/
def subcommitteeFormationScope (context : ArchivedContext)
    (formedToExamineParticularMatters : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (formedToExamineParticularMatters)

/-- Section 121. Eligible recipients of delegated functions or matters. -/
def chairMayEntrustFunctionsOrExamination (context : ArchivedContext)
    (recipientIsMemberOfCommitteeOrApplicableSubcommittee : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (recipientIsMemberOfCommitteeOrApplicableSubcommittee)

/-- Section 122. Demand for necessary records from qualifying sources. -/
def mayRequireNecessaryRecords (context : ArchivedContext)
    (municipalOrQualifyingPensionPlanRecords committeeConsidersConsultationNecessary : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (municipalOrQualifyingPensionPlanRecords ∧ committeeConsidersConsultationNecessary)

/-- Section 123. Committee may demand relevant financial or personnel report. -/
def mayRequireRelevantMunicipalReport (context : ArchivedContext)
    (section5MunicipalityOrBody matterWithinAndRelevantToFunctions concernsFinancesOrPersonnel : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5MunicipalityOrBody ∧ matterWithinAndRelevantToFunctions ∧ concernsFinancesOrPersonnel)

/-- Section 124. Committee and subcommittee confidentiality duty. -/
def informationMustRemainConfidential (context : ArchivedContext)
    (committeeOrSubcommitteeMemberOrCommitteeEmployee obtainedUnder122Or123 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (committeeOrSubcommitteeMemberOrCommitteeEmployee ∧ obtainedUnder122Or123)

/-- Section 125. Employer availability duty for a designated employee. -/
def designatedEmployeeMustBeMadeAvailable (context : ArchivedContext)
    (section5OfficerOrEmployee committeeDesignatedAndIndicatedTime : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5OfficerOrEmployee ∧ committeeDesignatedAndIndicatedTime)

/-- Section 126. Cooperation duty toward committee personnel in their functions. -/
def municipalPersonnelMustCooperate (context : ArchivedContext)
    (section5CouncillorOfficerOrEmployee committeeRepresentativeActingInFunctions : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5CouncillorOfficerOrEmployee ∧ committeeRepresentativeActingInFunctions)

/-- Section 127. At least one joint meeting per month. -/
def advisoryCommitteeMeetingFrequency (context : ArchivedContext)
    (meetingsInMonth : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (1 ≤ meetingsInMonth)

/-- Section 128. Authorization trigger for qualifying financial commitments. -/
def longCommitmentRequiresAuthorization (context : ArchivedContext)
    (section5MunicipalityOrBody decisionOnOrAfter15Nov2000 extendsBeyond31Dec2001 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5MunicipalityOrBody ∧ decisionOnOrAfter15Nov2000 ∧ extendsBeyond31Dec2001)

/-- Section 129. The committee hires statutory election officers and designates the returning officer. -/
def firstElectionPersonnelDuty (context : ArchivedContext)
    (forFirstGeneralElection : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forFirstGeneralElection)

/-- Section 130. One councillor per district. -/
def districtDesignSingleCouncillor (context : ArchivedContext)
    (councillorsPerDistrict : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (councillorsPerDistrict = 1)

/-- Section 131. Review categories for hiring and employment continuation. -/
def hiringReviewScope (context : ArchivedContext)
    (section7HiringAfter15Nov2000 boardEmployeeWithoutContinuationGuarantee : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section7HiringAfter15Nov2000 ∨ boardEmployeeWithoutContinuationGuarantee)

/-- Section 132. Agreement duty with qualifying bargaining representatives. -/
def associationReassignmentAgreementDuty (context : ArchivedContext)
    (certifiedAssociationRepresentsSection5Employees : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (certifiedAssociationRepresentsSection5Employees)

/-- Section 133. Missing timely agreement triggers notice to labour minister. -/
def ministerialNoticeRequired (context : ArchivedContext)
    (allMattersAgreedByDeadline : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (¬ allMattersAgreedByDeadline)

/-- Section 134. Specified bargaining-unit agreements or decisions bind city. -/
def bargainingUnitOutcomeBindsCity (context : ArchivedContext)
    (qualifyingAgreementOrLabourCommissionDecision : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingAgreementOrLabourCommissionDecision)

/-- Section 135. Reassignment plan for qualifying unrepresented staff. -/
def unrepresentedStaffReassignmentPlanRequired (context : ArchivedContext)
    (section5OfficerOrEmployee representedByCertifiedAssociation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5OfficerOrEmployee ∧ ¬ representedByCertifiedAssociation)

/-- Section 136. Five-year cap for director general, clerk and treasurer terms. -/
def seniorAppointmentTermWithinLimit (context : ArchivedContext)
    (termYears : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (termYears ≤ 5)

/-- Section 136.1. Power to enter necessary departure-program agreements. -/
def mayMakeDepartureAgreement (context : ArchivedContext)
    (section5OfficerOrEmployee necessaryToEstablishedProgram : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section5OfficerOrEmployee ∧ necessaryToEstablishedProgram)

/-- Section 138. Duty to prepare first budget and borough allotment formula. -/
def firstBudgetAndAllocationFormulaRequired (context : ArchivedContext)
    (forFirstFiscalYear : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forFirstFiscalYear)

/-- Section 139. Economic-development body inventory geographic test. -/
def economicBodyIncludedInInventory (context : ArchivedContext)
    (headOfficeInTerritory establishmentInTerritory : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (headOfficeInTerritory ∨ establishmentInTerritory)

/-- Section 140. Duty to carry out another entrusted matter or mandate. -/
def committeeMustHandleEntrustedMatter (context : ArchivedContext)
    (entrustedByGovernmentInPursuitOfMission : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (entrustedByGovernmentInPursuitOfMission)

/-- Section 141. End-of-mandate and minister-request triggers for activity reports. -/
def committeeMustReport (context : ArchivedContext)
    (endOfMandate requestedByMinister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (endOfMandate ∨ requestedByMinister)

/-- Section 142. Duty to furnish information requested by the Minister. -/
def committeeMustGiveRequestedActivityInformation (context : ArchivedContext)
    (ministerRequiresInformationOnActivities : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerRequiresInformationOnActivities)

/-- Section 143. First general election polling day November 4, 2001. -/
def firstPollingDateMatches (context : ArchivedContext)
    (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (date = 20011104)

/-- Section 144. Earlier residence, ownership or occupancy counts for electoral qualifications. -/
def earlierQualificationPeriodCounts (context : ArchivedContext)
    (beforeJan1_2002 qualifyingSection5ResidenceOwnershipOrOccupancy : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (beforeJan1_2002 ∧ qualifyingSection5ResidenceOwnershipOrOccupancy)

/-- Section 145. First-election exception for holding both council offices. -/
def dualCouncilOfficePermitted (context : ArchivedContext)
    (firstGeneralElection memberOfSection5Council : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (firstGeneralElection ∧ memberOfSection5Council)

/-- Section 146. Minister arranges city council meeting, mayor arranges borough meetings. -/
def firstMeetingOrganizerMatches (context : ArchivedContext)
    (isBoroughCouncil organizerIsMayor organizerIsMinister : Prop) : Prop :=
  context.applicableVersionVerified ∧
    ((isBoroughCouncil ∧ organizerIsMayor) ∨ (¬ isBoroughCouncil ∧ organizerIsMinister))

/-- Section 146.1. Official-duty deeming for necessary pre-constitution acts. -/
def earlyCouncilDutiesDeemedOfficial (context : ArchivedContext)
    (appointedOrIntegrated qualifyingNecessaryDuty exercisedBeforeConstitution : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (appointedOrIntegrated ∧ qualifyingNecessaryDuty ∧ exercisedBeforeConstitution)

/-- Section 147. Thirty-day transmission deadline from budget adoption. -/
def budgetTransmissionTimely (context : ArchivedContext)
    (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (elapsedDays ≤ 30)

/-- Section 147.1. Power to set elected-officer remuneration for the initial historical period. -/
def firstBylawMaySetEarlierRemuneration (context : ArchivedContext)
    (firstRemunerationBylaw qualifyingOffice withinInitialMandateThrough2001 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (firstRemunerationBylaw ∧ qualifyingOffice ∧ withinInitialMandateThrough2001)

/-- Section 148. December 31, 2021 sunset for ss. 100–102.6. -/
def taxProvisionEffectiveWithinSunset (context : ArchivedContext)
    (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (date ≤ 20211231)

/-- Section 149. Repeal of applicable municipal special provisions from January 1, 2002, subject to exceptions. -/
def formerSpecialProvisionRepealed (context : ArchivedContext)
    (governsSection5Municipality exceptionForValidationTitleOrImmovable preservedBySection9Order : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (governsSection5Municipality ∧ ¬ exceptionForValidationTitleOrImmovable ∧ ¬ preservedBySection9Order ∧ 20020101 ≤ date)

end QuebecLaw.LevisCharter.Provisions121To178
