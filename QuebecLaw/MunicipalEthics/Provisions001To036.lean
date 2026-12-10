namespace QuebecLaw.MunicipalEthics.Provisions001To036

/-- E-15.1.0.1, s. 1. -/
def statutoryPurpose (adherence adoption enforcement : Prop) : Prop :=
  adherence ∧ adoption ∧ enforcement

/-- E-15.1.0.1, s. 2. -/
def codeRequired
    (excludedVillage unelectedCouncil regionalCounty wardenElected officePersonnelCode electedCouncilCode : Bool) (divisionII1Applies : Prop) : Prop :=
  excludedVillage = false ∧
    unelectedCouncil = false ∧ (electedCouncilCode = true → regionalCounty = false ∨ wardenElected = true) ∧ (officePersonnelCode = true → divisionII1Applies)

/-- E-15.1.0.1, s. 3. -/
def councilCodeApplies
    (councilMember regionalCounty qualifyingWarden centralMunicipality agglomerationCouncilMember memberRepresentsCentral : Prop) : Prop :=
  councilMember ∧
    (regionalCounty → qualifyingWarden) ∧ (centralMunicipality → agglomerationCouncilMember → memberRepresentsCentral)

/-- E-15.1.0.1, s. 4. -/
def codeStatesRequiredValues (integrity honour prudence respect loyalty equity : Prop) : Prop :=
  integrity ∧ honour ∧ prudence ∧ respect ∧ loyalty ∧ equity

/-- E-15.1.0.1, s. 5. -/
def codeAddressesConduct (inOffice postTerm : Prop) : Prop :=
  inOffice ∧ postTerm

/-- E-15.1.0.1, s. 6. -/
def nonProhibitedBenefitDisclosureDue
    (prohibited purelyPrivate : Bool) (valueCents thresholdCents : Nat) : Prop :=
  prohibited = false ∧
    purelyPrivate = false ∧ thresholdCents ≤ 20000 ∧ thresholdCents < valueCents

/-- E-15.1.0.1, s. 7. -/
def councilCodeReproductionRequirement (section31ReproducedAsAdapted : Prop) : Prop :=
  section31ReproducedAsAdapted

/-- E-15.1.0.1, s. 7.1. -/
def politicalFinancingAnnouncementProhibited
    (politicalFinancingActivity municipalProjectContractOrGrant : Prop) (priorFinalDecisionByCompetentAuthority : Bool) : Prop :=
  politicalFinancingActivity ∧
    municipalProjectContractOrGrant ∧ priorFinalDecisionByCompetentAuthority = false

/-- E-15.1.0.1, s. 7.2. -/
def statutoryRulesDeemedIncluded (ruleFromSixOrSevenOne : Prop) : Prop :=
  ruleFromSixOrSevenOne

/-- E-15.1.0.1, s. 8. -/
def councilCodeAdoptionForm (bylawAdoptedUnderSubdivision : Prop) : Prop :=
  bylawAdoptedUnderSubdivision

/-- E-15.1.0.1, s. 9. -/
def centralMunicipalityAdoptingCouncil
    (centralMunicipalityOfCoveredAgglomeration regularCouncil : Prop) : Prop :=
  centralMunicipalityOfCoveredAgglomeration → regularCouncil

/-- E-15.1.0.1, s. 10. -/
def regularCouncilAdoptionPrerequisites
    (regularSitting priorDraftTabling priorRequiredNotice : Prop) : Prop :=
  regularSitting ∧ priorDraftTabling ∧ priorRequiredNotice

/-- E-15.1.0.1, s. 11. -/
def draftTablingPrerequisites
    (tabledAtCouncilByNoticeGiver regionalCounty noticeGiverIsWarden : Prop) (replacementNotice : Bool) : Prop :=
  tabledAtCouncilByNoticeGiver ∧
    (regionalCounty → noticeGiverIsWarden) ∧ replacementNotice = false

/-- E-15.1.0.1, s. 12. -/
def noticeLeadTimeSatisfied (daysBeforeSitting : Nat) : Prop :=
  7 ≤ daysBeforeSitting

/-- E-15.1.0.1, s. 13. -/
def revisionDeadlineMet (adoptedBeforeMayFirstFollowingGeneralElection : Prop) : Prop :=
  adoptedBeforeMayFirstFollowingGeneralElection

/-- E-15.1.0.1, s. 13.1. -/
def certifiedCopySubmissionTimely (daysAfterAdoption : Nat) : Prop :=
  daysAfterAdoption ≤ 30

/-- E-15.1.0.1, s. 14. -/
def ministerMayRemedyCodeFailure (missingRequiredCode missedRevisionDeadline : Prop) : Prop :=
  missingRequiredCode ∨ missedRevisionDeadline

/-- E-15.1.0.1, s. 15. -/
def councilTrainingDeadlineMonths (firstTerm : Bool) : Nat :=
  if firstTerm then 6 else 9

/-- E-15.1.0.1, s. 15.1. -/
def officePersonnelCodeDue (officePersonnelAppointed : Prop) : Prop :=
  officePersonnelAppointed

/-- E-15.1.0.1, s. 15.2. -/
def officePersonnelCodeImportsSection15Paragraph (paragraph : Nat) : Prop :=
  1 ≤ paragraph ∧ paragraph ≤ 4

/-- E-15.1.0.1, s. 15.3. -/
def officePersonnelNonparticipationNoticeDay (daysSinceDeadline : Nat) : Prop :=
  daysSinceDeadline = 30

/-- E-15.1.0.1, s. 15.4. -/
def officePersonnelExcludedSanction (section31Paragraph subparagraph : Nat) : Prop :=
  section31Paragraph = 1 ∧ (subparagraph = 3 ∨ subparagraph = 4)

/-- E-15.1.0.1, s. 15.5. -/
def officePersonnelAdviserConsultationAtMunicipalExpense
    (officePersonnel withinSection35 : Prop) : Prop :=
  officePersonnel ∧ withinSection35

/-- E-15.1.0.1, s. 16. -/
def employeeCodeRequiredContents (municipalEthicalValues guidingEmployeeRules : Prop) : Prop :=
  municipalEthicalValues ∧ guidingEmployeeRules

/-- E-15.1.0.1, s. 16.1. -/
def employeeCodeImportsGiftAndAnnouncementProhibitions
    (giftRuleAsAdapted announcementRuleAsAdapted : Prop) : Prop :=
  giftRuleAsAdapted ∧ announcementRuleAsAdapted

/-- E-15.1.0.1, s. 17. -/
def employeeCodeReproductionRequirement (section19ReproducedAsAdapted : Prop) : Prop :=
  section19ReproducedAsAdapted

/-- E-15.1.0.1, s. 18. -/
def employeeCodeAdoptionPrerequisites
    (bylaw priorDraftTabling priorConsultation priorRequiredNotice : Prop) : Prop :=
  bylaw ∧ priorDraftTabling ∧ priorConsultation ∧ priorRequiredNotice

/-- E-15.1.0.1, s. 19. -/
def employeeViolationSanctionPermitted
    (violation municipalityDecision consistentWithEmploymentContract warranted : Prop) : Prop :=
  violation ∧ municipalityDecision ∧ consistentWithEmploymentContract ∧ warranted

/-- E-15.1.0.1, s. 20. -/
def reportMayOverrideConfidentiality
    (coveredCouncilViolation : Prop) (section33Exception lawyerOrNotaryClientSecrecy : Bool) : Prop :=
  coveredCouncilViolation ∧ section33Exception = false ∧ lawyerOrNotaryClientSecrecy = false

/-- E-15.1.0.1, s. 21. -/
def commissionMayObtainInformation (coveredViolation commissionConsidersNecessary : Prop) : Prop :=
  coveredViolation ∧ commissionConsidersNecessary

/-- E-15.1.0.1, s. 22. -/
def commissionInquiryGate
    (commissionFindsLikelyViolation openedWithinThreeYearsAfterTerm : Prop) (priorDisqualificationActionForViolation : Bool) : Prop :=
  commissionFindsLikelyViolation ∧
    openedWithinThreeYearsAfterTerm ∧ priorDisqualificationActionForViolation = false

/-- E-15.1.0.1, s. 22.1. -/
def inquiryOfficerEligible
    (memberLawyerOrNotary designatedByPresident : Prop) (incompatibleDesignation : Bool) : Prop :=
  memberLawyerOrNotary ∧ designatedByPresident ∧ incompatibleDesignation = false

/-- E-15.1.0.1, s. 24. -/
def requestedHearingSequence (violationHearing reasonedConclusion sanctionHearing : Nat) : Prop :=
  violationHearing < reasonedConclusion ∧ reasonedConclusion < sanctionHearing

/-- E-15.1.0.1, s. 25. -/
def interpretationGuidedBy (codeValues sectionFiveAims : Prop) : Prop :=
  codeValues ∧ sectionFiveAims

/-- E-15.1.0.1, s. 26. -/
def sanctionDecisionFactors (seriousness circumstances : Prop) : Prop :=
  seriousness ∧ circumstances

end QuebecLaw.MunicipalEthics.Provisions001To036
