namespace QuebecLaw.MunicipalTerritory.Provisions281To320

/-- O-9, s. 199. Continuity of prior territorial acts subject to expediency and termination conditions. -/
def territorialActRetainsEffect (actConcernsTerritoryOutsideFormerJurisdiction remainsExpedient inconsistentWithTerminationConditions : Prop) : Prop := actConcernsTerritoryOutsideFormerJurisdiction ∧ remainsExpedient ∧ ¬ inconsistentWithTerminationConditions

/-- O-9, s. 200. Chapter-specific deeming of two categories as RCMs. -/
def chapterTreatsBodyAsRCM (metropolitanCommunity kativikRegionalGovernment : Prop) : Prop := metropolitanCommunity ∨ kativikRegionalGovernment

/-- O-9, s. 201. Local council application gate for extending or reducing water territory. -/
def waterBoundaryChangeApplicationAllowed (municipalBoundaryRunsIntoWater bylaw proposedChangeExtendsOrReducesWaterPortion : Prop) : Prop := municipalBoundaryRunsIntoWater ∧ bylaw ∧ proposedChangeExtendsOrReducesWaterPortion

/-- O-9, s. 202. Survey description requirement. -/
def waterBoundaryBylawHasSurveyDescription (containsProposedDescriptionPreparedBySurveyor : Prop) : Prop := containsProposedDescriptionPreparedBySurveyor

/-- O-9, s. 203. Transmission of certified bylaw and duplicate plan to the relevant RCM. -/
def boundaryBylawTransmittalCompliant (certifiedBylawCopy surveyPlanDuplicate sentToRCMClerkTreasurer : Prop) : Prop := certifiedBylawCopy ∧ surveyPlanDuplicate ∧ sentToRCMClerkTreasurer

/-- O-9, s. 204. Presumes approval after 60 days without opinion. -/
def boundaryChangeRCMApprovalPresumed (copyReceived sixtyDayPeriodExpired opinionTransmittedWithinPeriod : Prop) : Prop := copyReceived ∧ sixtyDayPeriodExpired ∧ ¬ opinionTransmittedWithinPeriod

/-- O-9, s. 205. Ministerial package and required information. -/
def boundaryApplicationDocumentsToMinisterComplete (certifiedBylawCopy suppliedRequiredDocuments suppliedRequiredInformation : Prop) : Prop := certifiedBylawCopy ∧ suppliedRequiredDocuments ∧ suppliedRequiredInformation

/-- O-9, s. 206. Prior approval of survey plan before ministerial order. -/
def ministerMayGrantWaterBoundaryOrder (applicationForWaterBoundaryChange priorPlanApprovalByNaturalResourcesMinister : Prop) : Prop := applicationForWaterBoundaryChange ∧ priorPlanApprovalByNaturalResourcesMinister

/-- O-9, s. 207. Gazette notice and approved source of description. -/
def waterBoundaryGazetteNoticeCompliant (inGazette containsDescriptionPreparedByNaturalResourcesMinister : Prop) : Prop := inGazette ∧ containsDescriptionPreparedByNaturalResourcesMinister

/-- O-9, s. 208. Effective date as publication or valid later date. -/
def waterBoundaryEffectiveDate (gazetteDate : Nat) (laterDateSpecified : Option Nat) : Nat := laterDateSpecified.getD gazetteDate

/-- O-9, s. 209. Clerk must give local notice upon Gazette publication as soon as possible. -/
def waterBoundaryPublicationNoticeRequired (gazetteNoticePublished : Prop) : Prop := gazetteNoticePublished

/-- O-9, s. 210. Local request to revise boundary description and surveyor requirement. -/
def boundaryDescriptionRevisionRequestCompliant (localCouncilResolution includesSurveyorBoundaryDescription : Prop) : Prop := localCouncilResolution ∧ includesSurveyorBoundaryDescription

/-- O-9, s. 210.1. Transmission package. -/
def boundaryRevisionPackageCompliant (certifiedResolution originalSurveyDescription originalSurveyPlan : Prop) : Prop := certifiedResolution ∧ originalSurveyDescription ∧ originalSurveyPlan

/-- O-9, s. 210.2. Mandatory Gazette publication. -/
def mustPublishRevisedBoundaryDescription (preparedByNaturalResourcesMinister : Prop) : Prop := preparedByNaturalResourcesMinister

/-- O-9, s. 210.3. Effect from publication. -/
def revisedBoundaryDescriptionOperative (ministerPreparedDescription gazetteNoticePublished : Prop) : Prop := ministerPreparedDescription ∧ gazetteNoticePublished

/-- O-9, s. 210.3.1. Discretion to switch between C-19 and C-27.1 on request. -/
def ministerMayChangeLegislativeAuthority (localMunicipalityRequests governedByOppositeMunicipalStatute : Prop) : Prop := localMunicipalityRequests ∧ governedByOppositeMunicipalStatute

/-- O-9, s. 210.3.2. Certified resolution required for transmission. -/
def requiredLegislativeAuthorityResolutionTransmission (certifiedResolutionAuthorizesApplication : Prop) : Prop := certifiedResolutionAuthorizesApplication

/-- O-9, s. 210.3.3. All three notice contents. -/
def legislativeAuthorityPublicNoticeContent (statesProposedChange statesThirtyDayWrittenObjectionRight statesObjectionAddress : Prop) : Prop := statesProposedChange ∧ statesThirtyDayWrittenObjectionRight ∧ statesObjectionAddress

/-- O-9, s. 210.3.4. Written objections within 30 days. -/
def legislativeAuthorityObjectionTimely (writtenObjectionSubmittedToMinister : Prop) (daysAfterPublication : Nat) : Prop := writtenObjectionSubmittedToMinister ∧ daysAfterPublication ≤ 30

/-- O-9, s. 210.3.5. Written notice to municipality for timely objections. -/
def ministerMustNotifyMunicipalityOfAuthorityObjection (receivedWithinPrescribedPeriod : Prop) : Prop := receivedWithinPrescribedPeriod

/-- O-9, s. 210.3.6. Commission municipale public hearing trigger. -/
def commissionMustHoldAuthorityHearing (ministerRequestsPublicHearing : Prop) : Prop := ministerRequestsPublicHearing

/-- O-9, s. 210.3.7. Dual transmission requirements. -/
def authorityHearingReportTransmissionComplete (commissionTransmitsReportToMinister ministerSendsCertifiedCopyToMunicipality : Prop) : Prop := commissionTransmitsReportToMinister ∧ ministerSendsCertifiedCopyToMunicipality

/-- O-9, s. 210.3.8. Municipal payment of expenses from referendum ordered by Minister. -/
def authorityReferendumExpensesPayableByMunicipality (ministerOrderedConsultation qualifyingReferendumExpenses : Prop) : Prop := ministerOrderedConsultation ∧ qualifyingReferendumExpenses

/-- O-9, s. 210.3.9. Minister may prescribe conditions. -/
def ministerMayPrescribeAuthorityChangeConditions (decisionOrdersLegislativeAuthorityChange : Prop) : Prop := decisionOrdersLegislativeAuthorityChange

/-- O-9, s. 210.3.10. Gazette commencement or lawful later date subject to imposed conditions. -/
def legislativeAuthorityChangeEffective (noticePublished effectiveDateReached applicableConditionsMet : Prop) : Prop := noticePublished ∧ effectiveDateReached ∧ applicableConditionsMet

/-- O-9, s. 210.3.11. Prompt local public notice after change. -/
def localAuthorityChangeNoticeRequired (municipalityNowGovernedByNewAct : Prop) : Prop := municipalityNowGovernedByNewAct

/-- O-9, s. 210.3.12. Both mandatory name-and-authority combinations. -/
def legislativeAuthorityAndNameApplicationsCompatible (codeMunicipalityRequestsVille c19MunicipalityRequestsAuthorityChange combinedAuthorityApplication combinedNameChangeRemovingVille : Prop) : Prop := (codeMunicipalityRequestsVille → combinedAuthorityApplication) ∧ (c19MunicipalityRequestsAuthorityChange → combinedNameChangeRemovingVille)

/-- O-9, s. 210.4. Territorial scope with two exclusions. -/
def rcmTitleTerritoryCovered (inQuebec northOf55thParallel withinJamesBayDevelopmentSchedule : Prop) : Prop := inQuebec ∧ ¬ northOf55thParallel ∧ ¬ withinJamesBayDevelopmentSchedule

/-- O-9, s. 210.5. Membership through inhabitants and ratepayers. -/
def rcmComposition (inhabitant ratepayer withinJurisdiction : Prop) : Prop := withinJurisdiction ∧ (inhabitant ∨ ratepayer)

/-- O-9, s. 210.6. Required title and place-name components. -/
def rcmNameComplies (includesRequiredFrenchDesignation includesPlaceName : Prop) : Prop := includesRequiredFrenchDesignation ∧ includesPlaceName

/-- O-9, s. 210.7. Government order route even absent Commission approval. -/
def governmentMayAssignNewRCMName (newRCM assignedByGovernmentOrder : Prop) : Prop := newRCM ∧ assignedByGovernmentOrder

/-- O-9, s. 210.8. Ministerial authority on RCM application. -/
def ministerMayChangeRCMName (rcmAppliedForChange : Prop) : Prop := rcmAppliedForChange

/-- O-9, s. 210.9. Presumed toponymy approval after 60 days. -/
def rcmNameApprovalPresumed (commissionReceivedCertifiedResolution sixtyDayPeriodExpired writtenOpinionTransmittedWithinPeriod : Prop) : Prop := commissionReceivedCertifiedResolution ∧ sixtyDayPeriodExpired ∧ ¬ writtenOpinionTransmittedWithinPeriod

/-- O-9, s. 210.10. Send certified resolution to each constituent local clerk. -/
def rcmMustSendNameResolutionToLocalClerks (localMunicipalityWithinRCM : Prop) : Prop := localMunicipalityWithinRCM

/-- O-9, s. 210.11. Resolution and opinion or certification of silence. -/
def rcmNamePackageToMinisterComplete (certifiedResolution commissionOpinion certificateOfFailureToTransmitOpinion : Prop) : Prop := certifiedResolution ∧ (commissionOpinion ∨ certificateOfFailureToTransmitOpinion)

/-- O-9, s. 210.12. Required contents on publication requested by Minister. -/
def rcmNamePublicNoticeContent (statesProposedName statesThirtyDayWrittenObjectionRight statesObjectionAddress : Prop) : Prop := statesProposedName ∧ statesThirtyDayWrittenObjectionRight ∧ statesObjectionAddress

/-- O-9, s. 210.13. Written objection within 30 days. -/
def rcmNameObjectionTimely (writtenObjectionSubmittedToMinister : Prop) (daysAfterPublication : Nat) : Prop := writtenObjectionSubmittedToMinister ∧ daysAfterPublication ≤ 30

/-- O-9, s. 210.14. Written notice to RCM for timely objections. -/
def ministerMustNotifyRCMOfNameObjection (receivedWithinPrescribedPeriod : Prop) : Prop := receivedWithinPrescribedPeriod

/-- O-9, s. 210.15. Commission municipale public hearing trigger. -/
def commissionMustHoldRCMNameHearing (ministerRequestsPublicHearing : Prop) : Prop := ministerRequestsPublicHearing

/-- O-9, s. 210.16. Report and certified-copy transmissions to all statutory recipients. -/
def rcmNameHearingReportTransmissionComplete (commissionSendsReportToMinister certifiedCopySentToRCMCouncil certifiedCopySentToToponymyCommission : Prop) : Prop := commissionSendsReportToMinister ∧ certifiedCopySentToRCMCouncil ∧ certifiedCopySentToToponymyCommission

end QuebecLaw.MunicipalTerritory.Provisions281To320
