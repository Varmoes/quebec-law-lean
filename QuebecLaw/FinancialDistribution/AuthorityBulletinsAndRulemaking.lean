namespace QuebecLaw.FinancialDistribution.AuthorityBulletinsAndRulemaking

inductive RepresentativeRuleTopic where
  | minimumQualificationsCoursesOrExams
  | exceptionToEntryRequirements
  | compulsoryTrainingTraineeActsAndSupervisorTerms
  | trainingExemptions
  | otherCertificateConditions
  | financialPlannerDevelopment
  | titlesAndAbbreviations
  | classesOfSector
  | compensationDisclosure
  | representativeInformationAndDocuments
  | claimsAdjustmentSupervisorQualificationsOrDuties

inductive PracticeRuleTopic where
  | incompatibleOccupation | practiceConditionsOrRestrictions | solicitationOrRepresentation
  | productInformationOrItsDelivery | other

inductive CertificateRuleTopic where
  | term | issueOrRenewalFees | issueOrRenewalProcedure | certificateParticulars
  | changedRegistryInformationNotice | other

/-- Section 190. AMF may agree with named institute on financial planning professional development. -/
def planningInstituteAgreementAvailable
    (withInstitutQuebecoisDePlanificationFinanciere concernsFinancialPlanningProfessionalDevelopment : Prop) : Prop :=
  withInstitutQuebecoisDePlanificationFinanciere ∧ concernsFinancialPlanningProfessionalDevelopment

/-- Section 193. Periodic bulletin with hearings, decisions and activity reporting. -/
def authorityBulletinCompliant
    (publishedPeriodically informsRepresentativesFirmsAndPublic includesDisciplineHearingRoll tribunalHearingExcerpt summaryEntityDecisions representativeDecisions summaryAuthorityActivityReport : Prop) : Prop :=
  publishedPeriodically ∧ informsRepresentativesFirmsAndPublic ∧ includesDisciplineHearingRoll ∧ tribunalHearingExcerpt ∧ summaryEntityDecisions ∧ representativeDecisions ∧ summaryAuthorityActivityReport

/-- Section 194. Draft and notice of delay and opportunity to comment to designated person. -/
def draftBulletinPublicationCompliant
    (publishedDraftInAuthorityBulletin statesWaitingPeriod statesInterestedPersonsCommentRoute : Prop) : Prop :=
  publishedDraftInAuthorityBulletin ∧ statesWaitingPeriod ∧ statesInterestedPersonsCommentRoute

/-- Section 196. AMF sets liability insurance terms for covered firms and representatives, including non-employee firm representatives. -/
def liabilityInsuranceRulemakingAllowed
    (coveredEntity regulatedSectorOrClass liabilityInsuranceContractRequirement : Prop) : Prop :=
  coveredEntity ∧ regulatedSectorOrClass ∧ liabilityInsuranceContractRequirement

/-- Section 197. Renew at least 30 days before expiry or contract with another insurer for at least one year from next day. -/
def renewalOrReplacementCompliant
    (daysBeforeExpiry replacementTermYears : Nat) (renewed contractedWithAnotherInsurer replacementStartsDayAfterExpiry : Prop) : Prop :=
  30 ≤ daysBeforeExpiry ∧ (renewed ∨ (contractedWithAnotherInsurer ∧ 1 ≤ replacementTermYears ∧ replacementStartsDayAfterExpiry))

/-- Section 200. Certificate entry, training, titles, disclosure and specified development or supervision regulation topics. -/
def representativeEntryRulemakingAllowed
    (scope : RepresentativeRuleTopic) (consultedPlanningInstitute appliesToClaimsSupervisorsUnder10 : Prop) : Prop :=
  match scope with | .financialPlannerDevelopment => consultedPlanningInstitute | .claimsAdjustmentSupervisorQualificationsOrDuties => appliesToClaimsSupervisorsUnder10 | _ => True

/-- Section 202. Sector-specific rules on incompatible occupations, practice terms, solicitations and product information. -/
def representativePracticeRulemakingAllowed
    (sectorSpecified : Prop) (topic : PracticeRuleTopic) : Prop :=
  sectorSpecified ∧ (match topic with | .other => False | _ => True)

/-- Section 202.1. AMF must prescribe ethics and compulsory professional development for non-financial-planner representatives in each sector. -/
def sectorEthicsAndDevelopmentRulemakingCompliant
    (ethicsPrescribed developmentForNonPlannersPrescribed : Prop) : Prop :=
  ethicsPrescribed ∧ developmentForNonPlannersPrescribed

/-- Section 202.2. Sector-specific documentation and format for firms acting without a natural intermediary. -/
def directFirmClientDisclosureRulemakingAllowed
    (sectorSpecified firmActsWithoutNaturalPersonIntermediary informationDocumentsOrTheirForm : Prop) : Prop :=
  sectorSpecified ∧ firmActsWithoutNaturalPersonIntermediary ∧ informationDocumentsOrTheirForm

/-- Section 203. Certificate term, fees, issuance/renewal, content and changed-information notice. Paragraph 5 repealed. -/
def certificateRulemakingAllowed
    (sectorSpecified : Prop) (topic : CertificateRuleTopic) : Prop :=
  sectorSpecified ∧ (match topic with | .other => False | _ => True)

/-- Section 204. Powers in listed range extend by sector class determined by AMF. -/
def sectorClassRulemakingAllowed
    (powerWithinSections200Through203 authorityIdentifiedSectorClass : Prop) : Prop :=
  powerWithinSections200Through203 ∧ authorityIdentifiedSectorClass

/-- Section 205. AMF may permit Québec practice from another province or country and impose professional requirements. -/
def remotePracticePermissionAllowed
    (sectorRepresentative basedInAnotherProvinceOrCountry activitiesInQuebec : Prop) : Prop :=
  sectorRepresentative ∧ basedInAnotherProvinceOrCountry ∧ activitiesInQuebec

/-- Section 207. Rules defining and disclosing business relationships for designated statutes. -/
def businessRelationshipRulemakingAllowed
    (definitionOrDisclosureRules forSection26Or58Four : Prop) : Prop :=
  definitionOrDisclosureRules ∧ forSection26Or58Four

/-- Section 208. AMF can prescribe insurer disclosures by named representative classes. -/
def insurerDisclosureRulemakingAllowed
    (coveredPersonsGroupRepresentativeOrDamageBroker informationAboutInsurersWhoseProductsOfferedToCounterparty : Prop) : Prop :=
  coveredPersonsGroupRepresentativeOrDamageBroker ∧ informationAboutInsurersWhoseProductsOfferedToCounterparty

/-- Section 209. Rules governing statutory notices and consent requests. -/
def noticeAndConsentFormRulemakingAllowed
    (formOrContent coveredNoticeUnder19Or22 orCoveredSpecificConsentFormUnder93 : Prop) : Prop :=
  formOrContent ∧ (coveredNoticeUnder19Or22 ∨ orCoveredSpecificConsentFormUnder93)

/-- Section 211. Rulemaking on replacements and renewals of insurance and annuity contracts. -/
def insuranceReplacementRenewalRulemakingAllowed
    (insuranceRepresentative replacementOrRenewalOfInsuranceOrAnnuity formalitiesConditionsOrRestrictions : Prop) : Prop :=
  insuranceRepresentative ∧ replacementOrRenewalOfInsuranceOrAnnuity ∧ formalitiesConditionsOrRestrictions

/-- Section 212. Special broker authorization, reporting, outside-insurer security and pre-placement written disclosures. -/
def specialBrokerRulemakingAllowed
    (specialBrokerEligibilityOrFilings firmSecurityAmountOrCalculation writtenClientDisclosureBeforeRiskPlacement : Prop) : Prop :=
  specialBrokerEligibilityOrFilings ∨ firmSecurityAmountOrCalculation ∨ writtenClientDisclosureBeforeRiskPlacement

/-- Section 215. Prohibited similar titles and abbreviations may be prescribed. -/
def restrictedSimilarTitleRulemakingAllowed
    (similarToFinancialPlanner similarToClaimsAdjuster coveredAbbreviation : Prop) : Prop :=
  similarToFinancialPlanner ∨ similarToClaimsAdjuster ∨ coveredAbbreviation

/-- Section 216. Special rules for qualified outside practitioners applying for corresponding Québec certificate, including activities and limits. -/
def externalPractitionerRulesAllowed
    (naturalPerson actsUnderOtherJurisdictionLawInNamedRole seekingCorrespondingQuebecCertificate : Prop) : Prop :=
  naturalPerson ∧ actsUnderOtherJurisdictionLawInNamedRole ∧ seekingCorrespondingQuebecCertificate

/-- Section 216.1. AMF rules may prescribe full policies or policy elements for all three listed actors. -/
def complaintPolicyRulemakingAllowed
    (firm independentRepresentative independentPartnership : Prop) : Prop :=
  firm ∨ independentRepresentative ∨ independentPartnership

/-- Section 217. Draft waiting period, ministerial or Government approval, substitute making and Gazette commencement. -/
def draftWaitingPeriodSatisfied
    (daysSinceDraftPublication : Nat) : Prop :=
  30 ≤ daysSinceDraftPublication

/-- Section 194. Approved regulations also appear in the AMF bulletin. -/
def approvedRegulationBulletinCompliant (approvedByMinisterOrGovernment publishedInBulletin :
    Prop) : Prop :=
  approvedByMinisterOrGovernment → publishedInBulletin

/-- Section 208. Rules may cover disclosures about lenders used by the broker's other clients. -/
def mortgageBrokerLenderDisclosureRulemakingAllowed (mortgageBroker
    disclosureOrItsTermsConcerningLendersOfOtherClients : Prop) : Prop :=
  mortgageBroker ∧ disclosureOrItsTermsConcerningLendersOfOtherClients

/-- Section 197. Notices differ for insurer intentions and policyholder cancellations. -/
def insurerNoticeCompliant (intendsNonrenewalOrCancellation noticeToAuthorityWithinPrescribedTime
    receivedCancellationFromCoveredInsured notifiedAuthorityOnReceipt : Prop) : Prop :=
  (intendsNonrenewalOrCancellation → noticeToAuthorityWithinPrescribedTime) ∧
    (receivedCancellationFromCoveredInsured → notifiedAuthorityOnReceipt)

inductive ApprovalBody where
  | minister | government
  deriving DecidableEq

inductive ApprovalProvision where
  | s115_2 | s203Paragraph2 | s225 | s226 | s278 | other

/-- Section 217. Government approves the five enumerated provisions. -/
def approvalBody : ApprovalProvision → ApprovalBody
  | .other => .minister
  | _ => .government

def substituteMakerAllowed (provision : ApprovalProvision) (maker : ApprovalBody)
    (authorityMissedTimeSetByCorrectBody : Prop) : Prop :=
  maker = approvalBody provision ∧ authorityMissedTimeSetByCorrectBody

/-- Section 217. Dates are chronologically comparable valid date encodings. -/
def regulationEffectiveDate (gazetteDate : Nat) (specifiedLaterDate : Option Nat) : Nat :=
  max gazetteDate (specifiedLaterDate.getD gazetteDate)

end QuebecLaw.FinancialDistribution.AuthorityBulletinsAndRulemaking
