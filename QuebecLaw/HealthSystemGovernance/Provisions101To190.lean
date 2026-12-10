namespace QuebecLaw.HealthSystemGovernance.Provisions101To190

/-- Establish the applicable edition, amendments and commencement independently. -/
def inApplicableEdition (editionVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ scopedRule

/-- G-1.021, s. 101. Chair of the national public health coordination panel. -/
def section101 (authorityIsNationalPublicHealthDirector : Prop) : Prop :=
  authorityIsNationalPublicHealthDirector

/-- G-1.021, s. 102. Expropriation power for immovables required for Santé Québec’s purposes. -/
def section102 (immovableRequiredForSanteQuebecPurposes : Prop) : Prop :=
  immovableRequiredForSanteQuebecPurposes

/-- G-1.021, s. 103. Information-demand power directed to covered private and distinct-regime institutions. -/
def section103 (coveredInstitution informationRequired : Prop) : Prop :=
  coveredInstitution ∧ informationRequired

/-- G-1.021, s. 104. Prior government authorization when the loan would raise outstanding loans above the verified amount. -/
def section104 (outstandingAfterLoan governmentThreshold : Nat) (governmentAuthorization : Prop) : Prop :=
  governmentThreshold < outstandingAfterLoan → governmentAuthorization

/-- G-1.021, s. 105. Sinking fund gateway for entrusting management to the Minister of Finance. -/
def section105 (loanHasSinkingFund : Prop) : Prop :=
  loanHasSinkingFund

/-- G-1.021, s. 106. Government guarantee of principal and interest on the qualifying loan subject to its terms. -/
def section106 (loanContractedBySanteQuebec governmentTermsMet : Prop) : Prop :=
  loanContractedBySanteQuebec ∧ governmentTermsMet

/-- G-1.021, s. 107. Foreign or intergovernmental agreement gateway. -/
def section107 (counterpartyCovered ministerialConditions lawfulAgreement : Prop) : Prop :=
  counterpartyCovered ∧ ministerialConditions ∧ lawfulAgreement

/-- G-1.021, s. 108. Procurement restriction and prescribed regulatory exception. -/
def section108 (usesPlacementAgencyOrIndependentLabour authorizedByRegulation : Prop) : Prop :=
  usesPlacementAgencyOrIndependentLabour → authorizedByRegulation

/-- G-1.021, s. 108.1. Institution-proportionate segmentation permitted despite the procurement statute. -/
def section108_1 (segmented proportionateToInstitutionsNeeds : Prop) : Prop :=
  segmented → proportionateToInstitutionsNeeds

/-- G-1.021, s. 109. Identifies statutory categories of financing for Santé Québec’s activities. -/
def section109 (subsidyRevenue feesOrDues otherAuthorizedRevenue : Prop) : Prop :=
  subsidyRevenue ∨ feesOrDues ∨ otherAuthorizedRevenue

/-- G-1.021, s. 110. Annual subsidy budget rules require consultation and Treasury Board approval. -/
def section110 (santeQuebecConsulted treasuryBoardApproved : Prop) : Prop :=
  santeQuebecConsulted ∧ treasuryBoardApproved

/-- G-1.021, s. 111. Separate accounting required in the special budgetary rules. -/
def section111 (separateAccountingProvided : Prop) : Prop :=
  separateAccountingProvided

/-- G-1.021, s. 112. General standards branch for subsidy conditions under special rules. -/
def section112 (specialBudgetRule verifiedGeneralStandardApplied : Prop) : Prop :=
  specialBudgetRule ∧ verifiedGeneralStandardApplied

/-- G-1.021, s. 113. Revenue and contribution matters within the scope of the budgetary rules. -/
def section113 (requestedRuleConcernsCollectibleRevenue requestedRuleConcernsFinancialContribution : Prop) : Prop :=
  requestedRuleConcernsCollectibleRevenue ∨ requestedRuleConcernsFinancialContribution

/-- G-1.021, s. 114. Community organization subsidy program must follow applicable budgetary rules. -/
def section114 (assistanceProgramForCommunityOrganizations compliesWithBudgetRules : Prop) : Prop :=
  assistanceProgramForCommunityOrganizations ∧ compliesWithBudgetRules

/-- G-1.021, s. 115. Regional allocation takes population into account. -/
def section115 (allocationTakesPopulationIntoAccount : Prop) : Prop :=
  allocationTakesPopulationIntoAccount

/-- G-1.021, s. 116. Allocation of an institution-directed contribution to the intended institution. -/
def section116 (receivedContribution contributorIntendedInstitution : Prop) : Prop :=
  receivedContribution ∧ contributorIntendedInstitution

/-- G-1.021, s. 117. Entrusting administration to the intended institution’s foundation absent contrary wish. -/
def section117 (intendedFinancialContribution foundationExists contraryWishReleased : Prop) : Prop :=
  intendedFinancialContribution ∧ foundationExists ∧ ¬ contraryWishReleased

/-- G-1.021, s. 118. Allocation of prior directed gifts and assets to the intended institution. -/
def section118 (institutionIntendedBeforeSection1492 coveredContributionOrDerivedAsset : Prop) : Prop :=
  institutionIntendedBeforeSection1492 ∧ coveredContributionOrDerivedAsset

/-- G-1.021, s. 119. Scope of protection for directed contributions and preserved capital. -/
def section119 (specialPurposeOrCapitalPreservation contributionReceived : Prop) : Prop :=
  specialPurposeOrCapitalPreservation ∧ contributionReceived

/-- G-1.021, s. 120. Foundation status begins with nonprofit legal personality and qualifying object. -/
def section120 (nonProfitLegalPerson principalObjectQualifies remainingFoundationConditions : Prop) : Prop :=
  nonProfitLegalPerson ∧ principalObjectQualifies ∧ remainingFoundationConditions

/-- G-1.021, s. 121. Foundation authorization before changing purpose or beneficiary institution. -/
def section121 (foundationContribution changedPurposeOrInstitution foundationAuthorized : Prop) : Prop :=
  foundationContribution ∧ changedPurposeOrInstitution → foundationAuthorized

/-- G-1.021, s. 122. Subsidy exclusion from the division except the first paragraph of §116. -/
def section122 (divisionISubsidy firstParagraphOf116 : Prop) : Prop :=
  divisionISubsidy ∧ ¬ firstParagraphOf116

/-- G-1.021, s. 123. General preservation of foundation administration powers subject to the stated paragraph. -/
def section123 (foundationAdministration secondParagraphOf117 : Prop) : Prop :=
  foundationAdministration ∧ ¬ secondParagraphOf117

/-- G-1.021, s. 124. Strategic plan follows government-prescribed form, content and intervals. -/
def section124 (governmentFormContentAndIntervals : Prop) : Prop :=
  governmentFormContentAndIntervals

/-- G-1.021, s. 125. Institution boards consulted in preparing the strategic plan. -/
def section125 (institutionBoardsConsulted : Prop) : Prop :=
  institutionBoardsConsulted

/-- G-1.021, s. 126. March 31 fiscal year-end. -/
def section126 (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- G-1.021, s. 127. June 30 annual filing deadline in the required calendar year. -/
def section127 (month day : Nat) : Prop :=
  month < 6 ∨ (month = 6 ∧ day ≤ 30)

/-- G-1.021, s. 128. Monthly reporting and expenditure estimate under prescribed form. -/
def section128 (monthlyFinancialReport monthlyExpenditureEstimate ministerialForm : Prop) : Prop :=
  monthlyFinancialReport ∧ monthlyExpenditureEstimate ∧ ministerialForm

/-- G-1.021, s. 129. Required information follows ministerial form and intervals. -/
def section129 (ministerRequestsInformation prescribedFormAndIntervals : Prop) : Prop :=
  ministerRequestsInformation → prescribedFormAndIntervals

/-- G-1.021, s. 130. Ordinary tabling period measured from receipt while the Assembly is sitting. -/
def section130 (daysSinceReceipt : Nat) : Prop :=
  daysSinceReceipt ≤ 30

/-- G-1.021, s. 131. Annual and government-ordered audits by the Auditor General. -/
def section131 (annualAudit governmentOrderedAudit : Prop) : Prop :=
  annualAudit ∨ governmentOrderedAudit

/-- G-1.021, s. 132. Each Santé Québec institution has an institution board. -/
def section132 (isSanteQuebecInstitution : Prop) : Prop :=
  isSanteQuebecInstitution

/-- G-1.021, s. 133. Four-year term for appointed board members. -/
def section133 (appointedTermYears : Nat) : Prop :=
  appointedTermYears = 4

/-- G-1.021, s. 134. Specified board appointments must come from proposed candidates. -/
def section134 (withinCoveredAppointmentCategory candidateProposedUnderRule : Prop) : Prop :=
  withinCoveredAppointmentCategory → candidateProposedUnderRule

/-- G-1.021, s. 135. At least 40% women on the board. -/
def section135 (women total : Nat) : Prop :=
  5 * women ≥ 2 * total

/-- G-1.021, s. 136. Age ceiling for at least one member at appointment. -/
def section136 (ageAtAppointment : Nat) : Prop :=
  ageAtAppointment ≤ 35

/-- G-1.021, s. 137. At least one member represents diversity in the appointing board’s opinion. -/
def section137 (boardConsidersMemberRepresentativeOfDiversity : Prop) : Prop :=
  boardConsidersMemberRepresentativeOfDiversity

/-- G-1.021, s. 138. At least two-thirds independent within the stated board categories. -/
def section138 (independent coveredTotal : Nat) : Prop :=
  3 * independent ≥ 2 * coveredTotal

/-- G-1.021, s. 139. Limited and specific conflict alone does not remove independent status. -/
def section139 (limitedSpecificConflict onlyEvidence : Prop) : Prop :=
  limitedSpecificConflict ∧ onlyEvidence

/-- G-1.021, s. 140. Independent member’s written disclosure duty. -/
def section140 (independentMember relevantSituation reportedInWriting : Prop) : Prop :=
  independentMember ∧ relevantSituation → reportedInWriting

/-- G-1.021, s. 141. Independence proportion alone does not invalidate the board act or decision. -/
def section141 (soleDefectIsIndependenceProportion : Prop) : Prop :=
  soleDefectIsIndependenceProportion

/-- G-1.021, s. 142. Characteristics of the relevant population considered in appointments. -/
def section142 (takesSocioculturalEthnoculturalLinguisticCharacteristicsIntoAccount : Prop) : Prop :=
  takesSocioculturalEthnoculturalLinguisticCharacteristicsIntoAccount

/-- G-1.021, s. 143. Two disqualification branches for institution board membership. -/
def section143 (civilCodeDisqualification notResidentInQuebec : Prop) : Prop :=
  civilCodeDisqualification ∨ notResidentInQuebec

/-- G-1.021, s. 144. Incumbent remains after expiry until replacement or reappointment. -/
def section144 (termExpired replaced reappointed : Prop) : Prop :=
  termExpired ∧ ¬ replaced ∧ ¬ reappointed

/-- G-1.021, s. 145. Remuneration branch for board members other than the executive director. -/
def section145 (boardMember presidentAndExecutiveDirector roleWithinParameters : Prop) : Prop :=
  boardMember ∧ ¬ presidentAndExecutiveDirector ∧ roleWithinParameters

/-- G-1.021, s. 146. Board confidentiality duty subject to due authorization. -/
def section146 (coveredConfidentialInformation disclosed dulyAuthorized : Prop) : Prop :=
  coveredConfidentialInformation ∧ disclosed → dulyAuthorized

/-- G-1.021, s. 147. Chair and vice-chair chosen from independent members for no more than four years. -/
def section147 (termYears : Nat) (independentMember : Prop) : Prop :=
  independentMember ∧ termYears ≤ 4

/-- G-1.021, s. 148. Institution board chair presides over meetings. -/
def section148 (isChair presidesOverMeetings : Prop) : Prop :=
  isChair → presidesOverMeetings

/-- G-1.021, s. 149. Institution by-laws specify the board operating rules. -/
def section149 (institutionBylawsContainOperatingRules : Prop) : Prop :=
  institutionBylawsContainOperatingRules

/-- G-1.021, s. 150. Board sets directions and oversees implementation. -/
def section150 (establishesStrategicDirections overseesImplementation : Prop) : Prop :=
  establishesStrategicDirections ∧ overseesImplementation

/-- G-1.021, s. 151. Board advisory power directed to the president and executive director. -/
def section151 (opinionAddressedToExecutiveDirector subjectWithinStatutoryScope : Prop) : Prop :=
  opinionAddressedToExecutiveDirector ∧ subjectWithinStatutoryScope

/-- G-1.021, s. 152. Duty to maintain relations with served communities. -/
def section152 (maintainsRelationsWithServedCommunities : Prop) : Prop :=
  maintainsRelationsWithServedCommunities

/-- G-1.021, s. 153. Annual assessment of users’ experience. -/
def section153 (annualAssessmentOfUsersExperience : Prop) : Prop :=
  annualAssessmentOfUsersExperience

/-- G-1.021, s. 154. Annual institutional governance report in the required form. -/
def section154 (annualReportToSanteQuebecBoard boardRequiredFormUsed : Prop) : Prop :=
  annualReportToSanteQuebecBoard ∧ boardRequiredFormUsed

/-- G-1.021, s. 155. Mandatory watchdog committee. -/
def section155 (institutionBoardCreatesWatchdogCommittee : Prop) : Prop :=
  institutionBoardCreatesWatchdogCommittee

/-- G-1.021, s. 156. Follow-up of specified recommendations with the board. -/
def section156 (coveredRecommendation followUpWithInstitutionBoard : Prop) : Prop :=
  coveredRecommendation → followUpWithInstitutionBoard

/-- G-1.021, s. 157. Five-person watchdog committee with both named officers. -/
def section157 (members : Nat) (includesExecutiveDirectorAndComplaintsCommissioner : Prop) : Prop :=
  members = 5 ∧ includesExecutiveDirectorAndComplaintsCommissioner

/-- G-1.021, s. 158. Oversight of effective exercise of the board’s designated functions. -/
def section158 (institutionBoardPerformsCrossReferencedFunctionsEffectively : Prop) : Prop :=
  institutionBoardPerformsCrossReferencedFunctionsEffectively

/-- G-1.021, s. 159. Report to national committee at intervals it determines. -/
def section159 (reportToNationalWatchdogCommittee intervalsSetByNationalCommittee : Prop) : Prop :=
  reportToNationalWatchdogCommittee ∧ intervalsSetByNationalCommittee

/-- G-1.021, s. 160. Territorial board advisory committee duty on qualifying workforce request. -/
def section160 (territorialInstitution qualifyingWorkforceRequest : Prop) : Prop :=
  territorialInstitution ∧ qualifyingWorkforceRequest

/-- G-1.021, s. 161. Advisory recommendations focus on preserving relevant facility characteristics. -/
def section161 (recommendationAddressesFacilityCharacteristics : Prop) : Prop :=
  recommendationAddressesFacilityCharacteristics

/-- G-1.021, s. 162. Seven qualified advisory members appointed by the institution board. -/
def section162 (members : Nat) (qualifiedAndAppointedByInstitutionBoard : Prop) : Prop :=
  members = 7 ∧ qualifiedAndAppointedByInstitutionBoard

/-- G-1.021, s. 163. Discretion to create additional advisory committees. -/
def section163 (additionalCommittee advisesInstitutionBoard : Prop) : Prop :=
  additionalCommittee ∧ advisesInstitutionBoard

/-- G-1.021, s. 164. Executive director appointment with institution board consultation. -/
def section164 (appointmentBySanteQuebecBoard institutionBoardConsulted : Prop) : Prop :=
  appointmentBySanteQuebecBoard ∧ institutionBoardConsulted

/-- G-1.021, s. 165. Most senior institution officer under the immediate officer hierarchy. -/
def section165 (appointedUnder164 immediateAuthorityOfChiefExecutiveOfficer : Prop) : Prop :=
  appointedUnder164 ∧ immediateAuthorityOfChiefExecutiveOfficer

/-- G-1.021, s. 166. Institution organization within the statutory necessity limit. -/
def section166 (organizationNecessaryForStatutoryFunctions : Prop) : Prop :=
  organizationNecessaryForStatutoryFunctions

/-- G-1.021, s. 167. Proximity management principle in deciding institutional organization. -/
def section167 (determinesInstitutionOrganization favoursProximityManagement : Prop) : Prop :=
  determinesInstitutionOrganization → favoursProximityManagement

/-- G-1.021, s. 168. Philanthropic powers for the beneficiary institution exercised by its executive director. -/
def section168 (institutionBeneficiary exercisedByInstitutionExecutiveDirector : Prop) : Prop :=
  institutionBeneficiary ∧ exercisedByInstitutionExecutiveDirector

/-- G-1.021, s. 169. Approval prerequisite for institutional by-laws to take effect. -/
def section169 (institutionBylaws approvedByChiefExecutiveOfficer : Prop) : Prop :=
  institutionBylaws ∧ approvedByChiefExecutiveOfficer

/-- G-1.021, s. 170. Santé Québec ensures succession planning. -/
def section170 (santeQuebecPlansExecutiveDirectorSuccession : Prop) : Prop :=
  santeQuebecPlansExecutiveDirectorSuccession

/-- G-1.021, s. 171. Assistant complement determined by Santé Québec’s board. -/
def section171 (assistants boardDeterminedNumber : Nat) : Prop :=
  assistants ≤ boardDeterminedNumber

/-- G-1.021, s. 172. Consent needed for other professional work in covered management roles. -/
def section172 (coveredManagementRole otherProfessionalActivity chiefExecutiveOfficerConsented : Prop) : Prop :=
  coveredManagementRole ∧ otherProfessionalActivity → chiefExecutiveOfficerConsented

/-- G-1.021, s. 173. Continuing training offered for institution executive directors. -/
def section173 (continuingTrainingOfferedToExecutiveDirectors : Prop) : Prop :=
  continuingTrainingOfferedToExecutiveDirectors

/-- G-1.021, s. 174. Institution risk committee and appointment authority. -/
def section174 (eachInstitutionHasRiskCommittee membersNamedByExecutiveDirector : Prop) : Prop :=
  eachInstitutionHasRiskCommittee ∧ membersNamedByExecutiveDirector

/-- G-1.021, s. 175. Balanced representation of prescribed classes on the committee. -/
def section175 (coveredClassesBalanced : Prop) : Prop :=
  coveredClassesBalanced

/-- G-1.021, s. 176. Risk committee identifies and analyzes incidents and accident risks. -/
def section176 (identifiesRisksOfIncidentsOrAccidents analyzesRisks : Prop) : Prop :=
  identifiesRisksOfIncidentsOrAccidents ∧ analyzesRisks

/-- G-1.021, s. 177. Non-admissibility against any person in a covered proceeding. -/
def section177 (protectedRiskManagementAnswer admittedAgainstPerson adjudicativeProceeding : Prop) : Prop :=
  protectedRiskManagementAnswer ∧ adjudicativeProceeding → ¬ admittedAgainstPerson

/-- G-1.021, s. 178. Confidential minutes available for examination only to authorized classes. -/
def section178 (committeeMinutes examinationByAuthorizedClass : Prop) : Prop :=
  committeeMinutes → examinationByAuthorizedClass

/-- G-1.021, s. 179. Users’ committee required at every Santé Québec institution. -/
def section179 (institutionHasUsersCommittee : Prop) : Prop :=
  institutionHasUsersCommittee

/-- G-1.021, s. 180. Residents’ committee duty at a facility lodging users absent verified exception. -/
def section180 (facilityLodgesUsers verifiedException : Prop) : Prop :=
  facilityLodgesUsers ∧ ¬ verifiedException

/-- G-1.021, s. 181. Composition of a new committee determined by national users’ committee. -/
def section181 (newCommittee nationalUsersCommitteeDeterminesComposition : Prop) : Prop :=
  newCommittee → nationalUsersCommitteeDeterminesComposition

/-- G-1.021, s. 182. At least seven elected users’ committee members and representation from each residents’ committee. -/
def section182 (electedMembers : Nat) (eachResidentsCommitteeHasRepresentative : Prop) : Prop :=
  7 ≤ electedMembers ∧ eachResidentsCommitteeHasRepresentative

/-- G-1.021, s. 183. Statutory majority of users or residents under the ordinary rule. -/
def section183 (usersOrResidents total : Nat) : Prop :=
  total < 2 * usersOrResidents

/-- G-1.021, s. 184. Four-year ceiling on the covered committee terms. -/
def section184 (termYears : Nat) : Prop :=
  termYears ≤ 4

/-- G-1.021, s. 185. Information about rights and obligations is a statutory committee function. -/
def section185 (committeeInformsUsersOrResidentsAboutRightsAndObligations : Prop) : Prop :=
  committeeInformsUsersOrResidentsAboutRightsAndObligations

/-- G-1.021, s. 186. Users’ committee annual report delivered to both boards or committees. -/
def section186 (annualReportToInstitutionBoard annualReportToNationalCommittee : Prop) : Prop :=
  annualReportToInstitutionBoard ∧ annualReportToNationalCommittee

/-- G-1.021, s. 187. Institution executive director fosters proper committee functioning and user awareness. -/
def section187 (fostersCommitteeFunction usersInformed : Prop) : Prop :=
  fostersCommitteeFunction ∧ usersInformed

/-- G-1.021, s. 188. Ministerial orientation and budgetary powers promoting best practices. -/
def section188 (ministerialOrientationOrBudgetParameter promotesBestPractice : Prop) : Prop :=
  ministerialOrientationOrBudgetParameter ∧ promotesBestPractice

/-- G-1.021, s. 189. Each institution has an interdisciplinary clinical evaluation council. -/
def section189 (eachInstitutionHasInterdisciplinaryCouncil : Prop) : Prop :=
  eachInstitutionHasInterdisciplinaryCouncil

end QuebecLaw.HealthSystemGovernance.Provisions101To190
