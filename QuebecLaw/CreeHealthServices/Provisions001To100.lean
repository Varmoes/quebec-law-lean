import Std

namespace QuebecLaw.CreeHealthServices.Provisions001To100

/-- S-5, s. 1. Models the definition of institution subject to context. -/
def institutionTypeDefinition (verifiedApplicableVersionAndTerritory : Prop)
    (localCommunityCentre hospitalCentre socialServicesCentre receptionCentre contraryContext : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (¬ contraryContext ∧ (localCommunityCentre ∨ hospitalCentre ∨ socialServicesCentre ∨ receptionCentre))

/-- S-5, s. 1.1. Models the overriding territorial scope. -/
def creeTerritorialScope (verifiedApplicableVersionAndTerritory : Prop)
    (concernsCreeBoardTerritory : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (concernsCreeBoardTerritory)

/-- S-5, s. 2. Models general institutional application subject to the benevolent activities exception. -/
def ordinaryInstitutionScope (verifiedApplicableVersionAndTerritory : Prop)
    (institution qualifyingBenevolentException : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institution ∧ ¬ qualifyingBenevolentException)

/-- S-5, s. 3. Models the scope of the first ministerial objective. -/
def publicHealthMinisterialObjective (verifiedApplicableVersionAndTerritory : Prop)
    (aimedAtPopulationHealthOrSocialConditions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (aimedAtPopulationHealthOrSocialConditions)

/-- S-5, s. 3.1. Models mandatory categories included in postgraduate training allocations. -/
def annualPostgraduatePositionClasses (verifiedApplicableVersionAndTerritory : Prop)
    (generalPracticeOrFamilyMedicineIncluded otherRequiredSpecialtyTrainingIncluded : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (generalPracticeOrFamilyMedicineIncluded ∧ otherRequiredSpecialtyTrainingIncluded)

/-- S-5, s. 4. Models core service delivery criteria and resource qualification. -/
def servicesRightResourceQualification (verifiedApplicableVersionAndTerritory : Prop)
    (adequateContinuousAndPersonal considersOrganizationAndResources : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (adequateContinuousAndPersonal ∧ considersOrganizationAndResources)

/-- S-5, s. 5. Models the bar on preference or discrimination based on the listed grounds. -/
def serviceDiscriminationBar (verifiedApplicableVersionAndTerritory : Prop)
    (serviceDecision preferenceOrDiscrimination onListedGround : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (serviceDecision ∧ preferenceOrDiscrimination ∧ onListedGround)

/-- S-5, s. 5.1. Models the resource- and program-qualified English-language service entitlement. -/
def englishServiceRight (verifiedApplicableVersionAndTerritory : Prop)
    (englishSpeaking accessProgramProvidesService takesResourcesAndOrganizationIntoAccount : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (englishSpeaking ∧ accessProgramProvidesService ∧ takesResourcesAndOrganizationIntoAccount)

/-- S-5, s. 6. Models the qualified nonrestriction on provider choice. -/
def residentChoiceProtection (verifiedApplicableVersionAndTerritory : Prop)
    (quebecResident choosesProfessionalOrInstitution applicableLawAllows : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (quebecResident ∧ choosesProfessionalOrInstitution ∧ applicableLawAllows)

/-- S-5, s. 7. Models the ordinary exceptions to confidentiality for institutional medical and social service records. -/
def ordinaryBeneficiaryRecordAccess (verifiedApplicableVersionAndTerritory : Prop)
    (consent courtOrCoronerOrder statutoryDisclosureRequired : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (consent ∨ courtOrCoronerOrder ∨ statutoryDisclosureRequired)

/-- S-5, s. 8. Models rights-based access by qualifying successors or representatives. -/
def successionRepresentativeAccess (verifiedApplicableVersionAndTerritory : Prop)
    (heirLegateeOrLegalRepresentative exercisesRightsInThatCapacity : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (heirLegateeOrLegalRepresentative ∧ exercisesRightsInThatCapacity)

/-- S-5, s. 8.1. Models both age branches for mandatory refusal of parental record access. -/
def parentalRecordAccessRefusal (verifiedApplicableVersionAndTerritory : Prop)
    (age : Nat) (youthProtectionInterventionOrDecision directorConsulted minorConsultedRefused healthPrejudice : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (age < 18 ∧ healthPrejudice ∧ ((age < 14 ∧ youthProtectionInterventionOrDecision ∧ directorConsulted) ∨ (14 ≤ age ∧ minorConsultedRefused)))

/-- S-5, s. 9. Models the two statutory institution classifications. -/
def institutionClassifiedPublicOrPrivate (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitution privateInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitution ∨ privateInstitution)

/-- S-5, s. 10. Models the public institution classification for creation, amalgamation or conversion under the Act. -/
def actCreatedInstitutionPublic (verifiedApplicableVersionAndTerritory : Prop)
    (createdUnderAct amalgamationOrConversionUnderAct : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (createdUnderAct ∨ amalgamationOrConversionUnderAct)

/-- S-5, s. 11. Models the residual public classification of nonprofit reception centres. -/
def nonprofitReceptionCentrePublic (verifiedApplicableVersionAndTerritory : Prop)
    (nonprofitReceptionCentre legalPersonUnderSection10 exceptionUnderSection12 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (nonprofitReceptionCentre ∧ ¬ legalPersonUnderSection10 ∧ ¬ exceptionUnderSection12)

/-- S-5, s. 12. Models the twenty-person capacity branch. -/
def smallReceptionCentrePrivate (verifiedApplicableVersionAndTerritory : Prop)
    (otherwiseQualifyingNonprofitReceptionCentre : Prop) (simultaneousCapacity : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (otherwiseQualifyingNonprofitReceptionCentre ∧ simultaneousCapacity ≤ 20)

/-- S-5, s. 13. Models residual private classification. -/
def defaultPrivateClassification (verifiedApplicableVersionAndTerritory : Prop)
    (institution publicUnderPrecedingSections : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institution ∧ ¬ publicUnderPrecedingSections)

/-- S-5, s. 14. Models where government may establish a regional council. -/
def regionalCouncilCreationAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (governmentDeterminedQuebecRegion : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (governmentDeterminedQuebecRegion)

/-- S-5, s. 15. Models both naming requirements. -/
def regionalCouncilNameRequirements (verifiedApplicableVersionAndTerritory : Prop)
    (includesHealthAndSocialServicesCouncil identifiesRegion : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (includesHealthAndSocialServicesCouncil ∧ identifiesRegion)

/-- S-5, s. 16. Models legal personality of a regional council. -/
def regionalCouncilLegalPerson (verifiedApplicableVersionAndTerritory : Prop)
    (regionalCouncil : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalCouncil)

/-- S-5, s. 17. Models creating committees to pursue council objects. -/
def regionalCouncilMayCreateCommittee (verifiedApplicableVersionAndTerritory : Prop)
    (neededForCouncilObjects createdByByLaw : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (neededForCouncilObjects ∧ createdByByLaw)

/-- S-5, s. 18. Models the public-participation function in paragraph a. -/
def populationParticipationFunction (verifiedApplicableVersionAndTerritory : Prop)
    (definingNeedsOrOperatingServiceInstitutions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (definingNeedsOrOperatingServiceInstitutions)

/-- S-5, s. 18.0.1. Models cooperation when preparing an English-language access program. -/
def englishAccessProgramPreparation (verifiedApplicableVersionAndTerritory : Prop)
    (preparedWithInstitutions additionalCouncilsNecessary additionalCouncilsInvolved : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (preparedWithInstitutions ∧ (additionalCouncilsNecessary → additionalCouncilsInvolved))

/-- S-5, s. 18.1. Models submission of criteria and policies to the designated regional council for approval. -/
def criteriaAndTransferPolicySubmission (verifiedApplicableVersionAndTerritory : Prop)
    (hospitalOrReceptionCentre councilDesignatedByRegulation admissionDischargeAndTransferPoliciesSubmitted : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (hospitalOrReceptionCentre ∧ councilDesignatedByRegulation ∧ admissionDischargeAndTransferPoliciesSubmitted)

/-- S-5, s. 18.2. Models the authorized council and institution scope for requesting statistics. -/
def councilMayRequireDailyStatistics (verifiedApplicableVersionAndTerritory : Prop)
    (councilDesignated publicOrSpecifiedPrivateInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (councilDesignated ∧ publicOrSpecifiedPrivateInstitution)

/-- S-5, s. 18.3. Models a responsibility of the historical Montréal council. -/
def historicalMontrealEmergencyCriteria (verifiedApplicableVersionAndTerritory : Prop)
    (montrealMetropolitanCouncil admissionCriteriaOrTransferPolicies emergencyDistributionPurpose : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (montrealMetropolitanCouncil ∧ admissionCriteriaOrTransferPolicies ∧ emergencyDistributionPurpose)

/-- S-5, s. 18.4. Models the decision bases that bind institutions. -/
def specifiedRegionalDecisionBinding (verifiedApplicableVersionAndTerritory : Prop)
    (decisionProvision : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (decisionProvision ∈ ["18(d)", "18(e.1)", "18(g)", "18.2", "18.3"])

/-- S-5, s. 18.5. Models the prerequisites to the historical Partagec delegation. -/
def historicalQuebecCouncilDelegationGate (verifiedApplicableVersionAndTerritory : Prop)
    (quebecRegionCouncil partagecRecipient ministerAuthorized conditionsSatisfied : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (quebecRegionCouncil ∧ partagecRecipient ∧ ministerAuthorized ∧ conditionsSatisfied)

/-- S-5, s. 19. Models the written 30-day response to the regional council’s recommendation. -/
def directorRecommendationResponseDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (receipt response : Nat) (written : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (written ∧ receipt ≤ response ∧ response ≤ receipt + 30)

/-- S-5, s. 20. Models the council’s election regulation and supervision role. -/
def regionalCouncilElectionSupervision (verifiedApplicableVersionAndTerritory : Prop)
    (electionOfInstitutionBoardRequiredByAct : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (electionOfInstitutionBoardRequiredByAct)

/-- S-5, s. 21. Models the council’s scope to prescribe appointment procedure. -/
def regionalCouncilAppointmentRegulationScope (verifiedApplicableVersionAndTerritory : Prop)
    (statutoryInstitutionBoardAppointment : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (statutoryInstitutionBoardAppointment)

/-- S-5, s. 22. Models the alternate triggers for ministerial substitution. -/
def ministerAssumesElectionFunctions (verifiedApplicableVersionAndTerritory : Prop)
    (noRegionalCouncil councilFailedUnder20Or21 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (noRegionalCouncil ∨ councilFailedUnder20Or21)

/-- S-5, s. 23. Models the annual meeting minimum and public invitation. -/
def regionalCouncilPublicMeeting (verifiedApplicableVersionAndTerritory : Prop)
    (annualPublicMeetings : Nat) (regionalPopulationInvited : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (1 ≤ annualPublicMeetings ∧ regionalPopulationInvited)

/-- S-5, s. 24. Models the number and required inclusion for the ordinary board. -/
def ordinaryRegionalBoardSize (verifiedApplicableVersionAndTerritory : Prop)
    (count : Nat) (includesDirectorGeneral : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (count = 15 ∧ includesDirectorGeneral)

/-- S-5, s. 24.1. Models the Montréal metropolitan board size. -/
def historicalMontrealBoardSize (verifiedApplicableVersionAndTerritory : Prop)
    (count : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (count = 18)

/-- S-5, s. 26. Models the ordinary consecutive renewal limit. -/
def consecutiveRenewalLimit (verifiedApplicableVersionAndTerritory : Prop)
    (consecutiveRenewals : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (consecutiveRenewals ≤ 1)

/-- S-5, s. 27. Models the limits on board member payments. -/
def councilMemberPaymentGate (verifiedApplicableVersionAndTerritory : Prop)
    (remunerationOrTravelReimbursement withinRegulatoryLimit : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (remunerationOrTravelReimbursement ∧ withinRegulatoryLimit)

/-- S-5, s. 28. Models holding office until reappointment, re-election or replacement. -/
def regionalDirectorHoldover (verifiedApplicableVersionAndTerritory : Prop)
    (termExpired reappointedReelectedOrReplaced : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (termExpired ∧ ¬ reappointedReelectedOrReplaced)

/-- S-5, s. 29. Models the resolution route for vacancies other than director general. -/
def regionalBoardVacancyResolution (verifiedApplicableVersionAndTerritory : Prop)
    (vacantRoleIsDirectorGeneral resolutionAdopted limitedToUnexpiredTerm : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (¬ vacantRoleIsDirectorGeneral ∧ resolutionAdopted ∧ limitedToUnexpiredTerm)

/-- S-5, s. 30. Models annual internal election of chair and vice-chair. -/
def regionalBoardAnnualOfficers (verifiedApplicableVersionAndTerritory : Prop)
    (annualGeneralMeeting electsChairAndViceChairFromMembers : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (annualGeneralMeeting ∧ electsChairAndViceChairFromMembers)

/-- S-5, s. 31. Models the conflict grounds and inheritance-or-gift exception. -/
def directorGeneralConflictForfeitureGate (verifiedApplicableVersionAndTerritory : Prop)
    (conflictingInterest inheritedOrGift renounced informedBoard disposedInTime : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (conflictingInterest ∧ ¬ (inheritedOrGift ∧ (renounced ∨ (informedBoard ∧ disposedInTime))))

/-- S-5, s. 32. Models the instrument for creating an administrative committee. -/
def regionalAdministrativeCommitteeByLaw (verifiedApplicableVersionAndTerritory : Prop)
    (boardByLaw establishesCommittee definesFunctionsPowersAndDuties : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (boardByLaw ∧ establishesCommittee ∧ definesFunctionsPowersAndDuties)

/-- S-5, s. 34. Models conditional committee holdover. -/
def administrativeCommitteeHoldover (verifiedApplicableVersionAndTerritory : Prop)
    (termExpired remainsDirector reappointedOrReplaced : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (termExpired ∧ remainsDirector ∧ ¬ reappointedOrReplaced)

/-- S-5, s. 35. Models replacement method and duration. -/
def administrativeCommitteeVacancy (verifiedApplicableVersionAndTerritory : Prop)
    (sameAppointmentMethod limitedToUnexpiredTerm : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (sameAppointmentMethod ∧ limitedToUnexpiredTerm)

/-- S-5, s. 36. Models the regulatory scope of the director general’s administrative role. -/
def directorGeneralAdministration (verifiedApplicableVersionAndTerritory : Prop)
    (directorGeneral withinCouncilRegulations : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (directorGeneral ∧ withinCouncilRegulations)

/-- S-5, s. 37. Models the unpaid exception to exclusive work for the council. -/
def unpaidOutsideRoleException (verifiedApplicableVersionAndTerritory : Prop)
    (additionalRoleOrService noRemunerationOrDirectOrIndirectBenefit : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (additionalRoleOrService ∧ noRemunerationOrDirectOrIndirectBenefit)

/-- S-5, s. 38. Models nomination and appointment for senior management personnel. -/
def seniorPersonnelAppointment (verifiedApplicableVersionAndTerritory : Prop)
    (boardAppointment directorGeneralRecommended : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (boardAppointment ∧ directorGeneralRecommended)

/-- S-5, s. 39. Models authenticity of approved minutes and certified copies or extracts. -/
def authenticCouncilMinutes (verifiedApplicableVersionAndTerritory : Prop)
    (approvedMinutes copyOrExtractCertifiedByChairOrSecretary : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (approvedMinutes ∨ copyOrExtractCertifiedByChairOrSecretary)

/-- S-5, s. 40. Models the necessary statutory signature classification. -/
def bindingCouncilSignatory (verifiedApplicableVersionAndTerritory : Prop)
    (chairDirectorGeneralOrSecretary employee withinEmployeeSigningAuthority : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (chairDirectorGeneralOrSecretary ∨ (employee ∧ withinEmployeeSigningAuthority))

/-- S-5, s. 41. Models report deadline and required reporting period. -/
def annualActivitiesReportDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (reportDate june30 : Nat) (coversYearEndingPriorMarch31 : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (reportDate ≤ june30 ∧ coversYearEndingPriorMarch31)

/-- S-5, s. 42. Models identification of the Agreement by tabling date (YYYYMMDD) and document numbers. -/
def historicalAgreementIdentification (verifiedApplicableVersionAndTerritory : Prop)
    (tabledDate firstSessionalDocument secondSessionalDocument : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (tabledDate = 19760609 ∧ firstSessionalDocument = 101 ∧ secondSessionalDocument = 102)

/-- S-5, s. 43. Models territorial authority to establish the council for Region 10A. -/
def historicalRegion10ACouncilAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (governmentActsForRegion10A : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (governmentActsForRegion10A)

/-- S-5, s. 44. Models the municipality’s representative route to the historical regional institution’s board. -/
def historicalMunicipalBoardRepresentative (verifiedApplicableVersionAndTerritory : Prop)
    (coveredPublicInstitutionInRegion10ASector electedByMunicipality qualifiedForMunicipalOffice : Prop) (termYears : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (coveredPublicInstitutionInRegion10ASector ∧ electedByMunicipality ∧ qualifiedForMunicipalOffice ∧ termYears = 3)

/-- S-5, s. 45. Models the mode and term of replacing a section 44 vacancy. -/
def historicalSection44Vacancy (verifiedApplicableVersionAndTerritory : Prop)
    (vacancyUnder44 sameElectionMethod limitedToUnexpiredTerm : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (vacancyUnder44 ∧ sameElectionMethod ∧ limitedToUnexpiredTerm)

/-- S-5, s. 46. Models the Region 10A committee’s core composition. -/
def historicalRegion10ACommitteeComposition (verifiedApplicableVersionAndTerritory : Prop)
    (includesChair includesExecutiveDirector : Prop) (otherBoardMembers : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (includesChair ∧ includesExecutiveDirector ∧ otherBoardMembers = 3)

/-- S-5, s. 47. Models the member indemnity gate under approved regulations. -/
def historicalRegion10AAttendanceIndemnity (verifiedApplicableVersionAndTerritory : Prop)
    (coveredBoardOrCommitteeMember attendedMeeting regulationApprovedByMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (coveredBoardOrCommitteeMember ∧ attendedMeeting ∧ regulationApprovedByMinister)

/-- S-5, s. 48. Models eligibility to contest the named elections before the tribunal. -/
def historicalSection44ContestStanding (verifiedApplicableVersionAndTerritory : Prop)
    (personConcerned electionUnder44_bOr_c : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (personConcerned ∧ electionUnder44_bOr_c)

/-- S-5, s. 49. Models qualified application of other divisions and regulations. -/
def historicalRegion10AOrdinaryRulesApply (verifiedApplicableVersionAndTerritory : Prop)
    (ordinaryActOrRegulationRule inconsistentWithRegion10ARules : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ordinaryActOrRegulationRule ∧ ¬ inconsistentWithRegion10ARules)

/-- S-5, s. 50. Models the pre-commencement branch of the Regional Authority definition. -/
def creeRegionalAuthorityBeforeCommencement (verifiedApplicableVersionAndTerritory : Prop)
    (grandCouncilOfCreesOrSuccessor establishingActInForce : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (grandCouncilOfCreesOrSuccessor ∧ ¬ establishingActInForce)

/-- S-5, s. 51. Models the population served through the maintained public institution. -/
def region10BInstitutionUsers (verifiedApplicableVersionAndTerritory : Prop)
    (ordinarilyResident temporarilyPresent : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ordinarilyResident ∨ temporarilyPresent)

/-- S-5, s. 52. Models the precise list of Division II references incorporated for the Cree regional council. -/
def creeCouncilNamedIncorporation (verifiedApplicableVersionAndTerritory : Prop)
    (reference : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (reference ∈ ["15", "16", "18(a)", "18(b)", "18(d)", "18(e)", "18(f)", "23", "36", "38", "39", "40", "41"])

/-- S-5, s. 53. Models the type of complaint the Minister must receive and hear. -/
def ministerReceivesOmittedServiceComplaint (verifiedApplicableVersionAndTerritory : Prop)
    (institutionInRegion10B entitledServiceNotProvided : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (institutionInRegion10B ∧ entitledServiceNotProvided)

/-- S-5, s. 54. Models the Cree community representative branch of the board composition. -/
def creeCommunityRepresentativeBranch (verifiedApplicableVersionAndTerritory : Prop)
    (creeRepresentative electedByDistinctCreeCommunity : Prop) (termYears : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (creeRepresentative ∧ electedByDistinctCreeCommunity ∧ termYears = 3)

/-- S-5, s. 55. Models the statutory one-third allocations for one- and two-year terms. -/
def firstBoardStaggeredTerms (verifiedApplicableVersionAndTerritory : Prop)
    (totalMembers oneYearMembers twoYearMembers : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (3 * oneYearMembers = totalMembers ∧ 3 * twoYearMembers = totalMembers)

/-- S-5, s. 56. Models the consecutive renewal limit for the specified representatives. -/
def creeBoardLimitedRenewals (verifiedApplicableVersionAndTerritory : Prop)
    (memberUnder54_cOr_d : Prop) (renewals : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (memberUnder54_cOr_d ∧ renewals ≤ 1)

/-- S-5, s. 57. Models the vacancy replacement mode and term limit. -/
def creeBoardVacancyTerm (verifiedApplicableVersionAndTerritory : Prop)
    (vacancyUnder54 sameElectionMode limitedToUnexpiredTerm : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (vacancyUnder54 ∧ sameElectionMode ∧ limitedToUnexpiredTerm)

/-- S-5, s. 58. Models the publication-based effective date of approved regulations for section 54(c) and (d) elections. -/
def creeElectionRegulationCommencement (verifiedApplicableVersionAndTerritory : Prop)
    (governmentApproved gazettePublished : Prop) (publicationDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (governmentApproved ∧ gazettePublished ∧ publicationDate = effectiveDate)

/-- S-5, s. 58.1. Models ex officio chair status and full-time office. -/
def creeCouncilExOfficioChair (verifiedApplicableVersionAndTerritory : Prop)
    (memberUnder54_b chairsFullTime : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (memberUnder54_b ∧ chairsFullTime)

/-- S-5, s. 59. Models standing and filing within 60 days after the result is known. -/
def creeElectionContestDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (concernedPerson electionUnder54_cOr_d : Prop) (resultsKnown filing : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (concernedPerson ∧ electionUnder54_cOr_d ∧ resultsKnown ≤ filing ∧ filing ≤ resultsKnown + 60)

/-- S-5, s. 60. Models annual meeting minimum and the two quorum classes. -/
def creeCouncilMeetingAndQuorum (verifiedApplicableVersionAndTerritory : Prop)
    (annualMeetings creeCommunityRepresentativesPresent otherMembersPresent : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (4 ≤ annualMeetings ∧ 4 ≤ creeCommunityRepresentativesPresent ∧ 2 ≤ otherMembersPresent)

/-- S-5, s. 61. Models indemnification under approved regulations. -/
def creeBoardMeetingIndemnity (verifiedApplicableVersionAndTerritory : Prop)
    (boardMember meetingAttendance councilRegulationApprovedByMinister : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (boardMember ∧ meetingAttendance ∧ councilRegulationApprovedByMinister)

/-- S-5, s. 62. Models the committee membership constraint. -/
def creeAdministrativeCommitteeComposition (verifiedApplicableVersionAndTerritory : Prop)
    (includesCouncilChair includesInstitutionExecutiveDirector : Prop) (otherCouncilMembers from54_cOr_d : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (includesCouncilChair ∧ includesInstitutionExecutiveDirector ∧ otherCouncilMembers = 4 ∧ 1 ≤ from54_cOr_d ∧ from54_cOr_d ≤ otherCouncilMembers)

/-- S-5, s. 63. Models qualified incorporation of other divisions and regulations. -/
def region10BOrdinaryRulesApply (verifiedApplicableVersionAndTerritory : Prop)
    (ordinaryActOrRegulationRule inconsistentWithRegion10BRules : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ordinaryActOrRegulationRule ∧ ¬ inconsistentWithRegion10BRules)

/-- S-5, s. 63.1. Models authority to contract for midwifery services. -/
def midwiferyContractAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (creeRegionalCouncil contractForMidwiferyServices : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (creeRegionalCouncil ∧ contractForMidwiferyServices)

/-- S-5, s. 63.2. Models the corresponding planning duty. -/
def midwiferyOrganizationPlanDuty (verifiedApplicableVersionAndTerritory : Prop)
    (councilExercises63_1Power planIncludesNecessaryStructures : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (councilExercises63_1Power ∧ planIncludesNecessaryStructures)

/-- S-5, s. 63.3. Models the department and information protection duties. -/
def publicHealthDepartmentAndConfidentiality (verifiedApplicableVersionAndTerritory : Prop)
    (departmentEstablished personalOrConfidentialInformationProtected : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (departmentEstablished ∧ personalOrConfidentialInformationProtected)

/-- S-5, s. 63.4. Models the agreement, qualification and term ceiling for appointment. -/
def publicHealthDirectorAppointment (verifiedApplicableVersionAndTerritory : Prop)
    (ministerAgreement physicianTrainedInCommunityHealthCare : Prop) (termYears : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerAgreement ∧ physicianTrainedInCommunityHealthCare ∧ termYears ≤ 4)

/-- S-5, s. 63.5. Models the interim appointment trigger and ordinary 30-day or agreed deadline. -/
def interimPublicHealthDirectorDeadline (verifiedApplicableVersionAndTerritory : Prop)
    (vacantUnableOrExtendedAbsence agreementWithMinister : Prop) (elapsed agreedLimit : Nat) (differentDeadlineAgreed : Bool) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (vacantUnableOrExtendedAbsence ∧ agreementWithMinister ∧ elapsed ≤ (if differentDeadlineAgreed then agreedLimit else 30))

/-- S-5, s. 63.6. Models the duty to initiate selection immediately following a vacancy. -/
def newPublicHealthSelectionImmediate (verifiedApplicableVersionAndTerritory : Prop)
    (vacancy selectionSetInMotionImmediately : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (vacancy ∧ selectionSetInMotionImmediately)

/-- S-5, s. 63.7. Models the council’s power to withdraw the director’s powers on the listed grounds. -/
def councilMayWithdrawDirectorPowers (verifiedApplicableVersionAndTerritory : Prop)
    (graveMisconductOrToleratedThreat ministerConsents : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (graveMisconductOrToleratedThreat ∧ ministerConsents)

/-- S-5, s. 63.8. Models ministerial withdrawal following council inaction. -/
def ministerMayWithdrawDirectorPowers (verifiedApplicableVersionAndTerritory : Prop)
    (ministerAscertainsGraveMisconductOrToleratedThreat ministerRequestedCouncilAct councilDidNotActInTime : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerAscertainsGraveMisconductOrToleratedThreat ∧ ministerRequestedCouncilAct ∧ councilDidNotActInTime)

/-- S-5, s. 63.9. Models substitution for the unfilled territorial public health role. -/
def nationalDirectorFillsVacuum (verifiedApplicableVersionAndTerritory : Prop)
    (noFixedOrInterimAppointee nationalDirectorOrDelegate : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (noFixedOrInterimAppointee ∧ nationalDirectorOrDelegate)

/-- S-5, s. 63.10. Models the general source and scope of the director’s attributed functions. -/
def directorExercisesQuebecStatutoryFunctions (verifiedApplicableVersionAndTerritory : Prop)
    (functionOrPowerEntrustedByQuebecActsOrRegulations : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (functionOrPowerEntrustedByQuebecActsOrRegulations)

/-- S-5, s. 63.11. Models the bounds of other mandates assigned by the council. -/
def directorMustCarryOutOtherMandate (verifiedApplicableVersionAndTerritory : Prop)
    (regionalCouncilEntrusted withinDirectorResponsibilities : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalCouncilEntrusted ∧ withinDirectorResponsibilities)

/-- S-5, s. 63.12. Models the trigger to immediately inform both regional and national authorities. -/
def directorUrgentNoticeGate (verifiedApplicableVersionAndTerritory : Prop)
    (emergency threatensPopulationHealth : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (emergency ∨ threatensPopulationHealth)

/-- S-5, s. 63.13. Models the subject matter of the national director’s report request. -/
def nationalMayRequestDecisionReport (verifiedApplicableVersionAndTerritory : Prop)
    (decisionOrAdviceInNationalDirectorFunctions : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (decisionOrAdviceInNationalDirectorFunctions)

/-- S-5, s. 63.14. Models residual attribution of agency and local institution functions under the Public Health Act. -/
def creeCouncilPublicHealthFunctionAssignment (verifiedApplicableVersionAndTerritory : Prop)
    (entrustedToAgencyOrLocalCentre underPublicHealthAct specialProvisionsDisplace : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (entrustedToAgencyOrLocalCentre ∧ underPublicHealthAct ∧ ¬ specialProvisionsDisplace)

/-- S-5, s. 63.15. Models the listed provisions displaced in the council territory by sections 63.16–63.18. -/
def publicHealthOrdinaryProvisionsReplaced (verifiedApplicableVersionAndTerritory : Prop)
    (reference : String) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (reference ∈ ["11", "12", "13(2)", "14", "15", "17"])

/-- S-5, s. 63.16. Models the regional and local plan lifecycle and national-program alignment. -/
def creeActionPlanCycle (verifiedApplicableVersionAndTerritory : Prop)
    (regionalPlan localPlansDeveloped implemented evaluated updatedRegularly nationalProgramConsistent : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalPlan ∧ localPlansDeveloped ∧ implemented ∧ evaluated ∧ updatedRegularly ∧ nationalProgramConsistent)

/-- S-5, s. 63.17. Models the administrative mobilization-plan obligation. -/
def creeActionPlanMobilizationComponent (verifiedApplicableVersionAndTerritory : Prop)
    (regionalPlan includesInstitutionResourceMobilizationWhenNeeded : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalPlan ∧ includesInstitutionResourceMobilizationWhenNeeded)

/-- S-5, s. 63.18. Models submission of both plans and proposed budget before implementation. -/
def creePublicHealthPlansBeforeMinister (verifiedApplicableVersionAndTerritory : Prop)
    (regionalAndLocalPlansSubmitted proposedBudgetAllocationSubmitted : Prop) (submission implementation : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (regionalAndLocalPlansSubmitted ∧ proposedBudgetAllocationSubmitted ∧ submission < implementation)

/-- S-5, s. 64. Models establishment by the registrar at the Minister’s request for a covered class. -/
def publicInstitutionLettersPatent (verifiedApplicableVersionAndTerritory : Prop)
    (ministerRequested registrarIssuedLettersPatent coveredInstitutionClass : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerRequested ∧ registrarIssuedLettersPatent ∧ coveredInstitutionClass)

/-- S-5, s. 65. Models the minimum and maximum number of provisional directors. -/
def provisionalBoardInLettersPatent (verifiedApplicableVersionAndTerritory : Prop)
    (provisionalCount ordinaryBoardCount : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (5 ≤ provisionalCount ∧ provisionalCount ≤ ordinaryBoardCount)

/-- S-5, s. 66. Models conditions for amending letters patent. -/
def amendingLettersPatentAuthority (verifiedApplicableVersionAndTerritory : Prop)
    (ministerRequested amendmentToLettersOrSupplementaryLetters : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (ministerRequested ∧ amendmentToLettersOrSupplementaryLetters)

/-- S-5, s. 66.1. Models the mistake and absence-of-claim gates on correcting or reissuing letters patent. -/
def correctLettersPatentGate (verifiedApplicableVersionAndTerritory : Prop)
    (nameDesignationOrClericalError contraryClaim : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (nameDesignationOrClericalError ∧ ¬ contraryClaim)

/-- S-5, s. 67. Models constitution as of the date of letters patent subject to publication. -/
def publicInstitutionConstitutionDate (verifiedApplicableVersionAndTerritory : Prop)
    (noticePublished : Prop) (lettersDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (noticePublished ∧ effectiveDate = lettersDate)

/-- S-5, s. 68. Models the legal personality of every public institution. -/
def publicInstitutionLegalPerson (verifiedApplicableVersionAndTerritory : Prop)
    (publicInstitution : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (publicInstitution)

/-- S-5, s. 69. Models core contents of an organization plan. -/
def institutionOrganizationPlanElements (verifiedApplicableVersionAndTerritory : Prop)
    (describesStructure describesDivisionsServicesDepartments : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ (describesStructure ∧ describesDivisionsServicesDepartments)

end QuebecLaw.CreeHealthServices.Provisions001To100
