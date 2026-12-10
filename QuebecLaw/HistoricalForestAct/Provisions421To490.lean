namespace QuebecLaw.HistoricalForestAct.Provisions421To490

/-- F-4.1 s. 164. Permit requirement for regulated wood processing plants. -/
def historicalWoodPlantPermitRequired (plantInRegulatedClass : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (plantInRegulatedClass)

/-- F-4.1 s. 165. Issuance prerequisites. -/
def historicalWoodPlantPermitIssueCore (dutiesPaid prescribedConditionsMet : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (dutiesPaid ∧ prescribedConditionsMet)

/-- F-4.1 s. 166. Written notice within 60 days of covered transaction. -/
def historicalWoodPlantControlChangeNoticeComplies (daysAfterTransaction : Nat) (coveredControlChange
    writtenNoticeToMinister : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredControlChange ∧ writtenNoticeToMinister ∧
    daysAfterTransaction ≤ 60)

/-- F-4.1 s. 167. Covered recipients of ministerial sworn origin demand. -/
def historicalTimberOriginDeclarationDemandPermitted (permitHolderUsesUnprocessedTimber
    engagedInUnprocessedTimberBusiness : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolderUsesUnprocessedTimber ∨
    engagedInUnprocessedTimberBusiness)

/-- F-4.1 s. 168. Register and annual certified copy. -/
def historicalWoodPlantRegisterDutyComplies (registerMeetsPrescribedRequirements
    certifiedCopySentForApplicableAnnualPeriod : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ (registerMeetsPrescribedRequirements ∧
    certifiedCopySentForApplicableAnnualPeriod)

/-- F-4.1 s. 169. Information transmission with section 168 register copy. -/
def historicalWoodPlantSupplementaryInformationDutyComplies (ministerRequestedInformationForAct
    informationSentWithRegisterCopy : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (ministerRequestedInformationForAct →
    informationSentWithRegisterCopy)

/-- F-4.1 s. 169.1. Statutory access gate. -/
def historicalWoodPlantVerifierAccessCore (authorizedByMinister reasonableTime
    reasonableCauseNecessaryInformationKeptThere : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (authorizedByMinister ∧ reasonableTime ∧
    reasonableCauseNecessaryInformationKeptThere)

/-- F-4.1 s. 169.2. Identification and certificate on request. -/
def historicalWoodPlantVerifierCredentialsComply (requested identifiedSelf
    showedMinisterSignedCertificate : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (requested → identifiedSelf ∧ showedMinisterSignedCertificate)

/-- F-4.1 s. 170. Noncompliance and procedural prerequisites. -/
def historicalWoodPlantPermitSanctionProcedureCore (observationDays : Nat) (titleNoncompliance
    priorWrittenNoticeUnderAdministrativeJusticeAct : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (titleNoncompliance ∧
    priorWrittenNoticeUnderAdministrativeJusticeAct ∧ 30 ≤ observationDays)

/-- F-4.1 s. 170.1. Reservation agreement gate. -/
def historicalStandingTimberReservationAvailable (constructionOrConsumptionIncreasePlanned
    ministerConsidersSupplySufficientAndProductionRespected : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (constructionOrConsumptionIncreasePlanned ∧
    ministerConsidersSupplySufficientAndProductionRespected)

/-- F-4.1 s. 171. Rulemaking scope. -/
def historicalForestStandardRulemakingCore (governmentRegulation appliesToStateForests
    coveredStandardSubject : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentRegulation ∧ appliesToStateForests ∧
    coveredStandardSubject)

/-- F-4.1 s. 171.1. 45-day draft consultation. -/
def historicalIndigenousAdaptationConsultationComplies (daysBetweenSubmissionAndMakingRegulation : Nat)
    (draftSubmittedToConcernedCommunitiesForOpinion : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (draftSubmittedToConcernedCommunitiesForOpinion ∧ 45 ≤
    daysBetweenSubmissionAndMakingRegulation)

/-- F-4.1 s. 172. Delegated rulemaking outline. -/
def historicalForestRulesRegulationCore (governmentRegulation coveredEnumeratedSubject : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentRegulation ∧ coveredEnumeratedSubject)

/-- F-4.1 s. 172.1. Revenue Minister advice prerequisite. -/
def historicalEligibleExpenseRegulationRecommendationComplies (obtainedRevenueMinisterAdvice
    submittedAdviceWithRecommendation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (obtainedRevenueMinisterAdvice ∧ submittedAdviceWithRecommendation)

/-- F-4.1 s. 172.2. Funding regulation authority. -/
def historicalForestFundingRegulationCore (governmentRegulation
    necessaryToEstablishOrImplementSection124Point37Program : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (governmentRegulation ∧
    necessaryToEstablishOrImplementSection124Point37Program)

/-- F-4.1 s. 172.3. Discretionary punitive damages in addition to compensatory damages. -/
def historicalExceptionalForestPunitiveDamagesAvailable (liableForDamageToClassifiedExceptionalForest :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (liableForDamageToClassifiedExceptionalForest)

/-- F-4.1 s. 173. Unauthorized timber offence elements. -/
def historicalUnauthorizedTimberOffenceGround (onStateLand lacksManagementPermit
    coveredTimberOrTreeActivity : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (onStateLand ∧ lacksManagementPermit ∧ coveredTimberOrTreeActivity)

/-- F-4.1 s. 174. Out-of-area cutting offence ground. -/
def historicalOutOfAreaCuttingOffenceGround (permitHolderOrEntrustedThirdParty
    cutsOutsideApplicableAuthorizedArea : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolderOrEntrustedThirdParty ∧
    cutsOutsideApplicableAuthorizedArea)

/-- F-4.1 s. 175. Volume and species offence grounds. -/
def historicalUnauthorizedVolumeOrSpeciesOffenceGround (permitHolder exceedsAuthorizedVolume
    harvestedUnauthorizedSpecies : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolder ∧ (exceedsAuthorizedVolume ∨
    harvestedUnauthorizedSpecies))

/-- F-4.1 s. 176. First-paragraph shipment offence and authorization exception. -/
def historicalObjectionableShipmentOffenceFirstParagraph (permitHolder
    shippedOrAllowedShipmentOfAuthorizedTimber unauthorizedPlantDestination section43Point2Authorization
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolder ∧ shippedOrAllowedShipmentOfAuthorizedTimber ∧
    unauthorizedPlantDestination ∧ ¬ section43Point2Authorization)

/-- F-4.1 s. 177. Residual permit or plan offence. -/
def historicalForestPermitOrPlanOffenceGround (permitHolderOrEntrustedThirdParty stateLandForestActivity
    contravenesPermitOrBindingPlan otherwisePunishable : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolderOrEntrustedThirdParty ∧ stateLandForestActivity ∧
    contravenesPermitOrBindingPlan ∧ ¬ otherwisePunishable)

/-- F-4.1 s. 178. Section 25.1 order offence. -/
def historicalForestComplianceOrderOffenceGround (permitHolder
    failedToComplyWithSection25Point1OrderOrFollowUp : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolder ∧ failedToComplyWithSection25Point1OrderOrFollowUp)

/-- F-4.1 s. 179. First-paragraph noncompliance. -/
def historicalDelegatedForestWorkOffenceGround (permitHolder contravenedFirstParagraphOf26Point1 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (permitHolder ∧ contravenedFirstParagraphOf26Point1)

/-- F-4.1 s. 180. Three statutory grounds. -/
def historicalShoreOrWaterbedOffenceGround (contravenesSection27 contravenesSection28
    contravenesSection28Point1 : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (contravenesSection27 ∨ contravenesSection28 ∨
    contravenesSection28Point1)

/-- F-4.1 s. 181. First-paragraph statutory and regulatory grounds. -/
def historicalForestTreeStandardsOffenceGround (violated28Point2 violatedRelevantRegulatoryStandard :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violated28Point2 ∨ violatedRelevantRegulatoryStandard)

/-- F-4.1 s. 182. Three forest road offence grounds. -/
def historicalForestRoadOffenceGround (breached31OrItsAuthorization breached32OrPermitRoadTerms
    damagedStateForestRoad : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (breached31OrItsAuthorization ∨ breached32OrPermitRoadTerms ∨
    damagedStateForestRoad)

/-- F-4.1 s. 183. Road access and cross-reference offences. -/
def historicalForestRoadAccessOffenceGround (violatedSection33AccessRestriction violatedSection34 :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violatedSection33AccessRestriction ∨ violatedSection34)

/-- F-4.1 s. 184. First-paragraph reporting offence. -/
def historicalSugarBushReportingOffenceFirstParagraph (sugarBushManagementPermitHolder
    failedTimelyActivityReport failedApplicableSwornStatement : Prop) (verifiedHistoricalVersionApplies
    : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (sugarBushManagementPermitHolder ∧ (failedTimelyActivityReport ∨
    failedApplicableSwornStatement))

/-- F-4.1 s. 185. Penalty gate for enumerated legal duties. -/
def historicalForestSafetyOffenceGround (violatedEnumeratedFireOrAccessObligation : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violatedEnumeratedFireOrAccessObligation)

/-- F-4.1 s. 186. Seedling offence grounds. -/
def historicalSeedlingOffenceGround (prematureNonOrnamentalUseOrSale violatedSection151Or152 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (prematureNonOrnamentalUseOrSale ∨ violatedSection151Or152)

/-- F-4.1 s. 186.1. Shipment offence. -/
def historicalExternalTimberShipmentOffenceGround
    (shippedIncompletelyProcessedQuebecPublicLandTimberOutsideQuebec lacksRequiredOrderOrViolatesIt :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (shippedIncompletelyProcessedQuebecPublicLandTimberOutsideQuebec ∧
    lacksRequiredOrderOrViolatesIt)

/-- F-4.1 s. 186.2. Covered wood plant breach and thirty-day notice timing. -/
def historicalWoodPlantPenaltyAppliesAfterNotice (daysAfterNoticeSent : Nat) (coveredNoncompliance
    authorizedRepresentativeSentComplianceNotice : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredNoncompliance ∧
    authorizedRepresentativeSentComplianceNotice ∧ 30 ≤ daysAfterNoticeSent)

/-- F-4.1 s. 186.3. Regulatory-standard offence only. -/
def historicalForestCutOrSalvageStandardOffenceGround (violatedPrescribedCutOrTreatmentStandard : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violatedPrescribedCutOrTreatmentStandard)

/-- F-4.1 s. 186.4. Specified regulatory standards only. -/
def historicalForestProtectionStandardOffenceGround (violatedRegulatoryStandardUnder171Points3To6 :
    Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violatedRegulatoryStandardUnder171Points3To6)

/-- F-4.1 s. 186.5. Regulatory regeneration standards only. -/
def historicalForestRegenerationStandardOffenceGround (violated171Point9RegulatoryStandard : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (violated171Point9RegulatoryStandard)

/-- F-4.1 s. 186.6. Cross-reference offence. -/
def historicalForestSection205OffenceGround (contravenedSection205 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (contravenedSection205)

/-- F-4.1 s. 186.7. First paragraph, subparagraph 1 only. -/
def historicalForestSugarBushFalseReportOffenceGround (coveredSugarBushPermitHolder
    submittedRequiredActivityReportOrSwornStatement knowinglyFalseOrMisleadingEntry : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredSugarBushPermitHolder ∧
    submittedRequiredActivityReportOrSwornStatement ∧ knowinglyFalseOrMisleadingEntry)

/-- F-4.1 s. 186.8. First listed inspector offence only. -/
def historicalForestInspectorInterferenceOffenceCore (coveredInspector actingInOfficialFunctions
    hindered refusedRequiredDocumentOrInformation knowinglyFalseOrMisleadingInformation
    refusedReasonableAssistance : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredInspector ∧ actingInOfficialFunctions ∧ (hindered ∨
    refusedRequiredDocumentOrInformation ∨ knowinglyFalseOrMisleadingInformation ∨
    refusedReasonableAssistance))

/-- F-4.1 s. 186.9. Three selectable ranges for designated regulatory offences. -/
def historicalForestRegulatoryOffenceFineInRange (dollars : Nat) (designatedRangeOne designatedRangeTwo
    designatedRangeThree : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ ((designatedRangeOne ∧ 200 ≤ dollars ∧ dollars ≤ 1000) ∨
    (designatedRangeTwo ∧ 500 ≤ dollars ∧ dollars ≤ 2000) ∨ (designatedRangeThree ∧ 1000 ≤ dollars ∧
    dollars ≤ 5000))

/-- F-4.1 s. 186.10. Recidivism doubling and exception. -/
def historicalForestRepeatFineDoublingApplies (repeatOffence fineUnderSection186Point1 : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (repeatOffence ∧ ¬ fineUnderSection186Point1)

/-- F-4.1 s. 186.11. Override minimum for enumerated offences. -/
def historicalForestFineFloorApplies (fineDollars : Nat) (convictedUnderEnumeratedProvision : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (convictedUnderEnumeratedProvision → 200 ≤ fineDollars)

/-- F-4.1 s. 186.12. Required considerations. -/
def historicalForestSentencingFactorsConsidered (damageGravity fragilityOfForestOrResources
    gainOrAdvantages : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (damageGravity ∧ fragilityOfForestOrResources ∧ gainOrAdvantages)

/-- F-4.1 s. 186.13. Notice or appearance gate for discretionary remedy. -/
def historicalForestRemedialOrderAvailable (convictionSupportsRequestedRemedy priorNoticeForwarded
    defendantBeforeJudge : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (convictionSupportsRequestedRemedy ∧ (priorNoticeForwarded ∨
    defendantBeforeJudge))

/-- F-4.1 s. 186.14. Derivative liability independent of prosecution of entity. -/
def historicalForestRepresentativeLiabilityCore (coveredRepresentativeEmployerOrPrincipal
    qualifyingForestOffence failedReasonablePrevention directedAuthorizedConsentedOrParticipated : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (coveredRepresentativeEmployerOrPrincipal ∧ qualifyingForestOffence
    ∧ (failedReasonablePrevention ∨ directedAuthorizedConsentedOrParticipated))

/-- F-4.1 s. 186.15. Ordinary and false-record limitation routes. -/
def historicalForestProsecutionTimely (withinThreeYearsOfOffence withinTwoYearsOfInquiryOpening
    withinFiveYearsOfOffence underSection186Point7 : Prop) (verifiedHistoricalVersionApplies : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ ((underSection186Point7 → withinTwoYearsOfInquiryOpening ∧
    withinFiveYearsOfOffence) ∧ (¬ underSection186Point7 → withinThreeYearsOfOffence))

/-- F-4.1 s. 187. Legal seizure authority and probable circumstances. -/
def historicalForestTimberSeizureAuthorized (designatedMinisterialEmployee inspectingStateLand
    coveredCutTimber reasonableCauseOfUnlawfulCutting : Prop) (verifiedHistoricalVersionApplies : Prop)
    : Prop :=
  verifiedHistoricalVersionApplies ∧ (designatedMinisterialEmployee ∧ inspectingStateLand ∧
    coveredCutTimber ∧ reasonableCauseOfUnlawfulCutting)

/-- F-4.1 s. 188. Additional authority for inseparable mixed timber, within prior seizure context. -/
def historicalForestMixedTimberSeizureAuthorized (mixedWithTimberBelievedCutWithoutPermit
    impossibleOrVeryDifficultToDistinguish : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (mixedWithTimberBelievedCutWithoutPermit ∧
    impossibleOrVeryDifficultToDistinguish)

/-- F-4.1 s. 189. Required minimum seizure record particulars. -/
def historicalForestSeizureRecordCore (recordsGroundsPlaceDateAndTime timberQuantityAndDescription
    personOrAbsence identityInformationForInterestedPersons seizorNameAndCapacity : Prop)
    (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (recordsGroundsPlaceDateAndTime ∧ timberQuantityAndDescription ∧
    personOrAbsence ∧ identityInformationForInterestedPersons ∧ seizorNameAndCapacity)

/-- F-4.1 s. 190. Delivery or conspicuous notice routes. -/
def historicalForestSeizureNoticeComplies (personPresent duplicateRemittedToProperPerson
    conspicuousNoticeOfSeizureAndRecordLocation : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop
    :=
  verifiedHistoricalVersionApplies ∧ ((personPresent → duplicateRemittedToProperPerson) ∧ (¬
    personPresent → conspicuousNoticeOfSeizureAndRecordLocation))

/-- F-4.1 s. 191. Custodian assignment. -/
def historicalForestSeizedTimberCustodyComplies (introducedAsEvidence courtClerkCustody employeeCustody
    : Prop) (verifiedHistoricalVersionApplies : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ ((introducedAsEvidence → courtClerkCustody) ∧ (¬
    introducedAsEvidence → employeeCustody))

/-- F-4.1 s. 192. Unclaimed timber sale route. -/
def historicalForestUnclaimedTimberSaleAuthorizationCore (daysSinceNotice : Nat) (timberSeized
    judgeAuthorized mixedTimberUnder188 noClaimSinceNotice : Prop) (verifiedHistoricalVersionApplies :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ (timberSeized ∧ judgeAuthorized ∧ ¬ mixedTimberUnder188 ∧ 7 <
    daysSinceNotice ∧ noClaimSinceNotice)

end QuebecLaw.HistoricalForestAct.Provisions421To490
