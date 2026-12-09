namespace QuebecLaw.FrenchLanguage

def section116CommitteeMayBeEstablished (departmentOrAgencyOfCivilAdministration : Bool) : Bool :=
  departmentOrAgencyOfCivilAdministration

def section116CommitteeDutiesComply
    (identifiedDeficienciesAndProblematicTerms submittedPreferredTermsToOfficializationCommittee :
      Bool) : Bool :=
  identifiedDeficienciesAndProblematicTerms && submittedPreferredTermsToOfficializationCommittee

def section116OfficializationCommitteeMaySubmitToOffice (preferredTermsSubmitted : Bool) : Bool :=
  preferredTermsSubmitted

def section116OfficeMayRequestCommittee
    (departmentOrAgencyOfCivilAdministration committeeEstablished proposedByOfficializationCommittee :
      Bool) : Bool :=
  departmentOrAgencyOfCivilAdministration && !committeeEstablished &&
    proposedByOfficializationCommittee

def section116_1OfficeMayRecommendOrStandardize (proposedByOfficializationCommittee : Bool) : Bool :=
  proposedByOfficializationCommittee

def section116_1StandardizedTermDisseminationComplies
    (standardized disseminated publishedInGazette : Bool) : Bool :=
  !standardized || (disseminated && publishedInGazette)

inductive TerminologyUse where
  | administrationTextDocumentSignOrPoster
  | administrationContract
  | teachingManualOrEducationalOrResearchWork
      (publishedInFrenchInQuebec approvedByEducationMinister : Bool)
  | other

def section118TermUseObligatory (standardizedByOffice publishedInGazette : Bool)
    (use : TerminologyUse) : Bool :=
  standardizedByOffice && publishedInGazette &&
    match use with
    | .administrationTextDocumentSignOrPoster | .administrationContract => true
    | .teachingManualOrEducationalOrResearchWork inFrenchInQuebec approved =>
        inFrenchInQuebec && approved
    | .other => false

inductive ToponymyCommissionAdministration where
  | officeQuebecoisDeLaLangueFrancaise
  deriving DecidableEq

def section122AdministrativeHome : ToponymyCommissionAdministration :=
  .officeQuebecoisDeLaLangueFrancaise

def section123CompositionComplies
    (members termYears : Nat) (includesChair appointedByGovernment : Bool) : Bool :=
  decide (members = 7 ∧ termYears ≤ 5) && includesChair && appointedByGovernment

def section123MemberEmploymentTermsComply
    (governmentFixedRemuneration benefits otherConditions : Bool) : Bool :=
  governmentFixedRemuneration && benefits && otherConditions

def section123_1ExpiredMemberRemainsInOffice (reappointedOrReplaced : Bool) : Bool :=
  !reappointedOrReplaced

def section123_2HasQuorum (members participants : Nat) : Bool :=
  decide (participants ≤ members ∧ members < 2 * participants)

def section123_2ChairCastingVoteAvailable (tied : Bool) : Bool :=
  tied

def section123_2MeetingPresidencyComplies (presidedByChair : Bool) : Bool :=
  presidedByChair

def section123_3MeetingLocationPermitted (inQuebec : Bool) : Bool :=
  inQuebec

def section123_3TechnicalParticipationPermitted (mutualOralCommunicationPossible : Bool) : Bool :=
  mutualOralCommunicationPossible

inductive ToponymyPower where
  | proposeSelectionAndSpellingRules
  | decideUnnamedPlace
  | approveNameChange
  | regulateSelectionSpellingAndApproval
  deriving DecidableEq

def section124CommissionHasPower (power : ToponymyPower) : Bool :=
  decide (power ≠ .regulateSelectionSpellingAndApproval)

def section124GovernmentHasRegulatoryPower (power : ToponymyPower) : Bool :=
  decide (power = .regulateSelectionSpellingAndApproval)

inductive ToponymyDuty where
  | proposeSpellingStandardsAndRules
  | catalogueAndPreserveNames
  | establishAndStandardizeTerminologyWithOffice
  | officializeNames
  | publicizeOfficialNomenclature
  | adviseOnGovernmentReferral (referred : Bool)

def section125DutyApplies : ToponymyDuty → Bool
  | .adviseOnGovernmentReferral referred => referred
  | _ => true

def section126AdvisoryPowerApplies (toponymyMatter governmentOrAdministrativeAgency : Bool) : Bool :=
  toponymyMatter && governmentOrAdministrativeAgency

inductive TerritoryForPlaceNaming where
  | unorganized
  | localMunicipal (concurrentAgencyConsent : Bool)
  | other

def section126NamingOrRenamingPermitted : TerritoryForPlaceNaming → Bool
  | .unorganized => true
  | .localMunicipal consent => consent
  | .other => false

def section126_1NoticeWithoutDelayRequired (nameAssignedByCivilAdministrationAgency : Bool) : Bool :=
  nameAssignedByCivilAdministrationAgency

def section127AnnualPublicationComplies
    (allNamesApprovedThatYearPublishedInGazette : Bool) (gazettePublications : Nat) : Bool :=
  allNamesApprovedThatYearPublishedInGazette && decide (0 < gazettePublications)

inductive OfficialPlaceNameUse where
  | administrationOrSemipublicTextOrDocument
  | trafficSign
  | publicSignOrPoster
  | teachingManualOrEducationalOrResearchWork (publishedInQuebec approvedByEducationMinister : Bool)
  | other

def section128PlaceNameUseObligatory (chosenOrApprovedByCommission publishedInGazette : Bool)
    (use : OfficialPlaceNameUse) : Bool :=
  chosenOrApprovedByCommission && publishedInGazette &&
    match use with
    | .administrationOrSemipublicTextOrDocument | .trafficSign | .publicSignOrPoster => true
    | .teachingManualOrEducationalOrResearchWork inQuebec approved => inQuebec && approved
    | .other => false

def section128_1ComplaintProcedureRequired (administrativeAgencySubjectToStateLanguagePolicy : Bool) :
    Bool :=
  administrativeAgencySubjectToStateLanguagePolicy

inductive ComplaintReportRecipient where
  | minister
  | frenchLanguageCommissioner
  deriving DecidableEq

def section128_2AnnualComplaintReportRecipient
    (procedureRequired parliamentaryInstitution : Bool) : Option ComplaintReportRecipient :=
  if !procedureRequired then none
  else if parliamentaryInstitution then some .frenchLanguageCommissioner
  else some .minister

def section128_2AnnualComplaintReportContentsComply (countReceived countProcessed : Bool) : Bool :=
  countReceived && countProcessed

/-- The protected period follows notice with the content prescribed by J-3 s. 5. -/
structure LanguageComplianceNotice where
  writtenAndNotified : Bool
  prescribedContent : Bool
  daysToSubmitObservations : Nat

def LanguageComplianceNotice.complies (notice : LanguageComplianceNotice) : Bool :=
  notice.writtenAndNotified && notice.prescribedContent &&
    decide (15 ≤ notice.daysToSubmitObservations)

def section128_3MinisterMayOrderRemedialMeasures
    (coveredPublicBody ministerConsidersObligationUnmet : Bool)
    (notice : LanguageComplianceNotice) : Bool :=
  coveredPublicBody && ministerConsidersObligationUnmet && notice.complies

def section128_4AssistanceAndPeriodicReportsRequired (ministerOrderedMeasures : Bool) : Bool :=
  ministerOrderedMeasures

def section128_5AssistanceMustEnd
    (assistanceInProgress ministerConsidersBodyAgainMeetsObligations : Bool) : Bool :=
  assistanceInProgress && ministerConsidersBodyAgainMeetsObligations

inductive LanguageAnalysisTrigger where
  | startOfHealthSocialServicesOrSchoolBodyActivities
  | withdrawalOfCivilAdministrationAgencysSection29_1Recognition
  deriving DecidableEq

def section128_6DeadlineDays (_trigger : LanguageAnalysisTrigger) : Nat :=
  180

def section128_6AnalysisComplies (trigger : LanguageAnalysisTrigger) (daysAfterTrigger : Nat)
    (sentToOffice analyzesFrenchUseCompliance analyzesCapacityForOtherObligations : Bool) : Bool :=
  decide (daysAfterTrigger ≤ section128_6DeadlineDays trigger) && sentToOffice &&
    analyzesFrenchUseCompliance && analyzesCapacityForOtherObligations

def section128_7OfficeMayAnalyze (bodyCoveredBySection128_6 officeConsidersRefusingOrNeglecting : Bool)
    (notice : LanguageComplianceNotice) : Bool :=
  bodyCoveredBySection128_6 && officeConsidersRefusingOrNeglecting && notice.complies

def section128_7InspectionOrInvestigationPermitted
    (authorizedOfficeAnalysis necessaryForAnalysis : Bool) : Bool :=
  authorizedOfficeAnalysis && necessaryForAnalysis

inductive LanguageAnalysisOutcome where
  | issueCertificate
  | reportOpinionToMinister
  | orderProgramAndSendDecisionWithoutDelayToBody
  | waitForCompliantNotice
  deriving DecidableEq

def section128_8OfficeOutcome (formerlyRecognizedMunicipalBody officeConsidersBodyCompliant : Bool)
    (notice : LanguageComplianceNotice) : LanguageAnalysisOutcome :=
  if formerlyRecognizedMunicipalBody then .reportOpinionToMinister
  else if officeConsidersBodyCompliant then .issueCertificate
  else if notice.complies then .orderProgramAndSendDecisionWithoutDelayToBody
  else .waitForCompliantNotice

inductive MunicipalLanguageAnalysisOutcome where
  | notifyOfficeAndBodyOfCompliance
  | orderProgramAndSendDecisionWithoutDelayToOfficeAndBody
  | waitForCompliantNotice
  deriving DecidableEq

def section128_8MinisterOutcome (ministerConsidersBodyCompliant : Bool)
    (notice : LanguageComplianceNotice) : MunicipalLanguageAnalysisOutcome :=
  if ministerConsidersBodyCompliant then .notifyOfficeAndBodyOfCompliance
  else if notice.complies then .orderProgramAndSendDecisionWithoutDelayToOfficeAndBody
  else .waitForCompliantNotice

end QuebecLaw.FrenchLanguage
