namespace QuebecLaw.MasterPipeMechanics.Provisions001To035

/-- M-4 s. 1. Journeyman classification and certificate routes. -/
def journeymanUnderAct (completedApprenticeship holdsF5QualificationOrR20JourneymanCertificate
    performsPipingConstructionAsJourneyman : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (completedApprenticeship ∧
    holdsF5QualificationOrR20JourneymanCertificate ∧ performsPipingConstructionAsJourneyman)

/-- M-4 s. 1(9). Alternative enrolment routes and corresponding work status. -/
def apprenticeUnderAct (enrolledAtQuebecWorkforceCentreUnderApplicableLaw
    registeredWithConstructionCommissionUnderApplicableLaw performsPipingConstructionAsApprentice
    verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (enrolledAtQuebecWorkforceCentreUnderApplicableLaw ∨
      registeredWithConstructionCommissionUnderApplicableLaw) ∧ performsPipingConstructionAsApprentice

/-- M-4 s. 1.1. Seven legislatively deemed construction work categories. -/
def listedConstructionWorkClassification (foundation erection renovation repair maintenance
    alteration demolition : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (foundation ∨ erection ∨ renovation ∨ repair ∨ maintenance ∨
    alteration ∨ demolition)

/-- M-4 s. 2. Restriction on pricing and payment authority under this Act. -/
def corporationPricingControlOutsideActAuthority (controlsPipingMaterialPrices
    controlsPipingContractPrices controlsPaymentConditions : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (controlsPipingMaterialPrices ∨ controlsPipingContractPrices ∨
    controlsPaymentConditions)

/-- M-4 s. 3. Statutory corporate identity and legal personality. -/
def statutoryCorporationIsLegalPerson (bodyIsCorporationOfMasterPipeMechanicsOfQuebec : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bodyIsCorporationOfMasterPipeMechanicsOfQuebec)

/-- M-4 s. 4. Territorial default or another place set by regulation after notice. -/
def corporateHeadOfficeComplies (inVilleDeQuebec otherPlaceInQuebec
    fixedByRegulationAfterGazetteNotice : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (inVilleDeQuebec ∨ (otherPlaceInQuebec ∧
    fixedByRegulationAfterGazetteNotice))

/-- M-4 s. 5. Entitlement for person within scope who satisfies both statutes. -/
def corporationMembershipEntitlement (subjectToBuildingActChapterIV
    compliesWithBuildingActChapterIV compliesWithMasterPipeMechanicsAct : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (subjectToBuildingActChapterIV ∧
    compliesWithBuildingActChapterIV ∧ compliesWithMasterPipeMechanicsAct)

/-- M-4 s. 6. Ongoing membership conditioned on compliance. -/
def membershipRetentionGate (existingMember compliesWithAct compliesWithCorporationRegulations :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (existingMember ∧ compliesWithAct ∧
    compliesWithCorporationRegulations)

/-- M-4 s. 7. Liability ceiling. -/
def memberDebtLiabilityWithinCap (claimed unpaidSubscriptionOrAssessment : Nat) (existingMember
    debtOrClaimDueByCorporation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (existingMember ∧ debtOrClaimDueByCorporation ∧ claimed ≤
    unpaidSubscriptionOrAssessment)

/-- M-4 s. 8. Disciplinary and professional conduct objects. -/
def professionalConductRegulationWithinObjects (forMembers concernsDisciplineOrProfessionalConduct
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (forMembers ∧ concernsDisciplineOrProfessionalConduct)

/-- M-4 s. 8.1. Building Act agreement scope for delegated oversight. -/
def corporationQualificationMandateApplies (section129_3AgreementInPlace
    withinAgreementScopeAndConditions vocationalQualificationOrFinancialGuaranteesOfMembers : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section129_3AgreementInPlace ∧
    withinAgreementScopeAndConditions ∧ vocationalQualificationOrFinancialGuaranteesOfMembers)

/-- M-4 s. 9. Express power to acquire and possess Québec immovables. -/
def corporationMayAcquireRealPropertyUnderListedPower (propertyImmovable situatedInQuebec : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (propertyImmovable ∧ situatedInQuebec)

/-- M-4 s. 9.1. Inquiry gate. -/
def inquiryAuthority (corporationOrDesignatedPerson questionRelatedToAct : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (corporationOrDesignatedPerson ∧ questionRelatedToAct)

/-- M-4 s. 9.2. Exercise of entrusted functions. -/
def entrustedFunctionsExercisable (section129_3AgreementInPlace governmentEntrustedBoardFunction
    withinDelegatedQualificationOrGuaranteeScope : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (section129_3AgreementInPlace ∧ governmentEntrustedBoardFunction
    ∧ withinDelegatedQualificationOrGuaranteeScope)

/-- M-4 s. 9.3. Homologation application gate. -/
def unpaidFineHomologationAvailable (disciplinaryFineUnderSection11Regulation imposedOnMember
    fineUnpaid courtHasJurisdictionByAmount : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (disciplinaryFineUnderSection11Regulation ∧ imposedOnMember ∧
    fineUnpaid ∧ courtHasJurisdictionByAmount)

/-- M-4 s. 10. Membership approval, Gazette notice, submission timing, government approval and
    published approval. -/
def specialSectionRegulationInForce (sameLicenceTypeSection generalMembershipMeetingApproved
    gazetteNoticeWithThirtyDayPeriodPublished periodExpiredBeforeSubmission governmentApproved
    approvalNoticePublished : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sameLicenceTypeSection ∧ generalMembershipMeetingApproved ∧
    gazetteNoticeWithThirtyDayPeriodPublished ∧ periodExpiredBeforeSubmission ∧ governmentApproved
    ∧ approvalNoticePublished)

/-- M-4 s. 10.1. Subject matter limited to conferred regulatory powers. -/
def delegatedCouncilRegulationAuthorized (councilRegulation
    concernsMatterWithinBuildingAct129_3DelegatedRegulatoryPowers : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (councilRegulation ∧
    concernsMatterWithinBuildingAct129_3DelegatedRegulatoryPowers)

/-- M-4 s. 10.2. Training program gate and ministerial submission. -/
def vocationalTrainingProgramPowerApplies (section129_3AgreementInPlace councilProgram
    submittedToMinisterForApproval : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section129_3AgreementInPlace ∧ councilProgram ∧
    submittedToMinisterForApproval)

/-- M-4 s. 10.3. Government fallback power. -/
def governmentMayAdoptDelegatedRegulation (regulationWithinSection10_1Or10_2
    councilFailedToAdoptOrAmendWithinTimeGovernmentConsidersReasonable : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regulationWithinSection10_1Or10_2 ∧
    councilFailedToAdoptOrAmendWithinTimeGovernmentConsidersReasonable)

/-- M-4 s. 11. Ordinary ratification and disallowance gates. -/
def ordinaryCouncilRegulationStillInForce (governanceRuleSubjectToSection11_4 ratified
    annualMeetingAlreadyOccurred notifiedOfTimelyGovernmentDisallowance : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governanceRuleSubjectToSection11_4 ∧ (ratified ∨ ¬
    annualMeetingAlreadyOccurred) ∧ ¬ notifiedOfTimelyGovernmentDisallowance)

/-- M-4 s. 11.1. Exam admission for listed licence and natural-person categories. -/
def coveredExamAdmissionGateSatisfied (coveredSection1_6Activity requiresBuildingActLicence
    naturalPersonUnderBuildingAct58_1 satisfiesBuildingActExamAdmissionConditions : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection1_6Activity ∧ (requiresBuildingActLicence ∨
    naturalPersonUnderBuildingAct58_1) ∧ satisfiesBuildingActExamAdmissionConditions)

/-- M-4 s. 11.2. Residual examination duty and exceptions. -/
def corporationExamAdministrationDutyApplies (noSection129_3Agreement candidateExempt
    coveredAdministrativeOrTechnicalExam constructionCodeExam : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noSection129_3Agreement ∧ ¬ candidateExempt ∧
    coveredAdministrativeOrTechnicalExam ∧ ¬ constructionCodeExam)

/-- M-4 s. 12. Government approval gate for council governance regulations. -/
def corporateCouncilGovernanceRegulationEffective (section12RegulationOrAmendment
    governmentApproved : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section12RegulationOrAmendment ∧ governmentApproved)

/-- M-4 s. 13. Majority of votes cast, one per member. -/
def meetingQuestionPassesByOrdinaryMajority (votesFor votesCast : Nat) (corporationOrCouncilMeeting
    eachMemberEntitledToOneVote : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (corporationOrCouncilMeeting ∧ eachMemberEntitledToOneVote ∧ votesFor ≤
    votesCast ∧ votesCast < 2 * votesFor)

/-- M-4 s. 14. Casting vote in a tie. -/
def chairCastingVoteAvailable (meetingOrCouncilPresident tie : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (meetingOrCouncilPresident ∧ tie)

/-- M-4 s. 14.1. Delegation exception for powers exercised by regulation. -/
def executiveCommitteeMayUseDelegatedPower (councilDelegated requiredToBeExercisedByRegulation :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (councilDelegated ∧ ¬ requiredToBeExercisedByRegulation)

/-- M-4 s. 14.2. Membership limited to council members. -/
def executiveCommitteeCompositionComplies (allCommitteeMembersSitOnCouncil : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (allCommitteeMembersSitOnCouncil)

/-- M-4 s. 14.3. Executive committee vacancies are filled by council. -/
def councilMustFillExecutiveCommitteeVacancy (executiveCommitteeVacancy : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (executiveCommitteeVacancy)

/-- M-4 s. 14.4. Three consecutive unexcused absences trigger deemed resignation. -/
def committeeMemberDeemedResigned (consecutiveMeetingsMissed : Nat) (executiveCommitteeMember
    validExcuseAccepted : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (executiveCommitteeMember ∧ 3 ≤ consecutiveMeetingsMissed ∧ ¬
    validExcuseAccepted)

/-- M-4 s. 15, first paragraph. Entity and activity exclusions. -/
def generalMemberRequirementExclusion (coveredMineOrOreProcessingPlant ownerBuilderUnderBuildingAct
    masterElectricianMemberRepairingOrMaintainingOilBurner
    qualifyingMunicipalityOrStateMandataryWork verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (coveredMineOrOreProcessingPlant ∨ ownerBuilderUnderBuildingAct ∨
      masterElectricianMemberRepairingOrMaintainingOilBurner ∨ qualifyingMunicipalityOrStateMandataryWork)

/-- M-4 s. 15, final paragraph. Work that does not itself contravene this Act. -/
def listedWorkDoesNotContravene (coveredRefrigerationOrSprinklerWorkOrRelatedActs
    plumbingConstructionWork plumbingOutsideAndIndependentOfBuilding
    plumbingWaterServiceSewerConnectionOrOutsideBuildingDrain
    pipingInstallationDemolition verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    (coveredRefrigerationOrSprinklerWorkOrRelatedActs ∨
      (plumbingConstructionWork ∧ (plumbingOutsideAndIndependentOfBuilding ∨
        plumbingWaterServiceSewerConnectionOrOutsideBuildingDrain)) ∨ pipingInstallationDemolition)

/-- M-4 s. 15. Good-standing membership gate distinguished from work-specific exceptions, with
    separately modeled classifications. -/
def membershipRequiredToPractiseTrade (practisingMasterPipeMechanicTrade generalActExclusion
    nonContraventionWorkException : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (practisingMasterPipeMechanicTrade ∧ ¬ generalActExclusion ∧ ¬
    nonContraventionWorkException)

end QuebecLaw.MasterPipeMechanics.Provisions001To035
