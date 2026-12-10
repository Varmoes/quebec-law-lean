namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050

/-- Verify the applicable edition and the provision’s application to the facts. -/
inductive ApplicationBasis where
  | historical
  | present

structure Context where
  basis : ApplicationBasis
  editionVerified : Prop
  historicalRuleVerified : String → Prop
  presentRuleVerified : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.editionVerified ∧
    match c.basis with
    | .historical => c.historicalRuleVerified provision
    | .present => c.presentRuleVerified provision

/-- Section 1. Selected statutory definition of school municipality. -/
def schoolMunicipalityDefinition (c : Context) (territoryErectedForSchoolsUnderCommissioners : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (territoryErectedForSchoolsUnderCommissioners)

/-- Section 2. Recommended Government order on qualifying petition after Gazette and public notice. -/
def specialActOrderGate (c : Context) (ministerRecommended specialActBoardPetition gazetteSummaryAtLeastOneMonthBefore statutoryPublicNoticeSameTime : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (ministerRecommended ∧ specialActBoardPetition ∧ gazetteSummaryAtLeastOneMonthBefore ∧ statutoryPublicNoticeSameTime)

/-- Section 3. Government authority to annul and replace its own administrative acts or appointments. -/
def replaceAdministrativeAct (c : Context) (governmentMadeOriginal necessityDeemed : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (governmentMadeOriginal ∧ necessityDeemed)

/-- Section 4. Administration of required oaths by authorized officials. -/
def educationOathOfficial (c : Context) (oathRequiredByActOrEducationRegulations listedOfficial : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (oathRequiredByActOrEducationRegulations ∧ listedOfficial)

/-- Section 5. Oath prerequisite for official examination office. -/
def officialExaminationOath (c : Context) (officeForAuthorizedOfficialExam requiredForm24OathTaken : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (officeForAuthorizedOfficialExam → requiredForm24OathTaken)

/-- Section 6. Sufficiency of statutory and like-effect forms. -/
def sufficientStatutoryForm (c : Context) (intendedInsertedForm materiallyEquivalentForm : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (intendedInsertedForm ∨ materiallyEquivalentForm)

/-- Section 7. Strict majority of members qualified to vote, as ordinary quorum. -/
def ordinaryQuorum (c : Context) (membersQualifiedToVote presentQualified : Nat) : Prop :=
  c.sectionApplies "7" ∧
    (presentQualified ≤ membersQualifiedToVote ∧ membersQualifiedToVote < 2 * presentQualified)

/-- Section 8. Present members' authority to exercise body powers at properly held quorate meeting. -/
def regularMeetingPowers (c : Context) (regularMeeting quorum : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (regularMeeting ∧ quorum)

/-- Section 9. Actual knowledge prevents reliance on notice defect. -/
def knowledgePrecludesNoticeObjection (c : Context) (knewMatter allegedNoticeDefect : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (knewMatter ∧ allegedNoticeDefect)

/-- Section 10. Notice time computation excluding notification and indicated endpoint. -/
def excludedNoticeEndpointDates (c : Context) (notifiedDay endDay countedDays : Nat) : Prop :=
  c.sectionApplies "10" ∧
    (notifiedDay < endDay ∧ endDay = notifiedDay + countedDays + 1)

/-- Section 11. Subordination of statutory powers to C-56.1.1. -/
def ministerAndGovernmentPowers (c : Context) (subjectToHigherEducationCouncilAct : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (subjectToHigherEducationCouncilAct)

/-- Section 12. Delegation by order with regulatory extent limit for other officers. -/
def delegatedMinisterialAuthority (c : Context) (authorizedByGovernmentOrder officer regulatoryExtentRespected : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (authorizedByGovernmentOrder ∧ (officer → regulatoryExtentRespected))

/-- Section 13. Recognized grounds to withhold municipality or institution grant. -/
def ministerMayWithholdGrant (c : Context) (prescribedReturnsMissing unauthorizedTextbooks lawOrRegulationNoncompliance : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (prescribedReturnsMissing ∨ unauthorizedTextbooks ∨ lawOrRegulationNoncompliance)

/-- Section 14. Authority to hold or delegate an education inquiry. -/
def educationInquiryAuthority (c : Context) (ministerOrDelegate inquiryWithinAuthority : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (ministerOrDelegate ∧ inquiryWithinAuthority)

/-- Section 15. Ministerial designation of school categories by regulation with Government approval. -/
def schoolDefinitionRegulation (c : Context) (madeByMinister approvedByGovernment coveredSchoolCategory : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (madeByMinister ∧ approvedByGovernment ∧ coveredSchoolCategory)

/-- Section 15.1. Annual consultation and budgetary-rule approval submission for covered boards. -/
def annualGrantBudgetRules (c : Context) (annualRules consultation submittedForTreasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "15.1" ∧
    (annualRules ∧ consultation ∧ submittedForTreasuryBoardApproval)

/-- Section 16. Selected Government regulation-making subjects. -/
def schoolOrganizationRegulation (c : Context) (publicOrDepartmentSchoolOrganisationAdministrationDiscipline schoolOrRegionalBoardOrganisationAdministration : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (publicOrDepartmentSchoolOrganisationAdministrationDiscipline ∨ schoolOrRegionalBoardOrganisationAdministration)

/-- Section 17. Ministerial approval and possible withdrawal for school materials. -/
def schoolMaterialsApproval (c : Context) (materialForSchool ministerApproved approvalWithdrawn : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (materialForSchool ∧ ministerApproved ∧ ¬ approvalWithdrawn)

/-- Section 18. Initial personal bailiff service and fifteen-day response order on qualifying sworn complaint. -/
def teacherComplaintInitialService (c : Context) (writtenSwornCoveredComplaint substancePersonallyServedByBailiff orderToAdmitOrDeny : Prop) (allowedResponseDays : Nat) : Prop :=
  c.sectionApplies "18" ∧
    (writtenSwornCoveredComplaint → substancePersonallyServedByBailiff ∧ orderToAdmitOrDeny ∧ allowedResponseDays = 15)

/-- Section 19. Minister-led or authorized inquiry into inspector conduct after applicable formalities. -/
def schoolInspectorInquiry (c : Context) (coveredGround relevantSection18Formalities : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (coveredGround ∧ relevantSection18Formalities)

/-- Section 20. Minister’s statutory visitor status. -/
def ministerSchoolVisitor (c : Context) (holderOfMinisterOffice : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (holderOfMinisterOffice)

/-- Section 21. Archived common public-school visiting rule conditioned on historical categories. -/
def historicPublicSchoolVisit (c : Context) (listedVisitor publicSchool sameReligiousBelief : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (listedVisitor ∧ publicSchool ∧ sameReligiousBelief)

/-- Section 22. Selected categories of Québec-wide school visitors. -/
def provinceWideSchoolVisitor (c : Context) (listedCouncilMemberOrCommitteeOrCommissionMember assemblyMember listedDeputyMinister : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (listedCouncilMemberOrCommitteeOrCommissionMember ∨ assemblyMember ∨ listedDeputyMinister)

/-- Section 23. Archived clergy visiting authority in ministry area. -/
def historicClergyVisitor (c : Context) (catholicPriestOrProtestantMinister exercisesMinistryInArea : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (catholicPriestOrProtestantMinister ∧ exercisesMinistryInArea)

/-- Section 24. Access to school-related regulations, documents and information. -/
def schoolVisitorInformation (c : Context) (authorizedSchoolVisitor regulationsOrDocumentsOrInformationRelativeToSchool : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (authorizedSchoolVisitor ∧ regulationsOrDocumentsOrInformationRelativeToSchool)

/-- Section 25. Government appointment of qualified school inspectors. -/
def inspectorAppointment (c : Context) (governmentAppointed qualifiesUnder27 : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (governmentAppointed ∧ qualifiesUnder27)

/-- Section 26. District residency, instruction compliance and local office incompatibility. -/
def inspectorRoleCompliance (c : Context) (residencyUnderMinisterDirection compliesWithInstructionsAndRules noLocalCommissionerControlledOffice : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (residencyUnderMinisterDirection ∧ compliesWithInstructionsAndRules ∧ noLocalCommissionerControlledOffice)

/-- Section 27. Archived minimum teaching experience, interruption cap, examination, age and credential. -/
def ordinaryInspectorQualifications (c : Context) (reachedThirtiethYear listedTeachingCredential passedPrescribedExam : Prop) (yearsTaught yearsSinceTeaching : Nat) : Prop :=
  c.sectionApplies "27" ∧
    (reachedThirtiethYear ∧ listedTeachingCredential ∧ passedPrescribedExam ∧ 5 ≤ yearsTaught ∧ yearsSinceTeaching ≤ 5)

/-- Section 28. Eligibility for discretionary formalities exemption in specified historical districts. -/
def historicDistrictFormalitiesException (c : Context) (catholicInspector saguenayOrIles districtGaspe protestantInspector : Prop) : Prop :=
  c.sectionApplies "28" ∧
    ((catholicInspector ∧ saguenayOrIles) ∨ (protestantInspector ∧ (districtGaspe ∨ saguenayOrIles)))

/-- Section 29. Selected inspection duties. -/
def inspectorSelectedDuties (c : Context) (visitsPublicSchools checksRegistersAndAttendance verifiesCompliance : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (visitsPublicSchools ∧ checksRegistersAndAttendance ∧ verifiesCompliance)

/-- Section 30. Employment document production demand for covered secretary-treasurers or teachers. -/
def inspectorDocumentDemand (c : Context) (staffUnderControl documentsRelateToOffice : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (staffUnderControl ∧ documentsRelateToOffice)

/-- Section 31. School inspector visit in another district on ministerial order. -/
def outOfDistrictVisit (c : Context) (ministerOrdered districtOtherThanOwn : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (ministerOrdered ∧ districtOtherThanOwn)

/-- Section 32. Possible expense reimbursement for special duties outside ordinary visits. -/
def specialInspectionExpensePayment (c : Context) (ministerAppointed specialInspectionInquiryOrInvestigation outsideOrdinaryVisit ministerRecommended : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (ministerAppointed ∧ specialInspectionInquiryOrInvestigation ∧ outsideOrdinaryVisit ∧ ministerRecommended)

/-- Section 32.1. School definition and constituent roles. -/
def organizedSchoolDefinition (c : Context) (underPrincipalOrPersonInCharge organizedPupilInstruction staffStudentsAndParentsParticipate : Prop) : Prop :=
  c.sectionApplies "32.1" ∧
    (underPrincipalOrPersonInCharge ∧ organizedPupilInstruction ∧ staffStudentsAndParentsParticipate)

/-- Section 32.2. School board establishes school subject to conditions and regulations. -/
def schoolEstablishment (c : Context) (schoolBoardEstablished boardConditionsMet regulationRespected : Prop) : Prop :=
  c.sectionApplies "32.2" ∧
    (schoolBoardEstablished ∧ boardConditionsMet ∧ regulationRespected)

/-- Section 32.3. Principal or person-in-charge administration duties. -/
def principalAdministrativeResponsibilities (c : Context) (underDirectorGeneral setsOrientationAndActivities ensuresOperationAndObjectives appliesRules accountsForAdministration : Prop) : Prop :=
  c.sectionApplies "32.3" ∧
    (underDirectorGeneral ∧ setsOrientationAndActivities ∧ ensuresOperationAndObjectives ∧ appliesRules ∧ accountsForAdministration)

/-- Section 32.4. Selected principal planning and implementation functions. -/
def schoolPlanningPowers (c : Context) (adheresToBoardPoliciesAndRules accountsForOrientationCommittee establishesProject implementsObjectives : Prop) : Prop :=
  c.sectionApplies "32.4" ∧
    (adheresToBoardPoliciesAndRules ∧ accountsForOrientationCommittee ∧ establishesProject ∧ implementsObjectives)

/-- Section 32.5. Vice-principal works under principal’s authority. -/
def vicePrincipalUnderPrincipal (c : Context) (vicePrincipal actsUnderPrincipalAuthority : Prop) : Prop :=
  c.sectionApplies "32.5" ∧
    (vicePrincipal → actsUnderPrincipalAuthority)

/-- Section 33. Municipal school admission from qualifying age-five year through age-sixteen school year. -/
def schoolMunicipalityAdmission (c : Context) (domiciledChild enteredPrescribedAgeWindow stillWithinAgeSixteenSchoolYear availableClassesOrServices : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (domiciledChild ∧ enteredPrescribedAgeWindow ∧ stillWithinAgeSixteenSchoolYear ∧ availableClassesOrServices)

/-- Section 34. Placed children admitted on ordinary domicile basis unless obligation lifted. -/
def placedChildAdmission (c : Context) (schoolAge placedUnderListedLegislation withinBoardTerritory ministerRelievedObligationForChild : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (schoolAge ∧ placedUnderListedLegislation ∧ withinBoardTerritory ∧ ¬ ministerRelievedObligationForChild)

/-- Section 35. Ordinary commissioner jurisdiction over municipality inhabitants. -/
def commissionerJurisdiction (c : Context) (municipalityInhabitant electedOrAppointedCommissioners specialRuleDisplaces : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (municipalityInhabitant ∧ electedOrAppointedCommissioners ∧ ¬ specialRuleDisplaces)

/-- Section 36. Selected ordinary division, annexation, union and boundary change conditions. -/
def ordinaryMunicipalityChange (c : Context) (ministerRecommended allBoardsResolved electorMajorityApplied : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (ministerRecommended ∧ (allBoardsResolved ∨ electorMajorityApplied))

/-- Section 37. Erection procedure applied with necessary adaptations to a section 36 union. -/
def extensionOfErectionRules (c : Context) (municipalUnionUnder36 necessaryAdaptationsApplied : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (municipalUnionUnder36 ∧ necessaryAdaptationsApplied)

/-- Section 38. Selected authority for annexation after one year without an operating school. -/
def annexationAfterNoSchool (c : Context) (yearsWithoutOperatingSchool : Nat) (governmentDeemsAdvantageous ministerRecommended twoConsecutiveGazetteIssues : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (1 ≤ yearsWithoutOperatingSchool ∧ governmentDeemsAdvantageous ∧ ministerRecommended ∧ twoConsecutiveGazetteIssues)

/-- Section 39. Gazette notice for historically confession-limited municipal measures. -/
def historicConfessionalTerritoryNotice (c : Context) (restrictedToCatholicOrProtestantTerritory noticeStatesRestriction : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (restrictedToCatholicOrProtestantTerritory → noticeStatesRestriction)

/-- Section 40. Notice and consultation steps before municipal changes. -/
def municipalityChangeNotice (c : Context) (boardsInformed objectionsInvited expedient twoConsecutiveGazetteIssues : Prop) (daysAfterBoardInformation : Nat) : Prop :=
  c.sectionApplies "40" ∧
    (boardsInformed ∧ objectionsInvited ∧ expedient ∧ 15 ≤ daysAfterBoardInformation ∧ twoConsecutiveGazetteIssues)

/-- Section 41. Minimum fifteen days before grant of covered school municipality change. -/
def municipalityChangeGrantTiming (c : Context) (daysAfterLastNotice : Nat) : Prop :=
  c.sectionApplies "41" ∧
    (15 ≤ daysAfterLastNotice)

/-- Section 42. Historical special tax liability on detached property for pre-application levy. -/
def priorSpecialTaxesOnDetachedLand (c : Context) (qualifyingDetachedProperty specialTaxImposedBeforeApplication : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (qualifyingDetachedProperty ∧ specialTaxImposedBeforeApplication)

/-- Section 43. Allocation on standardized property assessment proportions. -/
def municipalDebtAssetAllocation (c : Context) (municipalityDividedByCreationOrAnnexation religiousMinorityDissent assessmentProportionsUsed : Prop) : Prop :=
  c.sectionApplies "43" ∧
    ((municipalityDividedByCreationOrAnnexation ∨ religiousMinorityDissent) ∧ assessmentProportionsUsed)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050
