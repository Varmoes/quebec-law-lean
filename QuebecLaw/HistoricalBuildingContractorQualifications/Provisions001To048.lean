/-! Historical partial models for Q-1 archive positions 1–48. -/

namespace QuebecLaw.HistoricalBuildingContractorQualifications.Provisions001To048

/-- Independently verify the applicable wording, including any continued effect after replacement. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19920201 ∨ verifiedSaving)

/-- Section 1. Models the site and vicinity elements of the construction-work definition. -/
def historicConstructionWork (applies : Prop) (ordinaryContext listedWorkOnBuildingOrCivilWork onSiteOrInVicinity : Prop) : Prop :=
  applies ∧ (ordinaryContext ∧ listedWorkOnBuildingOrCivilWork ∧ onSiteOrInVicinity)

/-- Section 2. General contractor application subject to transition. -/
def contractorInScope (applies : Prop) (contractor transitionalProvisionsAllow : Prop) : Prop :=
  applies ∧ (contractor ∧ transitionalProvisionsAllow)

/-- Section 3. Discretionary category exclusion in municipalities of 5,000 or fewer. -/
def governmentMayExcludeWork (applies : Prop) (designatedCategory : Prop) (municipalPopulation : Nat) : Prop :=
  applies ∧ (designatedCategory ∧ municipalPopulation ≤ 5000)

/-- Section 4. Agricultural exclusion only. -/
def agriculturalExclusion (applies : Prop) (ordinaryFarmOperation operatedByFarmer : Prop) (fullTimeWorkers : Nat) : Prop :=
  applies ∧ (ordinaryFarmOperation ∧ (operatedByFarmer ∨ fullTimeWorkers < 3))

/-- Section 5. Statutory name of the constituted board. -/
def historicBoardName : String :=
  "Régie des entreprises de construction du Québec"

/-- Section 6. Licensing mandate. -/
def boardLicensingMandate (applies : Prop) (licenceProvidedByAct : Prop) : Prop :=
  applies ∧ (licenceProvidedByAct)

/-- Section 7. Designated main office and Gazette commencement. -/
def headOfficeOrderInForce (applies : Prop) (governmentOrder quebecCityOrMontreal gazettePublication : Prop) : Prop :=
  applies ∧ (governmentOrder ∧ quebecCityOrMontreal ∧ gazettePublication)

/-- Section 8. Nine government appointees. -/
def boardSizeSatisfied (applies : Prop) (governmentAppointsAll : Prop) (members : Nat) : Prop :=
  applies ∧ (governmentAppointsAll ∧ members = 9)

/-- Section 9. Voting exception for the six members on specified governance and fee decisions. -/
def sixMembersMayVote (applies : Prop) (constitutionOrRegulationOrRegulatedLicenceFees : Prop) : Prop :=
  applies ∧ (constitutionOrRegulationOrRegulatedLicenceFees)

/-- Section 10. Government fixes applicable board compensation. -/
def memberCompensationSetByGovernment (applies : Prop) (governmentSetsApplicableRemuneration : Prop) : Prop :=
  applies ∧ (governmentSetsApplicableRemuneration)

/-- Section 11. Holdover after expiry until reappointment or replacement. -/
def expiredMemberContinues (applies : Prop) (termExpired reappointedOrReplaced : Prop) : Prop :=
  applies ∧ (termExpired ∧ ¬ reappointedOrReplaced)

/-- Section 12. Conflict forfeiture and prompt disposal exception. -/
def conflictForfeiture (applies : Prop) (executiveMember conflictingInterest inheritedOrDonated promptRenunciationOrDisposal : Prop) : Prop :=
  applies ∧ (executiveMember ∧ conflictingInterest ∧ ¬ (inheritedOrDonated ∧ promptRenunciationOrDisposal))

/-- Section 13. Vice-president substitutes for absent or ill president. -/
def vicePresidentReplacesPresident (applies : Prop) (presidentAbsentOrIllAndUnableToAct : Prop) : Prop :=
  applies ∧ (presidentAbsentOrIllAndUnableToAct)

/-- Section 14. Delegation of general manager powers to employee. -/
def managerDelegationPermitted (applies : Prop) (president delegatesManagerPower employeeOfBoard : Prop) : Prop :=
  applies ∧ (president ∧ delegatesManagerPower ∧ employeeOfBoard)

/-- Section 15. Exclusive service duty for three executive members. -/
def exclusiveServiceDuty (applies : Prop) (executiveMember : Prop) : Prop :=
  applies ∧ (executiveMember)

/-- Section 16. Quorum rule and extra attendance for section 9 matters. -/
def quorumMinimumMet (applies : Prop) (presidentOrProperSubstitute specialMatter : Prop) (executivePresent otherMembersPresent : Nat) : Prop :=
  applies ∧ (presidentOrProperSubstitute ∧ 2 ≤ executivePresent ∧ (specialMatter → 3 ≤ otherMembersPresent))

/-- Section 17. Thirty-day written, reasoned decision. -/
def decisionTimely (applies : Prop) (written reasoned : Prop) (daysAfterReceipt : Nat) : Prop :=
  applies ∧ (written ∧ reasoned ∧ daysAfterReceipt ≤ 30)

/-- Section 17.1. Renewal delegation by by-law, generally or specifically. -/
def licenceRenewalDelegation (applies : Prop) (bylaw toGeneralManagerOrDesignee renewalPower : Prop) : Prop :=
  applies ∧ (bylaw ∧ toGeneralManagerOrDesignee ∧ renewalPower)

/-- Section 18. Authenticity of approved certified minutes. -/
def minutesAuthentic (applies : Prop) (approvedByBoard certifiedByPresidentOrSecretary : Prop) : Prop :=
  applies ∧ (approvedByBoard ∧ certifiedByPresidentOrSecretary)

/-- Section 19. Public Service Act appointment and remuneration linkage. -/
def publicServiceEmploymentRule (applies : Prop) (coveredBoardEmployeeOrInspector : Prop) : Prop :=
  applies ∧ (coveredBoardEmployeeOrInspector)

/-- Section 19.1. Municipal verification power subject to designation and conditions. -/
def municipalOfficerCanVerify (applies : Prop) (governmentDesignationByRegulation prescribedConditionsMet specifiedLicenceVerification : Prop) : Prop :=
  applies ∧ (governmentDesignationByRegulation ∧ prescribedConditionsMet ∧ specifiedLicenceVerification)

/-- Section 19.2. Good-faith protection from prosecution. -/
def prosecutionImmunity (applies : Prop) (boardMemberOrStaffOrDelegate actInDuties goodFaith : Prop) : Prop :=
  applies ∧ (boardMemberOrStaffOrDelegate ∧ actInDuties ∧ goodFaith)

/-- Section 20. Construction-site compliance inspection authority in the historical text. -/
def inspectionAuthority (applies : Prop) (inspector constructionSite statutoryCompliancePurpose : Prop) : Prop :=
  applies ∧ (inspector ∧ constructionSite ∧ statutoryCompliancePurpose)

/-- Section 21. Inspector demands for required documentation and necessary information. -/
def inspectionProductionAuthority (applies : Prop) (inspector requiredLicenceOrDocument necessaryInformation : Prop) : Prop :=
  applies ∧ (inspector ∧ (requiredLicenceOrDocument ∨ necessaryInformation))

/-- Section 22. Reporting of inspection activity. -/
def activityReportCompliant (applies : Prop) (inspector submittedToBoard regulatoryRulesMet : Prop) : Prop :=
  applies ∧ (inspector ∧ submittedToBoard ∧ regulatoryRulesMet)

/-- Section 23. Inquiry jurisdiction. -/
def boardInquiryPermitted (applies : Prop) (boardOrDesignee matterWithinBoardJurisdiction : Prop) : Prop :=
  applies ∧ (boardOrDesignee ∧ matterWithinBoardJurisdiction)

/-- Section 24. Annual June 30 deadline. -/
def boardAnnualReportTimely (applies : Prop) (reportToMinister coversPrecedingFiscalYear byJune30 : Prop) : Prop :=
  applies ∧ (reportToMinister ∧ coversPrecedingFiscalYear ∧ byJune30)

/-- Section 25. Proof of licence required to act or use the title. -/
def contractorTitleOrActivityPermitted (applies : Prop) (holdsAndProvesCorrespondingLicence : Prop) : Prop :=
  applies ∧ (holdsAndProvesCorrespondingLicence)

/-- Section 26. Rebuttable contractor presumption. -/
def presumedContractor (applies : Prop) (performsOrCausesWork offersForSaleOrExchange provesWorkNotForSaleOrExchange : Prop) : Prop :=
  applies ∧ (performsOrCausesWork ∧ offersForSaleOrExchange ∧ ¬ provesWorkNotForSaleOrExchange)

/-- Section 27. Licence specifies covered work categories and subcategories. -/
def licenceScopeRecorded (applies : Prop) (authorizedCategoriesAndSubcategoriesIndicated : Prop) : Prop :=
  applies ∧ (authorizedCategoriesAndSubcategoriesIndicated)

/-- Section 28. Form, supporting documents and duties for issue applications. -/
def applicationMeetsFilingRequirements (applies : Prop) (filedWithBoard properForm requiredDocuments requiredDuties : Prop) : Prop :=
  applies ∧ (filedWithBoard ∧ properForm ∧ requiredDocuments ∧ requiredDuties)

/-- Section 29. Special application register duty. -/
def applicationMustBeRegistered (applies : Prop) (applicationForIssue receivedByBoardOrDesignee : Prop) : Prop :=
  applies ∧ (applicationForIssue ∧ receivedByBoardOrDesignee)

/-- Section 30. At least one qualified natural person participating in management. -/
def entityHasQualifiedManager (applies : Prop) (partnershipOrCorporation : Prop) (manages meetsOtherQualifications : Nat → Prop) : Prop :=
  applies ∧ (partnershipOrCorporation ∧ ∃ person, manages person ∧ meetsOtherQualifications person)

/-- Section 31. Competence evidence only. -/
def naturalPersonCompetenceRequirement (applies : Prop) (relevantManagementAndWorkKnowledgeOrExperienceProven : Prop) : Prop :=
  applies ∧ (relevantManagementAndWorkKnowledgeOrExperienceProven)

/-- Section 32. Age and French-language conditions. -/
def naturalPersonAgeAndLanguage (applies : Prop) (fullAge appropriateFrench : Prop) : Prop :=
  applies ∧ (fullAge ∧ appropriateFrench)

/-- Section 33. Solvency branch for partnerships versus corporations. -/
def entitySolvencyRequirement (applies : Prop) (partnership entitySolvent eachPartnerSolvent : Prop) : Prop :=
  applies ∧ ((partnership → eachPartnerSolvent) ∧ (¬ partnership → entitySolvent))

/-- Section 33.1. Discretionary relief for specified bankruptcy disqualification. -/
def bankruptcyDisqualificationRelief (applies : Prop) (qualifyingBankruptcyGround application beforeThreeYears bankruptcyNotAttributable : Prop) : Prop :=
  applies ∧ (qualifyingBankruptcyGround ∧ application ∧ beforeThreeYears ∧ bankruptcyNotAttributable)

/-- Section 34. Regulatory gate for residential-construction security. -/
def residentialSecurityPower (applies : Prop) (regulatedConstructionCategory regulatedResidentialBuilding : Prop) : Prop :=
  applies ∧ (regulatedConstructionCategory ∧ regulatedResidentialBuilding)

/-- Section 34.1. By-law power to require security benefiting clients. -/
def clientSecurityPower (applies : Prop) (applicant bylaw securityPayableToMinisterOfFinance specifiedClientIndemnity : Prop) : Prop :=
  applies ∧ (applicant ∧ bylaw ∧ securityPayableToMinisterOfFinance ∧ specifiedClientIndemnity)

/-- Section 35. Temporary licence requirement. -/
def temporaryLicenceRequired (applies : Prop) (principalEstablishmentOutsideQuebec proposedConstructionInQuebec : Prop) : Prop :=
  applies ∧ (principalEstablishmentOutsideQuebec ∧ proposedConstructionInQuebec)

/-- Section 36. Required names on entity licence. -/
def entityLicenceIdentifiesQualifiers (applies : Prop) (partnershipOrCorporation qualifyingNaturalPersonsNamed : Prop) : Prop :=
  applies ∧ (partnershipOrCorporation ∧ qualifyingNaturalPersonsNamed)

/-- Section 37. Written notice within 15 days. -/
def entitlementLossNoticeTimely (applies : Prop) (writtenNoticeToBoard lossOfEntitlement : Prop) (daysAfterLoss : Nat) : Prop :=
  applies ∧ (writtenNoticeToBoard ∧ lossOfEntitlement ∧ daysAfterLoss ≤ 15)

/-- Section 38. Replacement timing, with distinct calendar units. -/
def replacementTimely (applies : Prop) (qualifierDied : Prop) (elapsedDays elapsedMonths : Nat) : Prop :=
  applies ∧ ((qualifierDied → elapsedMonths ≤ 3) ∧ (¬ qualifierDied → elapsedDays ≤ 60))

/-- Section 39. Thirty-day duty after qualifying enterprise or partnership change. -/
def entityChangeNoticeTimely (applies : Prop) (qualifyingEntityChange notifiedBoard : Prop) (daysAfterChange : Nat) : Prop :=
  applies ∧ (qualifyingEntityChange ∧ notifiedBoard ∧ daysAfterChange ≤ 30)

/-- Section 40. Discretionary shorter term. -/
def shortLicenceTermAllowed (applies : Prop) (boardFindsPublicInterest administrativeReasons : Prop) : Prop :=
  applies ∧ (boardFindsPublicInterest ∨ administrativeReasons)

/-- Section 41. Selected licence register fields. -/
def licenceRegisterMeetsSelectedRequirements (applies : Prop) (holderAndQualifierNamesAndAddresses workCategoriesAndSubcategories : Prop) : Prop :=
  applies ∧ (holderAndQualifierNamesAndAddresses ∧ workCategoriesAndSubcategories)

/-- Section 42. Board remits collected issue and renewal duties to Minister of Finance. -/
def dutyRemittanceRequired (applies : Prop) (collectedIssueOrRenewalDuties : Prop) : Prop :=
  applies ∧ (collectedIssueOrRenewalDuties)

/-- Section 43. Discretionary suspension or cancellation on loss of qualifications. -/
def suspensionForLostQualificationsAvailable (applies : Prop) (writtenComplaint boardSatisfiedIssueConditionsLost : Prop) : Prop :=
  applies ∧ (writtenComplaint ∧ boardSatisfiedIssueConditionsLost)

end QuebecLaw.HistoricalBuildingContractorQualifications.Provisions001To048
