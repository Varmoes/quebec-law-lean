namespace QuebecLaw.HigherEducationMinistry.Provisions001To037

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 1. Statutory minister directs department. -/
def ministerDirectsDepartment (c : Context) (ministerAppointedUnderExecutivePowerAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerAppointedUnderExecutivePowerAct)

/-- Section 2. Mission to support quality and development in college and university education. -/
def educationMissionWithinScope (c : Context) (collegeOrUniversityEducation accessToKnowledgeAndCulture : Prop) : Prop :=
  c.applicableEditionVerified ∧ (collegeOrUniversityEducation ∧ accessToKnowledgeAndCulture)

/-- Section 3. Policy development, proposals and implementation coordination and follow-up. -/
def ministerialPolicyFunctionsComply (c : Context) (withinJurisdiction policiesDeveloped proposedToGovernment coordinatesAndFollowsUpImplementation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinJurisdiction ∧ policiesDeveloped ∧ proposedToGovernment ∧ coordinatesAndFollowsUpImplementation)

/-- Section 4. Promotion of higher education, research, science, innovation and technology. -/
def higherEducationPromotionFunctionApplies (c : Context) (withinHigherEducationResearchScienceInnovationOrTechnology : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinHigherEducationResearchScienceInnovationOrTechnology)

/-- Section 4.1. Ministerial regulation may specify collection and communication to support section 4(8.1). -/
def educationalInformationRegulationWithinScope (c : Context) (educationalInstitutionCollectionAndCommunication servesSection4Subparagraph8_1Functions : Prop) : Prop :=
  c.applicableEditionVerified ∧ (educationalInstitutionCollectionAndCommunication ∧ servesSection4Subparagraph8_1Functions)

/-- Section 5. Financial assistance from dedicated sums on ministerial conditions. -/
def ministerialFinancialAssistanceAuthorized (c : Context) (withinMission fundsAvailableForPurpose ministerialConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinMission ∧ fundsAvailableForPurpose ∧ ministerialConditionsMet)

/-- Section 6. Encourage interministerial resource sharing where it furthers statutory objectives. -/
def educationalResourceSharingShouldBeEncouraged (c : Context) (supportsContinuityDevelopmentIntegrationOrEfficiency : Prop) : Prop :=
  c.applicableEditionVerified ∧ (supportsContinuityDevelopmentIntegrationOrEfficiency)

/-- Section 7. Ministerial delegation to eligible recipients with consultation for external delegation. -/
def ministerialDelegationRecipientEligible (c : Context) (isDeputyMinister eligibleInternalServantOrPositionHolder eligibleExternalServantOrPositionHolder consultedResponsibleMinisterOrChiefExecutive : Prop) : Prop :=
  c.applicableEditionVerified ∧ (isDeputyMinister ∨ eligibleInternalServantOrPositionHolder ∨ (eligibleExternalServantOrPositionHolder ∧ consultedResponsibleMinisterOrChiefExecutive))

/-- Section 8. Government appoints deputy minister under Public Service Act. -/
def deputyMinisterAppointmentComplies (c : Context) (governmentAppointment consistentWithPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentAppointment ∧ consistentWithPublicServiceAct)

/-- Section 9. Deputy administers under Minister and performs other assignments. -/
def deputyMinisterFunctionWithinScope (c : Context) (departmentAdministrationUnderMinisterDirection otherFunctionAssignedByMinisterOrGovernment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (departmentAdministrationUnderMinisterDirection ∨ otherFunctionAssignedByMinisterOrGovernment)

/-- Section 10. Deputy exercises ministerial authority within deputy functions and powers. -/
def deputyHasMinisterialAuthority (c : Context) (exercisingDeputyFunctionsAndPowers : Prop) : Prop :=
  c.applicableEditionVerified ∧ (exercisingDeputyFunctionsAndPowers)

/-- Section 11. Deputy delegates assigned powers with consultation for external recipients. -/
def deputyDelegationRecipientEligible (c : Context) (powerAssignedToDeputy eligibleInternalRecipient eligibleExternalRecipient consultedResponsibleMinisterOrChiefExecutive : Prop) : Prop :=
  c.applicableEditionVerified ∧ (powerAssignedToDeputy ∧ (eligibleInternalRecipient ∨ (eligibleExternalRecipient ∧ consultedResponsibleMinisterOrChiefExecutive)))

/-- Section 12. Public servants appointed under Public Service Act for ministry functions. -/
def staffAppointmentComplies (c : Context) (neededForMinisterFunctions appointedUnderPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (neededForMinisterFunctions ∧ appointedUnderPublicServiceAct)

/-- Section 13. Signature prerequisite for a binding or attributable ministry document. -/
def documentSignaturePrerequisiteMet (c : Context) (signedByMinisterOrDeputy signedByStaffOrPositionHolder withinMinisterialDetermination : Prop) : Prop :=
  c.applicableEditionVerified ∧ (signedByMinisterOrDeputy ∨ (signedByStaffOrPositionHolder ∧ withinMinisterialDetermination))

/-- Section 14. Ministerial permission for automatic or technology-based signature subject to conditions. -/
def technologyBasedSignatureAllowed (c : Context) (ministerAllowsProcess applicableConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerAllowsProcess ∧ applicableConditionsMet)

/-- Section 15. Authenticity for qualifying documents and copies signed or certified by eligible persons. -/
def departmentDocumentAuthentic (c : Context) (documentOrCopyFromDepartmentOrRecords signedOrCertifiedByDeputyOrAuthorizedPerson : Prop) : Prop :=
  c.applicableEditionVerified ∧ (documentOrCopyFromDepartmentOrRecords ∧ signedOrCertifiedByDeputyOrAuthorizedPerson)

/-- Section 16. Ministerial annual activity report deadline according to Assembly sitting. -/
def annualActivityReportTablingTimely (c : Context) (annualReportTabled assemblySitting withinFourMonthsOfFiscalEnd withinFifteenDaysOfResumption : Prop) : Prop :=
  c.applicableEditionVerified ∧ (annualReportTabled ∧ ((assemblySitting ∧ withinFourMonthsOfFiscalEnd) ∨ (¬ assemblySitting ∧ withinFifteenDaysOfResumption)))

/-- Section 17. University Excellence and Performance Fund purpose and financing categories. -/
def universityFundPurposeApplies (c : Context) (listedUniversityInstitution giftLinkedAssistance performanceLinkedFinancing researchExcellence : Prop) : Prop :=
  c.applicableEditionVerified ∧ (listedUniversityInstitution ∧ (giftLinkedAssistance ∨ performanceLinkedFinancing ∨ researchExcellence))

/-- Section 18. Five categories of amounts credited to the Fund. -/
def universityFundCreditAuthorized (c : Context) (financeTransfer ministerialAppropriationTransfer planNordAllocationTransfer qualifyingContribution incomeOnFundSums : Prop) : Prop :=
  c.applicableEditionVerified ∧ (financeTransfer ∨ ministerialAppropriationTransfer ∨ planNordAllocationTransfer ∨ qualifyingContribution ∨ incomeOnFundSums)

/-- Section 19. Specific prohibition on borrowing Financing Fund sums under relevant authority. -/
def universityFundFinancingFundLoanProhibited (c : Context) (ministerActsAsPersonResponsibleForFund borrowsFinancingFundSumsFromMinisterOfFinance : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerActsAsPersonResponsibleForFund ∧ borrowsFinancingFundSumsFromMinisterOfFinance)

/-- Section 20. Surpluses transferred to general fund on government dates and to stated extent. -/
def universityFundSurplusTransferComplies (c : Context) (accumulatedSurplus transferredToGeneralFund withinGovernmentDeterminedTimingAndExtent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (accumulatedSurplus ∧ transferredToGeneralFund ∧ withinGovernmentDeterminedTimingAndExtent)

end QuebecLaw.HigherEducationMinistry.Provisions001To037
