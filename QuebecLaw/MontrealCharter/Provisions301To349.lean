namespace QuebecLaw.MontrealCharter.Provisions301To349

/-- C-11.4 s. 161. Official good-faith act protection. -/
def transitionCommitteeProceedingsBarred
    (coveredMemberEmployeeOrRepresentative officialAct goodFaith withinFunctions : Prop) : Prop :=
  coveredMemberEmployeeOrRepresentative ∧ officialAct ∧ goodFaith ∧ withinFunctions

/-- C-11.4 s. 162. Approval requirement for borrowing. -/
def transitionCommitteeBorrowingDecisionApproved
    (committeeBorrowingDecision ministerialApprovalObtained : Prop) : Prop :=
  committeeBorrowingDecision → ministerialApprovalObtained

/-- C-11.4 s. 163. Municipal body classification for A-2.1.. -/
def transitionCommitteeTreatedAsMunicipalBody (forAccessAndPrivacyAct : Prop) : Prop :=
  forAccessAndPrivacyAct

/-- C-11.4 s. 164. Ordinary mandate end and dissolution. -/
def transitionCommitteeOrdinaryMandateEnds (cityConstituted section9OrderOverrides : Prop) : Prop :=
  cityConstituted ∧ ¬ section9OrderOverrides

/-- C-11.4 s. 165. Cooperative transition mission. -/
def transitionCommitteeMissionActivityInScope
    (participatesWithCoveredEntities furthersTransitionConditions : Prop) : Prop :=
  participatesWithCoveredEntities ∧ furthersTransitionConditions

/-- C-11.4 s. 166. Meeting and strict majority quorum.. -/
def transitionCommitteeDecisionProcedureComplies
    (members membersPresent : Nat) (decidedAtCommitteeMeeting : Prop) : Prop :=
  decidedAtCommitteeMeeting ∧ members < 2 * membersPresent ∧ membersPresent ≤ members

/-- C-11.4 s. 167. Public information during mandate, subject to section 173.. -/
def transitionCommitteePublicInformationDuty
    (duringMandate citizenOfCoveredMunicipality relevantToMission
      subjectToConfidentialityRestriction : Prop) : Prop :=
  duringMandate ∧ citizenOfCoveredMunicipality ∧ relevantToMission ∧ ¬ subjectToConfidentialityRestriction

/-- C-11.4 s. 168. Power to adopt operating by-laws.. -/
def transitionCommitteeMayAdoptOperatingRules
    (internalManagementBylawSetsOperatingRules : Prop) : Prop :=
  internalManagementBylawSetsOperatingRules

/-- C-11.4 s. 169. Subcommittee structure and chair. -/
def transitionSubcommitteeFormationComplies
    (examinesParticularMatters committeeDeterminesModeAndMembership committeeDesignatesChair : Prop)
      : Prop :=
  examinesParticularMatters ∧ committeeDeterminesModeAndMembership ∧ committeeDesignatesChair

/-- C-11.4 s. 170. Recipients and scope of chair delegation.. -/
def transitionChairDelegationPermitted
    (delegateCommitteeOrApplicableSubcommitteeMember assignedFunctionOrExamination : Prop) : Prop :=
  delegateCommitteeOrApplicableSubcommitteeMember ∧ assignedFunctionOrExamination

/-- C-11.4 s. 171. Information and records request. -/
def transitionRecordsDemandPermitted
    (coveredEntity ownsRequestedInformationOrRecords committeeConsidersNecessaryToConsult : Prop) :
      Prop :=
  coveredEntity ∧ ownsRequestedInformationOrRecords ∧ committeeConsidersNecessaryToConsult

/-- C-11.4 s. 172. Report request related to relevant matter or decision.. -/
def transitionReportDemandPermitted (coveredEntity decisionOrMatterRelevantToMandate : Prop) : Prop :=
  coveredEntity ∧ decisionOrMatterRelevantToMandate

/-- C-11.4 s. 173. Confidentiality duty despite A-2.1 override for information demands.. -/
def transitionInformationConfidentialityDuty
    (committeeOrSubcommitteeMemberOrCommitteeEmployee informationObtainedUnder171Or172 : Prop) :
      Prop :=
  committeeOrSubcommitteeMemberOrCommitteeEmployee ∧ informationObtainedUnder171Or172

/-- C-11.4 s. 174. Use of qualified officers and employees for committee responsibilities.. -/
def transitionUseOfExternalPersonnelPermitted
    (officerOrEmployeeOfCoveredEntity committeeConsidersNecessary : Prop) : Prop :=
  officerOrEmployeeOfCoveredEntity ∧ committeeConsidersNecessary

/-- C-11.4 s. 175. Obligation to cooperate with committee personnel.. -/
def transitionCooperationRequired
    (coveredCouncilMemberOfficerOrEmployee committeeActorInFunctions : Prop) : Prop :=
  coveredCouncilMemberOfficerOrEmployee ∧ committeeActorInFunctions

/-- C-11.4 s. 176. Trigger and timing for mayoral advisory committee. -/
def transitionAdvisoryCommitteeMustBeEstablished (allMembersDesignated ableToEstablish : Prop) : Prop :=
  allMembersDesignated ∧ ableToEstablish

/-- C-11.4 s. 177. Historical commitment gate and separate employment agreement provision. -/
def transitionFinancialCommitmentAuthorizationRequired
    (coveredEntity decisionOnOrAfterNov15_2000 commitmentExtendsPastDec31_2001 : Prop) : Prop :=
  coveredEntity ∧ decisionOnOrAfterNov15_2000 ∧ commitmentExtendsPastDec31_2001

/-- C-11.4 s. 178. Committee hires and remunerates election officers for first election only. -/
def firstElectionOfficersResponsibility
    (prescribedElectionOfficer requiredForCityFirstGeneralElection : Prop) : Prop :=
  prescribedElectionOfficer ∧ requiredForCityFirstGeneralElection

/-- C-11.4 s. 179. Scope of borough district division for first election and intervening by-elections.. -/
def transitionBoroughDistrictPlanApplies
    (firstGeneralElection byElectionBeforeSecondGeneralElection : Prop) : Prop :=
  firstGeneralElection ∨ byElectionBeforeSecondGeneralElection

/-- C-11.4 s. 180. Historical personnel review routes. -/
def transitionHiringReviewAllowed
    (coveredHiringAfterNov15_2000 boardEmployeeWithoutContractualEmploymentMaintenance : Prop) :
      Prop :=
  coveredHiringAfterNov15_2000 ∨ boardEmployeeWithoutContractualEmploymentMaintenance

/-- C-11.4 s. 181. Reassignment procedure and remedies. -/
def certifiedEmployeeReassignmentAgreementCore
    (agreedWithAllCoveredCertifiedAssociations withinMinisterDeadline setsReassignmentProcedure
      includesRightsAndRemedies : Prop) : Prop :=
  agreedWithAllCoveredCertifiedAssociations ∧ withinMinisterDeadline ∧ setsReassignmentProcedure ∧
    includesRightsAndRemedies

/-- C-11.4 s. 182. Notice to Labour Minister when unresolved matters remain. -/
def transitionReassignmentFailureNoticeRequired (allRelevantMattersSettledByDeadline : Prop) : Prop :=
  ¬ allRelevantMattersSettledByDeadline

/-- C-11.4 s. 183. Binding effect of listed agreement or decision, subject to statutory scope.. -/
def transitionBargainingUnitResultBindsCity
    (qualifyingAgreementOrLabourCommissionDecision section152ConditionSatisfied : Prop) : Prop :=
  qualifyingAgreementOrLabourCommissionDecision ∧ section152ConditionSatisfied

/-- C-11.4 s. 184. Reassignment planning for unrepresented personnel. -/
def nonCertifiedEmployeeReassignmentPlanRequired
    (coveredMunicipalOrUrbanCommunityPersonnel notRepresentedByCertifiedAssociation : Prop) : Prop
      :=
  coveredMunicipalOrUrbanCommunityPersonnel ∧ notRepresentedByCertifiedAssociation

/-- C-11.4 s. 185. Maximum initial term for director general, clerk and treasurer. -/
def initialCityOfficerAppointmentTermAllowed (termYears : Nat) : Prop :=
  termYears ≤ 5

/-- C-11.4 s. 186. Implementation review. -/
def transitionServiceStructureExaminationRequired (structureRequiredByCharter : Prop) : Prop :=
  structureRequiredByCharter

/-- C-11.4 s. 186.1. Covered persons and program condition. -/
def transitionDepartureAgreementEligible
    (coveredOfficerOrEmployee withinDepartureIncentiveProgram : Prop) : Prop :=
  coveredOfficerOrEmployee ∧ withinDepartureIncentiveProgram

/-- C-11.4 s. 187. Special Ville-Marie review. -/
def villeMarieTransitionReviewRequired (concernsSpecificBoroughCharacteristics : Prop) : Prop :=
  concernsSpecificBoroughCharacteristics

/-- C-11.4 s. 189. Initial budget and allotment formula. -/
def initialBudgetPreparationDutyComplies
    (firstYearBudgetPrepared boroughAllocationFormulaDetermined : Prop) : Prop :=
  firstYearBudgetPrepared ∧ boroughAllocationFormulaDetermined

/-- C-11.4 s. 190. Government-assigned additional matters or mandate.. -/
def additionalTransitionMandateWithinScope (governmentEntrusted inPursuitOfMission : Prop) : Prop :=
  governmentEntrusted ∧ inPursuitOfMission

/-- C-11.4 s. 191. End-of-mandate or requested report. -/
def transitionActivityReportRequired (mandateEnded ministerRequested : Prop) : Prop :=
  mandateEnded ∨ ministerRequested

/-- C-11.4 s. 192. Required provision of activity information.. -/
def transitionInformationToMinisterRequired
    (ministerRequestedInformationOnCommitteeActivities : Prop) : Prop :=
  ministerRequestedInformationOnCommitteeActivities

/-- C-11.4 s. 193. November 4, 2001 first general election. -/
def montrealFirstElectionPollingDate : Nat := 20011104

/-- C-11.4 s. 194. Specified former-territory periods count. -/
def priorMunicipalQualificationPeriodCounts
    (periodBeforeJan1_2002 qualifyingConnectionToFormerTerritory : Prop) : Prop :=
  periodBeforeJan1_2002 ∧ qualifyingConnectionToFormerTerritory

/-- C-11.4 s. 195. Dual office permission for first election transition.. -/
def temporarySimultaneousCouncilOfficesPermitted
    (firstElection memberOfCoveredPriorCouncil electedOrAppointedMontrealCouncillor : Prop) : Prop
      :=
  firstElection ∧ memberOfCoveredPriorCouncil ∧ electedOrAppointedMontrealCouncillor

/-- C-11.4 s. 196. Minister for city council, mayor for borough council. -/
def firstCouncilMeetingAuthority
    (cityCouncilMeeting : Bool) (arrangementsSetByMinister arrangementsSetByMayor : Prop) : Prop :=
  if cityCouncilMeeting then arrangementsSetByMinister else arrangementsSetByMayor

/-- C-11.4 s. 196.1. Qualifying pre-constitution functions deemed performed in office.. -/
def preConstitutionOfficialDutiesDeemed
    (appointedOrReassigned coveredNecessaryCouncilDuties performedBeforeCityConstitution : Prop) :
      Prop :=
  appointedOrReassigned ∧ coveredNecessaryCouncilDuties ∧ performedBeforeCityConstitution

/-- C-11.4 s. 197. First budget transmission and separate quarter-appropriation trigger.. -/
def firstMontrealBudgetTransmissionTimely
    (daysSinceAdoption : Nat) (fiscalYear2002 sentToMinister : Prop) : Prop :=
  fiscalYear2002 ∧ sentToMinister ∧ daysSinceAdoption ≤ 30

/-- C-11.4 s. 197.1. Offset prior municipal remuneration during statutory period. -/
def transitionOfficerNetRemunerationComplies (gross otherMunicipalRemuneration net : Nat) : Prop :=
  net + otherMunicipalRemuneration = gross

/-- C-11.4 s. 198. Sections 149–151.6 have effect until December 31, 2024. -/
def specifiedMontrealTransitionSectionsCutoff : Nat := 20241231

/-- C-11.4 s. 199. Historical deadline for first president and designated by-laws.. -/
def firstConsultationOfficeImplementationTimely
    (byJune1_2002 firstPresidentAppointed requiredBylawsAdopted : Prop) : Prop :=
  byJune1_2002 ∧ firstPresidentAppointed ∧ requiredBylawsAdopted

/-- C-11.4 s. 200. Former Charter and special provisions with exceptions at transition. -/
def priorMontrealSpecialLawsDisapplied
    (priorCharterOrSpecialProvision section9OrderPreserves provisionInStatutoryException : Prop) :
      Prop :=
  priorCharterOrSpecialProvision ∧ ¬ section9OrderPreserves ∧ ¬ provisionInStatutoryException

/-- C-11.4 s. 201. Arts council succession. -/
def montrealArtsCouncilSucceeds (transitionConcernsPriorArtsCouncil : Prop) : Prop :=
  transitionConcernsPriorArtsCouncil

/-- C-11.4 s. 202. Police department and staff succession without further formality. -/
def montrealPoliceDepartmentSucceeds (transitionConcernsPriorPoliceDepartment : Prop) : Prop :=
  transitionConcernsPriorPoliceDepartment

/-- C-11.4 s. 203. December 31, 2001 termination and dissolution.. -/
def montrealWasteEntitiesDissolutionDate : Nat := 20011231

/-- C-11.4 s. 204. Succession and party substitution for the specified predecessor entities.. -/
def montrealWasteEntitySuccession
    (rightObligationChargeOrPendingSuit ofCoveredWasteEntity : Prop) : Prop :=
  rightObligationChargeOrPendingSuit ∧ ofCoveredWasteEntity

/-- C-11.4 s. 205. Debt and surplus geographically allocated. -/
def wasteEntityDebtOrSurplusAllocatedToHistoricalSector
    (eligibleDebtOrSurplus taxableImmovableInHistoricalParticipantSector : Prop) : Prop :=
  eligibleDebtOrSurplus ∧ taxableImmovableInHistoricalParticipantSector

/-- C-11.4 s. 206. Continuation and statutory expiry triggers, with attribution to Montréal.. -/
def wasteBoardActContinues
    (actOfCoveredManagementBoard objectAttained replacedOrRepealed : Prop) : Prop :=
  actOfCoveredManagementBoard ∧ ¬ objectAttained ∧ ¬ replacedOrRepealed

/-- C-11.4 s. 177. An increase in compensation under a covered employment instrument. -/
def transitionEmploymentInstrumentAuthorizationRequired
    (coveredEmployer enteredOrAmendedOnOrAfterNov15_2000
      increasesRemunerationAndBenefits : Prop) : Prop :=
  coveredEmployer ∧ enteredOrAmendedOnOrAfterNov15_2000 ∧ increasesRemunerationAndBenefits

/-- C-11.4 s. 197. A quarter of each appropriation is deemed adopted in the listed cases. -/
def firstBudgetInterimAppropriationApplies
    (listedQuarterStartIn2002 budgetStillPending : Prop) : Prop :=
  listedQuarterStartIn2002 ∧ budgetStillPending

end QuebecLaw.MontrealCharter.Provisions301To349
