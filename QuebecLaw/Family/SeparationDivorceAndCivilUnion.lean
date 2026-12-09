namespace QuebecLaw.Family

def article509_immediateSurvivorshipRights (marriageContractStipulatesOtherwise : Prop) : Prop :=
  marriageContractStipulatesOtherwise

inductive SeparationMarriageGiftOrder where
  | lapse | reduction | deferInterVivosPayment

def article510_separationGiftTreatment (giftMadeInConsiderationOfMarriage
    courtOrdersOnGrantingSeparation considersCircumstances interVivosGift : Prop)
    (order : SeparationMarriageGiftOrder) : Prop :=
  giftMadeInConsiderationOfMarriage ∧ courtOrdersOnGrantingSeparation ∧ considersCircumstances ∧
  match order with
  | .deferInterVivosPayment => interVivosGift
  | _ => True

inductive SeparationDecisionTiming where
  | whenGranting | subsequently

def article511_supportMayBeOrdered (_time : SeparationDecisionTiming) : Prop := True

inductive SeparationSpouseFactor where
  | needsAndMeans | agreements | ageAndHealth | familyObligations | employmentProspects
  | currentAndForeseeableCapitalAndIncome | timeToSupportRecipientAutonomy

def article512_circumstancesConsidered (coveredDecision : Prop)
    (applicable considered : SeparationSpouseFactor → Prop) : Prop :=
  coveredDecision → ∀ factor, applicable factor → considered factor

def article513_childBenefitsAndParentalPositionsPreserved
    (statutoryOrContractualAdvantagesPreserved parentalRightsAndDutiesPreserved : Prop) : Prop :=
  statutoryOrContractualAdvantagesPreserved ∧ parentalRightsAndDutiesPreserved

def article514_childDecisionRequirements (_time : SeparationDecisionTiming)
    (decidesCustodyMaintenanceEducation actsInChildInterest respectsChildRights
      agreementsApplicable accountsForAgreements : Prop) : Prop :=
  decidesCustodyMaintenanceEducation ∧ actsInChildInterest ∧ respectsChildRights ∧
    (agreementsApplicable → accountsForAgreements)

def article515_separationEnds (voluntarilyResumedCommunityOfLife : Prop) : Prop :=
  voluntarilyResumedCommunityOfLife

def article515_separationOfPropertyContinues (differentRegimeElectedByMarriageContract : Prop) :
    Prop :=
  ¬ differentRegimeElectedByMarriageContract

def article516_marriageDissolves (eitherSpouseDied divorceGranted : Prop) : Prop :=
  eitherSpouseDied ∨ divorceGranted

def article517_divorceUnderCanadianAct (conformsToDivorceAct : Prop) : Prop :=
  conformsToDivorceAct

def article517_quebecProcedureApplies (codeSeparationProcedureOrCivilProcedureRule
    consistentWithDivorceAct : Prop) : Prop :=
  codeSeparationProcedureOrCivilProcedureRule ∧ consistentWithDivorceAct

def article518_divorceDissolvesMatrimonialRegime (divorceGranted regimeDissolved : Prop) : Prop :=
  divorceGranted → regimeDissolved

def article518_effectiveDateBetweenSpouses (applicationDate : Nat)
    (cessationDateSelectedByCourt : Option Nat) : Nat :=
  cessationDateSelectedByCourt.getD applicationDate

def article519_spouseToSpouseGiftLapses
    (divorceGranted mortisCausa betweenSpouses inConsiderationOfMarriage : Prop) : Prop :=
  divorceGranted ∧ mortisCausa ∧ betweenSpouses ∧ inConsiderationOfMarriage

def article520_otherGiftCourtOrderGround (coveredMarriageGift courtOrdersOnGrantingDivorce
    interVivosGift : Prop) (order : SeparationMarriageGiftOrder) : Prop :=
  coveredMarriageGift ∧ courtOrdersOnGrantingDivorce ∧
  match order with
  | .deferInterVivosPayment => interVivosGift
  | _ => True

def article521_sameChildEffects {Effect : Type}
    (divorceEffects separationEffects : Effect → Prop) : Prop :=
  ∀ effect, divorceEffects effect ↔ separationEffects effect

structure CivilUnionPerson where
  ageYears : Nat
  freeEnlightenedConsentToCommitment : Prop
  freeOfPriorMarriageOrCivilUnionBond : Prop

def article521_1_formationRequirements (first second : CivilUnionPerson)
    (ascendantDescendantOrSiblings : Prop) : Prop :=
  18 ≤ first.ageYears ∧ 18 ≤ second.ageYears ∧
    first.freeEnlightenedConsentToCommitment ∧ second.freeEnlightenedConsentToCommitment ∧
    first.freeOfPriorMarriageOrCivilUnionBond ∧ second.freeOfPriorMarriageOrCivilUnionBond ∧
    ¬ ascendantDescendantOrSiblings

def article521_2_solemnizationRequirements
    (public marriageOfficiantCompetent twoWitnessesPresent : Prop) : Prop :=
  public ∧ marriageOfficiantCompetent ∧ twoWitnessesPresent

def article521_2_religiousMinisterCannotBeCompelled
    (religiousMinister impedimentUnderReligionAndSocietyDiscipline : Prop) : Prop :=
  religiousMinister ∧ impedimentUnderReligionAndSocietyDiscipline

def article521_3_officiantPreUnionVerification
    (verifiedIdentity verifiedFormationConditions verifiedLegalFormalities : Prop) : Prop :=
  verifiedIdentity ∧ verifiedFormationConditions ∧ verifiedLegalFormalities

def article521_3_adaptedMarriageSolemnizationRules
    (observesAdaptedMarriageRules includingApplicablePriorPublicationRules : Prop) : Prop :=
  observesAdaptedMarriageRules ∧ includingApplicablePriorPublicationRules

def article521_4_mayOppose (interested personsIneligible perceivedRiskOfInvalidConsent : Prop) : Prop :=
  interested ∧ (personsIneligible ∨ perceivedRiskOfInvalidConsent)

def article521_4_minorMayActWithoutRepresentative (minor : Prop) : Prop := minor

def article521_5_proofRequirements (civilUnionAct existsFormalDefect possessingCivilUnionStatus
    alternativeProofAuthorized alternativeProofEstablished : Prop) : Prop :=
  (civilUnionAct ∧ (existsFormalDefect → possessingCivilUnionStatus)) ∨
    (alternativeProofAuthorized ∧ alternativeProofEstablished)

inductive CivilUnionMarriageEffectArea where
  | familyDirection | parentalAuthority | expenses | familyResidence
  | familyPatrimony | compensatoryAllowance

def article521_6_mandatorySpouseEffects
    (equalRightsAndDuties mutualRespect mutualFidelity mutualSuccour mutualAssistance
      sharedCommunityOfLife : Prop)
    (adaptedEffectsOfMarriage : CivilUnionMarriageEffectArea → Prop) : Prop :=
  equalRightsAndDuties ∧ mutualRespect ∧ mutualFidelity ∧ mutualSuccour ∧
    mutualAssistance ∧ sharedCommunityOfLife ∧ ∀ area, adaptedEffectsOfMarriage area

def article521_6_derogationPermitted : Prop := False

def article521_7_familyConnectionCreated (relativeOfOtherCivilUnionSpouse : Prop) : Prop :=
  relativeOfOtherCivilUnionSpouse

def article521_8_contractualStipulationPermitted
    (respectsImperativeLaw respectsPublicOrder : Prop) : Prop :=
  respectsImperativeLaw ∧ respectsPublicOrder

def article521_8_defaultPartnershipOfAcquests
    (validRegimeFixedByContractBeforeSolemnization : Prop) : Prop :=
  ¬ validRegimeFixedByContractBeforeSolemnization

def article521_8_adaptedMarriageRulesApply (civilUnionRegimeOrContract : Prop) : Prop :=
  civilUnionRegimeOrContract

def article521_9_courtApplicationGround
    (disagreementAboutRightsOrDuties eitherOrBothSpousesApplied : Prop) : Prop :=
  disagreementAboutRightsOrDuties ∧ eitherOrBothSpousesApplied

def article521_9_courtDecisionRequirements (fosteredConciliation decidesInFamilyInterest : Prop) :
    Prop :=
  fosteredConciliation ∧ decidesInFamilyInterest

end QuebecLaw.Family
