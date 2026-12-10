import Std

namespace QuebecLaw.NationalAssembly.Provisions094To186

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedVersionForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedVersionForEvent ∧ a.verifiedTemporalScope

/-- Section 89. Equal substitute and ordinary designations per designating party. -/
def substituteMembers (a : Applicability) (ordinaryCount substituteCount : Nat) (designatedByParty : Prop) : Prop :=
  a.verified ∧ (designatedByParty → ordinaryCount = substituteCount)

/-- Section 90. Transmit names within fifteen days of session opening. -/
def reportOfficeDesignations (a : Applicability) (daysAfterSessionBegins : Nat) (allNamesSentToPresident : Prop) : Prop :=
  a.verified ∧ (daysAfterSessionBegins ≤ 15 ∧ allNamesSentToPresident)

/-- Section 91. President submits list for whole-list acceptance or rejection. -/
def assemblyDecidesWholeList (a : Applicability) (presidentSubmitted voteOnListAsWhole : Prop) : Prop :=
  a.verified ∧ (presidentSubmitted ∧ voteOnListAsWhole)

/-- Section 92. Chair fills Office upon party failure or structural inability to apply sections 88 and 89. -/
def chairCompletesOffice (a : Applicability) (partyFails compositionPreventsDesignations : Prop) : Prop :=
  a.verified ∧ (partyFails ∨ compositionPreventsDesignations)

/-- Section 93. Incumbents remain through prorogation until replacement or redesignation. -/
def prorogationContinuity (a : Applicability) (prorogued replaced redesignated : Prop) : Prop :=
  a.verified ∧ (prorogued ∧ ¬ replaced ∧ ¬ redesignated)

/-- Section 94. President and Vice-Presidents perform Office duties on dissolution. -/
def dissolutionOfficeResponsibilities (a : Applicability) (assemblyDissolved presidentOrVicePresident : Prop) : Prop :=
  a.verified ∧ (assemblyDissolved ∧ presidentOrVicePresident)

/-- Section 95. Non-voting participation of vice-presidents and designated Third Opposition member during 43rd Legislature. -/
def nonVotingParticipation (a : Applicability) (vicePresident fortyThirdLegislature designatedByRecognizedThirdOpposition hasVote : Prop) : Prop :=
  a.verified ∧ ((vicePresident ∨ (fortyThirdLegislature ∧ designatedByRecognizedThirdOpposition)) ∧ ¬ hasVote)

/-- Section 96. Only designated first or second vice-president chairs in specified circumstances. -/
def actingOfficeChair (a : Applicability) (presidentAbsent presidentRequested designated firstVicePresident secondVicePresident : Prop) : Prop :=
  a.verified ∧ ((presidentAbsent ∨ presidentRequested) ∧ designated ∧ (firstVicePresident ∨ secondVicePresident))

/-- Section 97. Office quorum of five including chair. -/
def officeQuorum (a : Applicability) (membersPresent : Nat) (chairPresent : Prop) : Prop :=
  a.verified ∧ (5 ≤ membersPresent ∧ chairPresent)

/-- Section 98. Office designates associate secretary general when secretary general absent or unable. -/
def replaceOfficeSecretary (a : Applicability) (secretaryGeneralAbsent secretaryGeneralUnable designatedAssociate : Prop) : Prop :=
  a.verified ∧ ((secretaryGeneralAbsent ∨ secretaryGeneralUnable) → designatedAssociate)

/-- Section 99. Office establishes its procedure. -/
def officeProcedureAuthority (a : Applicability) (officeDeterminesProceduralRules : Prop) : Prop :=
  a.verified ∧ (officeDeterminesProceduralRules)

/-- Section 100. Enumerated sources of Office functions. -/
def officeFunctions (a : Applicability) (managerialUnderAct regulatoryUnderAct assignedByAssembly : Prop) : Prop :=
  a.verified ∧ (managerialUnderAct ∨ regulatoryUnderAct ∨ assignedByAssembly)

/-- Section 101. Office provides opinion upon President’s referral. -/
def opinionOnReferral (a : Applicability) (referredByPresident opinionGiven : Prop) : Prop :=
  a.verified ∧ (referredByPresident → opinionGiven)

/-- Section 102. Selected conditions for reimbursement regulation covering presidential assignments. -/
def officialAssignmentReimbursementScope (a : Applicability) (officialAssignment requestedByPresident inCoveredGroup executiveCouncilMember : Prop) : Prop :=
  a.verified ∧ (officialAssignment ∧ requestedByPresident ∧ inCoveredGroup ∧ ¬ executiveCouncilMember)

/-- Section 103. Office regulates attendance allowances for covered participants and meetings. -/
def attendanceAllowanceRule (a : Applicability) (attendanceAllowance coveredMeeting eligibleParticipant officeRegulation : Prop) : Prop :=
  a.verified ∧ (attendanceAllowance ∧ coveredMeeting ∧ eligibleParticipant ∧ officeRegulation)

/-- Section 104. Office regulates Member allowances and covered expenses. -/
def memberAllowanceRegulation (a : Applicability) (memberExpense coveredAllowanceType officeRegulation : Prop) : Prop :=
  a.verified ∧ (memberExpense ∧ coveredAllowanceType ∧ officeRegulation)

/-- Section 104.1. Additional allowances by regulation for categories and existing section 104 purposes. -/
def additionalMemberAllowance (a : Applicability) (memberCategory regulatedCategory samePurposeAs104 officeRegulation : Prop) : Prop :=
  a.verified ∧ (memberCategory ∧ regulatedCategory ∧ samePurposeAs104 ∧ officeRegulation)

/-- Section 104.2. Regulatory payment of office administration expenses for section 124.1 persons. -/
def officeAdministrationExpenseRules (a : Applicability) (firstParagraph1241Office administrationExpense officeRegulation : Prop) : Prop :=
  a.verified ∧ (firstParagraph1241Office ∧ administrationExpense ∧ officeRegulation)

/-- Section 104.3. Office fixes conditions, rates and terms for payments under sections 85.1–85.4. -/
def specifiedPaymentRegulation (a : Applicability) (paymentUnder851To854 governedByOfficeRegulation : Prop) : Prop :=
  a.verified ∧ (paymentUnder851To854 → governedByOfficeRegulation)

/-- Section 105. Office fixes statutory indemnity and expense allowance payment intervals. -/
def paymentIntervals (a : Applicability) (coveredStatutoryIndemnityOrAllowance officeSetsIntervals : Prop) : Prop :=
  a.verified ∧ (coveredStatutoryIndemnityOrAllowance → officeSetsIntervals)

/-- Section 106. Minister of Finance pays Office-determined share for participating member. -/
def premiumPortion (a : Applicability) (memberParticipates officeDeterminedPortion ministerPaysPortion : Prop) : Prop :=
  a.verified ∧ (memberParticipates ∧ officeDeterminedPortion → ministerPaysPortion)

/-- Section 107. Resource allocation rules set by Office regulation. -/
def committeeResourceAllocation (a : Applicability) (assemblyCommitteeOrSubcommittee allocatesStaffOrFunds governedByOfficeRules : Prop) : Prop :=
  a.verified ∧ (assemblyCommitteeOrSubcommittee ∧ allocatesStaffOrFunds → governedByOfficeRules)

/-- Section 108. Research and support funding regulation for parties represented after general election. -/
def partyResearchFunding (a : Applicability) (representedFollowingGeneralElection researchOrSupport determinedByOfficeRegulation : Prop) : Prop :=
  a.verified ∧ (representedFollowingGeneralElection ∧ researchOrSupport ∧ determinedByOfficeRegulation)

/-- Section 109. Tabling within fifteen days of applicable adoption or reopening reference point. -/
def tablingOfficeRegulations (a : Applicability) (daysFromAdoption daysFromRelevantResumption : Nat) (sitting adoptedRulesOrRegulations : Prop) : Prop :=
  a.verified ∧ (adoptedRulesOrRegulations ∧ ((sitting ∧ daysFromAdoption ≤ 15) ∨ (¬ sitting ∧ daysFromRelevantResumption ≤ 15)))

/-- Section 110. Office management derogation specifies displaced and replacing provisions. -/
def managementDerogation (a : Applicability) (officeRegulation provisionsDisplacedSpecified replacementsSpecified : Prop) : Prop :=
  a.verified ∧ (officeRegulation ∧ provisionsDisplacedSpecified ∧ replacementsSpecified)

/-- Section 110.1. Management regulations deemed necessary and subject to Act. -/
def necessaryManagementRegulation (a : Applicability) (officeDeemsNecessary forAssemblyManagement subjectToAct : Prop) : Prop :=
  a.verified ∧ (officeDeemsNecessary ∧ forAssemblyManagement ∧ subjectToAct)

/-- Section 110.2. Applies specified public administration provisions, subject to verified exceptions and derogations. -/
def importedAdministrationProvision (a : Applicability) (listedIn1102 notExcepted noApplicableSection110Derogation : Prop) : Prop :=
  a.verified ∧ (listedIn1102 ∧ notExcepted ∧ noApplicableSection110Derogation)

/-- Section 111. Office may regulate Assembly expenditures. -/
def assemblySpendingRules (a : Applicability) (assemblyExpenditures officeRegulation : Prop) : Prop :=
  a.verified ∧ (assemblyExpenditures ∧ officeRegulation)

/-- Section 113. Office determines staff maximum and apportionment. -/
def assemblyStaffCeiling (a : Applicability) (officeSetMaximum apportionmentDetermined : Prop) : Prop :=
  a.verified ∧ (officeSetMaximum ∧ apportionmentDetermined)

/-- Section 114. Office approval for arrangement or use of premises and equipment. -/
def approvedPremisesAndEquipment (a : Applicability) (organizationOrUseOfPremisesOrEquipment approvedByOffice : Prop) : Prop :=
  a.verified ∧ (organizationOrUseOfPremisesOrEquipment → approvedByOffice)

/-- Section 115. President directs and administers Assembly services. -/
def assemblyServiceAdministration (a : Applicability) (actorIsPresident : Prop) : Prop :=
  a.verified ∧ (actorIsPresident)

/-- Section 116. Legal responsibility for security of occupied premises. -/
def presidentialSecurityResponsibility (a : Applicability) (occupiedByMembersOrStaff : Prop) : Prop :=
  a.verified ∧ (occupiedByMembersOrStaff)

/-- Section 117. Designated first or second vice-president acts as President. -/
def actingPresident (a : Applicability) (presidentAbsent presidentRequested designated firstVicePresident secondVicePresident : Prop) : Prop :=
  a.verified ∧ ((presidentAbsent ∨ presidentRequested) ∧ designated ∧ (firstVicePresident ∨ secondVicePresident))

/-- Section 118. Administrative delegation limited to designated scope and eligible vice-president. -/
def delegatedAdministration (a : Applicability) (firstVicePresident secondVicePresident responsibilityDelegated withinDelegatedLimits : Prop) : Prop :=
  a.verified ∧ ((firstVicePresident ∨ secondVicePresident) ∧ responsibilityDelegated ∧ withinDelegatedLimits)

/-- Section 119. Secretary general administers day-to-day business under President. -/
def secretaryGeneralAdministration (a : Applicability) (secretaryGeneral underPresident dayToDayBusiness : Prop) : Prop :=
  a.verified ∧ (secretaryGeneral ∧ underPresident ∧ dayToDayBusiness)

/-- Section 120. Non-casual Assembly staff are civil servants. -/
def civilServiceStatus (a : Applicability) (assemblyStaff casual employeeCivilService : Prop) : Prop :=
  a.verified ∧ (assemblyStaff ∧ ¬ casual → employeeCivilService)

/-- Section 121. Assembly may grant assistant deputy minister rank and privileges in appointment deed. -/
def associateSecretaryRank (a : Applicability) (associateSecretaryGeneral grantedByAssembly inDeedOfAppointment : Prop) : Prop :=
  a.verified ∧ (associateSecretaryGeneral ∧ grantedByAssembly ∧ inDeedOfAppointment)

/-- Section 122. President determines duties not expressly prescribed by law or Office. -/
def presidentDeterminesResidualDuties (a : Applicability) (assemblyStaff expresslyDefinedByLaw definedByOffice : Prop) : Prop :=
  a.verified ∧ (assemblyStaff ∧ ¬ expresslyDefinedByLaw ∧ ¬ definedByOffice)

/-- Section 123. Necessary signature channels for binding or attributable writings. -/
def bindingAssemblySignature (a : Applicability) (signedByPresident signedBySecretaryGeneral signedByOtherOfficer otherOfficerAuthority : Prop) : Prop :=
  a.verified ∧ (signedByPresident ∨ signedBySecretaryGeneral ∨ (signedByOtherOfficer ∧ otherOfficerAuthority))

/-- Section 123.1. Records custody by secretary general or designated Assembly staff. -/
def assemblyRecordsCustody (a : Applicability) (secretaryGeneral designatedAssemblyPersonnel : Prop) : Prop :=
  a.verified ∧ (secretaryGeneral ∨ designatedAssemblyPersonnel)

/-- Section 124. Agreement by President with Office approval to facilitate Act. -/
def presidentialAgreement (a : Applicability) (enteredByPresident officeApproval facilitatesAct : Prop) : Prop :=
  a.verified ∧ (enteredByPresident ∧ officeApproval ∧ facilitatesAct)

/-- Section 124.1. Staff appointment authority for a verified covered office holder. -/
def officeStaffAppointmentEligibility (a : Applicability) (coveredOfficeHolder appointsOwnOfficePersonnel : Prop) : Prop :=
  a.verified ∧ (coveredOfficeHolder ∧ appointsOwnOfficePersonnel)

/-- Section 124.2. Office fixes staff employment standards, scales and terms. -/
def officeEmploymentTerms (a : Applicability) (coveredOfficePersonnel standardsAndScalesFixedByOffice : Prop) : Prop :=
  a.verified ∧ (coveredOfficePersonnel → standardsAndScalesFixedByOffice)

/-- Section 124.3. Unanimous ethics rules after consultation and publication. -/
def officeEthicsRules (a : Applicability) (unanimous consultedEthicsCommissioner adoptedApplicableRules publishedOnAssemblyWebsite : Prop) : Prop :=
  a.verified ∧ (unanimous ∧ consultedEthicsCommissioner ∧ adoptedApplicableRules ∧ publishedOnAssemblyWebsite)

/-- Section 124.4. Unanimous appointment of Commissioner for Respect for fixed term up to five years. -/
def appointRespectCommissioner (a : Applicability) (fixedTermMonths : Nat) (unanimous : Prop) : Prop :=
  a.verified ∧ (unanimous ∧ 0 < fixedTermMonths ∧ fixedTermMonths ≤ 60)

/-- Section 125. President prepares annual estimates after consulting Office. -/
def annualEstimates (a : Applicability) (presidentPreparedAnnualEstimates consultedOffice : Prop) : Prop :=
  a.verified ∧ (presidentPreparedAnnualEstimates ∧ consultedOffice)

/-- Section 126. Required sums drawn from Consolidated Revenue Fund. -/
def assemblyFundingSource (a : Applicability) (sumRequiredUnderAct drawnFromConsolidatedRevenueFund : Prop) : Prop :=
  a.verified ∧ (sumRequiredUnderAct → drawnFromConsolidatedRevenueFund)

/-- Section 128. Assembly library available to Members and Assembly staff. -/
def assemblyLibraryAccess (a : Applicability) (isMember isAssemblyPersonnel : Prop) : Prop :=
  a.verified ∧ (isMember ∨ isAssemblyPersonnel)

/-- Section 129. Library employees are Assembly personnel. -/
def libraryPersonnelStatus (a : Applicability) (head assistant otherLibraryEmployee : Prop) : Prop :=
  a.verified ∧ ((head ∨ assistant ∨ otherLibraryEmployee))

/-- Section 131. Library head may update, transpose or treat obsolete or unusable documents under statutory routes. -/
def libraryDocumentTreatment (a : Applicability) (head unusableOrObsolete update transpose otherTreatmentApproved : Prop) : Prop :=
  a.verified ∧ (head ∧ unusableOrObsolete ∧ (update ∨ transpose ∨ otherTreatmentApproved))

/-- Section 132. Covered bodies transmit two copies of their publications to Library head. -/
def statutoryLibraryDeposit (a : Applicability) (copies : Nat) (coveredPublisher specifiedPublication suppliedToLibraryHead : Prop) : Prop :=
  a.verified ∧ (coveredPublisher ∧ specifiedPublication → copies = 2 ∧ suppliedToLibraryHead)

/-- Section 133. Maximum $10,000 for non-Member offence under sections 55 or 56. -/
def nonMemberOffenceFine (a : Applicability) (fineDollars : Nat) (member conductUnder55Or56 : Prop) : Prop :=
  a.verified ∧ (¬ member ∧ conductUnder55Or56 ∧ fineDollars ≤ 10000)

/-- Section 134. Member offence sanctions apply upon imposition by Assembly. -/
def assemblyMemberSanction (a : Applicability) (member conductUnder55Or56Or85 listedSanction imposedByAssembly : Prop) : Prop :=
  a.verified ∧ (member ∧ conductUnder55Or56Or85 ∧ listedSanction ∧ imposedByAssembly)

/-- Section 137. Assembly jurisdiction to judge and sanction section 134 offences. -/
def assemblyOffenceAdjudication (a : Applicability) (offenceUnder134 assemblyAdjudicates : Prop) : Prop :=
  a.verified ∧ (offenceUnder134 ∧ assemblyAdjudicates)

/-- Section 138. Homologation in competent court upon default. -/
def unpaidAssemblyDecisionHomologation (a : Applicability) (assemblyOrderedMemberPaymentOrReimbursement defaulted appropriateCourt : Prop) : Prop :=
  a.verified ∧ (assemblyOrderedMemberPaymentOrReimbursement ∧ defaulted ∧ appropriateCourt)

/-- Section 139. Chapter receipts paid into Consolidated Revenue Fund. -/
def offenceReceiptsDestination (a : Applicability) (receivedUnderChapter depositedInConsolidatedRevenueFund : Prop) : Prop :=
  a.verified ∧ (receivedUnderChapter → depositedInConsolidatedRevenueFund)

/-- Section 142. Conditional continuation of covered instruments until repeal or replacement. -/
def savedTransitionalInstrument (a : Applicability) (coveredOldInstrument consistentWithApplicableAct repealed replaced : Prop) : Prop :=
  a.verified ∧ (coveredOldInstrument ∧ consistentWithApplicableAct ∧ ¬ repealed ∧ ¬ replaced)

/-- Section 143. Read covered replaced reference as verified equivalent provision. -/
def updatedLegislatureActReference (a : Applicability) (referenceToLegislatureAct provisionReplaced equivalentVerified : Prop) : Prop :=
  a.verified ∧ (referenceToLegislatureAct ∧ provisionReplaced ∧ equivalentVerified)

end QuebecLaw.NationalAssembly.Provisions094To186
