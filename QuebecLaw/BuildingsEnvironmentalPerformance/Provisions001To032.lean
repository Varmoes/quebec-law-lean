namespace QuebecLaw.BuildingsEnvironmentalPerformance.Provisions001To032

/-- Section 1. Illustrative environmental performance characteristics. -/
inductive PerformanceCharacteristic where
  | carbonFootprint | energyUseAndTiming | energyProduced | sustainableMobilityEquipment
  deriving DecidableEq

/-- Section 2. The definition includes a qualifying structure and a part of one. -/
def isBuilding (sheltersOrReceivesOrIntendedTo equipmentAndComponentsConsumeEnergy
    partOfQualifyingStructure : Prop) : Prop :=
  (sheltersOrReceivesOrIntendedTo ∧ equipmentAndComponentsConsumeEnergy) ∨ partOfQualifyingStructure

def dividedCoownershipOwner (immovableInDividedCoownership isSyndicate isCoowner : Prop) : Prop :=
  immovableInDividedCoownership ∧ (isSyndicate ∨ isCoowner)

/-- Section 3. The State is bound. -/
def bindsState : Prop := True

/-- Section 4. Declaration and report obligations follow regulatory designation. -/
def reportingComplies (designatedOwnerPublicBodyOrDistributor declaredPrescribedInformation
    obtainedRecognizedVerificationReport providedVerificationReport isEnergyDistributor
    operatesConsumptionInformationPlatform : Prop) : Prop :=
  designatedOwnerPublicBodyOrDistributor →
    declaredPrescribedInformation ∧ obtainedRecognizedVerificationReport ∧
      providedVerificationReport ∧ (isEnergyDistributor → operatesConsumptionInformationPlatform)

/-- Section 5. Government regulation determines which buildings receive a rating. -/
def ratingRequired (buildingDeterminedByRegulation : Prop) : Prop :=
  buildingDeterminedByRegulation

/-- Section 6. Owner submission under the regulated method and terms. -/
def ownerRatingSubmissionComplies (sentRatingToMinister usedPrescribedMethodAndTerms : Prop) :
    Prop :=
  sentRatingToMinister ∧ usedPrescribedMethodAndTerms

/-- Section 7. The filing clock runs from notification of the Minister-assigned rating. -/
def bureauRatingReviewApplicationComplies (ministerAssignedUnderSection6
    ownerAppliedInWritingToReviewBureau : Prop) (daysAfterNotification : Nat) : Prop :=
  ministerAssignedUnderSection6 ∧ ownerAppliedInWritingToReviewBureau ∧
    daysAfterNotification ≤ 30

/-- Section 8. Any of four statutory heritage classifications triggers special standards. -/
def heritageSpecialStandardsRequired (classifiedOrRecognizedImmovable
    heritageImmovableOnCoveredHeritageSite section120Inventory nationalHeritageSite : Prop) : Prop :=
  classifiedOrRecognizedImmovable ∨ heritageImmovableOnCoveredHeritageSite ∨
    section120Inventory ∨ nationalHeritageSite

/-- Section 9. A regulated report must be made by a recognized party at the owner's expense. -/
def performanceReportComplies (standardApplies prescribedCaseAndConditions
    reportByRecognizedPersonOrBody atOwnerExpense : Prop) : Prop :=
  standardApplies ∧ prescribedCaseAndConditions → reportByRecognizedPersonOrBody ∧ atOwnerExpense

/-- Section 10. Regulations designate when a construction-work standard must be followed. -/
def constructionStandardApplies (standardEstablished prescribedCaseAndConditions : Prop) : Prop :=
  standardEstablished ∧ prescribedCaseAndConditions

/-- Section 11. Public interest or exceptional circumstances supply substantive grounds. -/
def ratingExemptionMayBeGranted (prescribedCaseAndConditions publicInterest
    exceptionalCircumstances : Prop) : Prop :=
  prescribedCaseAndConditions ∧ (publicInterest ∨ exceptionalCircumstances)

/-- Section 12. A proposed program must undertake measures for achievement in reasonable time. -/
def correctiveProgramMayBeSubmitted (demonstratedExceptionalInability
    prescribedTermsMet undertakesMeasuresToAchieveRatingWithinReasonableTime : Prop) : Prop :=
  demonstratedExceptionalInability ∧ prescribedTermsMet ∧
    undertakesMeasuresToAchieveRatingWithinReasonableTime

def temporaryStandardReliefApplies (approvedProgramInEffect standardTargetedByProgram : Prop) :
    Prop :=
  approvedProgramInEffect ∧ standardTargetedByProgram

/-- Section 13. Either qualifying ground supports discretionary termination. -/
def correctiveProgramMayBeTerminated (significantNoncompliance repeatedNoncompliance : Prop) :
    Prop :=
  significantNoncompliance ∨ repeatedNoncompliance

/-- Section 14. Approval/refusal under section 12(2) or termination under section 13. -/
def correctiveReviewApplicationComplies (eligibleDecision compliedWithRegulatoryTerms : Prop)
    (daysAfterNotification : Nat) : Prop :=
  eligibleDecision ∧ compliedWithRegulatoryTerms ∧ daysAfterNotification ≤ 30

/-- Section 15. Opportunity to submit, written reasons, notice and tribunal rights. -/
def reviewProcedureComplies (dealtWithPromptly gaveOpportunityForObservationsAndApplicableDocuments
    decidedOnRecordOrOtherNecessaryProcedure writtenWithReasons promptlyNotified
    mentionsRightToContestBeforeTribunal : Prop) : Prop :=
  dealtWithPromptly ∧ gaveOpportunityForObservationsAndApplicableDocuments ∧
    decidedOnRecordOrOtherNecessaryProcedure ∧ writtenWithReasons ∧ promptlyNotified ∧
    mentionsRightToContestBeforeTribunal

/-- Section 16. Tribunal deadline and available dispositions. -/
def tribunalFilingWithinTime (daysAfterNotification : Nat) : Prop :=
  daysAfterNotification ≤ 30

inductive ReviewDisposition where
  | confirm | quash | amend
  deriving DecidableEq

/-- Section 17. Public access excludes the two specified safety-related classes. -/
def registerInformationPublic (inRegister isCoveredViolenceServiceAddress
    isOwnerNameOrAddressCoveredBySafetyRequest : Prop) : Prop :=
  inRegister ∧ ¬ isCoveredViolenceServiceAddress ∧ ¬ isOwnerNameOrAddressCoveredBySafetyRequest

/-- Section 18. Posting and disclosure are independently prescribed. -/
def ratingCommunicationComplies (postingPrescribed disclosurePrescribed ratingPosted
    ratingDisclosedToThirdPerson : Prop) : Prop :=
  (postingPrescribed → ratingPosted) ∧ (disclosurePrescribed → ratingDisclosedToThirdPerson)

/-- Section 19. Regulatory trigger for the owner to install a measuring tool. -/
def meteringToolRequired (prescribedBuildingOwnerCase : Prop) : Prop :=
  prescribedBuildingOwnerCase

/-- Section 20. Chapter II of M-11.6 applies for the Act or its regulations. -/
inductive ChapterIIProceeding where
  | inspection | investigation | noticeOfExecution

def enforcementChapterIIApplies (_ : ChapterIIProceeding) (forActOrRegulations : Prop) : Prop :=
  forActOrRegulations

/-- Section 21. Statutory inspection authority for an authorized municipal inspector. -/
def municipalInspectorAuthorityApplies (municipalityChargedWithEnforcement inspectorAuthorized
    forCoveredRegulation : Prop) : Prop :=
  municipalityChargedWithEnforcement ∧ inspectorAuthorized ∧ forCoveredRegulation

/-- Section 22. Cross-reference for imposition of a monetary administrative penalty. -/
def enforcementChapterIIIApplies (penaltyImpositionForActOrRegulationNoncompliance : Prop) : Prop :=
  penaltyImpositionForActOrRegulationNoncompliance

/-- Section 23. Statutory eligibility is distinct from the decision to impose a penalty. -/
def statutoryPenaltyMayBeImposed (breachSection4 breachOwnerSubmissionSection6
    breachPostingOrDisclosureSection18 : Prop) : Prop :=
  breachSection4 ∨ breachOwnerSubmissionSection6 ∨ breachPostingOrDisclosureSection18

def statutoryPenaltyAmount (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- Section 24. Municipal designation and territorial connection are cumulative. -/
def municipalPenaltyMayBeImposed (regulationEnforceableByMunicipality breachPenaltyEligible
    municipalityDesignated breachInTerritory concurrentMinisterialPenaltyOnSamePersonFactsAndDay :
    Prop) : Prop :=
  regulationEnforceableByMunicipality ∧ breachPenaltyEligible ∧ municipalityDesignated ∧
    breachInTerritory ∧ ¬ concurrentMinisterialPenaltyOnSamePersonFactsAndDay

/-- Section 25. Cross-reference to the general penal provisions. -/
def enforcementChapterVApplies (statutoryPenalChapter regulatoryPenalProvision : Prop) : Prop :=
  statutoryPenalChapter ∨ regulatoryPenalProvision

/-- Section 26. Fines distinguish natural persons from all other cases. -/
def fineRangeApplies (breachSection4 breachSection6 breachSection18 : Prop)
    (naturalPerson : Bool) (amount : Nat) : Prop :=
  (breachSection4 ∨ breachSection6 ∨ breachSection18) ∧
    (if naturalPerson then 1000 ≤ amount ∧ amount ≤ 100000
      else 3000 ≤ amount ∧ amount ≤ 600000)

/-- Section 27. Municipal prosecution requires municipal administration and territorial offence. -/
def municipalProsecutionAuthorized (regulatoryOffenceUnderMunicipalAdministration
    offenceInTerritory : Prop) : Prop :=
  regulatoryOffenceUnderMunicipalAdministration ∧ offenceInTerritory

/-- Section 28. Cross-reference for ministerial collection claims. -/
def enforcementChapterVIApplies (ministerialRecoveryClaimForAmountsOwedUnderActOrRegulations :
    Prop) : Prop :=
  ministerialRecoveryClaimForAmountsOwedUnderActOrRegulations

/-- Section 29. Regulatory authorization, ministerial order publication and effective date. -/
def delegationEffectiveDateComplies (regulatoryAuthorityAndTermsSatisfied
    laterDateSpecifiedInOrder : Prop) (gazettePublication effectiveDate : Nat) : Prop :=
  regulatoryAuthorityAndTermsSatisfied ∧
    ((¬ laterDateSpecifiedInOrder ∧ effectiveDate = gazettePublication) ∨
      (laterDateSpecifiedInOrder ∧ gazettePublication < effectiveDate))

/-- Section 30. Archived text is deferred. This trigger requires verified commencement. -/
def municipalProvisionDeemedUnwrittenUnderSection30 (verifiedCommencement
    concernsEnvironmentalPerformance stricter sameCalculationMethodAndTerms differentMatter :
    Prop) : Prop :=
  verifiedCommencement ∧ concernsEnvironmentalPerformance ∧
    ¬ ((stricter ∧ sameCalculationMethodAndTerms) ∨ differentMatter)

/-- Section 31. The energy-capacity route is independent of the deferred section 30. -/
def municipalProvisionInoperativeUnderSection31 (concernsEnvironmentalPerformance
    couldImpactEnergySupply ministerApprovedAfterFavourableEconomyOpinion : Prop) : Prop :=
  concernsEnvironmentalPerformance ∧ couldImpactEnergySupply ∧
    ¬ ministerApprovedAfterFavourableEconomyOpinion

/-- Section 32. The Minister as named by the archived Act. -/
def responsibleMinister : String := "Minister of Sustainable Development, Environment and Parks"

end QuebecLaw.BuildingsEnvironmentalPerformance.Provisions001To032
