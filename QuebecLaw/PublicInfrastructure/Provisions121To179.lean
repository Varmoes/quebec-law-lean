namespace QuebecLaw.PublicInfrastructure.Provisions121To179

/-- I-8.3 s. 143. Effect despite unfulfilled statutory or contractual obligations or conditions. -/
def amalgamationEffective (amalgamationUnder22 : Prop) : Prop :=
  amalgamationUnder22

/-- I-8.3 s. 144. Substitution in pending proceedings without continuance of suit. -/
def successorPartySubstitution (predecessorWasPartyToProceeding : Prop) : Prop :=
  predecessorWasPartyToProceeding

/-- I-8.3 s. 145. Publication exemption. -/
def successorTransferPublicationExempt (transferUnder22And144 : Prop) : Prop :=
  transferUnder22And144

/-- I-8.3 s. 146. Automatic conversion of former Société immobilière du Québec shares. -/
def predecessorSharesConvertedByLaw (amalgamation predecessorIssuedShares : Prop) : Prop :=
  amalgamation ∧ predecessorIssuedShares

/-- I-8.3 s. 147. Debt security succession. -/
def predecessorDebtSecurityBecameSuccessorSecurity (originallySecurityOfSocieteImmobiliere : Prop) :
    Prop :=
  originallySecurityOfSocieteImmobiliere

/-- I-8.3 s. 148. Transitional time window (inclusive calendar dates in YYYYMMDD form) and employee
    eligibility. -/
def temporaryEmployeeRightsApply (date : Nat) (transferredUnder22
    eligibleForEnumeratedRightsOn12Nov2013 : Prop) : Prop :=
  20131113 ≤ date ∧ date ≤ 20151112 ∧ transferredUnder22 ∧ eligibleForEnumeratedRightsOn12Nov2013

/-- I-8.3 s. 149. Transfer-era termination of predecessor boards without compensation. -/
def predecessorBoardTermsEndWithoutCompensation (predecessorBoardMember : Prop) : Prop :=
  predecessorBoardMember

/-- I-8.3 s. 150. Source of compensation for listed officers whose term ended on 12 November 2013.
    -/
def societeImmobiliereTerminationCompensationAllowed (providedByEmploymentContract : Prop) : Prop :=
  providedByEmploymentContract

/-- I-8.3 s. 151. Trigger for overlap adjustment. -/
def infrastructureQuebecSeveranceAdjustment (coveredFormerVicePresident receivesSeverance
    holdsCoveredRemuneratedPublicPosition overlappingPeriod : Prop) : Prop :=
  coveredFormerVicePresident ∧ receivesSeverance ∧ holdsCoveredRemuneratedPublicPosition ∧
    overlappingPeriod

/-- I-8.3 s. 152. Collective expertise requirement for first board appointments despite profile
    exemption. -/
def firstBoardAppointmentCollectiveExpertiseDuty (firstBoardAppointments : Prop) : Prop :=
  firstBoardAppointments

/-- I-8.3 s. 153. Sufficiency of declaration as proof of holder. -/
def successorDeclarationEstablishesRegisteredRight (declarationBySocieteOrTreasuryChair
    assertsRightUnderAmalgamationUnder22 formerlyRegisteredForSocieteImmobiliere
    inCoveredRegistrationApplication : Prop) : Prop :=
  declarationBySocieteOrTreasuryChair ∧ assertsRightUnderAmalgamationUnder22 ∧
    formerlyRegisteredForSocieteImmobiliere ∧ inCoveredRegistrationApplication

/-- I-8.3 s. 154. Files, records and other documents transfer. -/
def predecessorDocumentBecameSuccessorDocument (documentOfEitherPredecessor : Prop) : Prop :=
  documentOfEitherPredecessor

/-- I-8.3 s. 155. Continuation until replacement. -/
def legacyStrategicPlanContinues (formerStrategicPlan firstSuccessorPlanReplacedIt : Prop) : Prop :=
  formerStrategicPlan ∧ ¬ firstSuccessorPlanReplacedIt

/-- I-8.3 s. 156. Continuation of adapted terms on specified property management. -/
def legacyManagementTermsContinue (formerTermsUnder20Point4 coveredPropertyManagement
    changedByAgreementUnder37 : Prop) : Prop :=
  formerTermsUnder20Point4 ∧ coveredPropertyManagement ∧ ¬ changedByAgreementUnder37

/-- I-8.3 s. 157. Continuation until purpose achieved or disposition under Act. -/
def legacyDecisionContinues (validCoveredDecision objectAttained repealedReplacedOrAmended : Prop) :
    Prop :=
  validCoveredDecision ∧ ¬ objectAttained ∧ ¬ repealedReplacedOrAmended

/-- I-8.3 s. 158. Continuation subject to compatibility and later action. -/
def legacyBylawContinues (predecessorBylawOrPolicy compatibleWithAct
    repealedReplacedOrAmendedBySuccessor : Prop) : Prop :=
  predecessorBylawOrPolicy ∧ compatibleWithAct ∧ ¬ repealedReplacedOrAmendedBySuccessor

/-- I-8.3 s. 159. Continuation until amendment or replacement under section 30. -/
def legacyPublicBodyListContinues (listUnderFormerSection19 changedUnder30 : Prop) : Prop :=
  listUnderFormerSection19 ∧ ¬ changedUnder30

/-- I-8.3 s. 160. Continued applicability of Order 148-2010 criteria until prescribed replacement.
    -/
def legacyMajorProjectCriteriaContinue (criteriaUnderOC148_2010 replacedUnder16 : Prop) : Prop :=
  criteriaUnderOC148_2010 ∧ ¬ replacedUnder16

/-- I-8.3 s. 161. Continued effect of identified policy until section 18 directive replaces it. -/
def legacyFrameworkPolicyContinues (replacedByDirectiveUnder18 : Prop) : Prop :=
  ¬ replacedByDirectiveUnder18

/-- I-8.3 s. 162. Two classes of projects eligible for inclusion without new procedure
    authorization. -/
def legacyProjectMayBeIncludedWithoutNewAuthorization (majorUnderOC148_2010 treasuryDetermined
    includedInLastQualifyingTable : Prop) : Prop :=
  majorUnderOC148_2010 ∨ (treasuryDetermined ∧ includedInLastQualifyingTable)

/-- I-8.3 s. 163. Continuation until amendment or replacement by approved tariff. -/
def legacyTariffContinues (formerGoodsAndServicesTariff changedByTariffMadeAndApprovedUnderAct :
    Prop) : Prop :=
  formerGoodsAndServicesTariff ∧ ¬ changedByTariffMadeAndApprovedUnderAct

/-- I-8.3 s. 164. Default interpretation of predecessor-entity references in other documents. -/
def otherDocumentPredecessorEntityReferenceSubstituted (documentReferenceToPredecessor
    contextIndicatesOtherwise : Prop) : Prop :=
  documentReferenceToPredecessor ∧ ¬ contextIndicatesOtherwise

/-- I-8.3 s. 165. Rulemaking deadline. -/
def transitionalRegulationPower (makingDate : Nat) (governmentMade necessaryForCarryingOutAct :
    Prop) : Prop :=
  makingDate < 20141113 ∧ governmentMade ∧ necessaryForCarryingOutAct

/-- I-8.3 s. 167. English short title. -/
def publicInfrastructureActShortTitleAuthorized (title : String) : Prop :=
  title = "Public Infrastructure Act"

/-- I-8.3 s. 168. Allocation in numbered statutory text. -/
def statutoryAdministrationAssignedToMinister (ministerIsChairOfConseilDuTresor : Prop) : Prop :=
  ministerIsChairOfConseilDuTresor

/-- I-8.3 s. 167. Short title of the French edition. -/
def loiSurLesInfrastructuresPubliquesTitreAutorise (titre : String) : Prop :=
  titre = "Loi sur les infrastructures publiques"

end QuebecLaw.PublicInfrastructure.Provisions121To179
