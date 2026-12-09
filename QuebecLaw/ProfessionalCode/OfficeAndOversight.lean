namespace QuebecLaw.ProfessionalCode.OfficeAndOversight

/-- Section 3. Establishes the Office des professions du Québec. -/
def officeEstablished
    (bodyIsOfficeDesProfessionsDuQuebec : Prop) : Prop :=
  bodyIsOfficeDesProfessionsDuQuebec

/-- Section 3.1. Office appears as plaintiff or defendant. -/
def officeMayAppear
    (asPlaintiff asDefendant : Prop) : Prop :=
  asPlaintiff ∨ asDefendant

/-- Section 4. Seven Quebec-domiciled members including five professionals and specified nomination and age requirements. -/
def officeCompositionSatisfied
    (members professionals councilListCount councilChosen : Nat) (quebecDomicile chairAndViceChairAreProfessionals atLeastOneAge35OrUnder chairOrViceChairCouncilChosen : Prop) : Prop :=
  members = 7 ∧ professionals = 5 ∧ 7 ≤ councilListCount ∧ councilChosen = 3 ∧ quebecDomicile ∧ chairAndViceChairAreProfessionals ∧ atLeastOneAge35OrUnder ∧ chairOrViceChairCouncilChosen

/-- Section 5. Identifies appointees subject to Public Service Act. -/
def staffAppointmentFramework
    (secretary admissionsCommissioner otherOfficeStaff : Prop) : Prop :=
  secretary ∨ admissionsCommissioner ∨ otherOfficeStaff

/-- Section 6. Quorum of five with chair or vice-chair present. -/
def officeQuorum
    (membersPresent : Nat) (chairOrViceChairPresent : Prop) : Prop :=
  5 ≤ membersPresent ∧ chairOrViceChairPresent

/-- Section 7. Exclusive commitment required of chair and vice-chair. -/
def fullTimeDutySatisfied
    (chairOrViceChair devotesTimeExclusively : Prop) : Prop :=
  chairOrViceChair → devotesTimeExclusively

/-- Section 8. Chair presides and administers affairs within Office rules. -/
def chairAdministrationSatisfied
    (presides administersWithinRules : Prop) : Prop :=
  presides ∧ administersWithinRules

/-- Section 9. Vice-chair replaces absent or unable chair. -/
def viceChairMustSubstitute
    (chairAbsentOrUnable : Prop) : Prop :=
  chairAbsentOrUnable

/-- Section 10. Vacancy filled for unexpired term by original appointment method. -/
def vacancyAppointmentSatisfied
    (usesOriginalAppointmentMode fillsUnexpiredTerm : Prop) : Prop :=
  usesOriginalAppointmentMode ∧ fillsUnexpiredTerm

/-- Section 11. Office members and employees must take Schedule II oath. -/
def officeOathRequired
    (officeMember officeEmployee : Prop) : Prop :=
  officeMember ∨ officeEmployee

/-- Section 12. Public-protection mandate supports correction, follow-up and monitoring requirements. -/
def correctiveMeasureAuthority
    (officeDeemsNecessaryForPublicProtection measureDeterminedByOffice : Prop) : Prop :=
  officeDeemsNecessaryForPublicProtection ∧ measureDeterminedByOffice

/-- Section 12.0.1. Office consults Interprofessional Council before regulating board ethics standards. -/
def ethicsRegulationConsultationSatisfied
    (councilConsulted setsProfessionalOrderDirectorStandards : Prop) : Prop :=
  councilConsulted ∧ setsProfessionalOrderDirectorStandards

/-- Section 12.0.1.1. Office may designate diplomas giving access to permits or specialist certificates. -/
def diplomaAccessDesignationAvailable
    (specifiedInstitution diplomaGrantsAccessUnderRegulation : Prop) : Prop :=
  specifiedInstitution ∧ diplomaGrantsAccessUnderRegulation

/-- Section 12.0.1.2. Conditional model of proposed accounts dispute procedure, including paid accounts and arbitration council structure. -/
def futureFeeProcedureRequirements
    (commencementVerified ordersConsulted paidAccountEligible orderArbitrationCouncil councilSizeOneOrThree : Prop) : Prop :=
  commencementVerified ∧ ordersConsulted ∧ paidAccountEligible ∧ orderArbitrationCouncil ∧ councilSizeOneOrThree

/-- Section 12.0.1.3. Interprofessional Council recommendation and special consultation before Office regulation where applicable. -/
def officeRegulationBindingGate
    (councilRecommendation matterRegulableByOrder specialConsultationRequired specialConsultationCompleted : Prop) : Prop :=
  councilRecommendation ∧ matterRegulableByOrder ∧ (specialConsultationRequired → specialConsultationCompleted)

/-- Section 12.0.2. Office organization-practice regulations override inconsistent section 94 paragraph p regulations. -/
def organizationPracticeRulePriority
    (officeOrganizationRule inconsistentOrderRuleUnder94P : Prop) : Prop :=
  officeOrganizationRule ∧ inconsistentOrderRuleUnder94P

/-- Section 12.1. Office may regulate the conduct of its affairs. -/
def officeMayRegulateAffairs
    (concernsConductOfOfficeAffairs : Prop) : Prop :=
  concernsConductOfOfficeAffairs

/-- Section 12.2. Authorized regulation can incorporate standards and provide for later amendments. -/
def governmentStandardIncorporated
    (authorizedOfficeRegulation governmentOrBodyStandard subsequentAmendment includesSubsequentAmendments : Prop) : Prop :=
  authorizedOfficeRegulation ∧ governmentOrBodyStandard ∧ (subsequentAmendment → includesSubsequentAmendments)

/-- Section 12.3. Consultation prerequisites for section 123.3 list preparation. -/
def reviewListPreparationSatisfied
    (councilConsulted socioeconomicGroupsConsulted : Prop) : Prop :=
  councilConsulted ∧ socioeconomicGroupsConsulted

/-- Section 13. Submit covered Office regulations for Government approval. -/
def governmentSubmissionRequired
    (officeRegulationUnderCodeOrConstitutingAct : Prop) : Prop :=
  officeRegulationUnderCodeOrConstitutingAct

/-- Section 14. Inquiry may originate with Office or minister and requires a financial or statutory trigger. -/
def orderInquiryAvailable
    (officeInitiative ministerRequest deficit insufficientIncome nonfulfilment : Prop) : Prop :=
  (officeInitiative ∨ ministerRequest) ∧ (deficit ∨ insufficientIncome ∨ nonfulfilment)

/-- Section 14.1. Schedule II oath and commissioner powers and immunity except imprisonment. -/
def inquiryPowersSatisfied
    (oathTaken commissionPowersAndImmunity imprisonmentPowerExcluded : Prop) : Prop :=
  oathTaken ∧ commissionPowersAndImmunity ∧ imprisonmentPowerExcluded

/-- Section 14.2. Reasonable-time entry and certificate on request. -/
def headOfficeEntrySatisfied
    (reasonableTime certificateRequested certificateProduced : Prop) : Prop :=
  reasonableTime ∧ (certificateRequested → certificateProduced)

/-- Section 14.3. Prohibits obstruction, misleading and refusal of lawful production. -/
def inquiryCooperationSatisfied
    (hinders misleads refusesLawfulRecordsOrInformation : Prop) : Prop :=
  ¬ hinders ∧ ¬ misleads ∧ ¬ refusesLawfulRecordsOrInformation

/-- Section 14.4. Written report to Office with copies to Minister and order. -/
def inquiryReportDistributed
    (writtenReportToOffice forwardedToMinister forwardedToOrder : Prop) : Prop :=
  writtenReportToOffice ∧ forwardedToMinister ∧ forwardedToOrder

/-- Section 14.5. Government may place qualifying order under designated administration. -/
def governmentAdministrationAvailable
    (deficit insufficientIncome nonfulfilment : Prop) : Prop :=
  deficit ∨ insufficientIncome ∨ nonfulfilment

/-- Section 15. Office demand for information needed to carry out its functions. -/
def officeInformationDemandAvailable
    (directedToProfessionalOrder neededForOfficeFunctions : Prop) : Prop :=
  directedToProfessionalOrder ∧ neededForOfficeFunctions

end QuebecLaw.ProfessionalCode.OfficeAndOversight
