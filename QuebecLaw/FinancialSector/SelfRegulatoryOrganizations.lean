namespace QuebecLaw.FinancialSector.SelfRegulatoryOrganizations

/-- Section 58.11. Supplies required by the Council lie within the Authority's duty. -/
def councilSupportRequired (servicesOrEquipmentNeededForCouncilFunctions : Prop) : Prop :=
  servicesOrEquipmentNeededForCouncilFunctions

def councilReportingCompliant (byJune30 coversPreviousFiscalYear appendedToManagementReport :
    Prop) : Prop :=
  byJune30 ∧ coversPreviousFiscalYear ∧ appendedToManagementReport

def eligibleForRecognition (objectivesRelatedToMission scheduleOneSupervision
    authorityConditionsMet : Prop) : Prop :=
  objectivesRelatedToMission ∧ scheduleOneSupervision ∧ authorityConditionsMet

def supervisionPermitted (classedAsSection60Activity recognized authorityConditionsMet :
    Prop) : Prop :=
  classedAsSection60Activity → recognized ∧ authorityConditionsMet

inductive AuthorityPower where
  | regulation | policyStatement | guideline | other

/-- Section 61 preserves legislative limits and the section 7 nondelegation rule. -/
def delegationPermitted (power : AuthorityPower) (providedBySectionSevenAct : Bool)
    (recognized applicableLawAndConditionsMet governmentApproved
      derivativesException securitiesSecondParagraphException : Prop) : Prop :=
  recognized ∧ applicableLawAndConditionsMet ∧
    (governmentApproved ∨ derivativesException ∨ securitiesSecondParagraphException) ∧
    (match power with
     | .regulation | .policyStatement | .guideline => providedBySectionSevenAct = false
     | .other => True)

def subdelegationPermitted (recognized priorAuthorityAuthorization formedCommitteeOrStaff :
    Prop) : Prop :=
  recognized ∧ priorAuthorityAuthorization ∧ formedCommitteeOrStaff

def investigativeRequestPermitted (recognized qualifyingInvestigation
    relatedDocumentOrInformation consideredUseful : Prop) : Prop :=
  recognized ∧ qualifyingInvestigation ∧ relatedDocumentOrInformation ∧ consideredUseful

def witnessSummonsPermitted (recognized disciplinaryHearing usefulToOrganizationOrOtherParty
    personalKnowledgeOrRelatedDocuments : Prop) : Prop :=
  recognized ∧ disciplinaryHearing ∧ usefulToOrganizationOrOtherParty ∧
    personalKnowledgeOrRelatedDocuments

def oathRequired (designatedDisciplinaryAdjudicator assistingStaff : Prop) : Prop :=
  designatedDisciplinaryAdjudicator ∨ assistingStaff

def complianceApplicationPermitted (recognized unrespondedQualifyingRequest
    nonattendanceAfterQualifyingSummons : Prop) : Prop :=
  recognized ∧ (unrespondedQualifyingRequest ∨ nonattendanceAfterQualifyingSummons)

def protectedFromProceedings (coveredActor goodFaith coveredFunction : Prop) : Prop :=
  coveredActor ∧ goodFaith ∧ coveredFunction

def reviewOrInjunctionBar (coveredActor coveredFunction jurisdictionQuestion : Prop) : Prop :=
  coveredActor ∧ coveredFunction ∧ ¬ jurisdictionQuestion

def summaryAnnulmentPermitted (courtOfAppealJudge application violatesReviewOrInjunctionBar :
    Prop) : Prop :=
  courtOfAppealJudge ∧ application ∧ violatesReviewOrInjunctionBar

def renunciationPermitted (recognized priorAuthorization protectionConditionsMet :
    Prop) : Prop :=
  recognized ∧ priorAuthorization ∧ protectionConditionsMet

def filingCompliant (requiredDocuments requiredInformation : Prop) : Prop :=
  requiredDocuments ∧ requiredInformation

def publicationAndInvitationRequired (recognitionModification noSignificantActivityChange :
    Prop) : Prop :=
  ¬ (recognitionModification ∧ noSignificantActivityChange)

def recognitionPublicInterest (effectiveQuebecSupervision sectorDevelopmentAndSoundOperation
    publicProtection : Prop) : Prop :=
  effectiveQuebecSupervision ∧ sectorDevelopmentAndSoundOperation ∧ publicProtection

structure RecognitionFindings where
  objectiveFairEfficientCapacity : Prop
  constitutingDocumentsAndRulesComply69And70 : Prop
  memberAndSubscriberTermsEnsure70_1And71 : Prop

def recognitionFindingsEstablished (findings : RecognitionFindings) : Prop :=
  findings.objectiveFairEfficientCapacity ∧ findings.constitutingDocumentsAndRulesComply69And70 ∧
    findings.memberAndSubscriberTermsEnsure70_1And71

def quebecDecisionStructureCompliant (documentsEnableMainlyQuebecResidentDecisionMakers :
    Prop) : Prop :=
  documentsEnableMainlyQuebecResidentDecisionMakers

def disciplinaryRuleStructureCompliant (section60Entity sanctionsAvailableForRuleOrLawBreach :
    Prop) : Prop :=
  section60Entity → sanctionsAvailableForRuleOrLawBreach

def admissionAndOperationsCompliant (openMembershipForQualifiedPersons equalServiceAccess
    capableOfAvoidingAndManagingConflicts : Prop) : Prop :=
  openMembershipForQualifiedPersons ∧ equalServiceAccess ∧ capableOfAvoidingAndManagingConflicts

def competitionRestrictionPermitted (authorized conditionsMet : Prop) : Prop :=
  authorized ∧ conditionsMet

def competitionAuthorizationPermitted (authorityFindsNecessaryForPublicProtection : Prop) :
    Prop :=
  authorityFindsNecessaryForPublicProtection

/-- Section 72, measured from publication of the draft in the Bulletin. The caller
classifies expiry to account for statutory time computation. -/
def draftMayBeSubmitted (bulletinPublication sectionTenNotice thirtyDayPeriodExpired :
    Prop) : Prop :=
  bulletinPublication ∧ sectionTenNotice ∧ thirtyDayPeriodExpired

def ruleAsRegulationInForceOn (consideredDate gazettePublication : Nat)
    (expressLaterDate : Option Nat) (governmentApproval : Prop) : Prop :=
  governmentApproval ∧ max gazettePublication (expressLaterDate.getD gazettePublication) ≤
    consideredDate

/-- Section 73 submission exception uses the French second-paragraph reference to
Securities Act section 170. The English refers to section 170 generally. -/
def exemptionMayBeGranted (protectionUnaffected authorityConditionsMet : Prop) : Prop :=
  protectionUnaffected ∧ authorityConditionsMet

def exemptionMustBeSubmitted (qualifyingDerivativesCase qualifyingSecuritiesCase : Prop) :
    Prop :=
  ¬ (qualifyingDerivativesCase ∨ qualifyingSecuritiesCase)

def amendmentNeedsApproval (amendsConstitutingDocumentBylawOrOperatingRule
    amendsOtherSection71AuthorizedPracticeOrProvision : Prop) : Prop :=
  amendsConstitutingDocumentBylawOrOperatingRule ∨
    amendsOtherSection71AuthorizedPracticeOrProvision

def amendmentDeemedApproved (elapsedDays : Nat) (agreedPeriod : Option Nat)
    (invitedMeritsObservations : Prop) : Prop :=
  agreedPeriod.getD 30 ≤ elapsedDays ∧ ¬ invitedMeritsObservations

def ruleSuspensionPermitted (recognized bylawOrOperatingRule : Prop) : Prop :=
  recognized ∧ bylawOrOperatingRule

def amendmentOrderPermitted (recognized authorityFindsAmendmentNecessaryForLegalCompliance :
    Prop) : Prop :=
  recognized ∧ authorityFindsAmendmentNecessaryForLegalCompliance

def inspectionPermitted (recognized verifiesLegalRecognitionDecisionComplianceOrUseOfPowers :
    Prop) : Prop :=
  recognized ∧ verifiesLegalRecognitionDecisionComplianceOrUseOfPowers

/-- Section 79 imports these inspection rules with necessary modifications. -/
def adaptedInspectionSection (sectionNumber : Nat) : Bool :=
  [9, 10, 11, 18, 19].contains sectionNumber

end QuebecLaw.FinancialSector.SelfRegulatoryOrganizations
