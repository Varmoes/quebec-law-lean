namespace QuebecLaw.MunicipalAffairsMinistry.Provisions001To028


/-- Section 1. Statutory ministerial direction and archived housing transfer note. -/
def ministryDirectionUnderAct
    (officeSpecifiedInSectionOne appointedUnderExecutivePowerAct : Prop) : Prop :=
  officeSpecifiedInSectionOne ∧ appointedUnderExecutivePowerAct

/-- Section 2. Government appoints Deputy Minister under Public Service Act. -/
def deputyAppointmentCompliant
    (governmentAppointed publicServiceActCompliant : Prop) : Prop :=
  governmentAppointed ∧ publicServiceActCompliant

/-- Section 3. Deputy administers under Minister and performs assigned duties. -/
def deputyDutyWithinMandate
    (departmentAdministrationUnderMinister assignedByGovernmentOrMinister : Prop) : Prop :=
  departmentAdministrationUnderMinister ∨ assignedByGovernmentOrMinister

/-- Section 4. Ministerial authority in execution of deputy's duties. -/
def deputyExercisesMinisterialAuthority
    (deputyMinister actingInDischargeOfDuties : Prop) : Prop :=
  deputyMinister ∧ actingInDischargeOfDuties

/-- Section 5. Written delegation and designation of subdelegates. -/
def deputyDelegationCompliant
    (powerVestedUnderAct writing withinSpecifiedExtent publicServantOrPositionHolder : Prop) : Prop :=
  powerVestedUnderAct ∧ writing ∧ withinSpecifiedExtent ∧ publicServantOrPositionHolder

/-- Section 6. Minister sets departmental duties where law or Government has supplied none. -/
def ministerDeterminesStaffDuties
    (publicServantInDepartment dutiesSetByLawOrGovernment : Prop) : Prop :=
  publicServantInDepartment ∧ ¬ dutiesSetByLawOrGovernment

/-- Section 7. Selected statutory municipal administration functions. -/
def municipalMissionFunctionsCompliant
    (supportsMunicipalities promotesDemocraticParticipation supervisesMunicipalLawAdministration : Prop) : Prop :=
  supportsMunicipalities ∧ promotesDemocraticParticipation ∧ supervisesMunicipalLawAdministration

/-- Section 7.0.1. Housing research, studies and inquiries on population needs or conditions. -/
def housingResearchWithinFunctions
    (ministerResponsibleForHousing researchConcernsPopulationHousingNeedsOrConditions : Prop) : Prop :=
  ministerResponsibleForHousing ∧ researchConcernsPopulationHousingNeedsOrConditions

/-- Section 8. Reporting, suspension, term continuity and termination routes for prescribed training. -/
def trainingParticipationReportCompliant
    (participatedInPrescribedTraining reportedToClerkOrClerkTreasurer : Prop) (elapsedDays : Nat) : Prop :=
  participatedInPrescribedTraining → reportedToClerkOrClerkTreasurer ∧ elapsedDays ≤ 30

/-- Section 11. Discretionary municipal commission consultation before regulatory or other act decision. -/
def ministerMaySeekCommissionAdvice
    (statutoryApprovalAuthorizationOrDisallowancePower beforeDecision : Prop) : Prop :=
  statutoryApprovalAuthorizationOrDisallowancePower ∧ beforeDecision

/-- Section 12. Advice or recommendations on administration to a municipal body's council. -/
def ministerMayAdviseMunicipalBody
    (addressedToMunicipalBodyCouncil concernsBodyAdministration : Prop) : Prop :=
  addressedToMunicipalBodyCouncil ∧ concernsBodyAdministration

/-- Section 13. Registered mail, dual recipients, next regular sitting and additional copy and publication conditions. -/
def municipalAdviceTransmissionCompliant
    (byRegisteredMail toSeniorOfficer toSecretary referredToCouncilNextRegularSitting : Prop) : Prop :=
  byRegisteredMail ∧ toSeniorOfficer ∧ toSecretary ∧ referredToCouncilNextRegularSitting

/-- Section 14. Post-review instruction and ongoing compliance or information order, with conditional withholding. -/
def municipalInstructionWithinPower
    (afterQualifyingReview directedToReviewedMunicipalBody complianceOrInformationInstruction : Prop) : Prop :=
  (afterQualifyingReview ∧ directedToReviewedMunicipalBody) ∨ complianceOrInformationInstruction

/-- Section 14.1. Department website posting duty for sections 12 or 14 instruments. -/
def departmentWebsitePostingCompliant
    (adviceRecommendationOrInstructionUnder12Or14 postedOnDepartmentWebsite : Prop) : Prop :=
  adviceRecommendationOrInstructionUnder12Or14 → postedOnDepartmentWebsite

/-- Section 14.2. Information authority tied to advice on municipal sittings and citizen relations. -/
def municipalAdviserMayRequireInformation
    (ministerDesignatedForStatutoryAdvice materialRelevantToMandate requestedFromMunicipalBody : Prop) : Prop :=
  ministerDesignatedForStatutoryAdvice ∧ materialRelevantToMandate ∧ requestedFromMunicipalBody

/-- Section 15. Administrative designation and entry gate, and reporting duty. -/
def verificationOfficeEntryWithinPower
    (ministerialWrittenDesignationValidForEntity verificationOfMinisterResponsibleActs reasonableTime municipalOrAdaptedCompanyOffice : Prop) : Prop :=
  ministerialWrittenDesignationValidForEntity ∧ verificationOfMinisterResponsibleActs ∧ reasonableTime ∧ municipalOrAdaptedCompanyOffice

/-- Section 16. Public-interest investigation by written ministerial requirement. -/
def municipalConductInquiryWithinPower
    (ministerRequiredInWriting justifiedInPublicInterest conductOfMunicipalOfficerOrEmployee : Prop) : Prop :=
  ministerRequiredInWriting ∧ justifiedInPublicInterest ∧ conductOfMunicipalOfficerOrEmployee

/-- Section 16.1. Textual judicial review and injunction restriction, evidentiary shield and good-faith immunity. -/
def designatedPersonStatutoryReviewBar
    (designatedUnder15Or16 actingOfficially questionOfJurisdiction : Prop) : Prop :=
  designatedUnder15Or16 ∧ actingOfficially ∧ ¬ questionOfJurisdiction

/-- Section 17. Duty to identify and produce designation on qualifying request at visited entity. -/
def designationIdentificationCompliant
    (statutoryDesignee qualifyingVisitorRequest identified producedProof : Prop) : Prop :=
  statutoryDesignee ∧ qualifyingVisitorRequest → identified ∧ producedProof

/-- Section 17.0.1. Three alternative municipal-body classifications for sections 12–17. -/
def municipalBodyForOversight
    (legalPersonUnderC19Section107Seven municipalBodyUnderA21Section5 municipalBodyUnderE22Section307 : Prop) : Prop :=
  legalPersonUnderC19Section107Seven ∨ municipalBodyUnderA21Section5 ∨ municipalBodyUnderE22Section307

/-- Section 17.1. Territorial limit of Greater Montréal mission and schedule alignment duty. -/
def montrealMandateTerritory
    (insideScheduleA : Prop) : Prop :=
  insideScheduleA

/-- Section 17.2. Mechanisms with local and regional authorities for metropolitan decision-making. -/
def montrealDecisionMechanismDuty
    (metropolitanDecisionProcess collaboratesWithLocalAndRegionalAuthorities simplifiesDecisionMaking : Prop) : Prop :=
  metropolitanDecisionProcess → collaboratesWithLocalAndRegionalAuthorities ∧ simplifiesDecisionMaking

/-- Section 17.3. Prior ministerial opinion for significant measures submitted to Treasury Board or Government. -/
def montrealMeasurePriorOpinionCompliant
    (significantMontrealImpact goesToTreasuryBoardOrGovernment opinionSoughtBeforeSubmission : Prop) : Prop :=
  significantMontrealImpact ∧ goesToTreasuryBoardOrGovernment → opinionSoughtBeforeSubmission

/-- Section 17.4. Policy preparation, proposal and oversight. -/
def montrealPolicyDutyCompliant
    (preparedDevelopmentGuidelines proposedToGovernment supervisedImplementation : Prop) : Prop :=
  preparedDevelopmentGuidelines ∧ proposedToGovernment ∧ supervisedImplementation

/-- Section 17.5. Covered agreements may depart from Municipal Aid Prohibition Act. -/
def montrealMunicipalAgreementAllowed
    (ministerParty metropolitanCommunityOrMunicipalityInGreaterMontreal : Prop) : Prop :=
  ministerParty ∧ metropolitanCommunityOrMunicipalityInGreaterMontreal

/-- Section 5. Subdelegation requires authorizing terms and an identified recipient. -/
def subdelegationCompliant (validDeed authorizesIndicatedPower identifiesRecipient : Prop) : Prop :=
  validDeed ∧ authorizesIndicatedPower ∧ identifiesRecipient

/-- Section 8. Absence without serious reason may support Commission suspension. -/
def trainingSuspensionAvailable (failedPrescribedTraining seriousReason : Prop) : Prop :=
  failedPrescribedTraining ∧ ¬ seriousReason

def suspensionCanContinueOnReelection (reelectedDuringSuspension unexpiredAtNewTerm : Prop) :
    Prop :=
  reelectedDuringSuspension ∧ unexpiredAtNewTerm

def trainingSuspensionEnds (commissionDecidedMemberParticipated : Prop) : Prop :=
  commissionDecidedMemberParticipated

/-- Section 13. An additional copy is sent to any linked local municipality if the
recipient is not itself a local municipality. -/
def relatedMunicipalityCopyRequired (originalRecipientLocalMunicipality linkedMunicipality : Prop) :
    Prop :=
  ¬ originalRecipientLocalMunicipality ∧ linkedMunicipality

def municipalAdvicePublicationCompliant (ministerOrderedInLetter publishedLetterOrSuppliedSummary
    followedApplicableMethod : Prop) : Prop :=
  ministerOrderedInLetter → publishedLetterOrSuppliedSummary ∧ followedApplicableMethod

/-- Section 14. Withholding lasts while default continues and applies to funds
due under the specified instruments under ministerial responsibility. -/
def municipalFundsMayBeWithheld (continuingDefault dueUnderCoveredMinisterialInstrument :
    Prop) : Prop :=
  continuingDefault ∧ dueUnderCoveredMinisterialInstrument

/-- Section 15. The verifier reports to the Minister. -/
def verificationReportDue (designeeConductedVerification : Prop) : Prop :=
  designeeConductedVerification

/-- Section 16.1. Protection extends to testimony and documents about information
obtained through the official assignment. -/
def verificationEvidenceCompulsionBar (designatedUnder15Or16 obtainedInOfficialDuties
    requestedTestimonyOrDocumentConcernsInformation : Prop) : Prop :=
  designatedUnder15Or16 ∧ obtainedInOfficialDuties ∧
    requestedTestimonyOrDocumentConcernsInformation

def verificationOfficialActImmunity (designatedUnder15Or16 inPerformanceOfDuties
    goodFaith : Prop) : Prop :=
  designatedUnder15Or16 ∧ inPerformanceOfDuties ∧ goodFaith

end QuebecLaw.MunicipalAffairsMinistry.Provisions001To028
