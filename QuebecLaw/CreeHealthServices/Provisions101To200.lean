namespace QuebecLaw.CreeHealthServices.Provisions101To200

/-- Independently verify the operative historical edition, territorial scope and historical or saved applicability. -/
structure HistoricalContext where
  sectionApplies : String → Prop

/-- Section 70. Hospital plan sets up departments and services and states physician and dentist counts consistent with permit and resources. -/
def hospitalOrganizationPlanStaffing (c : HistoricalContext) (clinicalDepartmentsAndServicesIncluded physicianAndDentistCountsSpecified permitAndResourcesConsidered : Prop) : Prop :=
  c.sectionApplies "70" ∧
    (clinicalDepartmentsAndServicesIncluded ∧ physicianAndDentistCountsSpecified ∧ permitAndResourcesConsidered)

/-- Section 70.0.1. Organization plan for community or reception centre sets applicable professional numbers. -/
def localOrReceptionCentreStaffingPlan (c : HistoricalContext) (coveredCentre applicableProfessionalCountsSpecified : Prop) : Prop :=
  c.sectionApplies "70.0.1" ∧
    (coveredCentre ∧ applicableProfessionalCountsSpecified)

/-- Section 70.0.2. Regional council prepares medical and dental staffing plan under regulations. -/
def regionalMedicalDentalStaffingPlan (c : HistoricalContext) (preparedByRegionalCouncil compliesWithRegulations : Prop) : Prop :=
  c.sectionApplies "70.0.2" ∧
    (preparedByRegionalCouncil ∧ compliesWithRegulations)

/-- Section 70.1. Ministerial written authorization and regional consultation for covered new services or equipment. -/
def specializedServiceWrittenAuthorization (c : HistoricalContext) (newServiceOrEquipmentCovered ministerAuthorizedInWriting regionalCouncilConsulted : Prop) : Prop :=
  c.sectionApplies "70.1" ∧
    (newServiceOrEquipmentCovered ∧ ministerAuthorizedInWriting ∧ regionalCouncilConsulted)

/-- Section 71. Physician or dentist normally heads department, with biochemistry exception and four-year term cap. -/
def clinicalDepartmentHeadEligibility (c : HistoricalContext) (physician dentist biochemistryDepartment clinicalBiochemist : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "71" ∧
    ((physician ∨ dentist ∨ (biochemistryDepartment ∧ clinicalBiochemist)) ∧ termYears ≤ 4)

/-- Section 71.1. Head exercises covered coordination responsibilities under director of professional services. -/
def clinicalDepartmentCoordinationAuthority (c : HistoricalContext) (departmentHead underDirectorOfProfessionalServices : Prop) : Prop :=
  c.sectionApplies "71.1" ∧
    (departmentHead ∧ underDirectorOfProfessionalServices)

/-- Section 71.2. Council’s authority over head’s oversight of medical and dental practice in department. -/
def clinicalDepartmentOversightAuthority (c : HistoricalContext) (medicineOrDentistrySupervised byDepartmentHead underProfessionalCouncil : Prop) : Prop :=
  c.sectionApplies "71.2" ∧
    (medicineOrDentistrySupervised ∧ byDepartmentHead ∧ underProfessionalCouncil)

/-- Section 71.3. Responsibilities under sections 71.1 and 71.2 subject to prescribed modalities. -/
def departmentHeadExerciseOfDuties (c : HistoricalContext) (dutyUnder71_1 dutyUnder71_2 modalitiesCompliedWith : Prop) : Prop :=
  c.sectionApplies "71.3" ∧
    ((dutyUnder71_1 ∨ dutyUnder71_2) ∧ modalitiesCompliedWith)

/-- Section 71.4. Prescription from physician or dentist outside professional council enters special filling rule. -/
def outsideProfessionalPrescriptionGate (c : HistoricalContext) (prescribingPhysicianOrDentist notProfessionalCouncilMember : Prop) : Prop :=
  c.sectionApplies "71.4" ∧
    (prescribingPhysicianOrDentist ∧ notProfessionalCouncilMember)

/-- Section 72. For actions requiring approvals, prior regional consultation and prior Treasury Board authorization. -/
def coveredAssetActionPriorApprovals (c : HistoricalContext) (coveredAction treasuryApprovalRequired regionalCouncilPreviouslyConsulted treasuryBoardPreviouslyAuthorized : Prop) : Prop :=
  c.sectionApplies "72" ∧
    (coveredAction ∧ treasuryApprovalRequired ∧ regionalCouncilPreviouslyConsulted ∧ treasuryBoardPreviouslyAuthorized)

/-- Section 73. Government-subsidized institution generally needs Treasury Board authorization for change of use. -/
def subsidizedInstitutionChangeOfUse (c : HistoricalContext) (acquiredInWholeOrPartWithGovernmentSubsidy changedUse treasuryBoardAuthorization : Prop) : Prop :=
  c.sectionApplies "73" ∧
    (acquiredInWholeOrPartWithGovernmentSubsidy ∧ changedUse ∧ treasuryBoardAuthorization)

/-- Section 73.1. Treasury Board can delegate covered powers to Minister in writing within set conditions. -/
def treasuryBoardDelegation (c : HistoricalContext) (delegatedToMinister inWriting withinScopeAndConditions : Prop) : Prop :=
  c.sectionApplies "73.1" ∧
    (delegatedToMinister ∧ inWriting ∧ withinScopeAndConditions)

/-- Section 74. Written ministerial authorization for covered actions on an incorporating instrument other than a Québec Act. -/
def institutionCharterAuthorization (c : HistoricalContext) (incorporatingInstrumentNotQuebecAct coveredChange ministerAuthorizedInWriting : Prop) : Prop :=
  c.sectionApplies "74" ∧
    (incorporatingInstrumentNotQuebecAct ∧ coveredChange ∧ ministerAuthorizedInWriting)

/-- Section 75. Institution contract absolutely null if statutory authorization required and absent. -/
def unauthorizedInstitutionContractNullity (c : HistoricalContext) (institutionContract authorizationRequired obtained : Prop) : Prop :=
  c.sectionApplies "75" ∧
    (institutionContract ∧ authorizationRequired ∧ ¬ obtained)

/-- Section 76. Ordinary public institution powers exercised by board formed under sections 78–82. -/
def ordinaryPublicInstitutionBoard (c : HistoricalContext) (publicInstitution statutoryExceptionApplies constitutedUnder78To82 : Prop) : Prop :=
  c.sectionApplies "76" ∧
    (publicInstitution ∧ ¬ statutoryExceptionApplies ∧ constitutedUnder78To82)

/-- Section 77. One electoral college and one institution vote per institutional category. -/
def oneInstitutionElectoralParticipation (c : HistoricalContext) (electoralColleges institutionsVotedIn : Nat) : Prop :=
  c.sectionApplies "77" ∧
    (electoralColleges ≤ 1 ∧ institutionsVotedIn ≤ 1)

/-- Section 78. Community centre board includes four adult user representatives under paragraph (a). -/
def communityCentreUserRepresentatives (c : HistoricalContext) (electedFromAdultUsers : Nat) : Prop :=
  c.sectionApplies "78" ∧
    (electedFromAdultUsers = 4)

/-- Section 79. Hospital beneficiary committee elects two long-term care board members or one in other centres with such a committee. -/
def hospitalBeneficiarySeats (c : HistoricalContext) (longTermCareCentre otherCentreHasCommittee : Prop) (seats : Nat) : Prop :=
  c.sectionApplies "79" ∧
    ((longTermCareCentre ∧ seats = 2) ∨ (¬ longTermCareCentre ∧ otherCentreHasCommittee ∧ seats = 1))

/-- Section 81. Social service centre board includes two adult users elected by user meeting. -/
def socialServiceCentreUserSeats (c : HistoricalContext) (electedAdultUsers : Nat) : Prop :=
  c.sectionApplies "81" ∧
    (electedAdultUsers = 2)

/-- Section 82. Reception centre board includes two elected beneficiary committee members. -/
def receptionCentreBeneficiarySeats (c : HistoricalContext) (electedFromBeneficiaryCommittee : Nat) : Prop :=
  c.sectionApplies "82" ∧
    (electedFromBeneficiaryCommittee = 2)

/-- Section 82.1. For board composition a professional-services contract is one made between institutions in same region. -/
def professionalServicesContractBoardContext (c : HistoricalContext) (boardCompositionQuestion partiesAreInstitutionsOfSameRegion : Prop) : Prop :=
  c.sectionApplies "82.1" ∧
    (boardCompositionQuestion ∧ partiesAreInstitutionsOfSameRegion)

/-- Section 82.2. Nonexecutive board members of covered institutions serve three years. -/
def nonexecutiveBoardTerm (c : HistoricalContext) (memberOtherThanExecutiveDirector : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "82.2" ∧
    (memberOtherThanExecutiveDirector ∧ termYears = 3)

/-- Section 83. Executive abstains from board deliberation or decision on specified personal employment matters. -/
def executiveRecusalOnEmployment (c : HistoricalContext) (deliberatesOrDecidesExecutiveEmploymentTerms executiveAbstainsFromSitting : Prop) : Prop :=
  c.sectionApplies "83" ∧
    (deliberatesOrDecidesExecutiveEmploymentTerms ∧ executiveAbstainsFromSitting)

/-- Section 84. Section 78 and 81 paragraph (a) meetings every three years in May. -/
def userElectionMeetingCycle (c : HistoricalContext) (intervalYears month : Nat) : Prop :=
  c.sectionApplies "84" ∧
    (intervalYears = 3 ∧ month = 5)

/-- Section 85. Ordinary initial election or appointment in first May after first permanent permit. -/
def firstInstitutionBoardElection (c : HistoricalContext) (ordinaryInitialElection occurredFirstMayAfterPermanentPermit : Prop) : Prop :=
  c.sectionApplies "85" ∧
    (ordinaryInitialElection ∧ occurredFirstMayAfterPermanentPermit)

/-- Section 86. Tutorship or protection mandate disqualifies from institution board. -/
def tutorshipOrMandateDisqualification (c : HistoricalContext) (underTutorship underProtectionMandate : Prop) : Prop :=
  c.sectionApplies "86" ∧
    (underTutorship ∨ underProtectionMandate)

/-- Section 89. Regional council fills failed selection or Minister does so where none exists. -/
def defaultBoardAppointmentActor (c : HistoricalContext) (electionOrAppointmentFailed : Prop) (hasRegionalCouncil : Bool) (appointedByRegionalCouncil appointedByMinister : Prop) : Prop :=
  c.sectionApplies "89" ∧
    (electionOrAppointmentFailed ∧ (if hasRegionalCouncil then appointedByRegionalCouncil else appointedByMinister))

/-- Section 90. Board member ceases to serve upon loss of required selection qualifications. -/
def boardMembershipCeasesOnQualificationLoss (c : HistoricalContext) (lostNecessaryElectionOrAppointmentQualifications : Prop) : Prop :=
  c.sectionApplies "90" ∧
    (lostNecessaryElectionOrAppointmentQualifications)

/-- Section 91. Early vacancy filled by ordinary mode for unexpired term. -/
def earlyBoardVacancyReplacement (c : HistoricalContext) (occurredLessThanTwoYearsAfterSelection ordinarySelectionMode unexpiredPortionOnly : Prop) : Prop :=
  c.sectionApplies "91" ∧
    (occurredLessThanTwoYearsAfterSelection ∧ ordinarySelectionMode ∧ unexpiredPortionOnly)

/-- Section 92. Public board member remains in office post-term until selected again or replaced. -/
def publicBoardHoldover (c : HistoricalContext) (termExpired reappointedReelectedOrReplaced : Prop) : Prop :=
  c.sectionApplies "92" ∧
    (termExpired ∧ ¬ reappointedReelectedOrReplaced)

/-- Section 93. Public board elects president and vice-president from its own members. -/
def publicBoardOfficerElection (c : HistoricalContext) (membersElectPresidentAndVicePresidentFromAmongThemselves : Prop) : Prop :=
  c.sectionApplies "93" ∧
    (membersElectPresidentAndVicePresidentFromAmongThemselves)

/-- Section 94. No salary for public board membership, with separate regulated indemnities. -/
def publicBoardUnpaidService (c : HistoricalContext) (publicBoardMember : Prop) (salaryForBoardRole : Nat) : Prop :=
  c.sectionApplies "94" ∧
    (publicBoardMember ∧ salaryForBoardRole = 0)

/-- Section 95. Covered conflict of interest can result in forfeiture of office. -/
def publicExecutiveConflictGate (c : HistoricalContext) (publicExecutiveDirector directOrIndirectInterestCreatesConflict : Prop) : Prop :=
  c.sectionApplies "95" ∧
    (publicExecutiveDirector ∧ directOrIndirectInterestCreatesConflict)

/-- Section 96. Public board may establish and empower an administrative committee by bylaw. -/
def publicAdministrativeCommitteeBylaw (c : HistoricalContext) (establishedByBoardBylaw determinesFunctionsPowers : Prop) : Prop :=
  c.sectionApplies "96" ∧
    (establishedByBoardBylaw ∧ determinesFunctionsPowers)

/-- Section 97. Administrative committee core includes board chair, executive and four other board members. -/
def administrativeCommitteeCoreComposition (c : HistoricalContext) (chairIncluded executiveIncluded : Prop) (otherBoardMembers : Nat) : Prop :=
  c.sectionApplies "97" ∧
    (chairIncluded ∧ executiveIncluded ∧ otherBoardMembers = 4)

/-- Section 98. Hospital administrative committee includes designees from both professional and clinical advisory councils. -/
def hospitalAdministrativeCommitteeDesignations (c : HistoricalContext) (hospitalCentre professionalCouncilDesignee clinicalAdvisoryCouncilDesignee : Prop) : Prop :=
  c.sectionApplies "98" ∧
    (hospitalCentre ∧ professionalCouncilDesignee ∧ clinicalAdvisoryCouncilDesignee)

/-- Section 99. Without professional council administrative committee includes one to two clinical staff members. -/
def noProfessionalCouncilCommitteeClinicalSeats (c : HistoricalContext) (noProfessionalCouncil : Prop) (clinicalSeats : Nat) : Prop :=
  c.sectionApplies "99" ∧
    (noProfessionalCouncil ∧ 1 ≤ clinicalSeats ∧ clinicalSeats ≤ 2)

/-- Section 100. Administrative committee membership ceases on loss of eligibility. -/
def administrativeCommitteeDisqualification (c : HistoricalContext) (noLongerQualifiedToSit : Prop) : Prop :=
  c.sectionApplies "100" ∧
    (noLongerQualifiedToSit)

/-- Section 101. Qualified administrative committee members remain after term until successor or reselection. -/
def committeeHoldover (c : HistoricalContext) (remainsQualified termExpired successorOrReselection : Prop) : Prop :=
  c.sectionApplies "101" ∧
    (remainsQualified ∧ termExpired ∧ ¬ successorOrReselection)

/-- Section 102. No salary for serving on public administrative committee, separate from indemnity. -/
def publicAdministrativeCommitteeUnpaid (c : HistoricalContext) (committeeMemberOfPublicInstitution : Prop) (salaryForRole : Nat) : Prop :=
  c.sectionApplies "102" ∧
    (committeeMemberOfPublicInstitution ∧ salaryForRole = 0)

/-- Section 103. Fill committee vacancy using the original mode of appointment. -/
def administrativeCommitteeVacancyMethod (c : HistoricalContext) (vacancy usesAppointmentModeOfVacatedPosition : Prop) : Prop :=
  c.sectionApplies "103" ∧
    (vacancy ∧ usesAppointmentModeOfVacatedPosition)

/-- Section 104. Public institution executive director appointed by its board. -/
def publicExecutiveDirectorAppointment (c : HistoricalContext) (publicInstitution appointedByBoard : Prop) : Prop :=
  c.sectionApplies "104" ∧
    (publicInstitution ∧ appointedByBoard)

/-- Section 105. Executive directs administration and operations under board authority. -/
def executiveAdministrationUnderBoard (c : HistoricalContext) (executiveDirector administersInstitution underBoardAuthority : Prop) : Prop :=
  c.sectionApplies "105" ∧
    (executiveDirector ∧ administersInstitution ∧ underBoardAuthority)

/-- Section 106. Dismissal or salary reduction needs two-thirds of total board membership at specially called meeting. -/
def publicExecutiveDismissalVote (c : HistoricalContext) (speciallyCalledMeeting : Prop) (votesFor members : Nat) : Prop :=
  c.sectionApplies "106" ∧
    (speciallyCalledMeeting ∧ 0 < members ∧ votesFor ≤ members ∧ 2 * members ≤ 3 * votesFor)

/-- Section 107. Board and executive allow covered professional order representatives statutory access. -/
def professionalOrderRepresentativesAccessDuty (c : HistoricalContext) (coveredProfessionalOrderRepresentative boardAndExecutiveAllowStatutoryAccess : Prop) : Prop :=
  c.sectionApplies "107" ∧
    (coveredProfessionalOrderRepresentative ∧ boardAndExecutiveAllowStatutoryAccess)

/-- Section 108. Institution has a clinical staff advisory council. -/
def clinicalStaffAdvisoryCouncil (c : HistoricalContext) (institution establishesClinicalStaffAdvisoryCouncil : Prop) : Prop :=
  c.sectionApplies "108" ∧
    (institution ∧ establishesClinicalStaffAdvisoryCouncil)

/-- Section 109. Clinical staff advisory council advises board on covered professional and scientific matters. -/
def clinicalStaffAdvisoryRecommendations (c : HistoricalContext) (councilRecommendsToBoard aboutScientificAndProfessionalMatters : Prop) : Prop :=
  c.sectionApplies "109" ∧
    (councilRecommendsToBoard ∧ aboutScientificAndProfessionalMatters)

/-- Section 110. Advisory council executive includes three clinical staff and both directors. -/
def clinicalAdvisoryExecutiveCore (c : HistoricalContext) (executiveDirectorIncluded professionalServicesDirectorIncluded : Prop) (clinicalStaffSeats : Nat) : Prop :=
  c.sectionApplies "110" ∧
    (executiveDirectorIncluded ∧ professionalServicesDirectorIncluded ∧ clinicalStaffSeats = 3)

/-- Section 111. Professional council mandatory with at least three hospital or five community centre practising physicians or dentists. -/
def mandatoryProfessionalCouncil (c : HistoricalContext) (hospitalCentre communityCentre : Prop) (practisingPhysiciansOrDentists : Nat) : Prop :=
  c.sectionApplies "111" ∧
    ((hospitalCentre ∧ 3 ≤ practisingPhysiciansOrDentists) ∨ (communityCentre ∧ 5 ≤ practisingPhysiciansOrDentists))

/-- Section 112. Council’s statutory functions carried out consistently with regulatory standards. -/
def professionalCouncilRegulatoryStandards (c : HistoricalContext) (professionalCouncil carriesOutFunctionsUnderApplicableRegulatoryStandards : Prop) : Prop :=
  c.sectionApplies "112" ∧
    (professionalCouncil ∧ carriesOutFunctionsUnderApplicableRegulatoryStandards)

/-- Section 113. With over five physicians or dentists council executive includes five council-designated professionals. -/
def professionalCouncilExecutiveThreshold (c : HistoricalContext) (practisingPhysiciansOrDentists designatedProfessionals : Nat) : Prop :=
  c.sectionApplies "113" ∧
    (5 < practisingPhysiciansOrDentists ∧ designatedProfessionals = 5)

/-- Section 114. Either council may adopt internal management bylaws. -/
def advisoryCouncilInternalBylaws (c : HistoricalContext) (clinicalStaffCouncil professionalCouncil : Prop) : Prop :=
  c.sectionApplies "114" ∧
    (clinicalStaffCouncil ∨ professionalCouncil)

/-- Section 115. Hospital board appoints nursing director after obtaining executive advice. -/
def hospitalNursingDirectorAppointment (c : HistoricalContext) (hospitalCentre boardAppoints afterExecutiveAdvice : Prop) : Prop :=
  c.sectionApplies "115" ∧
    (hospitalCentre ∧ boardAppoints ∧ afterExecutiveAdvice)

/-- Section 115.1. Discipline or incompetence may justify nursing director action on authorization. -/
def nursingAuthorizationRestrictionGround (c : HistoricalContext) (disciplinaryReason incompetence : Prop) : Prop :=
  c.sectionApplies "115.1" ∧
    (disciplinaryReason ∨ incompetence)

/-- Section 116. Hospital or social service board appoints director after clinical advisory council advice. -/
def professionalServicesDirectorAppointment (c : HistoricalContext) (hospitalOrSocialServiceCentre boardAppoints clinicalAdvisoryCouncilAdviceObtained : Prop) : Prop :=
  c.sectionApplies "116" ∧
    (hospitalOrSocialServiceCentre ∧ boardAppoints ∧ clinicalAdvisoryCouncilAdviceObtained)

/-- Section 117. Hospital professional services director must be physician authorized under Medical Act. -/
def hospitalProfessionalServicesDirectorQualification (c : HistoricalContext) (physician authorizedUnderMedicalAct : Prop) : Prop :=
  c.sectionApplies "117" ∧
    (physician ∧ authorizedUnderMedicalAct)

/-- Section 118. Professional services director supervises covered activities under executive authority. -/
def professionalServicesDirectorReportingLine (c : HistoricalContext) (professionalServicesDirector supervisesCoveredActivities underExecutiveAuthority : Prop) : Prop :=
  c.sectionApplies "118" ∧
    (professionalServicesDirector ∧ supervisesCoveredActivities ∧ underExecutiveAuthority)

/-- Section 118.1. Covered long-term hospitals, reception centres and other institutions establish beneficiary committee. -/
def beneficiaryCommitteeDuty (c : HistoricalContext) (longTermHospital receptionCentre otherInstitutionProvidingCoveredLongTermService : Prop) : Prop :=
  c.sectionApplies "118.1" ∧
    (longTermHospital ∨ receptionCentre ∨ otherInstitutionProvidingCoveredLongTermService)

/-- Section 118.2. Parent or tutor of person under 18 may be elected to committee. -/
def guardianBeneficiaryCommitteeEligibility (c : HistoricalContext) (parentOrTutor : Prop) (beneficiaryAge : Nat) : Prop :=
  c.sectionApplies "118.2" ∧
    (parentOrTutor ∧ beneficiaryAge < 18)

/-- Section 118.3. Health barrier to beneficiary representation triggers alternative committee composition. -/
def alternativeBeneficiaryCommitteeGate (c : HistoricalContext) (beneficiaryHealthPrecludesCommitteeMembership : Prop) : Prop :=
  c.sectionApplies "118.3" ∧
    (beneficiaryHealthPrecludesCommitteeMembership)

/-- Section 118.4. Executive supports committee functioning and gives written notice to beneficiaries. -/
def executiveBeneficiaryCommitteeNotice (c : HistoricalContext) (executiveSupportsCommittee executiveInformsBeneficiariesInWriting : Prop) : Prop :=
  c.sectionApplies "118.4" ∧
    (executiveSupportsCommittee ∧ executiveInformsBeneficiariesInWriting)

/-- Section 118.5. Committee defends collective interests and may act for a requesting beneficiary. -/
def beneficiaryCommitteeRepresentation (c : HistoricalContext) (defendsCollectiveInterest requestedByBeneficiaryForIndividualRepresentation : Prop) : Prop :=
  c.sectionApplies "118.5" ∧
    (defendsCollectiveInterest ∨ requestedByBeneficiaryForIndividualRepresentation)

/-- Section 119. Enterprise registrar may issue covered amalgamation letters patent at Minister’s request. -/
def amalgamationLettersPatent (c : HistoricalContext) (ministerRequests registrarIssuesLettersPatent : Prop) : Prop :=
  c.sectionApplies "119" ∧
    (ministerRequests ∧ registrarIssuesLettersPatent)

/-- Section 120. Registrar conversion applies to eligible legal person under paragraph 119(b). -/
def institutionLegalPersonConversion (c : HistoricalContext) (paragraph119bLegalPerson convertedToAuthorizedLegalPerson : Prop) : Prop :=
  c.sectionApplies "120" ∧
    (paragraph119bLegalPerson ∧ convertedToAuthorizedLegalPerson)

/-- Section 121. Consent prerequisite for amalgamation or conversion of covered institutions. -/
def amalgamationOrConversionConsentGate (c : HistoricalContext) (institutionUnder10To13 consents : Prop) : Prop :=
  c.sectionApplies "121" ∧
    (institutionUnder10To13 ∧ consents)

/-- Section 122. Issue of letters patent under sections 119–121 requires Gazette notice. -/
def lettersPatentGazetteNotice (c : HistoricalContext) (lettersPatentUnder119To121 gazetteNoticePublished : Prop) : Prop :=
  c.sectionApplies "122" ∧
    (lettersPatentUnder119To121 ∧ gazetteNoticePublished)

/-- Section 122.1. Provisional board rule for new entity created in a covered amalgamation. -/
def provisionalAmalgamationBoardGate (c : HistoricalContext) (newEntityFromCoveredAmalgamation provisionalBoardMembership : Prop) : Prop :=
  c.sectionApplies "122.1" ∧
    (newEntityFromCoveredAmalgamation ∧ provisionalBoardMembership)

/-- Section 123. Amalgamated or converted successor assumes its letters patent name. -/
def amalgamationOrConversionContinuity (c : HistoricalContext) (newPersonFromAmalgamationOrConversion hasNewNameFromLettersPatent : Prop) : Prop :=
  c.sectionApplies "123" ∧
    (newPersonFromAmalgamationOrConversion ∧ hasNewNameFromLettersPatent)

/-- Section 124. Public institution may contract with another institution or body for professional services. -/
def professionalServiceContractAuthority (c : HistoricalContext) (publicInstitution contractsWithInstitutionOrBody forCoveredProfessionalServices : Prop) : Prop :=
  c.sectionApplies "124" ∧
    (publicInstitution ∧ contractsWithInstitutionOrBody ∧ forCoveredProfessionalServices)

/-- Section 125. Teaching and research authority hinges on an approved affiliation contract with a recognized education institution. -/
def institutionTeachingResearchAuthority (c : HistoricalContext) (recognizedEducationInstitution affiliationContract approvedTerms : Prop) : Prop :=
  c.sectionApplies "125" ∧
    (recognizedEducationInstitution ∧ affiliationContract ∧ approvedTerms)

/-- Section 126. Public institution holds a public information meeting at least annually. -/
def annualPublicInformationMeeting (c : HistoricalContext) (publicInstitution : Prop) (annualMeetings : Nat) : Prop :=
  c.sectionApplies "126" ∧
    (publicInstitution ∧ 1 ≤ annualMeetings)

/-- Section 127. Covered renunciation of liability for professional fault or specified services is void. -/
def prohibitedRenunciationInvalidity (c : HistoricalContext) (coveredActor coveredLiabilityRenunciationGiven : Prop) (valid : Bool) : Prop :=
  c.sectionApplies "127" ∧
    (coveredActor ∧ coveredLiabilityRenunciationGiven ∧ valid = false)

/-- Section 128. Physician or dentist supplies annual insurance proof or proof of Canadian Medical Protective Association membership. -/
def professionalLiabilityCompliance (c : HistoricalContext) (validBoardAcceptedInsuranceProof annualCMPAMembershipProof : Prop) : Prop :=
  c.sectionApplies "128" ∧
    (validBoardAcceptedInsuranceProof ∨ annualCMPAMembershipProof)

/-- Section 129. Ordinary physician or dentist institutional practice requires board appointment. -/
def professionalPracticeBoardAppointment (c : HistoricalContext) (physicianOrDentist appointedByBoard : Prop) : Prop :=
  c.sectionApplies "129" ∧
    (physicianOrDentist ∧ appointedByBoard)

/-- Section 129.1. Emergency temporary hospital practice authorization by listed official notified to executive immediately. -/
def emergencyTemporaryProfessionalPractice (c : HistoricalContext) (emergency authorizedOfficial executiveNotifiedImmediately : Prop) : Prop :=
  c.sectionApplies "129.1" ∧
    (emergency ∧ authorizedOfficial ∧ executiveNotifiedImmediately)

/-- Section 130. Covered professionals apply to hospital executive to practise. -/
def hospitalProfessionalApplication (c : HistoricalContext) (physicianDentistOrPharmacist sendsApplicationToExecutive : Prop) : Prop :=
  c.sectionApplies "130" ∧
    (physicianDentistOrPharmacist ∧ sendsApplicationToExecutive)

/-- Section 131. Hospital board disciplinary power over physicians, dentists and pharmacists. -/
def hospitalDisciplinaryJurisdiction (c : HistoricalContext) (hospitalBoard exercisesDisciplineOverCoveredProfessional : Prop) : Prop :=
  c.sectionApplies "131" ∧
    (hospitalBoard ∧ exercisesDisciplineOverCoveredProfessional)

/-- Section 132. Physician or dentist may contest qualifying notified decision before Tribunal within 60 days. -/
def physicianDentistContestationPeriod (c : HistoricalContext) (physicianOrDentist qualifyingAdverseDecision : Prop) (daysFromNotification : Nat) : Prop :=
  c.sectionApplies "132" ∧
    (physicianOrDentist ∧ qualifyingAdverseDecision ∧ daysFromNotification ≤ 60)

/-- Section 132.1. Ordinary cessation requires at least 60 days’ written notice to board. -/
def physicianDentistCessationNotice (c : HistoricalContext) (writtenNoticeGivenToBoard : Prop) (daysNotice : Nat) : Prop :=
  c.sectionApplies "132.1" ∧
    (writtenNoticeGivenToBoard ∧ 60 ≤ daysNotice)

/-- Section 132.2. For eligible professionals who depart without authorization or full notice, nonparticipation lasts twice the notice days remaining. -/
def earlyDepartureNonparticipationPeriod (c : HistoricalContext) (ceasesWithoutBoardAuthorization beforeRequiredNoticeEnds eligibleForNonparticipation : Prop) (noticeDaysRemaining periodDays : Nat) : Prop :=
  c.sectionApplies "132.2" ∧
    (ceasesWithoutBoardAuthorization ∧ beforeRequiredNoticeEnds ∧ eligibleForNonparticipation ∧ periodDays = 2 * noticeDaysRemaining)

/-- Section 133. Act preserves Health Insurance Act section 41 revisory committee authority. -/
def reviewCommitteePowersPreserved (c : HistoricalContext) (healthInsuranceReviewCommitteeUnder41 : Prop) : Prop :=
  c.sectionApplies "133" ∧
    (healthInsuranceReviewCommitteeUnder41)

/-- Section 134. Institution may receive contributions towards its objects from individuals or public or private bodies. -/
def benevolentInstitutionContributions (c : HistoricalContext) (individualOrPublicOrPrivateBody contributionToInstitutionalObjects : Prop) : Prop :=
  c.sectionApplies "134" ∧
    (individualOrPublicOrPrivateBody ∧ contributionToInstitutionalObjects)

/-- Section 134.1. Public executive and covered officers may not accept specified financial or other benefits. -/
def institutionOfficerBenefitsProhibition (c : HistoricalContext) (publicInstitutionExecutiveOrCoveredOfficer acceptsProhibitedBenefit : Prop) : Prop :=
  c.sectionApplies "134.1" ∧
    (publicInstitutionExecutiveOrCoveredOfficer ∧ acceptsProhibitedBenefit)

/-- Section 135. Centre with at least 50 beds may expropriate immovable in same or adjacent municipality for statutory purpose. -/
def institutionExpropriationGate (c : HistoricalContext) (hospitalOrReceptionCentre sameOrAdjacentLocalMunicipality qualifyingOperationalPurpose : Prop) (beds : Nat) : Prop :=
  c.sectionApplies "135" ∧
    (hospitalOrReceptionCentre ∧ sameOrAdjacentLocalMunicipality ∧ qualifyingOperationalPurpose ∧ 50 ≤ beds)

/-- Section 135.1. Public institution may operate a childcare centre under Educational Childcare Act. -/
def publicInstitutionChildcareAuthority (c : HistoricalContext) (publicInstitution compliesWithEducationalChildcareAct : Prop) : Prop :=
  c.sectionApplies "135.1" ∧
    (publicInstitution ∧ compliesWithEducationalChildcareAct)

/-- Section 136. Institution operation requires a minister-issued permanent or temporary permit. -/
def institutionOperationPermit (c : HistoricalContext) (validPermanentPermit validTemporaryPermit : Prop) : Prop :=
  c.sectionApplies "136" ∧
    (validPermanentPermit ∨ validTemporaryPermit)

/-- Section 137. Permanent permit indicates institution category and applicable class, kind and capacity. -/
def permanentPermitContent (c : HistoricalContext) (statesInstitutionCategory statesOtherAttributesIfApplicable : Prop) : Prop :=
  c.sectionApplies "137" ∧
    (statesInstitutionCategory ∧ statesOtherAttributesIfApplicable)

/-- Section 138. Permit applications sent to Minister according to regulations. -/
def permitApplicationToMinister (c : HistoricalContext) (applicationSentToMinister inAccordanceWithRegulations : Prop) : Prop :=
  c.sectionApplies "138" ∧
    (applicationSentToMinister ∧ inAccordanceWithRegulations)

/-- Section 139. Permanent permits last two years and end March 31, while temporary permits last less than two years. -/
def institutionPermitDuration (c : HistoricalContext) (permanent : Bool) (termMonths endMonthDay : Nat) : Prop :=
  c.sectionApplies "139" ∧
    (if permanent then termMonths = 24 ∧ endMonthDay = 331 else termMonths < 24)

/-- Section 139.1. Ordinary renewal is two years when permit holder meets regulatory conditions. -/
def ordinaryPermanentPermitRenewal (c : HistoricalContext) (permanentPermit applicableRegulatoryConditionsMet : Prop) (renewalYears : Nat) : Prop :=
  c.sectionApplies "139.1" ∧
    (permanentPermit ∧ applicableRegulatoryConditionsMet ∧ renewalYears = 2)

/-- Section 140. Permit holder complies with activity limits and prescribed accounting records. -/
def permitScopeAndAccountsDuty (c : HistoricalContext) (activitiesWithinPermitLimits prescribedBooksAndAccountsKept : Prop) : Prop :=
  c.sectionApplies "140" ∧
    (activitiesWithinPermitLimits ∧ prescribedBooksAndAccountsKept)

/-- Section 141. Permit holder reports at regulatory times or on ministerial request in default. -/
def permitHolderInformationDuty (c : HistoricalContext) (timeFixedByRegulation noTimeFixedAndMinisterRequests : Prop) : Prop :=
  c.sectionApplies "141" ∧
    (timeFixedByRegulation ∨ noTimeFixedAndMinisterRequests)

/-- Section 142. Inspection entry predicates require written authorization, reasonable time and covered premises outside private consulting office. -/
def inspectionAuthorityGate (c : HistoricalContext) (ministerAuthorizedInWriting reasonableTime notPrivateConsultingOffice qualifyingInspectionLocation : Prop) : Prop :=
  c.sectionApplies "142" ∧
    (ministerAuthorizedInWriting ∧ reasonableTime ∧ notPrivateConsultingOffice ∧ qualifyingInspectionLocation)

/-- Section 143. Minister’s written permission required before transfer of permit. -/
def permitTransferWrittenPermission (c : HistoricalContext) (writtenMinisterialPermission : Prop) : Prop :=
  c.sectionApplies "143" ∧
    (writtenMinisterialPermission)

/-- Section 145. Foster families exempt from this Act’s permit requirement. -/
def fosterFamilyPermitExemption (c : HistoricalContext) (fosterFamily : Prop) : Prop :=
  c.sectionApplies "145" ∧
    (fosterFamily)

end QuebecLaw.CreeHealthServices.Provisions101To200
