namespace QuebecLaw.RealEstateBrokerage.ContractsAndOrganization

structure LicenceInterventionGrounds where
  priorCoveredLicensingAction : Prop
  bankruptcyAssignmentOrReceivingOrder : Prop
  brokerageRelatedConvictionOrPlea : Prop
  tutorshipOrProtectionMandate : Prop
  requiredHonestyAbsent : Prop

def LicenceInterventionGrounds.Applies (grounds : LicenceInterventionGrounds) : Prop :=
  grounds.priorCoveredLicensingAction ∨ grounds.bankruptcyAssignmentOrReceivingOrder ∨
    grounds.brokerageRelatedConvictionOrPlea ∨ grounds.tutorshipOrProtectionMandate ∨
    grounds.requiredHonestyAbsent

/-- Section 26. Oral contract nullity. -/
def OralBrokerageContractNull
    (oralContract : Prop) : Prop :=
  oralContract

/-- Section 27. Cumulative exception to ineffective post-expiry remuneration agreement. -/
def PostExpiryRemunerationExceptionApplies
    (agreementProvidesConditionalRemuneration exclusiveContract qualifyingPriorInterest noOtherExclusiveContract : Prop) (daysAfterExpiry : Nat) : Prop :=
  agreementProvidesConditionalRemuneration ∧ exclusiveContract ∧ qualifyingPriorInterest ∧ noOtherExclusiveContract ∧ daysAfterExpiry ≤ 180

/-- Section 28. Three-day discretionary termination by written notice. -/
def ClientCoolingOffTerminationSatisfied
    (duplicateSignedByBothReceived writtenNoticeSentOrDeliveredToLicenceHolder : Prop) (daysAfterReceipt : Nat) : Prop :=
  duplicateSignedByBothReceived ∧ writtenNoticeSentOrDeliveredToLicenceHolder ∧ daysAfterReceipt ≤ 3

/-- Section 29. Bar subject to qualifying transaction exception. -/
def RemunerationBarAfterClientTermination
    (terminatedUnder28 section27QualifyingTransaction : Prop) : Prop :=
  terminatedUnder28 ∧ ¬ section27QualifyingTransaction

/-- Section 29.1. Duty to terminate when aware of intended proposal and covered overlap. -/
def OverlappingContractMustBeTerminated
    (purchaseOrLeaseContract awareClientIntendsProposal samePropertyCoveredByOwnSaleLeaseExchangeContract regulatoryException : Prop) : Prop :=
  purchaseOrLeaseContract ∧ awareClientIntendsProposal ∧ samePropertyCoveredByOwnSaleLeaseExchangeContract ∧ ¬ regulatoryException

/-- Section 30. Client may not waive chapter rights by special agreement. -/
def ChapterRightsWaiverProhibited
    (specialAgreement purportsToWaiveChapterRight : Prop) : Prop :=
  specialAgreement ∧ purportsToWaiveChapterRight

/-- Section 31. Legal personality of the established Organization. -/
def BrokerageOrganizationIsLegalPerson
    (isStatutoryOrganization : Prop) : Prop :=
  isStatutoryOrganization

/-- Section 32. Core public protection and compliance mission. -/
def PublicProtectionMandateCoreSatisfied
    (enforcesProfessionalConduct inspectsLicenceHolders ensuresTransactionsComplyWithLaw : Prop) : Prop :=
  enforcesProfessionalConduct ∧ inspectsLicenceHolders ∧ ensuresTransactionsComplyWithLaw

/-- Section 33. Ministerial power to require opinion on matter within jurisdiction. -/
def MinisterMayRequireOrganizationOpinion
    (questionWithinOrganizationJurisdiction : Prop) : Prop :=
  questionWithinOrganizationJurisdiction

/-- Section 34. Requested arbitration after failed informal resolution. -/
def OrganizationMayArbitrate
    (licenceHolderClientDispute priorConciliationOrMediationFailed partiesRequestArbitration : Prop) : Prop :=
  licenceHolderClientDispute ∧ priorConciliationOrMediationFailed ∧ partiesRequestArbitration

/-- Section 35. Superior Court injunction application for matter relating to Act. -/
def OrganizationMaySeekInjunction
    (matterRelatesToAct : Prop) : Prop :=
  matterRelatesToAct

/-- Section 36. Search authority subject to Penal Procedure Code compliance. -/
def OrganizationSearchAuthorizedBySection
    (compliesWithCodeOfPenalProcedure : Prop) : Prop :=
  compliesWithCodeOfPenalProcedure

/-- Section 37. Alternative grounds for applicant refusal or terms. -/
def ApplicantLicenceInterventionAvailable
    (hasListedGrounds : LicenceInterventionGrounds) : Prop :=
  hasListedGrounds.Applies

/-- Section 38. Grounds apply to licence holder or applicable broker corporation. -/
def ExistingLicenceInterventionAvailable
    (applicablePerson : Prop) (grounds : LicenceInterventionGrounds) : Prop :=
  applicablePerson ∧ grounds.Applies

/-- Section 38.1. Missing required material gates refusal to examine or licence suspension. -/
def FailureToProvideInformationTriggersIntervention
    (informationOrDocumentRequired forSection37Or38 missing : Prop) : Prop :=
  informationOrDocumentRequired ∧ forSection37Or38 ∧ missing

/-- Section 39. Decision reported to syndic and serves as section 84 notice. -/
def Section38DecisionNoticeToSyndicRequired
    (organizationDecisionUnder38 : Prop) : Prop :=
  organizationDecisionUnder38

/-- Section 41. Service, allegations and fifteen-day observation lead time. -/
def LicenceInterventionNoticeSatisfied
    (forSection37Or38 noticeServed allegationsSetOut : Prop) (daysBeforeObservations : Nat) : Prop :=
  forSection37Or38 → noticeServed ∧ allegationsSetOut ∧ 15 ≤ daysBeforeObservations

/-- Section 42. Delegable statutory functions and powers. -/
def DelegableLicensingFunction
    (under37 under38 under39 under41 : Prop) : Prop :=
  under37 ∨ under38 ∨ under39 ∨ under41

/-- Section 43. Three decisions routed to Court of Québec. -/
def CourtOfQuebecContestationRouteApplies
    (decisionUnder37 decisionUnder38 suspensionUnder38Point1 : Prop) : Prop :=
  decisionUnder37 ∨ decisionUnder38 ∨ suspensionUnder38Point1

/-- Section 44.1. Publicity duty for covered decisions. -/
def LicensingDecisionPublicityRequired
    (suspendsLicence revokesLicence imposesConditionsOrRestrictions : Prop) : Prop :=
  suspendsLicence ∨ revokesLicence ∨ imposesConditionsOrRestrictions

/-- Section 45. Mission, prior notice and outside Québec legal gate. -/
def OrganizationAgreementGateSatisfied
    (linkedToMission ministerInformed counterpartyOutsideQuebec applicableExternalAgreementActSatisfied : Prop) : Prop :=
  linkedToMission ∧ ministerInformed ∧ (counterpartyOutsideQuebec → applicableExternalAgreementActSatisfied)

/-- Section 46. Continuing or additional training rules within regulation power. -/
def ContinuingTrainingRegulatoryPowerApplies
    (governsContinuingOrAdditionalTraining : Prop) : Prop :=
  governsContinuingOrAdditionalTraining

/-- Section 48. Power to regulate specialist titles and conferral or withdrawal terms. -/
def SpecialistTitleRegulatoryPowerApplies
    (brokerSpecialistTitle conferralOrWithdrawalTerms : Prop) : Prop :=
  brokerSpecialistTitle ∨ conferralOrWithdrawalTerms

/-- Section 49. Supplementary and special rules may target licence holders for regulation purposes. -/
def SupplementaryLicenceRulesMayBeSet
    (forPurposesOfRegulation rulesTargetLicenceHolders : Prop) : Prop :=
  forPurposesOfRegulation ∧ rulesTargetLicenceHolders

/-- Section 49.1. Oath does not bar internal sharing for public protection. -/
def InternalPublicProtectionSharingNotBarredByOath
    (withinOrganization forPublicProtection : Prop) : Prop :=
  withinOrganization ∧ forPublicProtection

/-- Section 50. Government substitution sixty days after formal notice. -/
def GovernmentMayExerciseOrganizationRegulatoryPower
    (formalNoticeServed requiringRegulationProvidedByAct : Prop) (daysSinceService : Nat) : Prop :=
  formalNoticeServed ∧ requiringRegulationProvidedByAct ∧ 60 ≤ daysSinceService

/-- Section 52. Insurers Act authorization gate for fund, administration and mandatory enrollment. -/
def OrganizationInsuranceFundAuthorityAvailable
    (authorityAuthorizedUnderInsurersAct41 : Prop) : Prop :=
  authorityAuthorizedUnderInsurersAct41

/-- Section 53. Insured information disclosure limited to fund purposes. -/
def InsuredInformationDisclosureProhibited
    (informationAboutInsured forPurposeOfFund : Prop) : Prop :=
  informationAboutInsured ∧ ¬ forPurposeOfFund

/-- Section 53.1. Immediate notification duty for committee and member. -/
def InsuranceCommitteeMustNotifySyndic
    (committeeOrMember reasonableGroundsOfOffenceUnderAct : Prop) : Prop :=
  committeeOrMember ∧ reasonableGroundsOfOffenceUnderAct

/-- Section 54. Organization must adopt and bring internal operating by-laws into force. -/
def OrganizationInternalByLawDutySatisfied
    (operatingByLawsAdopted broughtIntoForce : Prop) : Prop :=
  operatingByLawsAdopted ∧ broughtIntoForce

/-- Section 55. Québec seat at prescribed place and Gazette publication. -/
def HeadOfficeRequirementsSatisfied
    (locatedInQuebec atByLawPlace addressOrChangeNoticePublished : Prop) : Prop :=
  locatedInQuebec ∧ atByLawPlace ∧ addressOrChangeNoticePublished

end QuebecLaw.RealEstateBrokerage.ContractsAndOrganization
