namespace QuebecLaw.AccessAndPrivacy.PenaltiesAndCivilRemedies

/-- Section 158. Each input corresponds to one of the seven statutory paragraphs. -/
def section158Conduct
    (deniesOrImpedesLegalAccess grantsUnlawfulAccess informsWithoutRight
     hindersResponsibleOfficer unlawfulCollectionUseRetentionOrDestruction
     requiredIncidentReportOmitted agreementConditionsBreached : Prop) : Prop :=
  deniesOrImpedesLegalAccess ∨ grantsUnlawfulAccess ∨ informsWithoutRight ∨
    hindersResponsibleOfficer ∨ unlawfulCollectionUseRetentionOrDestruction ∨
    requiredIncidentReportOmitted ∨ agreementConditionsBreached

/-- Section 158. Base fine bounds in dollars, before section 164.1. -/
def section158FineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 10000) else (3000, 30000)

/-- Section 159(2). Authorization is relevant to de-identified information. -/
def unauthorizedIdentificationConduct
    (identifiesOrAttempts deidentifiedData holdingBodyAuthorized anonymizedData : Prop) : Prop :=
  identifiesOrAttempts ∧ ((deidentifiedData ∧ ¬ holdingBodyAuthorized) ∨ anonymizedData)

/-- Section 159. The identification input can be determined under
`unauthorizedIdentificationConduct`. -/
def section159Conduct
    (unlawfulDisclosure prohibitedIdentification impedesCommissionProcess
     neglectsOrRefusesTimelyDemand disobeysCommissionOrder requiredSecurityMeasuresOmitted :
      Prop) : Prop :=
  unlawfulDisclosure ∨ prohibitedIdentification ∨ impedesCommissionProcess ∨
    neglectsOrRefusesTimelyDemand ∨ disobeysCommissionOrder ∨ requiredSecurityMeasuresOmitted

/-- Section 159. Base fine bounds in dollars, before section 164.1. -/
def section159FineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (5000, 100000) else (15000, 150000)

structure SentencingReview where
  consideredNatureSeriousnessFrequencyDuration : Prop
  consideredInformationSensitivity : Prop
  consideredIntentNegligenceOrRecklessness : Prop
  consideredForeseeabilityAndWarnings : Prop
  consideredCoverUpAndMitigation : Prop
  consideredReasonablePrevention : Prop
  consideredEconomicBenefit : Prop
  consideredAffectedPeopleAndInjuryRisk : Prop

/-- Section 160. The statutory considerations can accompany other relevant considerations. -/
def consideredRequiredSentencingFactors (review : SentencingReview) : Prop :=
  review.consideredNatureSeriousnessFrequencyDuration ∧ review.consideredInformationSensitivity ∧
    review.consideredIntentNegligenceOrRecklessness ∧ review.consideredForeseeabilityAndWarnings ∧
    review.consideredCoverUpAndMitigation ∧ review.consideredReasonablePrevention ∧
    review.consideredEconomicBenefit ∧ review.consideredAffectedPeopleAndInjuryRisk

/-- Section 163. A good-faith error or omission is outside the offence provisions. -/
def goodFaithExcludesOffence (errorOrOmission goodFaith : Prop) : Prop :=
  errorOrOmission ∧ goodFaith

/-- Section 164. Commission authority to institute proceedings under this division. -/
def commissionMayProsecute (offenceUnderThisDivision compliesWithPenalProcedureArticle10 : Prop) :
    Prop :=
  offenceUnderThisDivision ∧ compliesWithPenalProcedureArticle10

/-- Section 164.1. Double both bounds for a subsequent offence. -/
def applicableFineBounds (baseBounds : Nat × Nat) (subsequentOffence : Bool) : Nat × Nat :=
  if subsequentOffence then (2 * baseBounds.1, 2 * baseBounds.2) else baseBounds

/-- Section 164.2. The interval is supplied after computing the statutory anniversary. -/
def prosecutionIsTimely (institutedWithinFiveYearsOfCommission : Prop) : Prop :=
  institutedWithinFiveYearsOfCommission

/-- Section 166. Standing and threshold grounds for a Superior Court application. -/
def mayApplyForNullity
    (naturalPerson wrongedByPublicBodyDecisionConcerningThem noOtherRecourse
     decisionBasedOnInaccurateOrUnlawfullyHandledPersonalInformation : Prop) : Prop :=
  naturalPerson ∧ wrongedByPublicBodyDecisionConcerningThem ∧ noOtherRecourse ∧
    decisionBasedOnInaccurateOrUnlawfullyHandledPersonalInformation

/-- Section 166. The public body can defeat the application by establishing that timely
rectification would have left the decision unchanged. -/
def mustAnnulDecision
    (applicationGroundsEstablished provenNoIntentionalCausationByApplicant
     publicBodyProvedDecisionWouldStand : Prop) : Prop :=
  applicationGroundsEstablished ∧ provenNoIntentionalCausationByApplicant ∧
    ¬ publicBodyProvedDecisionWouldStand

/-- Section 167. Award conditions and the minimum amount in dollars. -/
def punitiveDamagesAwardRequired
    (unlawfulChapterIIIInfringement causesInjury intentional grossFault : Prop) : Prop :=
  unlawfulChapterIIIInfringement ∧ causesInjury ∧ (intentional ∨ grossFault)

def punitiveDamagesMeetsMinimum (amountDollars : Nat) : Prop :=
  1000 ≤ amountDollars

/-- Section 168. The Act prevails over a conflicting later Act if the express override is absent. -/
def prevailsOverSubsequentAct (laterGeneralOrSpecialAct conflict expressOverride : Prop) : Prop :=
  laterGeneralOrSpecialAct ∧ conflict ∧ ¬ expressOverride

/-- Section 169. The first paragraph operates subject to section 170. -/
def inconsistentActProvisionCeases (conflictsWithChapterIIOrIII savedBySection170 : Prop) : Prop :=
  conflictsWithChapterIIOrIII ∧ ¬ savedBySection170

def inconsistentRegulationProvisionCeases (conflictsWithActOrRegulationUnderAct : Prop) : Prop :=
  conflictsWithActOrRegulationUnderAct

def cessationDateYYYYMMDD : Nat := 19871231

end QuebecLaw.AccessAndPrivacy.PenaltiesAndCivilRemedies
