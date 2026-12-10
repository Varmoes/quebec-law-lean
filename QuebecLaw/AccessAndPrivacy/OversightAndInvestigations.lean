namespace QuebecLaw.AccessAndPrivacy.OversightAndInvestigations

/-- Section 120. The minister responsible for the Act may require either class of material. -/
def commissionMustFurnishActivityInformation (responsibleMinisterRequests
    activityInformationOrFinancialStatements : Prop) : Prop :=
  responsibleMinisterRequests ∧ activityInformationOrFinancialStatements

def commissionMustSendOversightMaterial (responsibleMinisterRequests
    coveredFinalNoticeOrOversightInstrument : Prop) : Prop :=
  responsibleMinisterRequests ∧ coveredFinalNoticeOrOversightInstrument

inductive CommissionRole where
  | chair | oversightViceChair | assignedOversightMember | other
  deriving DecidableEq

/-- Sections 122 and 122.1. Composition and supervisory remit of the oversight division. -/
def oversightRoleAuthorized : CommissionRole → Bool
  | .other => false
  | _ => true

inductive OversightStatute where
  | publicAccessAndPrivacy | privateSectorPrivacy | other
  deriving DecidableEq

def commissionOverseesAct : OversightStatute → Bool
  | .other => false
  | _ => true

inductive OversightFunction where
  | inquiryAndCompliance | approveSection172Agreements | adviseOnDraftInstruments
  | rulesForSection67_3Register | adoptionConfidentiality | publicCuratorConfidentiality
  | researchInventoriesOrStudies | opinionsOnLegislationOrInformationSystems | guidelines
  deriving DecidableEq

/-- Section 123. Establishing rules for the section 67.3 register is conditional. -/
def listedFunctionApplies (commissionConsidersRegisterRulesAdvisable : Prop) :
    OversightFunction → Prop
  | .rulesForSection67_3Register => commissionConsidersRegisterRulesAdvisable
  | _ => True

def healthGuidelineConsultationMet (ministerConsulted : Prop)
    (daysGrantedForObservations : Nat) : Prop :=
  ministerConsulted ∧ 15 ≤ daysGrantedForObservations

/-- Sections 123.1–123.3. Inspector powers and corresponding safeguards. -/
def inspectorMayAct (authorizedByCommission actingInOversight : Prop) : Prop :=
  authorizedByCommission ∧ actingInOversight

def inspectorMayEnter (authorizedInspector coveredEstablishment reasonableTime : Prop) :
    Prop :=
  authorizedInspector ∧ coveredEstablishment ∧ reasonableTime

def inspectorMayRequestOnSite (authorizedInspector personOnSite materialRequiredForOversight :
    Prop) : Prop :=
  authorizedInspector ∧ personOnSite ∧ materialRequiredForOversight

def inspectorIdentificationConforms (identificationRequested identified producedAuthorityCertificate :
    Prop) : Prop :=
  identificationRequested → identified ∧ producedAuthorityCertificate

def inspectorProtectedFromProsecution (actInExerciseOfDuties goodFaith : Prop) : Prop :=
  actInExerciseOfDuties ∧ goodFaith

inductive PersonalFileCondition where
  | permittedInformationAndPurpose | permittedUse | protectiveSecurityMeasures
  | personnelAccessAndRestrictions | specialMaintenanceConditions
  deriving DecidableEq

/-- Section 124. A prescribed condition in the Commission's file oversight scope is binding. -/
def personalFileConditionBinding (commissionPrescribed regardingPublicBodyPersonalFile : Prop)
    (_condition : PersonalFileCondition) : Prop :=
  commissionPrescribed ∧ regardingPublicBodyPersonalFile

inductive SecretInvestigationFile where
  | confidentialFile | adoptionFile | publicCuratorFile
  deriving DecidableEq

inductive SecretInvestigationReviewer where
  | commissionMember | managementStaff | otherStaff | other
  deriving DecidableEq

/-- Section 127. A secret file investigation can follow a complaint or Commission initiative. -/
def secretInvestigationAuthorized (commissionInitiativeOrComplaint : Prop)
    (_file : SecretInvestigationFile) : Prop :=
  commissionInitiativeOrComplaint

def reviewerMayExamineSecretFile (file : SecretInvestigationFile)
    (writtenCommissionAuthorization : Prop) : SecretInvestigationReviewer → Prop
  | .commissionMember => True
  | .managementStaff => writtenCommissionAuthorization
  | .otherStaff => writtenCommissionAuthorization ∧ file ≠ .confidentialFile
  | .other => False

/-- Section 127.1. Demand compliance is independent of having already supplied equivalent material. -/
def formalDemandBinding (formalDemandAppropriatelyNotified forVerifyingCompliance
    reasonableDeadlineSpecified : Prop) : Prop :=
  formalDemandAppropriatelyNotified ∧ forVerifyingCompliance ∧ reasonableDeadlineSpecified

/-- Section 127.2. Urgent action or danger of irreparable harm can justify an order
before prior observations, subject to an opportunity to seek review. -/
def incidentOrderAuthorized (incidentBroughtToAttention protectsRightsUnderAct
    priorOpportunity commissionFindsUrgentOrIrreparableDanger : Prop) : Prop :=
  incidentBroughtToAttention ∧ protectsRightsUnderAct ∧
    (priorOpportunity ∨ commissionFindsUrgentOrIrreparableDanger)

def incidentOrderObservationsMaySeekReview (priorNoticeOmittedUnderStatutoryGround
    observationsWithinOrderDeadline : Prop) : Prop :=
  priorNoticeOmittedUnderStatutoryGround ∧ observationsWithinOrderDeadline

inductive FileInvestigationResponse where
  | correctDeleteOrDiscontinue | meetConditions | destroyNoncompliantPersonalFile
  | recommendAmendingOrRevokingConfidentialOrder
  deriving DecidableEq

/-- Section 128. Remedy-specific predicates are classified independently after investigation. -/
def fileInvestigationResponseAuthorized (qualifyingInvestigationCompleted
    bodyHadWrittenObservationOpportunity remedySpecificConditionsMet : Prop)
    (_response : FileInvestigationResponse) : Prop :=
  qualifyingInvestigationCompleted ∧ bodyHadWrittenObservationOpportunity ∧
    remedySpecificConditionsMet

/-- Section 128.1. Public Curator and adoption files share the stated confidentiality powers. -/
def adoptionOrCuratorConfidentialityResponseAuthorized (under127InvestigationCompleted
    holderHadWrittenObservationOpportunity : Prop) (file : SecretInvestigationFile) :
    Prop :=
  under127InvestigationCompleted ∧ holderHadWrittenObservationOpportunity ∧
    file ≠ .confidentialFile

/-- Section 129. The public-inquiry powers do not include ordering imprisonment. -/
def inquiryCommissionerPowerAvailable (withinOversightInquiry commissionerPower
    wouldOrderImprisonment : Prop) : Prop :=
  withinOversightInquiry ∧ commissionerPower ∧ ¬ wouldOrderImprisonment

def agreementInquiryOrderAuthorized (agreementSentUnderLaw inquiryConcernsAgreement
    publicBodyParty rightsProtectingOrder : Prop) : Prop :=
  agreementSentUnderLaw ∧ inquiryConcernsAgreement ∧ publicBodyParty ∧ rightsProtectingOrder

def finalInquiryMeasureAuthorized (inquiryCompleted writtenObservationOpportunity
    measuresAppropriate reasonableDeadline : Prop) : Prop :=
  inquiryCompleted ∧ writtenObservationOpportunity ∧ measuresAppropriate ∧ reasonableDeadline

/-- Sections 129.1 and 130. Oversight orders use section 144 execution mechanics. -/
def oversightOrderExecutory (issuedByOversightDivision meetsSection144Procedure : Prop) :
    Prop :=
  issuedByOversightDivision ∧ meetsSection144Procedure

def publicBodyMustSupplyCommissionInformation (publicBody commissionRequested
    aboutCarryingOutAct : Prop) : Prop :=
  publicBody ∧ commissionRequested ∧ aboutCarryingOutAct

inductive IndividuallyExercisablePower where
  | draftInformationTransferAgreementAdvice | personalFileConditions
  | investigationAndResponse127To128_1 | agreementInquiryOrder | finalInquiryMeasure
  | section164 | listedChairDelegableFunction
  deriving DecidableEq

inductive ChairDelegablePower where
  | inquiryAndCompliance | approveSection172Agreements | adoptionConfidentiality
  | publicCuratorConfidentiality | inspectorAuthorization
  deriving DecidableEq

/-- Section 130.2. A member may act alone on an enumerated power. -/
def memberMayActAlone (commissionMember : Prop) (_power : IndividuallyExercisablePower) :
    Prop :=
  commissionMember

def chairMayDelegateToStaff (delegatingChair employeeOfCommission : Prop)
    (_power : ChairDelegablePower) : Prop :=
  delegatingChair ∧ employeeOfCommission

end QuebecLaw.AccessAndPrivacy.OversightAndInvestigations
