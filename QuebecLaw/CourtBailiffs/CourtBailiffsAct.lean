namespace QuebecLaw.CourtBailiffs.CourtBailiffsAct

/-- s. 1. Default meaning of bailiff. -/
def bailiffMeansCourtBailiff (contextIndicatesDifferentMeaning : Prop) : Prop :=
  ¬ contextIndicatesDifferentMeaning

/-- s. 2. Class constituting the Order. -/
def constitutesOrderMembershipClass (qualifiedToPractiseInQuebec : Prop) : Prop :=
  qualifiedToPractiseInQuebec

/-- s. 3. Professional Code applicability subject to the Act. -/
def professionalCodeGoverns (subjectToDifferentBailiffsActRule : Prop) : Prop :=
  ¬ subjectToDifferentBailiffsActRule

/-- s. 4. Head office location. -/
def headOfficeLocationAllowed (withinMontreal otherQuebecLocationPrescribedByRegulation : Prop) : Prop :=
  withinMontreal ∨ otherQuebecLocationPrescribedByRegulation

/-- s. 5. Governance by board. -/
def governanceComplies (boardConstitutedUnderProfessionalCode : Prop) : Prop :=
  boardConstitutedUnderProfessionalCode

/-- s. 6. Research and development fund. -/
def researchFundAuthorized (boardRegulation authorizedFundingSources statutoryPurpose : Prop) : Prop :=
  boardRegulation ∧ authorizedFundingSources ∧ statutoryPurpose

/-- s. 7. Application of C-26 s. 95.2. -/
def fundRegulationProcedureApplies (regulationUnderSection6 : Prop) : Prop :=
  regulationUnderSection6

/-- s. 8. Professional activity scope. -/
def reservedActivity (servesCourtProceeding executesExecutoryJudgment otherDutyAssignedByLawOrCourt : Prop) : Prop :=
  servesCourtProceeding ∨ executesExecutoryJudgment ∨ otherDutyAssignedByLawOrCourt

/-- s. 9. Material ascertainments only. -/
def ascertainmentPermitted (purelyMaterial givesOpinionOnLegalOrFactualConsequences : Prop) : Prop :=
  purelyMaterial ∧ ¬ givesOpinionOnLegalOrFactualConsequences

/-- s. 10. Retention of former partner’s name. -/
def formerPartnerNameAllowed
    (ceasedPractice includedForAtLeastOneYearBeforeCessation
      retainedForNoMoreThanThreeYearsSinceCessation : Prop) : Prop :=
  ceasedPractice ∧ includedForAtLeastOneYearBeforeCessation ∧
    retainedForNoMoreThanThreeYearsSinceCessation

/-- s. 11. Permitted professional designation. -/
def professionalDesignationAllowed (usesCourtBailiffOrBailiff : Prop) : Prop :=
  usesCourtBailiffOrBailiff

/-- s. 12. Duty of impartiality and treatment of party information. -/
def impartialityMaintained (partialConductOtherThanInformingParty : Prop) : Prop :=
  ¬ partialConductOtherThanInformingParty

/-- s. 13. Tariff restriction on charges. -/
def chargesAllowed (section8Activity feesAndCostsFixedInGovernmentTariff : Prop) : Prop :=
  section8Activity → feesAndCostsFixedInGovernmentTariff

/-- s. 14. Exclusive practice and exceptions. -/
def reservedActivityAuthorized (section8Activity bailiff authorizedOtherPersonOrMode professionalCodeRegulationAllows : Prop) : Prop :=
  section8Activity → bailiff ∨ authorizedOtherPersonOrMode ∨ professionalCodeRegulationAllows

/-- s. 15. Order membership required for municipal court bailiff. -/
def municipalCourtBailiffEligible (memberOfOrder : Prop) : Prop :=
  memberOfOrder

/-- s. 16. Penalty cross-reference for each offence. -/
def penaltiesUnderProfessionalCodeApply (contravenedSection14 contravenedSection15 : Prop) : Prop :=
  contravenedSection14 ∨ contravenedSection15

/-- s. 24. Legacy permit and automatic roll entry. -/
def legacyPermitTransitionApplies (heldMinisterPermitOnOctober1_1995 issuedUnderFormerSection5Or6 : Prop) : Prop :=
  heldMinisterPermitOnOctober1_1995 ∧ issuedUnderFormerSection5Or6

/-- s. 25. Legacy trainee route. -/
def traineePermitTransitionApplies (heldMinisterTraineePermitOnOctober1_1995 meetsFormerSection4f meetsOrderRegulationUnderSection94i : Prop) : Prop :=
  heldMinisterTraineePermitOnOctober1_1995 ∧ (meetsFormerSection4f ∨ meetsOrderRegulationUnderSection94i)

/-- s. 26. Temporary use of old credentials. -/
def oldIdentificationRemainsUsable (orderMember ministerIssuedIdentifier orderReplacedIdentifier : Prop) : Prop :=
  orderMember ∧ ministerIssuedIdentifier ∧ ¬ orderReplacedIdentifier

/-- s. 27. Grandfathered diploma access. -/
def legacyDiplomaAccessApplies (collegeLegalTechnologyDiplomaFromSpecifiedMinister enrolledBeforeFirstDiplomaRegulationCommenced : Prop) : Prop :=
  collegeLegalTechnologyDiplomaFromSpecifiedMinister ∧ enrolledBeforeFirstDiplomaRegulationCommenced

/-- s. 28. Composition of first Bureau. -/
def firstBureauComplies (lastGeneralMeetingPresidentAndDirectors threeOfficeAppointees : Prop) : Prop :=
  lastGeneralMeetingPresidentAndDirectors ∧ threeOfficeAppointees

/-- s. 29. First Bureau regulation procedure. -/
def firstRegulationProcedureApplies (firstBureauRegulationUnderSection65 : Prop) : Prop :=
  firstBureauRegulationUnderSection65

/-- s. 30. No majority approval required for first assessment. -/
def firstAnnualAssessmentExceptionApplies (firstBureauResolutionFixesFirstAnnualAssessment : Prop) : Prop :=
  firstBureauResolutionFixesFirstAnnualAssessment

/-- s. 31. Transitional continuation of former rules. -/
def formerEthicsAndApplicationRulesContinue (amendedReplacedOrRepealedByBureauRegulation : Prop) : Prop :=
  ¬ amendedReplacedOrRepealedByBureauRegulation

/-- s. 32. Transitional continuation of former tariff. -/
def formerTariffContinues (amendedReplacedOrRepealedByGovernmentRegulation : Prop) : Prop :=
  ¬ amendedReplacedOrRepealedByGovernmentRegulation

/-- s. 33. Former committee retains complaint jurisdiction. -/
def legacyComplaintContinues (receivedByFormerCommitteeBeforeOctober1_1995 : Prop) : Prop :=
  receivedByFormerCommitteeBeforeOctober1_1995

/-- s. 34. Continuation of legacy appeals. -/
def legacyAppealContinues (broughtUnderFormerDivisionIIpoint2BeforeOctober1_1995 : Prop) : Prop :=
  broughtUnderFormerDivisionIIpoint2BeforeOctober1_1995

/-- s. 35. Continuation of legacy penal proceedings. -/
def legacyPenalProceedingContinues (formerActOffenceCommittedBeforeOctober1_1995 : Prop) : Prop :=
  formerActOffenceCommittedBeforeOctober1_1995

/-- s. 36. Succession and cancellation of letters patent. -/
def successionApplies (rightOrObligationOfFormerChamber : Prop) : Prop :=
  rightOrObligationOfFormerChamber

/-- Repeal Schedule. Repeal of source statute except section 38. -/
def consolidationRepealApplies (actChapter41Of1995AsInForceMarch1_1996 isSection38 chapterH41Commenced : Prop) : Prop :=
  actChapter41Of1995AsInForceMarch1_1996 ∧ ¬ isSection38 ∧ chapterH41Commenced


/-- Section 10. Practice naming routes, including a qualifying legacy partner name. -/
def practiceNameAllowed (usesOwnName usesCurrentPartnersInFirmName qualifyingLegacyFirmName : Prop) :
    Prop :=
  usesOwnName ∨ usesCurrentPartnersInFirmName ∨ qualifyingLegacyFirmName

/-- Section 24. A former section 6 permit preserves its district limitation. -/
def legacyPermitDistrictComplies (formerSection6Permit inDistrictOnMinisterPermit : Prop) : Prop :=
  formerSection6Permit → inDistrictOnMinisterPermit

end QuebecLaw.CourtBailiffs.CourtBailiffsAct
