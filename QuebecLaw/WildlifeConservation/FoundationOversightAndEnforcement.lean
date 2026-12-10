namespace QuebecLaw.WildlifeConservation.FoundationOversightAndEnforcement

def foundationDocumentAuthentic (originatesFromFoundationOrItsRecords
    signedOrCertifiedBySection156Person : Prop) : Prop :=
  originatesFromFoundationOrItsRecords ∧ signedOrCertifiedBySection156Person

def foundationFiscalYearEnd : Nat × Nat := (3, 31)

def foundationAnnualFilingCompliant (byJuly31 statementsAndManagementReportSent
    prescribedContentIncluded : Prop) : Prop :=
  byJuly31 ∧ statementsAndManagementReportSent ∧ prescribedContentIncluded

def ministerTablingCompliant (assemblyInSession : Bool) (daysSinceReceipt daysSinceNextSitting :
    Nat) : Prop :=
  (if assemblyInSession then daysSinceReceipt else daysSinceNextSitting) ≤ 30

def foundationAuditCompliant (annualAuditorGeneralAudit governmentOrderedAuditPerformedIfRequired
    reportAccompaniesStatementsAndManagementReport : Prop) : Prop :=
  annualAuditorGeneralAudit ∧ governmentOrderedAuditPerformedIfRequired ∧
    reportAccompaniesStatementsAndManagementReport

def wildlifePanelsEstablishedCompliantly (nationalAndRegionalPanels compositionAndRegionalScope
    noticePublishedInGazetteAndWebsite : Prop) : Prop :=
  nationalAndRegionalPanels ∧ compositionAndRegionalScope ∧ noticePublishedInGazetteAndWebsite

def wildlifePanelAdviceRequired (submittedByAuthorizedRequester wildlifeConservationOrDevelopment :
    Prop) : Prop :=
  submittedByAuthorizedRequester ∧ wildlifeConservationOrDevelopment

def governmentRegulationAuthority (coveredByOperativeSection162Paragraph : Prop) : Prop :=
  coveredByOperativeSection162Paragraph

/-- The archive marks section 162.1 not in force. Federal authorization alone
cannot activate the provision. -/
def federalFisheryRegulationAuthorized (section162_1CommencementVerified
    withinFederalStatutoryScope : Prop) : Prop :=
  section162_1CommencementVerified ∧ withinFederalStatutoryScope

def ministerRegulationAuthority (coveredByOperativeSection163Paragraph : Prop) : Prop :=
  coveredByOperativeSection163Paragraph

def regulatoryPublicationException (within164FirstParagraph : Prop) : Prop :=
  within164FirstParagraph

def regulationsActExclusion (within164SecondParagraph : Prop) : Prop :=
  within164SecondParagraph

def pilotProjectDurationCompliant (originalYears extensionYears : Nat) : Prop :=
  originalYears ≤ 4 ∧ extensionYears ≤ 1

def pilotProjectFineLimitsCompliant (minimum maximum : Nat) : Prop :=
  500 ≤ minimum ∧ minimum ≤ maximum ∧ maximum ≤ 3000

def pilotProjectResultsPublicationCompliant (postedOnDepartmentWebsite withinYearFromEnd :
    Prop) : Prop :=
  postedOnDepartmentWebsite ∧ withinYearFromEnd

def precautionaryOrderPermitted (seriousOrIrreversibleThreat necessityInArea : Prop)
    (days : Nat) : Prop :=
  seriousOrIrreversibleThreat ∧ necessityInArea ∧ days ≤ 60

def precautionaryOrderEffectiveDate (gazetteDate : Nat) (laterSpecified : Option Nat) : Nat :=
  max gazetteDate (laterSpecified.getD gazetteDate)

def protectiveMeasureAuthority (seriousOrIrreversibleThreat ministerFindsMeasureNecessary
    measureWithinStatutoryClass : Prop) : Prop :=
  seriousOrIrreversibleThreat ∧ ministerFindsMeasureNecessary ∧ measureWithinStatutoryClass

def protectiveMeasureCostsClaimable (directOrIndirectMeasureCosts personHadQualifyingCustodyOrControl :
    Prop) : Prop :=
  directOrIndirectMeasureCosts ∧ personHadQualifyingCustodyOrControl

inductive Edition where
  | french | english

def individualProtectiveOrderThreat (edition : Edition) (realOrApprehended serious irreversible :
    Prop) : Prop :=
  realOrApprehended ∧
    match edition with
    | .french => serious ∨ irreversible
    | .english => serious ∧ irreversible

def individualProtectiveOrderPermitted (edition : Edition) (realOrApprehended serious irreversible coveredPerson
    noticeUnderJ3AndAtLeastFifteenDaysForObservations urgentActionRequired : Prop)
    (durationDays : Nat) : Prop :=
  individualProtectiveOrderThreat edition realOrApprehended serious irreversible ∧ coveredPerson ∧
    (noticeUnderJ3AndAtLeastFifteenDaysForObservations ∨ urgentActionRequired) ∧
    durationDays ≤ 90

def urgentOrderReviewOpportunityRequired (issuedWithoutPriorProcessForUrgency : Prop) :
    Prop := issuedWithoutPriorProcessForUrgency

def immovableOrderRegistrationRequired (issuedToOwnerOfImmovable : Prop) : Prop :=
  issuedToOwnerOfImmovable

def judicialOrderApplicationCompliant (contentiousProcedure ministerApplicant notifiedConcernedPersons
    judgeWaivesNotificationForStatutoryRisk : Prop) : Prop :=
  contentiousProcedure ∧ (ministerApplicant → notifiedConcernedPersons ∨
    judgeWaivesNotificationForStatutoryRisk)

def protectiveOrderEnforceablePendingAppeal (orderNotified appealJudgeSuspends : Prop) : Prop :=
  orderNotified ∧ ¬ appealJudgeSuspends

def individualOrderCostsClaimActive (coveredOrder contested superiorCourtPartlyOrFullyConfirms :
    Prop) : Prop :=
  coveredOrder ∧ (contested → superiorCourtPartlyOrFullyConfirms)

def substituteExecutionAtExpenseAvailable (orderNotCompliedWith : Prop) : Prop :=
  orderNotCompliedWith

def executionCostsHavePriorityAgainstImmovable (executionCostOrInterest concernedPrivateImmovable :
    Prop) : Prop :=
  executionCostOrInterest ∧ concernedPrivateImmovable

structure FineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq

inductive PenalBand where
  | section165 | section166Or171Or171_4 | section167Or167_1

def statutoryFine : PenalBand → Bool → FineRange
  | .section165, false => ⟨1000, 5000⟩
  | .section165, true => ⟨3000, 15000⟩
  | .section166Or171Or171_4, false => ⟨500, 1500⟩
  | .section166Or171Or171_4, true => ⟨1500, 4500⟩
  | .section167Or167_1, false => ⟨2500, 12500⟩
  | .section167Or167_1, true => ⟨7500, 37500⟩

def section165CustodyAvailable (qualifyingRepeat : Prop) (days : Nat) : Prop :=
  qualifyingRepeat ∧ days ≤ 90

def section167CustodyAvailable (firstThreeStatutoryGrounds : Prop) (months : Nat) : Prop :=
  firstThreeStatutoryGrounds ∧ months ≤ 12

def confiscationAvailable (convictedOfActOrRegulationOffence section16Property
    prosecutorNotifiedRelevantPartiesOrTheyAreBeforeJudge : Prop) : Prop :=
  convictedOfActOrRegulationOffence ∧ section16Property ∧
    prosecutorNotifiedRelevantPartiesOrTheyAreBeforeJudge

def confiscationAutomatic (convicted seizedAnimalPeltOrFish : Prop) : Prop :=
  convicted ∧ seizedAnimalPeltOrFish

def officerAdditionalFine (section167Band : Bool) : FineRange :=
  if section167Band then ⟨5000, 25000⟩ else ⟨2000, 10000⟩

def officerAdditionalFineEligible (officerActingInDuties qualifyingConviction
    prosecutorApplicationAttached : Prop) : Prop :=
  officerActingInDuties ∧ qualifyingConviction ∧ prosecutorApplicationAttached

def partyLiability (principalOffence knowingAidOrAdviceEncouragementIncitement : Prop) :
    Prop := principalOffence ∧ knowingAidOrAdviceEncouragementIncitement

def defaultRegulatoryFinePermitted (withinMakerAuthority noOtherSpecificPenalty subsequent : Bool)
    (fine : FineRange) : Prop :=
  withinMakerAuthority = true ∧ noOtherSpecificPenalty = true ∧ fine.minimum ≤ fine.maximum ∧
    fine.maximum ≤ (statutoryFine .section166Or171Or171_4 subsequent).maximum

def threatenedSpeciesFineMaximum (repeatOffence : Bool) : Nat :=
  if repeatOffence then 120000 else 60000

def threatenedSpeciesCustodyAvailable (offenceConcernsThreatenedOrVulnerableSpecies : Prop)
    (months : Nat) : Prop :=
  offenceConcernsThreatenedOrVulnerableSpecies ∧ months ≤ 18

def section171_2Fine (naturalPerson repeatWithinFiveYears : Bool) : FineRange :=
  match naturalPerson, repeatWithinFiveYears with
  | true, false => ⟨1000, 25000⟩
  | true, true => ⟨3000, 75000⟩
  | false, false => ⟨2000, 50000⟩
  | false, true => ⟨6000, 150000⟩

def section171_2CustodyAvailable (naturalPerson : Prop) (months : Nat) : Prop :=
  naturalPerson ∧ months ≤ 12

def privateHabitatConvictionGate (coveredViolation privateOwnerOfDemarcatedHabitat
    priorNoticeOrRegisteredBeforeAcquisition : Prop) : Prop :=
  (coveredViolation ∧ privateOwnerOfDemarcatedHabitat) → priorNoticeOrRegisteredBeforeAcquisition

def informationOffence (authorizedStatutoryRequest refusalOrNeglect
    knowinglyFalseOrMisleading toldPersonOtherThanSection12 : Prop) : Prop :=
  authorizedStatutoryRequest ∧
    (refusalOrNeglect ∨ (knowinglyFalseOrMisleading ∧ toldPersonOtherThanSection12))

def ministerRestorationAuthority (habitatConviction judgeDidNotOrderRestoration : Prop) : Prop :=
  habitatConviction ∧ judgeDidNotOrderRestoration

def judicialRestorationAuthority (habitatConviction applicationInPresenceOrPriorNotice : Prop) :
    Prop := habitatConviction ∧ applicationInPresenceOrPriorNotice

def restorationAdditionalAwardAvailable (premisesCannotBeRestored prosecutorApplies
    amountReflectsDegradation : Prop) : Prop :=
  premisesCannotBeRestored ∧ prosecutorApplies ∧ amountReflectsDegradation

def penalProceedingTimely (section128_6 : Bool)
    (withinThreeYearsOfOffence withinThreeYearsOfOfficerAscertainment withinSevenYearsOfOffence :
      Prop) : Prop :=
  if section128_6 then withinThreeYearsOfOfficerAscertainment ∧ withinSevenYearsOfOffence
  else withinThreeYearsOfOffence

def municipalProsecutionAvailable (municipalityPartyToSection128_16Agreement
    activityCoveredByAgreement section171_2Or171_4Violation : Prop) : Prop :=
  municipalityPartyToSection128_16Agreement ∧ activityCoveredByAgreement ∧ section171_2Or171_4Violation

def discretionaryLicenceMeasureAvailable (convicted noticeOrPartiesBeforeJudge : Prop)
    (months : Nat) : Prop :=
  convicted ∧ noticeOrPartiesBeforeJudge ∧ months ≤ 24

def automaticBigGameMeasureMonths : Nat := 24

def repeatLicenceMeasureMonths (baseMonths : Nat) (thirdWithinStatutoryWindow : Bool) : Nat :=
  if thirdWithinStatutoryWindow then 3 * baseMonths else 2 * baseMonths

def section70LicenceRevocationMonths : Nat := 3

def offendingDuringExistingMeasureAddsMonths : Nat := 24

def licenceReturnCompliant (returnedToAddressInNotice : Prop) (daysSinceNotice : Nat) :
    Prop := returnedToAddressInNotice ∧ daysSinceNotice ≤ 15

def sameOrEquivalentClassApplicationBar (currentCanadianRevocationSuspensionOrProhibition
    appliesForSameOrEquivalentClass : Prop) : Prop :=
  currentCanadianRevocationSuspensionOrProhibition ∧ appliesForSameOrEquivalentClass

def trainingRecognizedUnderSection176 (trainingDuringDisqualification : Prop) : Prop :=
  ¬ trainingDuringDisqualification

def licenceAdministrationNoticeCompliant (writtenJ3PriorNotice : Prop) (observationDays : Nat) :
    Prop := writtenJ3PriorNotice ∧ 10 ≤ observationDays

def outfitterLicenceActionAvailable (necessary leaseOrOccupationChange
    coveredConviction servicesPaidButNotProvided : Prop) : Prop :=
  necessary ∧ (leaseOrOccupationChange ∨ coveredConviction ∨ servicesPaidButNotProvided)

def otherLicenceActionAvailable (necessary coveredConditionsFailure
    qualifyingPublicInterestOrSection75OrderDefault : Prop) : Prop :=
  necessary ∧ (coveredConditionsFailure ∨ qualifyingPublicInterestOrSection75OrderDefault)

def formerActProvisionReplaced (correspondingNewProvisionCommenced coveredByProclamation : Prop) :
    Prop := correspondingNewProvisionCommenced ∧ coveredByProclamation

def jamesBayPriorityApplies (coveredByD13_1 : Prop) : Prop := coveredByD13_1

def formerInstrumentContinues (underFormerAct consistentWithNewAct : Prop) : Prop :=
  underFormerAct ∧ consistentWithNewAct

def beaverReserveRegulationContinuity (date madeDate : Nat) (repealedOrReplaced : Prop) : Prop :=
  madeDate ≤ date ∧ (date ≤ 19840620 ∨ ¬ repealedOrReplaced)

def formerLeaseContinues (grantedUnderFormerAct beforeFormerExpiry : Prop) : Prop :=
  grantedUnderFormerAct ∧ beforeFormerExpiry

def formerLicenceContinues (issuedUnderFormerAct beforeFormerExpiry compliesWithNewAct : Prop) :
    Prop := issuedUnderFormerAct ∧ beforeFormerExpiry ∧ compliesWithNewAct

def historicalPossessionComplianceRequired (possessorOnJune6_1984 : Prop) : Prop :=
  possessorOnJune6_1984

def historicalPossessionDeadline : Nat := 19860606

def formerActProceedingContinuesUnderFormerAct (broughtUnderFormerAct : Prop) : Prop :=
  broughtUnderFormerAct

def earlyRegulationContinues (madeUnderSpecifiedSection beforeJanuary1_1987 changedOrRepealed : Prop) :
    Prop := madeUnderSpecifiedSection ∧ beforeJanuary1_1987 ∧ ¬ changedOrRepealed

def ministerMayReplaceOrRepealEarlyRegulation (date : Nat) : Prop := 19980617 ≤ date

def governmentDesignatedMinisterException (sectionNumber : Nat) : Prop :=
  sectionNumber = 42 ∨ sectionNumber = 43

end QuebecLaw.WildlifeConservation.FoundationOversightAndEnforcement
