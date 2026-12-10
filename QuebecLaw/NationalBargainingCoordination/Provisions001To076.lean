namespace QuebecLaw.NationalBargainingCoordination.Provisions001To076

/-- Verify the applicable edition, any transition, and applicable supplementary rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- N-0.1, s. 1. National coherence, efficiency, fiscal control and global strategy. -/
def nationalCoordinationPurposes (law : Applicability)
    (coherenceAndEfficiency fiscalImpactControl nationalStrategy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coherenceAndEfficiency ∧ fiscalImpactControl ∧ nationalStrategy)

/-- N-0.1, s. 2. Distinguishes collective agreement and other employment contract processes. -/
def employmentConditionEstablishment (law : Applicability)
    (collectiveOrGroupAgreement : Bool)
    (negotiatedAndAgreed employerDeterminedAfterApplicableConsultation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (if collectiveOrGroupAgreement then negotiatedAndAgreed else employerDeterminedAfterApplicableConsultation)

/-- N-0.1, s. 3. Six groups of conditions requiring national coordination. -/
def nationallyCoordinatedConditions (law : Applicability)
    (publicOrParapublicPersonnel coveredAmbulanceDispatchOrOtherDesignatedCollectiveAgreement coveredChildcareCentre coveredNonCentreHomeChildcareOffice coveredHealthGroupAgreement coveredPoliceOrOtherDesignatedPersonnelOutsideGroupAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicOrParapublicPersonnel ∨ coveredAmbulanceDispatchOrOtherDesignatedCollectiveAgreement ∨ coveredChildcareCentre ∨ coveredNonCentreHomeChildcareOffice ∨ coveredHealthGroupAgreement ∨ coveredPoliceOrOtherDesignatedPersonnelOutsideGroupAgreement)

/-- N-0.1, s. 4. Scope by education/health employers, Schedule I and government entities under public service classification. -/
def publicParapublicScope (law : Applicability)
    (sectorEmployer scheduleIGovernmentBody publicServicePersonnelBody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectorEmployer ∨ scheduleIGovernmentBody ∨ publicServicePersonnelBody)

/-- N-0.1, s. 5. Four education and higher education employer groups. -/
def educationEmployerScope (law : Applicability)
    (coveredCollege educationActServiceCentre creeInuitNaskapiSchoolBoard designatedSimilarBody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredCollege ∨ educationActServiceCentre ∨ creeInuitNaskapiSchoolBoard ∨ designatedSimilarBody)

/-- N-0.1, s. 6. Santé Québec and classified health and social services employers. -/
def healthEmployerScope (law : Applicability)
    (santeQuebec coveredInuitNaskapiInstitutionOrBoard designatedCoveredHealthBody coveredCreeInstitutionOrCouncil coveredPrivateInstitutionUnderAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (santeQuebec ∨ coveredInuitNaskapiInstitutionOrBoard ∨ designatedCoveredHealthBody ∨ coveredCreeInstitutionOrCouncil ∨ coveredPrivateInstitutionUnderAgreement)

/-- N-0.1, s. 7. Four imported Labour Code definitions. -/
def labourCodeDefinitionReference (law : Applicability)
    (termIsCertifiedAssociationCollectiveAgreementEmployerOrEmployee : Prop)
    (interpretationUsesLabourCodeSection1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (termIsCertifiedAssociationCollectiveAgreementEmployerOrEmployee ∧ interpretationUsesLabourCodeSection1)

/-- N-0.1, s. 8. Employer or authorized actor complies with communicated extent of strategy. -/
def globalStrategyCompliance (law : Applicability)
    (establishesNationallyCoordinatedConditions : Prop)
    (compliesToExtentIndicatedByChair : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (establishesNationallyCoordinatedConditions → compliesToExtentIndicatedByChair)

/-- N-0.1, s. 9. Chair presents objectives and priorities to Government. -/
def chairPresentsNationalObjectives (law : Applicability)
    (objectivesAndPrioritiesPresentedToGovernment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (objectivesAndPrioritiesPresentedToGovernment)

/-- N-0.1, s. 10. Develop, implement and coordinate national strategy and communicate with bound employers. -/
def globalStrategyDuties (law : Applicability)
    (chairDevelopsAndImplementsStrategy processOrganizedForConsistency communicatesRelevantStrategyToEmployers : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (chairDevelopsAndImplementsStrategy ∧ processOrganizedForConsistency ∧ communicatesRelevantStrategyToEmployers)

/-- N-0.1, s. 11. Extra authority on mandate from qualified source. -/
def mandatedChairMayEstablishCondition (law : Applicability)
    (requiresNationalCoordination mandateFromBoundEmployerMinisterOrOtherAuthorizedPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiresNationalCoordination ∧ mandateFromBoundEmployerMinisterOrOtherAuthorizedPerson)

/-- N-0.1, s. 12. Chair's procedure coordination subject to Attorney General role in State proceedings. -/
def chairCoordinationPower (law : Applicability)
    (procedureConcernsActOrCoveredLabourRelations attorneyGeneralRolePreserved : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (procedureConcernsActOrCoveredLabourRelations ∧ attorneyGeneralRolePreserved)

/-- N-0.1, s. 13. Special legal gate for RAMQ disclosure to Chair under A-29 §65. -/
def ramqInformationCommunicationGate (law : Applicability)
    (obtainedForHealthInsuranceAct communicatedAlsoToStatutoryMinisterAndBody prescribedForm necessaryForStatutoryPurposes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (obtainedForHealthInsuranceAct ∧ communicatedAlsoToStatutoryMinisterAndBody ∧ prescribedForm ∧ necessaryForStatutoryPurposes)

/-- N-0.1, s. 14. Chair can provide negotiators, advice, support and training. -/
def chairMayProvideSupport (law : Applicability)
    (boundEmployer serviceWithinChairsFunctions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boundEmployer ∧ serviceWithinChairsFunctions)

/-- N-0.1, s. 15. Appointment and permitted assignment sources for chief negotiator. -/
def chiefNegotiatorAppointmentAndFunctions (law : Applicability)
    (governmentAppointsAndFixesSalary chairEntrustsNegotiationOrGovernmentAssignsOnRecommendation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentAppointsAndFixesSalary ∧ chairEntrustsNegotiationOrGovernmentAssignsOnRecommendation)

/-- N-0.1, s. 16. Conforming application of coordination chapter to named outside agreements. -/
def adaptedChapterAgreementScope (law : Applicability)
    (agreementUnderEnumeratedProvision necessaryModificationsApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementUnderEnumeratedProvision ∧ necessaryModificationsApplied)

/-- N-0.1, s. 17. Chapter applies to binding covered sector collective agreements. -/
def sectorCollectiveBargainingScope (law : Applicability)
    (bindingCertifiedAssociation employerInEducationHigherEducationOrHealthSector : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (bindingCertifiedAssociation ∧ employerInEducationHigherEducationOrHealthSector)

/-- N-0.1, s. 18. Union is standalone certified association or group, including higher-level group. -/
def statutoryUnionClassification (law : Applicability)
    (certifiedAssociationNotPartOfGroup groupOfCertifiedAssociations : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certifiedAssociationNotPartOfGroup ∨ groupOfCertifiedAssociations)

/-- N-0.1, s. 19. Four default subject areas negotiated by Chair. -/
def chairOrdinaryBargainingMatters (law : Applicability)
    (payScaleOrPositionRanking groupInsurance pensionPlans parentalRights : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (payScaleOrPositionRanking ∨ groupInsurance ∨ pensionPlans ∨ parentalRights)

/-- N-0.1, s. 20. Default sectoral assignment outside Chair's matters. -/
def sectoralNegotiationScope (law : Applicability)
    (outsideChairMatters correctSectoralNegotiatorForEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideChairMatters ∧ correctSectoralNegotiatorForEmployer)

/-- N-0.1, s. 21. Government may reassign specific subjects by day 180 before expiry for renewal only. -/
def governmentBargainingReassignment (law : Applicability)
    (daysBeforeExpiry : Nat)
    (assignsInsurancePensionsOrParentalRightsToSectoral assignsMatterOutside19ToChair onlyAppliesToRenewal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (180 ≤ daysBeforeExpiry ∧ (assignsInsurancePensionsOrParentalRightsToSectoral ∨ assignsMatterOutside19ToChair) ∧ onlyAppliesToRenewal)

/-- N-0.1, s. 22. Union sends assignment preferences at least 240 days before expiry. -/
def unionReassignmentPreferencesDeadline (law : Applicability)
    (daysBeforeExpiry : Nat)
    (preferencesSentToChair : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (240 ≤ daysBeforeExpiry ∧ preferencesSentToChair)

/-- N-0.1, s. 23. Ordinary written proposals by 150 days and reply within 60 days. -/
def ordinaryBargainingProposalsTimely (law : Applicability)
    (unionDaysBeforeExpiry negotiatorDaysAfterReceipt : Nat)
    (writtenProposalsOfAllCoveredMatters : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (150 ≤ unionDaysBeforeExpiry ∧ negotiatorDaysAfterReceipt ≤ 60 ∧ writtenProposalsOfAllCoveredMatters)

/-- N-0.1, s. 23, third paragraph. Both parties send written pay proposals
within thirty days of publication of the statutory report. -/
def salaryScaleProposalsTimely (law : Applicability)
    (unionDaysAfterReport chairDaysAfterReport : Nat) (bothSentWrittenProposals : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ bothSentWrittenProposals ∧
    unionDaysAfterReport ≤ 30 ∧ chairDaysAfterReport ≤ 30

/-- N-0.1, s. 24. Agreement on discussions or local arrangement extent and terms. -/
def localArrangementAndDiscussionAgreement (law : Applicability)
    (unionAndCompetentNegotiatorAgree setsDifficultyDiscussionsOrLocalArrangementExtentAndTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unionAndCompetentNegotiatorAgree ∧ setsDifficultyDiscussionsOrLocalArrangementExtentAndTerms)

/-- N-0.1, s. 25. Sectoral negotiator must respect terms maintaining financial commitments. -/
def sectoralFinancialTermsCompliance (law : Applicability)
    (sectoralNegotiationUnderChapter compliesWithChairTermsForFinancialCommitments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectoralNegotiationUnderChapter → compliesWithChairTermsForFinancialCommitments)

/-- N-0.1, s. 26. Bound employer supplies requested necessary information promptly. -/
def employerInformationForNegotiator (law : Applicability)
    (requestForNecessaryInformation fromNegotiatingSectoralNegotiator suppliedAsSoonAsPossible : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((requestForNecessaryInformation ∧ fromNegotiatingSectoralNegotiator) → suppliedAsSoonAsPossible)

/-- N-0.1, s. 27. At any stage, qualifying party requests with same-day notice and designation on receipt. -/
def conciliationRequestProcedure (law : Applicability)
    (qualifiedBargainingPartyRequests sameDayNoticeToOtherParty labourMinisterDesignatesConciliator : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedBargainingPartyRequests ∧ sameDayNoticeToOtherParty ∧ labourMinisterDesignatesConciliator)

/-- N-0.1, s. 28. Attendance required on call. -/
def conciliationMeetingAttendance (law : Applicability)
    (conciliationMeetingCalled relevantPartiesAttend : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conciliationMeetingCalled → relevantPartiesAttend)

/-- N-0.1, s. 29. Conciliator reports on request. -/
def conciliationReportDuty (law : Applicability)
    (labourMinisterRequested reportMade : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (labourMinisterRequested → reportMade)

/-- N-0.1, s. 30. Parties may agree to alternative process to §§27–29. -/
def alternativeConciliationProcedure (law : Applicability)
    (unionAndCompetentNegotiatorAgree : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unionAndCompetentNegotiatorAgree)

/-- N-0.1, s. 31. Employer bound where negotiators agreed on its behalf and employees have bound association. -/
def agreedTermsBindingOnEmployer (law : Applicability)
    (termsAgreedByCompetentNegotiators negotiatedOnEmployersBehalf employeesRepresentedByBoundCertifiedAssociation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (termsAgreedByCompetentNegotiators ∧ negotiatedOnEmployersBehalf ∧ employeesRepresentedByBoundCertifiedAssociation)

/-- N-0.1, s. 32. Binding date no later than one year after change, default last day absent ministerial date. -/
def privateInstitutionBindingDate (law : Applicability)
    (coveredStatusChange memberAssociationRepresentsEmployees : Prop)
    (ministerFixedDay : Option Nat)
    (lastDayOfYearLimit dayWhenBound : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredStatusChange ∧ memberAssociationRepresentsEmployees ∧ dayWhenBound = ministerFixedDay.getD lastDayOfYearLimit ∧ dayWhenBound ≤ lastDayOfYearLimit)

/-- N-0.1, s. 33. Signature proof by negotiator and union, with minister signature for §43 committee branch. -/
def collectiveAgreementSignatureProof (law : Applicability)
    (chairSubject : Bool)
    (chairSigned sectoralNegotiatorSigned unionRepresentativesSigned : Prop)
    (statutoryCommittee : Prop)
    (appointingMinisterSigned : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unionRepresentativesSigned ∧ (if chairSubject then chairSigned else sectoralNegotiatorSigned ∧ (statutoryCommittee → appointingMinisterSigned)))

/-- N-0.1, s. 34. Terms continue until new ones enter into force. -/
def expiredAgreementTermsContinue (law : Applicability)
    (agreementExpired newNegotiatedAgreedTermsInForce : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementExpired ∧ ¬ newNegotiatedAgreedTermsInForce)

/-- N-0.1, s. 35. Nonconforming local arrangement without effect. -/
def localArrangementWithoutEffect (law : Applicability)
    (outsideExtentDeterminedUnder24 noncompliantMakingOrRenewal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideExtentDeterminedUnder24 ∨ noncompliantMakingOrRenewal)

/-- N-0.1, s. 36. Filing under Labour Code §72(1). -/
def localArrangementFiling (law : Applicability)
    (localArrangementFiledWithLabourMinisterUnderC27Section72 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (localArrangementFiledWithLabourMinisterUnderC27Section72)

/-- N-0.1, s. 37. Three distinct personnel groups for education bargaining. -/
def educationNegotiatingClass (law : Applicability)
    (teaching nonTeachingProfessional support : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (teaching ∨ nonTeachingProfessional ∨ support)

/-- N-0.1, s. 38. Immediate group creation notice and list of represented associations. -/
def newAssociationGroupNotice (law : Applicability)
    (chairAndRelevantSectoralNegotiatorNotifiedWithoutDelay memberAssociationListIncluded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (chairAndRelevantSectoralNegotiatorNotifiedWithoutDelay ∧ memberAssociationListIncluded)

/-- N-0.1, s. 39. Minister may authorize committee, chair, official, position-holder or qualifying employer in writing. -/
def ministerWrittenBargainingMandate (law : Applicability)
    (authorizedCommitteeOrPerson writtenMandate withinIndicatedExtent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedCommitteeOrPerson ∧ writtenMandate ∧ withinIndicatedExtent)

/-- N-0.1, s. 40. Proposals, mandate requests and coordination under framework. -/
def bargainingDelegateDuties (law : Applicability)
    (draftProposalsPrepared soughtMinisterMandates negotiationsCoordinatedWithinFramework : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (draftProposalsPrepared ∧ soughtMinisterMandates ∧ negotiationsCoordinatedWithinFramework)

/-- N-0.1, s. 41. Minister must countersign where delegate exercises signature power. -/
def ministerCountersignatureDuty (law : Applicability)
    (section39DelegateSignsUnder33 ministerCountersignsTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section39DelegateSignsUnder33 → ministerCountersignsTerms)

/-- N-0.1, s. 42. Committee must adequately represent employers. -/
def committeeEmployerRepresentation (law : Applicability)
    (formedUnderSection39 employersAdequatelyRepresented : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formedUnderSection39 ∧ employersAdequatelyRepresented)

/-- N-0.1, s. 43. Three standing committees exercise sectoral bargaining powers. -/
def standingEmployerBargainingCommittee (law : Applicability)
    (englishServiceCentreCommittee creeBoardCommittee kativikBoardCommittee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (englishServiceCentreCommittee ∨ creeBoardCommittee ∨ kativikBoardCommittee)

/-- N-0.1, s. 44. Minister and representative majority organization appoint for English-language committee. -/
def englishServiceCentreCommitteeComposition (law : Applicability)
    (ministerAppointees qualifyingEmployerOrganizationAppointees adequateEmployerRepresentation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAppointees ∧ qualifyingEmployerOrganizationAppointees ∧ adequateEmployerRepresentation)

/-- N-0.1, s. 45. Minister and respective board appointees, accounting for I-14 §§597 and 668. -/
def creeKativikCommitteeComposition (law : Applicability)
    (ministerAppointees respectiveBoardAppointees considersEducationActSections597And668 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAppointees ∧ respectiveBoardAppointees ∧ considersEducationActSections597And668)

/-- N-0.1, s. 46. Governance, agreement, casting votes and signature confirming commitment. -/
def committeeGovernanceAgreement (law : Applicability)
    (chairAndViceChairFromDifferentAppointmentSources writtenFrameworkAndCastingVotes financialTermsAndTenureAgreed treasuryChairSignatureConfirmsGovernment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (chairAndViceChairFromDifferentAppointmentSources ∧ writtenFrameworkAndCastingVotes ∧ financialTermsAndTenureAgreed ∧ treasuryChairSignatureConfirmsGovernment)

/-- N-0.1, s. 47. Nonministerial appointees have casting vote at least on Schedule II matters. -/
def englishCommitteeScheduleIICastingVote (law : Applicability)
    (scheduleIIMatter nonMinisterAppointeesHaveCastingVote : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (scheduleIIMatter → nonMinisterAppointeesHaveCastingVote)

/-- N-0.1, s. 48. Adapted mandate duties and countersignature for standing committees. -/
def committeeAdaptedRule (law : Applicability)
    (sectionNumber : Nat)
    (necessaryModificationsApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber ∈ [40, 41] ∧ necessaryModificationsApplied)

/-- N-0.1, s. 49. Chair and sectoral negotiators may assist and interpret terms. -/
def sectorBargainingSupportAuthority (law : Applicability)
    (coveredEducationOrHealthEmployer assistanceOrInterpretationService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEducationOrHealthEmployer ∧ assistanceOrInterpretationService)

/-- N-0.1, s. 50. Chair negotiates and agrees for health minister on §19 matters in covered health collective agreements. -/
def healthAgreementChairMandate (law : Applicability)
    (qualifyingHealthCollectiveAgreement section19Matter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingHealthCollectiveAgreement ∧ section19Matter)

/-- N-0.1, s. 51. Government health bargaining assignment by 180 days, limited to renewal. -/
def healthAgreementReassignment (law : Applicability)
    (daysBeforeExpiry : Nat)
    (assignsInsurancePensionOrParentalRightsToHealthMinister assignsOutside19MatterToChair onlyForRenewal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (180 ≤ daysBeforeExpiry ∧ (assignsInsurancePensionOrParentalRightsToHealthMinister ∨ assignsOutside19MatterToChair) ∧ onlyForRenewal)

/-- N-0.1, s. 52. Health agreement assignment preferences at least 240 days before expiry. -/
def healthAgreementPreferenceTiming (law : Applicability)
    (daysBeforeExpiry : Nat)
    (representativeBodySentPreferencesToChair : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (240 ≤ daysBeforeExpiry ∧ representativeBodySentPreferencesToChair)

/-- N-0.1, s. 53. Adapted financial commitment terms apply to health minister. -/
def healthMinisterFinancialTerms (law : Applicability)
    (adaptedSection25FinancialTermsCompliedWith : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (adaptedSection25FinancialTermsCompliedWith)

/-- N-0.1, s. 54. Chapter applies to collective agreement binding a Schedule I body and certified association. -/
def scheduleIGovernmentBodyBargaining (law : Applicability)
    (certifiedAssociationBinding scheduleIGovernmentBodyBinding : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certifiedAssociationBinding ∧ scheduleIGovernmentBodyBinding)

/-- N-0.1, s. 55. Pre-negotiation draft policy, minister submission and monitoring terms. -/
def draftRemunerationPolicyProcess (law : Applicability)
    (governmentBodySubmittedToResponsibleMinisterBeforeNegotiating submittedToTreasuryBoardForApproval monitoringTermsCollaborativelyDetermined : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentBodySubmittedToResponsibleMinisterBeforeNegotiating ∧ submittedToTreasuryBoardForApproval ∧ monitoringTermsCollaborativelyDetermined)

/-- N-0.1, s. 56. Treasury Board may direct content of draft policy under §55. -/
def treasuryBoardPolicyDirections (law : Applicability)
    (directionsCoverDraftUnder55 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (directionsCoverDraftUnder55)

/-- N-0.1, s. 57. Body bound by approved policy and monitoring terms. -/
def governmentBodyBoundByPolicy (law : Applicability)
    (approvedPolicyCompliedWith monitoringTermsCompliedWith : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (approvedPolicyCompliedWith ∧ monitoringTermsCompliedWith)

/-- N-0.1, s. 58. Body negotiates, agrees and signs under statutory process. -/
def governmentBodyBargainingWithinFramework (law : Applicability)
    (bodyNegotiatesAgreesAndSigns within55To57Framework : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (bodyNegotiatesAgreesAndSigns ∧ within55To57Framework)

/-- N-0.1, s. 59. Adapted proposals and conciliation rules for public-service bargaining. -/
def publicServiceBargainingImportedRules (law : Applicability)
    (sectionNumber : Nat)
    (governmentAndCoveredPublicServiceAssociationAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentAndCoveredPublicServiceAssociationAgreement ∧ (sectionNumber = 23 ∨ (27 ≤ sectionNumber ∧ sectionNumber ≤ 30)))

/-- N-0.1, s. 60. Chair bargains for named employers on §19 matters. -/
def chairChildcareAndPrehospitalBargaining (law : Applicability)
    (childcareCentreAgreement nonCentreHomeChildcareOfficeAgreement coveredAmbulanceOrDispatchAgreement : Prop)
    (section19Matter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((childcareCentreAgreement ∨ nonCentreHomeChildcareOfficeAgreement ∨ coveredAmbulanceOrDispatchAgreement) ∧ section19Matter)

/-- N-0.1, s. 61. Government assignments by 180 days for renewal in §60 settings. -/
def childcareAndPrehospitalReassignment (law : Applicability)
    (daysBeforeExpiry : Nat)
    (assignsInsurancePensionOrParentalRightsToEmployer assignsOutside19MatterToChair onlyForRenewal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (180 ≤ daysBeforeExpiry ∧ (assignsInsurancePensionOrParentalRightsToEmployer ∨ assignsOutside19MatterToChair) ∧ onlyForRenewal)

/-- N-0.1, s. 62. 240-day preferences deadline for agreement or substitute award. -/
def childcareAndPrehospitalPreferences (law : Applicability)
    (daysBeforeExpiry : Nat)
    (certifiedAssociationSentPreferencesToChair : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (240 ≤ daysBeforeExpiry ∧ certifiedAssociationSentPreferencesToChair)

/-- N-0.1, s. 63. Chapter conditions bind employer for whom established. -/
def chapterConditionsBindEmployer (law : Applicability)
    (conditionsEstablishedByChairUnderChapter forThisEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conditionsEstablishedByChairUnderChapter ∧ forThisEmployer)

/-- N-0.1, s. 64. The Chair establishes qualifying clauses of listed agreements on minister's behalf. -/
def chairOtherGroupAgreementScope (law : Applicability)
    (qualifiedHealthInsuredServicesOrBudgetProvision qualifiedSpecificHealthSectorMatter qualifiedChildcareSubsidyProvision qualifiedFamilyTypeOrIntermediateResourceProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedHealthInsuredServicesOrBudgetProvision ∨ qualifiedSpecificHealthSectorMatter ∨ qualifiedChildcareSubsidyProvision ∨ qualifiedFamilyTypeOrIntermediateResourceProvision)

/-- N-0.1, s. 65. Government can reassign agreement matters by 180 days for renewal only. -/
def otherGroupAgreementReassignment (law : Applicability)
    (daysBeforeExpiry : Nat)
    (assignsSection64ProvisionToMinister assignsOtherQualifiedProvisionToChair onlyForRenewal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (180 ≤ daysBeforeExpiry ∧ (assignsSection64ProvisionToMinister ∨ assignsOtherQualifiedProvisionToChair) ∧ onlyForRenewal)

/-- N-0.1, s. 66. Representative preferences by 240 days before expiry under §64 agreements. -/
def otherAgreementPreferenceTiming (law : Applicability)
    (daysBeforeExpiry : Nat)
    (qualifyingRepresentationSentPreferencesToChair : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (240 ≤ daysBeforeExpiry ∧ qualifyingRepresentationSentPreferencesToChair)

/-- N-0.1, s. 67. Adapted §25 financial commitments apply to minister under §64. -/
def otherAgreementMinisterFinancialTerms (law : Applicability)
    (adaptedSection25FinancialTermsCompliedWith : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (adaptedSection25FinancialTermsCompliedWith)

end QuebecLaw.NationalBargainingCoordination.Provisions001To076
