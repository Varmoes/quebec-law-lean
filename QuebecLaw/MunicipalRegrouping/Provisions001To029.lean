namespace QuebecLaw.MunicipalRegrouping.Provisions001To029

/-- Verify historical applicability independently of the whole-Act repeal date. -/
def historicalMunicipalRegroupingScope (historicalApplicabilityVerified : Prop) (triggerDate : Nat) :
    Prop :=
  historicalApplicabilityVerified ∧ triggerDate < 19890101

/-- R-19, s. 1: Qualifying petition under sections 3 or 4 requesting letters patent. -/
def historicalRegroupingJointPetitionDefinitionSatisfied (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (underSection3Or4 requestsGovernmentLettersPatentForAmalgamation : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (underSection3Or4 ∧ requestsGovernmentLettersPatentForAmalgamation)

/-- R-19, s. 2: Minister may establish regrouping unit on supporting data. -/
def historicalMinisterMayEstablishRegroupingUnit (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (dataSupportsAmalgamationOrExpediencyStudy : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (dataSupportsAmalgamationOrExpediencyStudy)

/-- R-19, s. 3: Half the councils and at least half of the population support petition. -/
def historicalRegroupingUnitJointPetitionSupportSatisfied (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (petitioningCouncils totalCouncils petitioningPopulation totalPopulation : Nat) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (0 < totalCouncils ∧ totalCouncils ≤ 2 * petitioningCouncils ∧ totalPopulation ≤ 2 * petitioningPopulation)

/-- R-19, s. 4: Municipalities outside regrouping unit may petition jointly. -/
def historicalRegroupingJointPetitionOutsideUnitAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (municipalitiesNotInRegroupingUnit : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (municipalitiesNotInRegroupingUnit)

/-- R-19, s. 5: Authorizing by-law cannot be repealed after publication. -/
def historicalRegroupingAuthorizingBylawRepealBar (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (bylawUnderSection5 alreadyPublishedUnderSection6 : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (bylawUnderSection5 ∧ alreadyPublishedUnderSection6)

/-- R-19, s. 6: Gazette and local newspaper publication within common thirty-day period. -/
def historicalRegroupingJointPetitionNoticePublicationGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (publishedByLargestPetitioningMunicipality publishedInGazetteAndCirculatingNewspaper withinSameThirtyDayPeriod includesRequiredNotice : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (publishedByLargestPetitioningMunicipality ∧ publishedInGazetteAndCirculatingNewspaper ∧ withinSameThirtyDayPeriod ∧ includesRequiredNotice)

/-- R-19, s. 7: Signed petition kept available for examination. -/
def historicalRegroupingJointPetitionCopyAccessible (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (signedCopyKeptAtMunicipalOffice anyPersonMayExamine : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (signedCopyKeptAtMunicipalOffice ∧ anyPersonMayExamine)

/-- R-19, s. 8: Signed petition and publication certificate forwarded to both recipients. -/
def historicalRegroupingJointPetitionSubmissionGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (sentSignedPetitionToMinisterAndCommission includesProofOfPublication : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (sentSignedPetitionToMinisterAndCommission ∧ includesProofOfPublication)

/-- R-19, s. 9: Interested person may file written objection within 30 days after last publication. -/
def historicalRegroupingPetitionObjectionTimely (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (interestedPerson writtenGroundsSentToCommission : Prop) (daysAfterLastPublication : Nat) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (interestedPerson ∧ writtenGroundsSentToCommission ∧ daysAfterLastPublication ≤ 30)

/-- R-19, s. 10: Minister orders a joint study on either stated branch. -/
def historicalRegroupingJointStudyOrderRequired (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (section3NoPetitionForwarded section4CommissionRecommendedAfterInvestigation : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (section3NoPetitionForwarded ∨ section4CommissionRecommendedAfterInvestigation)

/-- R-19, s. 11: Commission must investigate amalgamation and conditions publicly after favourable report. -/
def historicalRegroupingFavourableStudyPublicInquiryRequired (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (section10StudyConcludesAmalgamationDesirable : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (section10StudyConcludesAmalgamationDesirable)

/-- R-19, s. 12: Minister orders consultation after investigation and recommendation. -/
def historicalRegroupingQualifiedVoterConsultationMustBeOrdered (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (commissionRecommendedAfterPublicInvestigation : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (commissionRecommendedAfterPublicInvestigation)

/-- R-19, s. 13: Applies municipal elections statute insofar as consistent with section 13. -/
def historicalRegroupingReferendumFollowsCompatibleElectionActRules (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (referendumUnderAct compatibleElectionActRule : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (referendumUnderAct ∧ compatibleElectionActRule)

/-- R-19, s. 14: Government may order letters patent using prescribed petition or recommended conditions. -/
def historicalRegroupingLettersPatentMayIssue (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (qualifyingJointPetitionOrCommissionConditions : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (qualifyingJointPetitionOrCommissionConditions)

/-- R-19, s. 15: Amalgamating letters patent prevail over inconsistent legislation. -/
def historicalRegroupingLettersPatentPrevailOverConflictingStatute (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (amalgamatingLettersPatent inconsistentLegislativeProvision : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (amalgamatingLettersPatent ∧ inconsistentLegislativeProvision)

/-- R-19, s. 16: Publication date or later specified date controls commencement. -/
def historicalRegroupingLettersPatentCommencementGate (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (gazettePublished laterDateSpecified effectiveOnPublication effectiveOnSpecifiedDate : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (gazettePublished ∧ ((laterDateSpecified ∧ effectiveOnSpecifiedDate) ∨ (¬ laterDateSpecified ∧ effectiveOnPublication)))

/-- R-19, s. 17: Predecessors cease and are replaced when letters patent take effect. -/
def historicalRegroupingPredecessorsReplacedAtCommencement (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (lettersPatentOrderingAmalgamationInForce : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (lettersPatentOrderingAmalgamationInForce)

/-- R-19, s. 18: Successor substituted without need to continue suit formally. -/
def historicalRegroupingSuccessorProceedingSubstitutionApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (newMunicipality predecessorWasPartyToProceeding : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (newMunicipality ∧ predecessorWasPartyToProceeding)

/-- R-19, s. 18.1: Scale covered assessments by established roll factor at commencement. -/
def historicalRegroupingRollValueScalingApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (lettersPatentInForce valueEnteredOnApplicableRoll : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (lettersPatentInForce ∧ valueEnteredOnApplicableRoll)

/-- R-19, s. 18.2: Aggregate of adjusted rolls constitutes new roll. -/
def historicalRegroupingAggregateRollConstituted (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (combinedRollsAmendedUnder18Point1 : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (combinedRollsAmendedUnder18Point1)

/-- R-19, s. 19: Transferred staff keep same salary. -/
def historicalRegroupingTransferredStaffSalaryProtected (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (officerOrEmployeeOfAmalgamatedMunicipality transferredToNewMunicipality : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (officerOrEmployeeOfAmalgamatedMunicipality ∧ transferredToNewMunicipality)

/-- R-19, s. 20: Ministerial approval necessary to bind municipality to qualifying commitment. -/
def historicalRegroupingFinancialCommitmentApprovalRequired (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (coveredMunicipality commitmentInStatutoryWindow financialCommitmentByAgreement : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (coveredMunicipality ∧ commitmentInStatutoryWindow ∧ financialCommitmentByAgreement)

/-- R-19, s. 21: Government may order earlier first election and Commission control. -/
def historicalRegroupingEarlierGeneralElectionOrderAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (commissionReportsEarlierElectionAndControlNecessary : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (commissionReportsEarlierElectionAndControlNecessary)

/-- R-19, s. 22: Annual table of commencement and applicable special provisions. -/
def historicalRegroupingPublisherAnnualTableDutyApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (lettersPatentIssuedInPrecedingYear : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (lettersPatentIssuedInPrecedingYear)

/-- R-19, s. 23: Notice deferment by at most six months on request after publication. -/
def historicalRegroupingElectionNoticeDeferralAvailable (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (affectedMunicipalityRequested section6NoticeAlreadyPublished : Prop) (deferMonths : Nat) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (affectedMunicipalityRequested ∧ section6NoticeAlreadyPublished ∧ deferMonths ≤ 6)

/-- R-19, s. 24: Initial population is total of amalgamated municipalities until replacement figure recognized. -/
def historicalRegroupingInitialCombinedPopulationRuleApplies (historicalApplicabilityVerified : Prop) (triggerDate : Nat) (lettersPatentInForce governmentRecognizedNewPopulation : Prop) : Prop :=
  historicalMunicipalRegroupingScope historicalApplicabilityVerified triggerDate ∧ (lettersPatentInForce ∧ ¬ governmentRecognizedNewPopulation)

end QuebecLaw.MunicipalRegrouping.Provisions001To029
