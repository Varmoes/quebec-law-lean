namespace QuebecLaw.LandUsePlanning.Provisions046To090

/-- Section 32. Plan alone creates no obligation on implementation dates or terms of public services or infrastructure. -/
def PublicInfrastructureScheduleNotMandatedByPlan
    (metropolitanOrRegionalPlan : Prop) : Prop :=
  metropolitanOrRegionalPlan

/-- Section 33. Conforming municipality-wide program, distribution and twenty-four-month deadline. -/
def MunicipalPlanningProgramAdoptionDutySatisfied
    (municipalityWithinRCM exemptMunicipality adoptedConformingWholeTerritoryProgram sentToAllContiguousMunicipalitiesAndRCM : Prop) (monthsAfterPlanCommencement : Nat) : Prop :=
  municipalityWithinRCM ∧ ¬ exemptMunicipality → adoptedConformingWholeTerritoryProgram ∧ sentToAllContiguousMunicipalitiesAndRCM ∧ monthsAfterPlanCommencement ≤ 24

/-- Section 34. Amendment duty or no-amendment resolution for existing program. -/
def MunicipalPlanningConformityUpdateSatisfied
    (existingMasterPlanOrProgram councilFindsAlreadyConforming adoptedAndSentNoAmendmentResolution amendedToConformWithinTwentyFourMonths : Prop) : Prop :=
  existingMasterPlanOrProgram → (councilFindsAlreadyConforming → adoptedAndSentNoAmendmentResolution) ∧ (¬ councilFindsAlreadyConforming → amendedToConformWithinTwentyFourMonths)

/-- Section 36. Examination and approval if consistent within forty-five days. -/
def RegionalConformityExaminationSatisfied
    (coveredSubmission examined conforms approved : Prop) (daysAfterSending : Nat) : Prop :=
  coveredSubmission → examined ∧ daysAfterSending ≤ 45 ∧ (conforms → approved)

/-- Section 37. Application route after unissued certificate, with fifteen days to get resolution to Commission. -/
def MunicipalityMaySeekCommissionAssessment
    (coveredSubmission certificateIssuedByFortyFiveDays : Prop) (daysSinceExpiry : Nat) : Prop :=
  coveredSubmission ∧ ¬ certificateIssuedByFortyFiveDays ∧ daysSinceExpiry ≤ 15

/-- Section 38. Forty-five days to give assessment confined to conformity. -/
def CommissionConformityAssessmentDutySatisfied
    (applicationNotified assessmentGiven basedSolelyOnConformity : Prop) (daysAfterNotification : Nat) : Prop :=
  applicationNotified → assessmentGiven ∧ basedSolelyOnConformity ∧ daysAfterNotification ≤ 45

/-- Section 39. Positive assessment triggers certificate duty within fifteen days. -/
def PositiveAssessmentCertificateDutySatisfied
    (positiveCommissionAssessment certificateIssued : Prop) (daysAfterAssessment : Nat) : Prop :=
  positiveCommissionAssessment → certificateIssued ∧ daysAfterAssessment ≤ 15

/-- Section 40. Regional council demands amendment with at least forty-five days on either statutory trigger. -/
def RegionalCouncilAmendmentDemandSatisfied
    (applicationWindowExpiredWithoutRequest negativeAssessment amendmentRequired : Prop) (daysAllowed : Nat) : Prop :=
  (applicationWindowExpiredWithoutRequest ∨ negativeAssessment) → amendmentRequired ∧ 45 ≤ daysAllowed

/-- Section 42. Regional council substitutes at municipality expense for missing submission. -/
def RegionalSubstitutionTriggered
    (coveredProgramOrBylaw timelySubmittedForApproval : Prop) : Prop :=
  coveredProgramOrBylaw ∧ ¬ timelySubmittedForApproval

/-- Section 44. Certificate date governs commencement, subject to statutory exception. -/
def CertificateBasedCommencementSatisfied
    (coveredInstrument noAmendmentBecauseConformityDeemed : Prop) (certificateDate effectiveDate : Nat) : Prop :=
  coveredInstrument ∧ ¬ noAmendmentBecauseConformityDeemed → certificateDate = effectiveDate

/-- Section 45. Conformity deemed upon certificate issuance. -/
def InstrumentDeemedConforming
    (coveredPlanningProgramOrBylaw certificateIssued : Prop) : Prop :=
  coveredPlanningProgramOrBylaw ∧ certificateIssued

/-- Section 46. Review of planned municipal works other than excluded classes. -/
def RegionalPublicWorksReviewAvailable
    (plannedWorks municipalityWithinRCM restorationRemedialOrRepair : Prop) : Prop :=
  plannedWorks ∧ municipalityWithinRCM ∧ ¬ restorationRemedialOrRepair

/-- Section 47. Responsible council amends under division procedure. -/
def RegionalOrMetropolitanPlanAmendmentAvailable
    (responsibleCouncil divisionProcedureFollowed : Prop) : Prop :=
  responsibleCouncil ∧ divisionProcedureFollowed

/-- Section 47.1. Subdivisions 3 and 4 control applicable procedure over generalized subdivisions. -/
def SpecialAmendmentProcedurePrevails
    (matterCoveredBySubdivision3Or4 : Prop) : Prop :=
  matterCoveredBySubdivision3Or4

/-- Section 47.3. Contiguous RCM qualifies except in negative ministerial opinion context. -/
def ContiguousRCMQualifiesAsPartner
    (applicableContiguity negativeMinisterialOpinionUnder53Point7 : Prop) : Prop :=
  applicableContiguity ∧ ¬ negativeMinisterialOpinionUnder53Point7

/-- Section 48. Draft by-law adoption initiates process. -/
def PlanAmendmentInitiated
    (responsibleCouncil adoptedDraftBylaw : Prop) : Prop :=
  responsibleCouncil ∧ adoptedDraftBylaw

/-- Section 49. Prompt ministerial notice and partner transmission of certified copies. -/
def DraftBylawNotificationSatisfied
    (draftBylawAdopted promptlyMinisterNotified certifiedCopiesSentToAllPartners : Prop) : Prop :=
  draftBylawAdopted → promptlyMinisterNotified ∧ certifiedCopiesSentToAllPartners

/-- Section 50. Council may request opinion during draft interval. -/
def MinisterialOpinionRequestAvailable
    (draftBylawAdopted finalBylawAdopted : Prop) : Prop :=
  draftBylawAdopted ∧ ¬ finalBylawAdopted

/-- Section 51. Forty-five-day opinion and reasons for objections. -/
def MinisterialPolicyOpinionDutySatisfied
    (requestResolutionReceived policyConsistencyOpinionGiven objectionsRaised reasonsProvided : Prop) (daysAfterReceipt : Nat) : Prop :=
  requestResolutionReceived → policyConsistencyOpinionGiven ∧ daysAfterReceipt ≤ 45 ∧ (objectionsRaised → reasonsProvided)

/-- Section 52. Default forty-five days or unanimous change with twenty-day floor. -/
def PartnerOpinionWindowSatisfied
    (unanimousChange : Bool) (setPeriod daysSinceSending : Nat) : Prop :=
  if unanimousChange then 20 ≤ setPeriod ∧ daysSinceSending ≤ setPeriod else daysSinceSending ≤ 45

/-- Section 53. Base meeting and additional meetings on qualifying requests. -/
def DraftPlanPublicMeetingDutySatisfied
    (atLeastOneInResponsibleTerritory qualifyingMunicipalityRequest localMeetingHeld qualifyingPartnerRequest partnerMeetingHeld : Prop) : Prop :=
  atLeastOneInResponsibleTerritory ∧ (qualifyingMunicipalityRequest → localMeetingHeld) ∧ (qualifyingPartnerRequest → partnerMeetingHeld)

/-- Section 53.1. Public meeting committee composition and chair. -/
def PublicMeetingCommitteeCompositionSatisfied
    (establishedByCouncil councilMembersDesignated chairedBySeniorOfficerOrDesignatedCommitteeMember : Prop) : Prop :=
  establishedByCouncil ∧ councilMembersDesignated ∧ chairedBySeniorOfficerOrDesignatedCommitteeMember

end QuebecLaw.LandUsePlanning.Provisions046To090
