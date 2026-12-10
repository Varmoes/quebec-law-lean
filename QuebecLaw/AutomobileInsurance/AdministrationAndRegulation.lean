namespace QuebecLaw.AutomobileInsurance.AdministrationAndRegulation

/-- Section 156. Groupement establishment and authorized insurer definition. -/
def authorizedInsurerUnderGroupementRules (authorizedUnderInsurersActToTransactAutomobileInsurance exclusivelyReinsurance : Prop) : Prop :=
  authorizedUnderInsurersActToTransactAutomobileInsurance ∧ ¬ exclusivelyReinsurance

/-- Section 157. Legal personality. -/
def groupementLegalPersonalityApplies (entityIsStatutoryGroupement : Prop) : Prop :=
  entityIsStatutoryGroupement

/-- Section 158. Head office and Gazette notice. -/
def groupementOfficeComplies (locationChosenInQuebec ministerApproved locationOrChangeNoticePublished : Prop) : Prop :=
  locationChosenInQuebec ∧ ministerApproved ∧ locationOrChangeNoticePublished

/-- Section 159. Director qualifications and board size. -/
def groupementBoardComplies (allDirectorsQuebecResidentsRepresentAuthorizedInsurers : Prop) (directors : Nat) : Prop :=
  allDirectorsQuebecResidentsRepresentAuthorizedInsurers ∧ 7 ≤ directors ∧ directors ≤ 13

/-- Section 161. Attendance rights and notice to observers. -/
def boardObserverNoticeComplies (amfAndMinisterialAppointeeConvenedAsMembers : Prop) : Prop :=
  amfAndMinisterialAppointeeConvenedAsMembers

/-- Section 162. Annual elections and voting weights. -/
def boardElectionComplies (authorizedInsurersVoteByBallot annualMeetingByMarch31 weightedVoteBylawIfApplicable priorYearPremiumShareRespectedIfWeighted eachInsurerAtLeastOneVote : Prop) : Prop :=
  authorizedInsurersVoteByBallot ∧ annualMeetingByMarch31 ∧ weightedVoteBylawIfApplicable ∧ priorYearPremiumShareRespectedIfWeighted ∧ eachInsurerAtLeastOneVote

/-- Section 163. Chair and general manager. -/
def leadershipAppointmentComplies (directorsElectChairFromDirectors directorsAppointGeneralManager : Prop) : Prop :=
  directorsElectChairFromDirectors ∧ directorsAppointGeneralManager

/-- Section 164. Majority quorum and casting vote. -/
def groupementQuorumMet (membersInOffice membersPresent : Nat) : Prop :=
  membersPresent ≤ membersInOffice ∧ membersInOffice < 2 * membersPresent

/-- Section 165. No remuneration and meeting-expense reimbursement. -/
def directorsExpensesComply (noPayAsDirectors meetingExpensesReimbursed : Prop) : Prop :=
  noPayAsDirectors ∧ meetingExpensesReimbursed

/-- Section 166. Internal-management by-laws. -/
def internalManagementBylawAuthorized (groupementBylaw internalManagementPurpose : Prop) : Prop :=
  groupementBylaw ∧ internalManagementPurpose

/-- Section 167. Minimum insurer fund contribution. -/
def developmentFundContributionComplies (authorizedInsurer amountFixedByGroupement : Prop) (amountDollars : Nat) : Prop :=
  authorizedInsurer → amountFixedByGroupement ∧ 10000 ≤ amountDollars

/-- Section 168. Provisional and final assessments and refunds. -/
def assessmentsComply (budgetPreparedAtYearStart provisionalAssessmentBudgetBased finalAssessmentOrRefundBasedOnActuals insurerSharesProportionalToPriorPremiums : Prop) : Prop :=
  budgetPreparedAtYearStart ∧ provisionalAssessmentBudgetBased ∧ finalAssessmentOrRefundBasedOnActuals ∧ insurerSharesProportionalToPriorPremiums

/-- Section 169. Financial year ends December 31. -/
def financialYearEnds (month day : Nat) : Prop :=
  month = 12 ∧ day = 31

/-- Section 170. Mechanism for access to compulsory liability insurance. -/
def liabilityInsuranceAccessMechanismComplies (groupementEstablishedMechanism enablesEveryOwnerToFindAuthorizedInsurer forSection84Insurance : Prop) : Prop :=
  groupementEstablishedMechanism ∧ enablesEveryOwnerToFindAuthorizedInsurer ∧ forSection84Insurance

/-- Section 171. Appraisal centres and appraiser qualification. -/
def appraisalCentreDutiesComply (centresEstablishedOrCertified certifiedCentreStandardsAndWithdrawalConditionsSet allAuthorizedInsurersServed authorizedInsurersUseWhenPossible appraiserQualificationsMaintained : Prop) : Prop :=
  centresEstablishedOrCertified ∧ certifiedCentreStandardsAndWithdrawalConditionsSet ∧ allAuthorizedInsurersServed ∧ authorizedInsurersUseWhenPossible ∧ appraiserQualificationsMaintained

/-- Section 172. Verification of repairs after appraisal. -/
def repairVerificationMayBeAssigned (appraisalCentre repairsFollowItsOwnAppraisal : Prop) : Prop :=
  appraisalCentre ∧ repairsFollowItsOwnAppraisal

/-- Section 173. Required contents of direct compensation agreement. -/
def directCompensationAgreementScopeComplies (directPropertyCompensation appraisalAndAdjustment accidentCircumstancesAndAllocation arbitrationForInsurers interInsurerSubrogation : Prop) : Prop :=
  directPropertyCompensation ∧ appraisalAndAdjustment ∧ accidentCircumstancesAndAllocation ∧ arbitrationForInsurers ∧ interInsurerSubrogation

/-- Section 174. Premium-share approval and Gazette notice. -/
def directAgreementBindsInsurers (gazettePublishedText : Prop) (consentingPremiums totalPremiums noticeDays : Nat) : Prop :=
  0 < totalPremiums ∧ consentingPremiums ≤ totalPremiums ∧ totalPremiums ≤ 2 * consentingPremiums ∧ gazettePublishedText ∧ 30 ≤ noticeDays

/-- Section 175. Additional parties and Société exception. -/
def directAgreementBindsOtherParty (agreementInEffect governmentAgentMandataryOrSection102Person societeExercisingStatutoryPowers : Prop) : Prop :=
  agreementInEffect ∧ governmentAgentMandataryOrSection102Person ∧ ¬ societeExercisingStatutoryPowers

/-- Section 176. Five additional Groupement powers. -/
def additionalGroupementPowerApplies (technicalAppraisalOrRepairCentre standardizingForms lossAdjustmentCentre publicInformation authorizedAgencyUnder178 : Prop) : Prop :=
  technicalAppraisalOrRepairCentre ∨ standardizingForms ∨ lossAdjustmentCentre ∨ publicInformation ∨ authorizedAgencyUnder178


/-- Section 168. Exact proportional allocation before any applicable rounding. -/
def assessmentShareComplies
    (insurerPriorPremiums totalPriorPremiums totalAssessment insurerAssessment : Nat) : Prop :=
  0 < totalPriorPremiums ∧ insurerPriorPremiums ≤ totalPriorPremiums ∧
    insurerAssessment * totalPriorPremiums = totalAssessment * insurerPriorPremiums

/-- Section 164. The chair may cast the deciding vote if the board's vote is tied. -/
def castingVoteAvailable (voterIsChair boardVoteTied : Prop) : Prop :=
  voterIsChair ∧ boardVoteTied

end QuebecLaw.AutomobileInsurance.AdministrationAndRegulation
