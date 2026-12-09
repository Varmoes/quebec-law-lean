namespace QuebecLaw.DisclosureOfWrongdoings

inductive DisclosureActPurpose where
  | facilitatePublicInterestDisclosureOfWrongdoing
  | preventWrongdoings
  | preventDisclosureRelatedReprisalsAndThreats

def section1ActHasPurpose (_purpose : DisclosureActPurpose) : Bool := true

/-- Constructors represent established categories under section 2 and its cross-references. -/
inductive DisclosurePublicBody where
  | governmentDepartment
  | governmentOrMinisterAppointedBodyOrPersonWithPublicServicePersonnel
  | financialAdministrationScheduleOneOrTwoBodyOrPerson
  | financialAdministrationScheduleThreeEnterprise
  | constructionCommission
  | caisseDeDepotEtPlacement
  | coveredSchoolServiceCentreSchoolBoardTaxCommitteeOrCollege
  | listedUniversityLevelInstitution
  | inuitAndNaskapiPublicOrContractedPrivateHealthInstitution
  | creeRegionalCouncil
  | healthGovernanceScheduleTwoInstitution
  | healthGovernanceContractedPrivateInstitution
  | assemblyAppointeeOrPersonnelUnderTheirDirection
  | coveredChildcareCentreSubsidizedDayCareOrCoordinatingOffice
  | qualifyingMunicipalBodyOrLegalPerson
  | otherGovernmentDesignatedEntity

def section2IsPublicBody (category : Option DisclosurePublicBody) : Bool :=
  category.isSome

def section3AppliesToAssembly (withinAssemblyOfficeRegulationScope conditionsMet : Bool) : Bool :=
  withinAssemblyOfficeRegulationScope && conditionsMet

def section3_1InstitutionTreatedAsSanteQuebec (body : DisclosurePublicBody) : Bool :=
  match body with
  | .healthGovernanceScheduleTwoInstitution => true
  | _ => false

inductive DisclosureInstitutionalRole where
  | highestAdministrativeOfficial
  | ethicsAndIntegrityOfficer

inductive SanteQuebecDisclosureRoleHolder where
  | presidentAndChiefExecutiveOfficer
  | section18Designee
  deriving DecidableEq

def section3_1RoleHolder (body : DisclosurePublicBody) (role : DisclosureInstitutionalRole) :
    Option SanteQuebecDisclosureRoleHolder :=
  if section3_1InstitutionTreatedAsSanteQuebec body then
    match role with
    | .highestAdministrativeOfficial => some .presidentAndChiefExecutiveOfficer
    | .ethicsAndIntegrityOfficer => some .section18Designee
  else none

inductive DirectWrongdoing where
  | contravenesQuebecOrApplicableFederalLawOrRegulation
  | seriousEthicsOrConductBreach
  | misusesPublicBodyFundsOrProperty
  | grossMismanagementIncludingAbuseOfAuthority
  | conductOrOmissionSeriouslyCompromisingOrRiskingHealthSafetyOrEnvironment

inductive DisclosureWrongdoingKind where
  | direct (kind : DirectWrongdoing)
  | directingOrCounselling (kind : DirectWrongdoing)

def section4IsClassifiedWrongdoing (kind : Option DisclosureWrongdoingKind) : Bool :=
  kind.isSome

/-- Examples in section 4, second paragraph, of how wrongdoing can relate to a public body. -/
inductive WrongdoingPublicBodyNexus where
  | personnelShareholderOrDirectorActingInFunctions
  | otherActorDuringTenderingAwardOrPerformanceIncludingFinancialAssistance

def section4NexusIsExpresslyContemplated (_nexus : WrongdoingPublicBodyNexus) : Bool := true

structure DisclosureExclusionFacts where
  lacksPublicInterest : Bool
  challengesPolicyOrProgramObjectivesOnMerits : Bool
  challengesCoveredCaisseOrInvestissementQuebecActivities : Bool
  qualifyingPublicContractContravention : Bool
  allegedWrongdoingRelatesToPublicProcurementAuthority : Bool
  withinMontrealInspectorGeneralMandate : Bool
  coveredMunicipalEthicsOrConductViolation : Bool

def section5DisclosureExcluded (facts : DisclosureExclusionFacts) : Bool :=
  facts.lacksPublicInterest || facts.challengesPolicyOrProgramObjectivesOnMerits ||
    facts.challengesCoveredCaisseOrInvestissementQuebecActivities ||
    (facts.qualifyingPublicContractContravention &&
      !facts.allegedWrongdoingRelatesToPublicProcurementAuthority) ||
    facts.withinMontrealInspectorGeneralMandate || facts.coveredMunicipalEthicsOrConductViolation

def section5_1PublicProtectorMustRaiseAwarenessOfDisclosureBeforeWrongdoing : Bool := true

inductive WrongdoingDisclosureRecipient where
  | publicProtector
  | commissionMunicipale
  | ethicsCommissioner
  deriving DecidableEq

def section6Recipients (informationCouldShowWrongdoingCommittedOrImminentInRelationToPublicBody
    concernsSection2Paragraph9_1 involvesPublicProtector : Bool) : List WrongdoingDisclosureRecipient :=
  if informationCouldShowWrongdoingCommittedOrImminentInRelationToPublicBody then
    if involvesPublicProtector then [.ethicsCommissioner]
    else if concernsSection2Paragraph9_1 then [.publicProtector, .commissionMunicipale]
    else [.publicProtector]
  else []

def section6AnonymityPermitted : Bool := true

inductive EmergencyDisclosurePriorRecipient where
  | policeForce
  | antiCorruptionCommissioner

structure EmergencyPublicDisclosureFacts where
  reasonableGroundsForSeriousHealthSafetyOrEnvironmentalRiskFromWrongdoing : Bool
  urgencyPreventsContactingSection6Recipient : Bool
  disclosureReasonablyConsideredNecessaryToAvoidRisk : Bool
  priorCommunication : Option EmergencyDisclosurePriorRecipient
  foreseeablyHindersInterventionToAvoidRisk : Bool

def section7MayMakeEmergencyPublicDisclosure (facts : EmergencyPublicDisclosureFacts) : Bool :=
  facts.reasonableGroundsForSeriousHealthSafetyOrEnvironmentalRiskFromWrongdoing &&
    facts.urgencyPreventsContactingSection6Recipient &&
    facts.disclosureReasonablyConsideredNecessaryToAvoidRisk && facts.priorCommunication.isSome &&
    !facts.foreseeablyHindersInterventionToAvoidRisk

inductive DisclosureCommunicationRole where
  | discloses
  | cooperatesWithDisclosureAudit
  | cooperatesWithDisclosureInvestigation

inductive DisclosureCommunicationRestriction where
  | accessActSection33
  | lawyerOrNotaryClientProfessionalSecrecy
  | otherStatutoryCommunicationRestriction
  | confidentialityOrLoyaltyDuty

def section8StatutoryCommunicationPermissionApplies (_role : DisclosureCommunicationRole)
    (informationCouldShowWrongdoingCommittedOrImminent communicationOtherwiseCompliesWithAct : Bool)
    (restrictions : List DisclosureCommunicationRestriction) : Bool :=
  informationCouldShowWrongdoingCommittedOrImminent && communicationOtherwiseCompliesWithAct &&
    !(restrictions.any fun restriction => match restriction with
      | .accessActSection33 | .lawyerOrNotaryClientProfessionalSecrecy => true
      | _ => false)

inductive DisclosureContactPurpose where
  | asksWhetherDisclosurePossible
  | seeksProceduralAdvice
  | seeksSection26LegalConsultation

def section9MayContactPublicProtector (_purpose : DisclosureContactPurpose) : Bool := true

end QuebecLaw.DisclosureOfWrongdoings
