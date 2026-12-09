/-! Partial Professional Code sections 108.11 through 118.3. -/
namespace QuebecLaw.ProfessionalCode.ProfessionalInspectionAndDisciplinaryCouncils

/-- Section 109. A larger regulatory quorum overrides the statutory minimum. -/
def inspectionCommitteeQuorumMet (present : Nat) (regulatedThreshold : Option Nat)
    (chairPresent : Prop) : Prop :=
  max 3 (regulatedThreshold.getD 3) ≤ present ∧ chairPresent

def inspectionDivisionCompliant (membersSufficient : Prop) (divisionSize : Nat)
    (chairOrDesignatedDivisionChairIncluded : Prop) : Prop :=
  membersSufficient ∧ divisionSize = 3 ∧ chairOrDesignatedDivisionChairIncluded

/-- Section 111. The oath does not bar useful intra-order sharing for public protection. -/
def intraOrderSharingWithinOathException (withinOrder useful publicProtectionPurpose :
    Prop) : Prop :=
  withinOrder ∧ useful ∧ publicProtectionPurpose

/-- Section 112. Assistants are appointed by the committee. Inspectors must be members. -/
def inspectionAssistantAppointmentCompliant (committeeAppointed isInspector memberOfOrder
    regulationCompliedWithIfApplicable : Prop) : Prop :=
  committeeAppointed ∧ (isInspector → memberOfOrder) ∧ regulationCompliedWithIfApplicable

def inspectionReportToBoardRequired (requestedReportSupportingRecommendationForBoardDecision
    followsSpecificBoardInspectionRequest otherReportRequiredByBoard : Prop) : Prop :=
  requestedReportSupportingRecommendationForBoardDecision ∨
    followsSpecificBoardInspectionRequest ∨ otherReportRequiredByBoard

def syndicReferralRequired (reasonableGroundsForSection116Offence : Prop) : Prop :=
  reasonableGroundsForSection116Offence

def disclosureToSyndicAllowed (committeeConsidersRelevant protectsPublic : Prop) : Prop :=
  committeeConsidersRelevant ∧ protectsPublic

/-- Section 115.5. Committee members are unpaid by default and entitled to
reimbursement under government conditions. -/
def selectionCommitteeExpensesCompliant (remunerated governmentAllowsRemuneration
    reimbursementUnderGovernmentConditions : Prop) : Prop :=
  (remunerated → governmentAllowsRemuneration) ∧ reimbursementUnderGovernmentConditions

/-- Section 115.11. The two listed Council members and the third member
meet distinct statutory eligibility requirements. -/
def chairInquiryCommitteeCompliant (twoCouncilMembersFromListedCategories
    oneOfTwoNeitherLegalPractitionerNorSpecifiedBodyMember thirdIsSection167Paragraph82Member
    thirdFromConsultedSeniorChairList : Prop) : Prop :=
  twoCouncilMembersFromListedCategories ∧ oneOfTwoNeitherLegalPractitionerNorSpecifiedBodyMember ∧
    (thirdIsSection167Paragraph82Member ∨ thirdFromConsultedSeniorChairList)

/-- Section 116. Requests under section 122.0.1 go before the disciplinary council. -/
def disciplinaryCouncilSeizedByRequest (requestUnderSection12201 : Prop) : Prop :=
  requestUnderSection12201


/-- Section 108.11. Access to Information Commission oversees application of this division. -/
def accessCommissionOverseesDivision : Prop :=
  True

/-- Section 109. At least three board-appointed committee members including designated chair, with separate quorum and division rules. -/
def inspectionCommitteeCompliant
    (members : Nat) (boardAppointed chairDesignatedFromMembers : Prop) : Prop :=
  3 ≤ members ∧ boardAppointed ∧ chairDesignatedFromMembers

/-- Section 110. Replacement allowed for absent or unable member. -/
def inspectionCommitteeReplacementAllowed
    (memberAbsentOrUnable replacementProperlyAppointed : Prop) : Prop :=
  memberAbsentOrUnable ∧ replacementProperlyAppointed

/-- Section 111. Covered people swear Schedule II oath, with separate public-protection internal sharing rule. -/
def professionalInspectionOathCompliant
    (coveredRole tookScheduleIIOath : Prop) : Prop :=
  coveredRole → tookScheduleIIOath

/-- Section 112. Competence inspection required on request and permitted on initiative. Additional predicates cover reports, inspector eligibility and syndic disclosure. -/
def competenceInspectionRequired
    (requestedByBoard : Prop) : Prop :=
  requestedByBoard

/-- Section 113. Reasoned training or prescribed obligation recommendation, with possible practice restriction or suspension pending compliance. -/
def remedialRecommendationAllowed
    (reasonGiven stageOrCourseOrRequirementAuthorizedByRegulation restrictionOrSuspensionRecommended limitedUntilConditionsMet : Prop) : Prop :=
  reasonGiven ∧ stageOrCourseOrRequirementAuthorizedByRegulation ∧ (restrictionOrSuspensionRecommended → limitedUntilConditionsMet)

/-- Section 114. Prohibits obstruction, misleading, refusal and professional interference with third-party disclosure. -/
def inspectionObstructionProhibited
    (coveredRecipientInFunction obstructs misleadsByConcealmentOrFalseStatement refusesRelevantInformationOrCopies professionalInducesNoncooperation refusesRequiredThirdPartyDisclosureAuthorization : Prop) : Prop :=
  coveredRecipientInFunction ∧ (obstructs ∨ misleadsByConcealmentOrFalseStatement ∨ refusesRelevantInformationOrCopies ∨ professionalInducesNoncooperation ∨ refusesRequiredThirdPartyDisclosureAuthorization)

/-- Section 115. Committee reports activities annually to its board. -/
def inspectionAnnualReportCompliant
    (committeeSentAnnualActivityReportToBoard : Prop) : Prop :=
  committeeSentAnnualActivityReportToBoard

/-- Section 115.1. Bureau within Office, maximum twenty chairs including senior chair and deputy. -/
def bureauCompositionCompliant
    (chairCount : Nat) (seniorAndDeputyIncluded : Prop) : Prop :=
  2 ≤ chairCount ∧ chairCount ≤ 20 ∧ seniorAndDeputyIncluded

/-- Section 115.2. Government-appointed full-time chair for fixed term no more than five years, selection waiver on renewal. -/
def chairAppointmentCompliant
    (termYears : Nat) (governmentAppointed fixedTerm fullTime renewableAppointment qualifiedBySelection : Prop) : Prop :=
  termYears ≤ 5 ∧ governmentAppointed ∧ fixedTerm ∧ fullTime ∧ (renewableAppointment ∨ qualifiedBySelection)

/-- Section 115.3. Advocate or notary with ten years and relevant legal experience. -/
def chairEligible
    (yearCount : Nat) (advocateOrNotary relevantLegalExperience : Prop) : Prop :=
  10 ≤ yearCount ∧ advocateOrNotary ∧ relevantLegalExperience

/-- Section 115.4. Government designates senior and deputy from among chairs. -/
def seniorDesignationsCompliant
    (designatedByGovernment bothFromChairs : Prop) : Prop :=
  designatedByGovernment ∧ bothFromChairs

/-- Section 115.5. Required selection procedure content, with separate pay and expense rule. -/
def chairSelectionProcedureCompliant
    (applicationProcedure committeeAssessmentAndAdvice selectionCriteria : Prop) : Prop :=
  applicationProcedure ∧ committeeAssessmentAndAdvice ∧ selectionCriteria

/-- Section 115.6. Government sets the chairs’ compensation, benefits and other employment terms. -/
def chairEmploymentTermsCompliant
    (governmentSetPayBenefitsAndOtherTerms : Prop) : Prop :=
  governmentSetPayBenefitsAndOtherTerms

/-- Section 115.7. Senior chair management and seven statutory functions. -/
def seniorChairManagementCompliant
    (managesBureau promotesCoherence promptProcess consultsOrders assignsWork overseesEthics promotesTraining evaluatesChairs : Prop) : Prop :=
  managesBureau ∧ promotesCoherence ∧ promptProcess ∧ consultsOrders ∧ assignsWork ∧ overseesEthics ∧ promotesTraining ∧ evaluatesChairs

/-- Section 115.8. Annual plan and prior results with ministerial information and eight items of monthly metrics for each council. -/
def annualBureauPlanCompliant
    (annualPlanToMinister managementObjectives priorResults ministerRequestedInfo monthlyMetricsByCouncil : Prop) : Prop :=
  annualPlanToMinister ∧ managementObjectives ∧ priorResults ∧ ministerRequestedInfo ∧ monthlyMetricsByCouncil

/-- Section 115.9. May recommend procedural improvements to minister. -/
def seniorChairMayRecommend
    (aimsToImproveComplaintOrDecisionProcess : Prop) : Prop :=
  aimsToImproveComplaintOrDecisionProcess

/-- Section 115.10. Deputy acts in absence or incapacity. -/
def deputyMustAct
    (seniorAbsentOrUnable : Prop) : Prop :=
  seniorAbsentOrUnable

/-- Section 115.11. Government may dismiss, suspend or reprimand on Council recommendation after ethics inquiry. -/
def chairEthicsSanctionAllowed
    (administrativeJusticeCouncilRecommends ethicsInquiry compliantWrittenComplaint : Prop) : Prop :=
  administrativeJusticeCouncilRecommends ∧ ethicsInquiry ∧ compliantWrittenComplaint

/-- Section 115.12. Government may remove on permanent incapacity findings after requested inquiry. -/
def chairPermanentDisabilityRemovalAllowed
    (governmentConsidersUnableToFulfilDuties councilFoundPermanentDisability inquiryRequestedByMinisterOrSeniorChair : Prop) : Prop :=
  governmentConsidersUnableToFulfilDuties ∧ councilFoundPermanentDisability ∧ inquiryRequestedByMinisterOrSeniorChair

/-- Section 115.13. Removal from senior or deputy administrative office after minister-requested inquiry into breach pertaining only to that charge. -/
def administrativeOfficeRemovalAllowed
    (seniorOrDeputy councilRecommends ministerRequestedInquiry concernsOnlyAdministrativeOffice : Prop) : Prop :=
  seniorOrDeputy ∧ councilRecommends ∧ ministerRequestedInquiry ∧ concernsOnlyAdministrativeOffice

/-- Section 116. Disciplinary complaints against current or former members, with statutory function and immunity exclusions. -/
def disciplinaryComplaintAdmissible
    (coveredOffence committedWhileMember actsInStatutoryFunction protectedBySyndicImmunity : Prop) : Prop :=
  coveredOffence ∧ committedWhileMember ∧ ¬ actsInStatutoryFunction ∧ ¬ protectedBySyndicImmunity

/-- Section 117. Board-appointed non-chairs serve at least three years and are offered prescribed training. -/
def nonChairCouncilAppointmentCompliant
    (termYears : Nat) (boardAppointedFromOrderMembers roleTrainingOffered coveredEthicsTraining : Prop) : Prop :=
  3 ≤ termYears ∧ boardAppointedFromOrderMembers ∧ roleTrainingOffered ∧ coveredEthicsTraining

/-- Section 117.1. Government sets board-appointed members’ travel and lodging expenses, payable by Order. -/
def councilMemberExpensesCompliant
    (governmentFixedTravelAndLodging orderPays : Prop) : Prop :=
  governmentFixedTravelAndLodging ∧ orderPays

/-- Section 117.2. Government ethics regulation after required consultations. -/
def councilEthicsCodeAdoptionCompliant
    (governmentRegulation consultedBureau consultedInterprofessionalCouncil : Prop) : Prop :=
  governmentRegulation ∧ consultedBureau ∧ consultedInterprofessionalCouncil

/-- Section 117.3. Required conduct and duty rules and permitted matters including conflicts, disclosure and special non-chair rules. -/
def councilEthicsCodeContentCompliant
    (prescribesConductAndDuties identifiesDerogatoryConduct : Prop) : Prop :=
  prescribesConductAndDuties ∧ identifiesDerogatoryConduct

/-- Section 118.2. Term-expired member holds over until valid reappointment or replacement. -/
def councilMemberHoldoverApplies
    (termExpired reappointedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplaced

/-- Section 118.3. Two remaining members, including chair, may continue and decide guilt and sanction when third unable. -/
def remainingPanelMayProceed
    (memberUnableToContinue twoRemaining includesChair : Prop) : Prop :=
  memberUnableToContinue ∧ twoRemaining ∧ includesChair

end QuebecLaw.ProfessionalCode.ProfessionalInspectionAndDisciplinaryCouncils
