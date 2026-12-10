namespace QuebecLaw.FireSafety.Provisions135To200

/-- S-3.4 s. 132. Exceptions to nonpublic report disclosure restriction. -/
def nonpublicReportDisclosureException (consultedOrReceivedForRelevantPurpose
    necessaryToAscertainOrAssertRights necessaryInPublicInterest : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (consultedOrReceivedForRelevantPurpose ∧
    (necessaryToAscertainOrAssertRights ∨ necessaryInPublicInterest))

/-- S-3.4 s. 133. Orders banning disclosure, publication or release prevail over A-2.1 section 9.
    -/
def commissionerBanOverridesAccessRight (commissionerDisclosurePublicationOrReleaseBan
    ordinaryAccessActSection9Claim : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (commissionerDisclosurePublicationOrReleaseBan ∧
    ordinaryAccessActSection9Claim)

/-- S-3.4 s. 134. Superior Court contempt referral. -/
def commissionerContemptApplicationAvailable (commissionerApplicant orderContravened
    competentWitnessUnlawfullyRefused hearingDisrupted divisionVIContravened : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (commissionerApplicant ∧ (orderContravened ∨
    competentWitnessUnlawfullyRefused ∨ hearingDisrupted ∨ divisionVIContravened))

/-- S-3.4 s. 135. Ministerial responsibility and general policies. -/
def generalFireSafetyPolicyResponsibility (ministerOfPublicSecurity generalFireSafetyPolicy : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOfPublicSecurity ∧ generalFireSafetyPolicy)

/-- S-3.4 s. 136. Relevant information authority. -/
def stateBodyPolicyInformationMayBeRequired (ministerRequest governmentDepartmentOrStateMandatary
    relevantFireSafetyPolicyProjectOrAchievements : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequest ∧ governmentDepartmentOrStateMandatary ∧
    relevantFireSafetyPolicyProjectOrAchievements)

/-- S-3.4 s. 137. Policy fields; risk classification and technical implementation remain external.
    -/
def regionalAndLocalPolicyWithinMinisterialRemit (minister regionalOrLocalAuthority
    firePreventionTrainingPreparednessOrResponsePolicy : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (minister ∧ regionalOrLocalAuthority ∧
    firePreventionTrainingPreparednessOrResponsePolicy)

/-- S-3.4 s. 138. Draft consultation notice and final Gazette publication. -/
def regionalAndLocalPolicyPublicationComplies (draftPublishedInGazette
    includedNoticeWithCommentDeadline finalPolicyPublishedInGazette : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (draftPublishedInGazette ∧ includedNoticeWithCommentDeadline ∧
    finalPolicyPublishedInGazette)

/-- S-3.4 s. 139. Advisory and monitoring remit. -/
def implementationOversightRemitApplies (coveredRegionalLocalAuthorityOrIntermunicipalBoard
    responsibleForCoveredMeasures : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredRegionalLocalAuthorityOrIntermunicipalBoard ∧
    responsibleForCoveredMeasures)

/-- S-3.4 s. 140. Support for initiatives and relevant associations. -/
def fireSafetyInitiativeSupportAvailable (coveredStakeholderInitiativeOrAssociation
    ministeriallyDeterminedConditionsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredStakeholderInitiativeOrAssociation ∧
    ministeriallyDeterminedConditionsMet)

/-- S-3.4 s. 141. Purpose of ministerial public information duty. -/
def publicOutreachWithinStatutoryDuty (publicInformationSupportsParticipationInStatutoryObjectives
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publicInformationSupportsParticipationInStatutoryObjectives)

/-- S-3.4 s. 142. Research authorization. -/
def fireSafetyResearchMayBeSupported (minister conductsCommissionsOrPromotesResearch
    coveredFireSafetyResearchPurpose : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (minister ∧ conductsCommissionsOrPromotesResearch ∧
    coveredFireSafetyResearchPurpose)

/-- S-3.4 s. 143. Authority for agreement with covered counterparties subject to applicable law. -/
def fireSafetyAgreementAuthority (actingWithinMinisterialFunctions listedCounterparty
    applicableLegislationCompliedWith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actingWithinMinisterialFunctions ∧ listedCounterparty ∧
    applicableLegislationCompliedWith)

/-- S-3.4 s. 144. Regulation for statistics and documents. -/
def statisticsAndDocumentsRegulationAuthority (minister regulationsForAct
    coversListedPersonOrAuthority statisticsOrDocumentsRelateToAct : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (minister ∧ regulationsForAct ∧ coversListedPersonOrAuthority ∧
    statisticsOrDocumentsRelateToAct)

/-- S-3.4 s. 145. Inspection purpose and actor gate. -/
def fireSafetyVerificationPurposeGate (ministerOrDesignatedStaff
    verifiesImplementedActionOrServiceEffectiveness assessesApplicableCompliance : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOrDesignatedStaff ∧
    (verifiesImplementedActionOrServiceEffectiveness ∨ assessesApplicableCompliance))

/-- S-3.4 s. 146. Credentials on request. -/
def inspectorCredentialDutyComplies (identificationRequested producedIdentification
    producedProofOfAppointment : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (identificationRequested → producedIdentification ∧
    producedProofOfAppointment)

/-- S-3.4 s. 147. Safeguards for corrective order; recommendation power and implementation remain
    open. -/
def ministerMayOrderDeficiencyCorrection (coveredAuthorityOrBoardDeficient
    overallAssessmentCompleted opportunityToPresentObservations
    ministerConsidersPublicSecurityRequiresOrder proposedMeasureNecessaryToProtectPersonsOrProperty
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredAuthorityOrBoardDeficient ∧ overallAssessmentCompleted ∧
    opportunityToPresentObservations ∧ ministerConsidersPublicSecurityRequiresOrder ∧
    proposedMeasureNecessaryToProtectPersonsOrProperty)

/-- S-3.4 s. 148. Inquiry authority subject to Chapter V powers. -/
def ministerialInquiryAvailable (ministerOrDesignatedPerson matterWithinAct
    commissionerOrCoronerPowersRespected : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOrDesignatedPerson ∧ matterWithinAct ∧
    commissionerOrCoronerPowersRespected)

/-- S-3.4 s. 149. Prosecution immunity for covered good-faith acts. -/
def goodFaithFunctionProtectedFromProsecution (ministerInspectorOrInvestigator actWithinFunctions
    goodFaith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerInspectorOrInvestigator ∧ actWithinFunctions ∧
    goodFaith)

/-- S-3.4 s. 150. Confidentiality for specified reported information. -/
def reportedFireInformationDisclosureProhibited (ministerOrPersonUnderMinister
    informationReportedUnderSection7Or34 informationConcernsOriginCauseOrCircumstances : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOrPersonUnderMinister ∧
    informationReportedUnderSection7Or34 ∧ informationConcernsOriginCauseOrCircumstances)

/-- S-3.4 s. 150.1. Territory-specific designation. -/
def forestFireOrganizationDesignationAvailable (minister designatesOrganization
    territoryDelimitedByMinister : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (minister ∧ designatesOrganization ∧
    territoryDelimitedByMinister)

/-- S-3.4 s. 150.2. Submission for ministerial approval, with or without amendment. -/
def organizationBylawApprovalProcessComplies (designatedOrganization generalBylawOrModification
    submittedToMinisterForApproval : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedOrganization ∧ generalBylawOrModification ∧
    submittedToMinisterForApproval)

/-- S-3.4 s. 150.3. Plan submission core. -/
def frameworkPlanSubmissionComplies (designatedOrganization planCoversDesignatedTerritory
    definesIntensiveZone requiredContentsIncluded submittedWithinSpecifiedTime : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedOrganization ∧ planCoversDesignatedTerritory ∧
    definesIntensiveZone ∧ requiredContentsIncluded ∧ submittedWithinSpecifiedTime)

/-- S-3.4 s. 150.4. Covered costs paid by Minister from Consolidated Revenue Fund. -/
def intensiveZoneCostsCoveredByMinister (designatedOrganization incurredExpenseForCoveredFire
    intensiveProtectionZone : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (designatedOrganization ∧ incurredExpenseForCoveredFire ∧
    intensiveProtectionZone)

/-- S-3.4 s. 150.5. Agreement authority outside intensive protection zone. -/
def outsideZoneProtectionAgreementAvailable (ministerActs organizationActsWithMinisterialApproval
    forestProtectionOutsideIntensiveZone : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((ministerActs ∨ organizationActsWithMinisterialApproval) ∧
    forestProtectionOutsideIntensiveZone)

/-- S-3.4 s. 150.6. Requester cost duty for other fires. -/
def requesterMustCoverEntireInterventionCost (requestedDesignatedOrganizationIntervention
    neitherForestFireNorFireThreateningForest : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (requestedDesignatedOrganizationIntervention ∧
    neitherForestFireNorFireThreateningForest)

/-- S-3.4 s. 150.7. Annual external audit and four-month reporting deadline. -/
def auditAndAnnualReportingComply (externalAuditEveryYear
    sentAuditReportFinancialStatementsAndActivityReport withinFourMonthsFromFiscalYearEnd : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (externalAuditEveryYear ∧
    sentAuditReportFinancialStatementsAndActivityReport ∧ withinFourMonthsFromFiscalYearEnd)

/-- S-3.4 s. 150.8. Activity information duty on covered ministerial request. -/
def designatedOrganizationInformationDutyApplies (coveredMinisterRequiresActivityInformation :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredMinisterRequiresActivityInformation)

/-- S-3.4 s. 150.9. Legal necessity and public safety gates. -/
def ministerialPublicSafetyOrderAvailable (forestFireOrRiskRequiresMeasure
    measureEnsuresPublicSafety : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (forestFireOrRiskRequiresMeasure ∧ measureEnsuresPublicSafety)

/-- S-3.4 s. 150.10. Fair and reasonable compensation as determined by Minister. -/
def forestFireResponseCompensationDutyApplies (personRecruitedOrEquipmentRequisitionedUnderSection
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (personRecruitedOrEquipmentRequisitionedUnderSection)

/-- S-3.4 s. 151. Government regulatory power for enumerated subjects. -/
def fireServiceStandardsRegulationAvailable (governmentRegulation listedFireServiceStandardsTopic :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentRegulation ∧ listedFireServiceStandardsTopic)

/-- S-3.4 s. 152. Fine range for confirmed natural person or legal person. -/
def hazardReportOffenceFine (dollars : Nat) (naturalPerson : Bool)
    (failedHazardReportingInContraventionOfSection5 : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (failedHazardReportingInContraventionOfSection5 ∧ (if
    naturalPerson then 500 ≤ dollars ∧ dollars ≤ 3000 else 1500 ≤ dollars ∧ dollars ≤ 10000))

/-- S-3.4 s. 153. Fine range for enumerated reporting failure. -/
def insurerOrAdjusterReportingOffenceFine (dollars : Nat) (insurerOrClaimsAdjuster
    failedReportUnderSection7 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (insurerOrClaimsAdjuster ∧ failedReportUnderSection7 ∧ 500 ≤
    dollars ∧ dollars ≤ 3000)

/-- S-3.4 s. 154. Employment penalty gate with notification duties. -/
def onCallFirefighterEmployerOffenceAvailable (employer coveredPreventionOrAttemptedSanction
    goodCauseShown firefighterInformedEmployerOfDuties gaveAbsenceNoticeWhereApplicable : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (employer ∧ coveredPreventionOrAttemptedSanction ∧ ¬
    goodCauseShown ∧ firefighterInformedEmployerOfDuties ∧ gaveAbsenceNoticeWhereApplicable)

/-- S-3.4 s. 155. Fine range for established interference offence. -/
def coveredInterferenceOffenceFine (dollars : Nat) (offenceEstablishedUnder155 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (offenceEstablishedUnder155 ∧ 1000 ≤ dollars ∧ dollars ≤ 5000)

/-- S-3.4 s. 155.1. Fine range for contravention of public safety order. -/
def forestSafetyOrderContraventionFine (dollars : Nat) (contravenedMeasureOrderedUnder150_9 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenedMeasureOrderedUnder150_9 ∧ 500 ≤ dollars ∧ dollars ≤
    50000)

/-- S-3.4 s. 156. Doubling both bounds for a repeat offence. -/
def subsequentFineBoundsDouble (firstMin firstMax laterMin laterMax : Nat)
    (secondOrSubsequentOffence : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (secondOrSubsequentOffence ∧ laterMin = 2 * firstMin ∧ laterMax
    = 2 * firstMax)

/-- S-3.4 s. 157. Local authority to prosecute. -/
def localMunicipalityMayProsecuteSection5Offence (localMunicipality
    enforcesApplicableSection5Provision offenceAgainstThatProvision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (localMunicipality ∧ enforcesApplicableSection5Provision ∧
    offenceAgainstThatProvision)

/-- S-3.4 s. 158. Read references to replaced statutes as references to corresponding provisions.
    -/
def predecessorReferenceReadAsSuccessorReference (referenceToE8E11OrP23
    correspondingProvisionIdentified : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (referenceToE8E11OrP23 ∧ correspondingProvisionIdentified)

/-- S-3.4 s. 176. Notice in the 18-month window or expiry of that window. -/
def transitionCoverPlanDutyCanApply (timelyMinisterialNoticeGiven
    eighteenMonthsFromFirstPolicyPublicationExpired : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (timelyMinisterialNoticeGiven ∨
    eighteenMonthsFromFirstPolicyPublicationExpired)

/-- S-3.4 s. 177. Transitional continuation subject to expiry, agreed termination and renewal
    approval. -/
def prePlanAgreementContinues (qualifyingPriorIntermunicipalAgreement verifiedNonIncorporation
    notExpired earlyTerminationAgreed unapprovedRenewal : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingPriorIntermunicipalAgreement ∧
    verifiedNonIncorporation ∧ notExpired ∧ ¬ earlyTerminationAgreed ∧ ¬ unapprovedRenewal)

/-- S-3.4 s. 179. Incumbent protection including renewal while continuously holding the position.
    -/
def incumbentChiefExemptFromFirefighterQualification (heldChiefPositionOnMay2_2000
    continuesHoldingSamePosition : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (heldChiefPositionOnMay2_2000 ∧ continuesHoldingSamePosition)

/-- S-3.4 s. 180. Transitional substitute approval until A-6.01 section 37 commences. -/
def schoolBylawTransitionalApprovalApplies (schoolBylawUnder68
    beforePublicAdministrationActSection37InForce : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (schoolBylawUnder68 ∧
    beforePublicAdministrationActSection37InForce)

/-- S-3.4 s. 181. Chapter V completion rule for proceedings pending on specified date. -/
def pendingInvestigationUsesChapterV (investigationOrInquiryInProgressSeptember1_2000 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (investigationOrInquiryInProgressSeptember1_2000)

/-- S-3.4 s. 182. Deeming subject to consistency. -/
def predecessorRegulationDeemedContinued (madeUnderE8OrP23 consistentWithFireSafetyAct : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (madeUnderE8OrP23 ∧ consistentWithFireSafetyAct)

/-- S-3.4 s. 183. Historical commissioner designation for section 82 case. -/
def historicalCommissionerIsExOfficioCoroner (commissionerInOfficeDecember21_1983
    coveredCaseUnder82 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (commissionerInOfficeDecember21_1983 ∧ coveredCaseUnder82)

/-- S-3.4 s. 184. Preserves incumbent term through its original expiry. -/
def incumbentCommissionerTermUnaffected (currentTermAtTransition existingTermNotExpired : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (currentTermAtTransition ∧ existingTermNotExpired)

/-- S-3.4 s. 185. Statutory administering minister. -/
def ministerResponsibleForAdministration (ministerOfPublicSecurity : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerOfPublicSecurity)

end QuebecLaw.FireSafety.Provisions135To200
