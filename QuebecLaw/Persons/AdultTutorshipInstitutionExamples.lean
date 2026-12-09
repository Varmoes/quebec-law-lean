import QuebecLaw.Persons.AdultTutorshipInstitution

namespace QuebecLaw.Persons

example : article256_adultTutorshipPurposes True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ article257_decisionRequirements True True True True True False :=
  fun requirements => requirements.2.2.2.2 trivial

example : article258_prodigalityGround True False True := ⟨trivial, Or.inr trivial⟩

example : article260_tutorResponsibilities True False True True :=
  ⟨fun contradiction => contradiction trivial, trivial, trivial⟩

example : article261_publicCuratorMayAct False True := Or.inr trivial

example : ¬ article263_curatorCustodyException False True := fun exception => exception.1

example : ¬ article263_custodianMayConsent True True True := fun consent => consent.2.2 trivial

example : article264_candidateEligibility ⟨True, False, True, False, True⟩ :=
  fun _ => Or.inr ⟨trivial, Or.inr trivial⟩

example : ¬ article264_candidateEligibility ⟨True, False, False, True, False⟩ :=
  fun eligibility => (eligibility trivial).elim id And.left

example : article265_delegationRevocationGround False True := Or.inr trivial

example : ¬ article266_minorTutorshipRuleApplies True 217 := fun applies => applies.2 rfl

example : article267_courtMayReduceMeetingCount True True := ⟨trivial, trivial⟩

example : ¬ article267_courtMayExcuseMeeting True True False := fun permission => permission.2.2

example : article268_institutionCriteria False True True := ⟨Or.inr trivial, trivial⟩

example : article268_courtDispositionGround False True .temporaryRepresentation := trivial

example : ¬ article268_1_interparentalMandatePresumed True True False := fun presumed => presumed.2.2

example : article269_applicantHasStanding .designatedMandatary := trivial

example : ¬ article270_institutionReportDuty True True True False False False True True False True :=
  fun duty => (duty ⟨trivial, trivial, trivial, Or.inr (Or.inr (Or.inr trivial))⟩).2.1

end QuebecLaw.Persons
