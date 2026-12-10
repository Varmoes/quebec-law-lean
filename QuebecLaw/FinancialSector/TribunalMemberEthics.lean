namespace QuebecLaw.FinancialSector.TribunalMemberEthics

/-- Section 1. Public trust in integrity and impartiality is pursued through high conduct standards. -/
def statutoryPurpose (promotesPublicTrustInIntegrityAndImpartiality
    favoursHighStandardsForGovernmentAppointedMembers : Prop) : Prop :=
  promotesPublicTrustInIntegrityAndImpartiality ∧ favoursHighStandardsForGovernmentAppointedMembers

/-- Section 2. Adjudication follows the applicable law. -/
def adjudicationCompliant (rendersJusticeUnderApplicableLaw : Prop) : Prop :=
  rendersJusticeUnderApplicableLaw

/-- Section 3. Honour, dignity and integrity with regard to accessibility and promptness. -/
def performanceCompliant (honour dignity integrity considersAccessibilityAndPromptness : Prop) :
    Prop :=
  honour ∧ dignity ∧ integrity ∧ considersAccessibilityAndPromptness

/-- Section 4. Duties must be performed without discrimination. -/
def nonDiscriminationDutyMet (performedWithoutDiscrimination : Prop) : Prop :=
  performedWithoutDiscrimination

/-- Section 5. Objectivity and impartiality must be manifest. -/
def manifestObjectivityAndImpartiality (overtObjectivity overtImpartiality : Prop) : Prop :=
  overtObjectivity ∧ overtImpartiality

/-- Section 6. Courtesy and respect are compatible with authority to conduct the hearing. -/
def hearingConductCompliant (respectful courteous exercisesNecessaryHearingAuthority : Prop) :
    Prop :=
  respectful ∧ courteous ∧ exercisesNecessaryHearingAuthority

/-- Section 7. Protect institutional integrity and defend independence in the interest of justice. -/
def institutionalDutyMet (upholdsTribunalIntegrity defendsIndependenceInInterestOfJustice :
    Prop) : Prop :=
  upholdsTribunalIntegrity ∧ defendsIndependenceInInterestOfJustice

/-- Section 8. Availability and conscientious, careful, diligent performance. -/
def availabilityAndCareDutyMet (available conscientious careful diligent : Prop) : Prop :=
  available ∧ conscientious ∧ careful ∧ diligent

/-- Section 9. Take required measures to maintain and improve professional capability. -/
def competenceDutyMet (maintainsAndImprovesRequiredKnowledgeAndSkills : Prop) : Prop :=
  maintainsAndImprovesRequiredKnowledgeAndSkills

/-- Section 10. Discretion over office information and confidentiality. -/
def discretionDutyMet (discreetAboutMattersLearnedInOffice
    refrainsFromReleasingConfidentialInformation : Prop) : Prop :=
  discreetAboutMattersLearnedInOffice ∧ refrainsFromReleasingConfidentialInformation

/-- Section 11. Preserve deliberative secrecy. -/
def deliberativeSecrecyDutyMet (respectsDeliberativeSecrecy : Prop) : Prop :=
  respectsDeliberativeSecrecy

/-- Section 12. Decide independently and without interference. -/
def independentPerformance (independent freeOfInterference : Prop) : Prop :=
  independent ∧ freeOfInterference

/-- Section 13. Reserve in public conduct. -/
def publicReserveDutyMet (actsWithReserveInPublic : Prop) : Prop := actsWithReserveInPublic

/-- Section 14. Notify the president of a known possible personal-interest conflict. -/
def conflictDisclosureDutyMet (knownSituationCouldCauseConflict disclosedToPresident : Prop) :
    Prop :=
  knownSituationCouldCauseConflict → disclosedToPresident

/-- Section 15. Political neutrality while performing duties. -/
def politicalNeutralityDutyMet (neutralInPerformanceOfDuties : Prop) : Prop :=
  neutralInPerformanceOfDuties

/-- Section 16. Terms for unpaid functions with a professional order or nonprofit. -/
def outsideUnpaidRolePermitted (unpaid professionalOrderOrNonprofit presidentInformedOfIntention
    effectivePerformancePreserved impartialityAndIndependencePreserved : Prop) : Prop :=
  unpaid ∧ professionalOrderOrNonprofit ∧ presidentInformedOfIntention ∧
    effectivePerformancePreserved ∧ impartialityAndIndependencePreserved

/-- Section 17. Activities and situations that threaten office standards or discredit the Tribunal. -/
def incompatibleSituation (couldUndermineOfficeHonourDignityIntegrityOrIndependence
    couldDiscreditTribunal : Prop) : Prop :=
  couldUndermineOfficeHonourDignityIntegrityOrIndependence ∨ couldDiscreditTribunal

inductive GazetteEdition where
  | french
  | english

/-- Section 18(1). The donation exception does not permit invoking Tribunal status. -/
def donationActivityIncompatible (solicitsOrCollects qualifyingCommunitySchoolReligiousOrFamily
    invokesTribunalStatusInSuchActivity : Prop) : Prop :=
  (solicitsOrCollects ∧ ¬ qualifyingCommunitySchoolReligiousOrFamily) ∨
    invokesTribunalStatusInSuchActivity

/-- Section 18(2). Participation in bodies likely to appear before the Tribunal. -/
def organizationParticipationIncompatible (participates likelyInvolvedInTribunalMatter : Prop) :
    Prop :=
  participates ∧ likelyInvolvedInTribunalMatter

/-- Section 18(3). The advice exception refers to integrity in FR and independence in EN. -/
def adviceExceptionApplies (edition : GazetteEdition) (adviceNotLikelyToCompromiseImpartiality
    adviceNotLikelyToCompromiseIntegrity adviceNotLikelyToCompromiseIndependence : Prop) : Prop :=
  adviceNotLikelyToCompromiseImpartiality ∧
    match edition with
    | .french => adviceNotLikelyToCompromiseIntegrity
    | .english => adviceNotLikelyToCompromiseIndependence

def organizationDealingIncompatible (givesAdviceOrDealsWithinTribunalJurisdiction isAdvice
    gazetteAdviceExceptionMet : Prop) : Prop :=
  givesAdviceOrDealsWithinTribunalJurisdiction ∧ ¬ (isAdvice ∧ gazetteAdviceExceptionMet)

/-- Section 18(4). Participation in jurisdiction-related causes and pressure groups. -/
def causeOrLobbyActivityIncompatible (participatesInCauseOrLobby relatesToTribunalJurisdiction :
    Prop) : Prop :=
  participatesInCauseOrLobby ∧ relatesToTribunalJurisdiction

/-- Section 19. Part-time members have professional and representation restrictions. -/
def partTimeMemberActivityBar (partTime incompatibleProfessionalActivity
    recurringRecusalGround representsPartyBeforeTribunalOrReviewableBody : Prop) : Prop :=
  partTime ∧ (incompatibleProfessionalActivity ∨ recurringRecusalGround ∨
    representsPartyBeforeTribunalOrReviewableBody)

/-- Section 20. Partisan activity is barred at all four enumerated levels. -/
def partisanActivityBar (partisanActivityOrParticipation federalProvincialMunicipalOrSchool : Prop) :
    Prop :=
  partisanActivityOrParticipation ∧ federalProvincialMunicipalOrSchool

/-- Section 21. Fifteenth day following publication on November 30, 2022. -/
def commencementDate : Nat := 20221215

/-- Valid date in Gregorian YYYYMMDD form; later status requires independent verification. -/
def enactedVersionApplies (eventDate : Nat) (applicableVersionVerified : Prop) : Prop :=
  commencementDate ≤ eventDate ∧ applicableVersionVerified

end QuebecLaw.FinancialSector.TribunalMemberEthics
