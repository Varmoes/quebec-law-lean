namespace QuebecLaw.UniversiteDuQuebec.Provisions039To076

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 32. Statutory board seat counts by role. -/
def constituentBoardSeatCountsComply (c : Context) (principalMember : Prop) (administrators professors students lecturers collegeNominees communityMembers graduates : Nat) : Prop :=
  c.applicableEditionVerified ∧ (principalMember ∧ administrators = 2 ∧ professors = 3 ∧ students = 2 ∧ lecturers = 1 ∧ collegeNominees = 1 ∧ communityMembers = 5 ∧ graduates = 1)

/-- Section 33. Only one consecutive renewal for covered board members. -/
def consecutiveRenewalWithinLimit (c : Context) (memberUnderSection32_bToF : Prop) (consecutiveRenewals : Nat) : Prop :=
  c.applicableEditionVerified ∧ (memberUnderSection32_bToF ∧ consecutiveRenewals ≤ 1)

/-- Section 34. Covered membership ceases on loss of applicable qualification. -/
def membershipCeasesOnLostQualifications (c : Context) (memberUnderSection32_bOrC lostRequiredBylawQualification : Prop) : Prop :=
  c.applicableEditionVerified ∧ (memberUnderSection32_bOrC ∧ lostRequiredBylawQualification)

/-- Section 35. Term ends for failure to attend prescribed number of sittings. -/
def membershipCeasesForInsufficientAttendance (c : Context) (memberUnderSection32_bToF failedToAttendBylawMinimum : Prop) : Prop :=
  c.applicableEditionVerified ∧ (memberUnderSection32_bToF ∧ failedToAttendBylawMinimum)

/-- Section 36. Holdover until successor appointed subject to statutory cessation grounds. -/
def directorContinuesPendingSuccessor (c : Context) (termExpired successorAppointed cessationUnderSection34Or35 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (termExpired ∧ ¬ successorAppointed ∧ ¬ cessationUnderSection34Or35)

/-- Section 37. Covered vacancy filled using original appointment method. -/
def vacancyReplacementMethodComplies (c : Context) (vacancyOfCoveredDirector usedMethodForOriginalAppointment : Prop) : Prop :=
  c.applicableEditionVerified ∧ (vacancyOfCoveredDirector ∧ usedMethodForOriginalAppointment)

/-- Section 37.1. Conflict forfeiture, inheritance or gift exception and disclosure and abstention rules for specified outsiders. -/
def universityBoardConflictForfeitureApplies (c : Context) (memberUnderSection32_eOrF conflictingInterest inheritedOrGifted diligentlyRenouncedOrDisposed disclosedInWritingToPrincipal abstainedAsRequired : Prop) : Prop :=
  c.applicableEditionVerified ∧ (conflictingInterest ∧ ((¬ memberUnderSection32_eOrF ∧ ¬ (inheritedOrGifted ∧ diligentlyRenouncedOrDisposed)) ∨ (memberUnderSection32_eOrF ∧ ¬ (disclosedInWritingToPrincipal ∧ abstainedAsRequired))))

/-- Section 37.2. Recusal during covered collective bargaining matters or distinct personal interest. -/
def universityStaffMemberMustLeaveMeeting (c : Context) (personnelMemberOnBoard memberUnderSection32_c collectiveNegotiationConcerningCoveredPersonnel personalAndSeparateInterest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (personnelMemberOnBoard ∧ ((memberUnderSection32_c ∧ collectiveNegotiationConcerningCoveredPersonnel) ∨ personalAndSeparateInterest))

/-- Section 38. Five-year Government appointment with governors' recommendation and consultation. -/
def universityPrincipalAppointmentComplies (c : Context) (governmentAppointed governorsRecommend requiredConsultationCompleted : Prop) (termYears : Nat) : Prop :=
  c.applicableEditionVerified ∧ (governmentAppointed ∧ governorsRecommend ∧ requiredConsultationCompleted ∧ termYears = 5)

/-- Section 38.1. Board of Governors appoints vice-principal while principal absent, unavailable or office vacant. -/
def universityInterimPrincipalAppointmentComplies (c : Context) (principalAbsentUnableOrVacant governorsAppointed vicePrincipal : Prop) : Prop :=
  c.applicableEditionVerified ∧ (principalAbsentUnableOrVacant ∧ governorsAppointed ∧ vicePrincipal)

/-- Section 39. Board may appoint vice-principals and secretary general. -/
def boardMayAppointUniversityOfficers (c : Context) (boardOfDirectors appointingVicePrincipalOrSecretaryGeneral : Prop) : Prop :=
  c.applicableEditionVerified ∧ (boardOfDirectors ∧ appointingVicePrincipalOrSecretaryGeneral)

/-- Section 40. Principal plus three to six eligible board appointees. -/
def executiveCommitteeCompositionComplies (c : Context) (principalMember appointeesChosenByBoardFromItsMembers : Prop) (otherMembers : Nat) : Prop :=
  c.applicableEditionVerified ∧ (principalMember ∧ appointeesChosenByBoardFromItsMembers ∧ 3 ≤ otherMembers ∧ otherMembers ≤ 6)

/-- Section 40.1. Board by-law may delegate expenditure and related contracting within stated authority and limits. -/
def expenditureDelegationBylawComplies (c : Context) (boardBylaw eligibleDelegate fieldOfJurisdictionSpecified spendingLimitSpecified otherConditionsSpecified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (boardBylaw ∧ eligibleDelegate ∧ fieldOfJurisdictionSpecified ∧ spendingLimitSpecified ∧ otherConditionsSpecified)

/-- Section 40.2. Associate university agreement power for UQAM without otherwise required authorization. -/
def uqamAgreementWithoutAuthorizationPermitted (c : Context) (institutionIsUQAM agreementWithEducationalOrResearchEstablishment usefulToItsObjects : Prop) : Prop :=
  c.applicableEditionVerified ∧ (institutionIsUQAM ∧ agreementWithEducationalOrResearchEstablishment ∧ usefulToItsObjects)

/-- Section 41. Academic committee prepares teaching and research by-laws for board approval. -/
def academicCommitteeBylawApprovalComplies (c : Context) (committeeEstablished academicBylawPreparedByCommittee boardApproved : Prop) : Prop :=
  c.applicableEditionVerified ∧ (committeeEstablished ∧ academicBylawPreparedByCommittee ∧ boardApproved)

/-- Section 42. Board by-law authority within specified subjects subject to Act and general by-laws. -/
def constituentUniversityBylawWithinAuthority (c : Context) (statutorySubject consistentWithActAndGeneralBylaws : Prop) : Prop :=
  c.applicableEditionVerified ∧ (statutorySubject ∧ consistentWithActAndGeneralBylaws)

/-- Section 43. Credential attestation under general by-laws, issued by applicable university. -/
def studiesAttestedByAuthorizedCredential (c : Context) (studiesGovernedByGeneralBylaws recognizedCredential awardedByUQOrUQAMAsApplicable : Prop) : Prop :=
  c.applicableEditionVerified ∧ (studiesGovernedByGeneralBylaws ∧ recognizedCredential ∧ awardedByUQOrUQAMAsApplicable)

/-- Section 44. Annual submission of following year's operating and investment budget before fixed deadline. -/
def nextYearBudgetSubmissionComplies (c : Context) (submittedToUniversiteDuQuebec operatingAndInvestmentBudgetForNextFiscalYear beforeGovernorsDeadline : Prop) : Prop :=
  c.applicableEditionVerified ∧ (submittedToUniversiteDuQuebec ∧ operatingAndInvestmentBudgetForNextFiscalYear ∧ beforeGovernorsDeadline)

/-- Section 44.1. Interim financial reports in prescribed form and timing. -/
def interimFinancialReportComplies (c : Context) (submittedToUniversiteDuQuebec financialPositionReports dateAndFormSetByGovernorsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (submittedToUniversiteDuQuebec ∧ financialPositionReports ∧ dateAndFormSetByGovernorsMet)

/-- Section 45. Financial statements forwarded within 60 days of fiscal year end. -/
def financialStatementTransmissionTimely (c : Context) (sentToUniversiteDuQuebecPresident : Prop) (daysAfterFiscalYearEnd : Nat) : Prop :=
  c.applicableEditionVerified ∧ (sentToUniversiteDuQuebecPresident ∧ daysAfterFiscalYearEnd ≤ 60)

/-- Section 46. Annual activity report before deadline set by Governors. -/
def annualActivityReportComplies (c : Context) (yearlyReport forwardedToUniversiteDuQuebec beforeGovernorsDeadline : Prop) : Prop :=
  c.applicableEditionVerified ∧ (yearlyReport ∧ forwardedToUniversiteDuQuebec ∧ beforeGovernorsDeadline)

/-- Section 47. Charter revocation authority and effect from sixtieth day after notice publication. -/
def charterRevocationEffective (c : Context) (constituentUniversityOutsideSection49 boardPetition governorsAdvice ministerRecommendation governmentRevoked gazetteNoticePublished : Prop) (daysAfterPublication : Nat) : Prop :=
  c.applicableEditionVerified ∧ (constituentUniversityOutsideSection49 ∧ boardPetition ∧ governorsAdvice ∧ ministerRecommendation ∧ governmentRevoked ∧ gazetteNoticePublished ∧ 60 ≤ daysAfterPublication)

/-- Section 48. Petition and advice gate for incorporation as constituent university by Government letters patent. -/
def externalUniversityLettersPatentEligible (c : Context) (universityOutsideSection27 adoptedBoardPetition governorsAdviceObtained : Prop) : Prop :=
  c.applicableEditionVerified ∧ (universityOutsideSection27 ∧ adoptedBoardPetition ∧ governorsAdviceObtained)

/-- Section 49. Option and favourable advice for constituent-university status while retaining existing charter. -/
def externalUniversityMayRetainCharter (c : Context) (petitioningUniversityElectedToRetainCharter favourableGovernorsAdvice : Prop) : Prop :=
  c.applicableEditionVerified ∧ (petitioningUniversityElectedToRetainCharter ∧ favourableGovernorsAdvice)

/-- Section 50. Government may establish institute or higher school by letters patent. -/
def researchInstituteOrSchoolMayBeEstablished (c : Context) (ministerRecommended governorsAdviceObtained lettersPatentUnderGreatSeal : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerRecommended ∧ governorsAdviceObtained ∧ lettersPatentUnderGreatSeal)

/-- Section 51. Mandatory contents and consistency of supplemental provisions. -/
def researchInstitutionLettersPatentContentComplies (c : Context) (name objects headOffice firstBoardMembers additionalProvisionsConsistentWithAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (name ∧ objects ∧ headOffice ∧ firstBoardMembers ∧ additionalProvisionsConsistentWithAct)

/-- Section 52. Government may issue supplementary letters patent upon petition, recommendation and reciprocal advice. -/
def supplementaryLettersPatentMayIssue (c : Context) (governorsOrInstitutionBoardPetition ministerRecommended reciprocalAdviceObtained : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governorsOrInstitutionBoardPetition ∧ ministerRecommended ∧ reciprocalAdviceObtained)

/-- Section 52.1. Compatible prior decisions and by-laws continue under replacement letters patent. -/
def compatibleLegacyRulesContinueUnderReplacement (c : Context) (newLettersPatentReplaceQualifyingEarlierPatent priorDecisionOrBylaw compatibleWithNewLettersPatent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (newLettersPatentReplaceQualifyingEarlierPatent ∧ priorDecisionOrBylaw ∧ compatibleWithNewLettersPatent)

/-- Section 53. Both editions make institute or school contracts ineffective when required authorization was absent. -/
def instituteOrSchoolContractWithoutAuthorizationIneffective (c : Context) (contractByInstituteOrSchool governingBylawRequiresAuthorization authorizationObtained : Prop) : Prop :=
  c.applicableEditionVerified ∧ (contractByInstituteOrSchool ∧ governingBylawRequiresAuthorization ∧ ¬ authorizationObtained)

/-- Section 54. Institute or school board constituted under letters patent requirements. -/
def researchInstitutionBoardComplies (c : Context) (sizeAsSetByLettersPatent qualificationsAsSet termsAsSet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (sizeAsSetByLettersPatent ∧ qualificationsAsSet ∧ termsAsSet)

/-- Section 54.1. Conflict forfeiture for insiders and disclosure and abstention for other board members. -/
def researchInstitutionBoardConflictForfeitureApplies (c : Context) (administratorOrPersonnel conflictingInterest inheritedOrGifted diligentlyRenouncedOrDisposed writtenDisclosureToDirectorGeneral abstainedAsRequired : Prop) : Prop :=
  c.applicableEditionVerified ∧ (conflictingInterest ∧ ((administratorOrPersonnel ∧ ¬ (inheritedOrGifted ∧ diligentlyRenouncedOrDisposed)) ∨ (¬ administratorOrPersonnel ∧ ¬ (writtenDisclosureToDirectorGeneral ∧ abstainedAsRequired))))

/-- Section 54.2. Recusal on covered labour negotiations or distinct personal interest. -/
def researchInstitutionStaffMustLeaveMeeting (c : Context) (personnelMemberOnBoard sitsAsProfessorStudentOrLecturer coveredCollectiveNegotiation personalAndSeparateInterest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (personnelMemberOnBoard ∧ ((sitsAsProfessorStudentOrLecturer ∧ coveredCollectiveNegotiation) ∨ personalAndSeparateInterest))

/-- Section 55. Five-year appointment with recommendation and consultation. -/
def directorGeneralAppointmentComplies (c : Context) (governmentAppointed governorsRecommend requiredConsultationCompleted : Prop) (termYears : Nat) : Prop :=
  c.applicableEditionVerified ∧ (governmentAppointed ∧ governorsRecommend ∧ requiredConsultationCompleted ∧ termYears = 5)

/-- Section 56. Sections 40–47 apply with modifications to institutes and schools, with research committee substitution for institutes under section 41. -/
def universityRulesApplyToCoveredResearchInstitution (c : Context) (constitutedUnderSection50Or57 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (constitutedUnderSection50Or57)

/-- Section 57. Petition and advice gate for qualifying institute or school's incorporation by letters patent. -/
def externalInstituteOrSchoolLettersPatentEligible (c : Context) (notConstitutedUnderSection50 adoptedBoardPetition governorsAdviceObtained : Prop) : Prop :=
  c.applicableEditionVerified ∧ (notConstitutedUnderSection50 ∧ adoptedBoardPetition ∧ governorsAdviceObtained)

/-- Section 58. Government may declare qualifying entity governed by Act while retaining charter. -/
def externalInstituteOrSchoolMayRetainCharter (c : Context) (petitionerElectedToRetainCharter favourableGovernorsAdvice : Prop) : Prop :=
  c.applicableEditionVerified ∧ (petitionerElectedToRetainCharter ∧ favourableGovernorsAdvice)

/-- Section 59. Archived ministerial responsibility for administration. -/
def ministerResponsibleForAdministration (c : Context) (ministerOfHigherEducationResearchScienceAndTechnology : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerOfHigherEducationResearchScienceAndTechnology)

end QuebecLaw.UniversiteDuQuebec.Provisions039To076
