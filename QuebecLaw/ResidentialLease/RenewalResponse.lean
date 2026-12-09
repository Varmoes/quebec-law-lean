namespace QuebecLaw.ResidentialLease

/--
The lessee's effective response to a qualifying modification notice.
The caller determines timeliness and whether the response was given to the lessor.
-/
inductive TimelyLesseeResponse where
  | none
  | objects
  | willVacate
  deriving Repr, DecidableEq

inductive Article1945Effect where
  | deemedAgreementToProposedRenewal
  | lesseeWillVacate
  | mustVacateAtTermination
  | objection
  | needsArticle1955Assessment
  deriving Repr, DecidableEq

/--
The effect of a response under art. 1945. The optional flag represents whether
the art. 1955 exception applies to the objection and may be invoked in the case.
-/
def article1945Effect (response : TimelyLesseeResponse)
    (article1955ExceptionApplies : Option Bool) : Article1945Effect :=
  match response with
  | .none => .deemedAgreementToProposedRenewal
  | .willVacate => .lesseeWillVacate
  | .objects =>
    match article1955ExceptionApplies with
    | none => .needsArticle1955Assessment
    | some true => .mustVacateAtTermination
    | some false => .objection

theorem article1945_deemedAgreement_iff (response : TimelyLesseeResponse)
    (exceptionApplies : Option Bool) :
    article1945Effect response exceptionApplies = .deemedAgreementToProposedRenewal ↔
      response = .none := by
  cases response <;> cases exceptionApplies <;> simp [article1945Effect]
  rename_i applies
  cases applies <;> simp [article1945Effect]

inductive Article1947ObjectionEffect where
  | timelyApplicationFiled
  | filingWindowOpen
  | renewedOnSameConditions
  deriving Repr, DecidableEq

/--
The ordinary modification-objection path in art. 1947, when access to the
remedy has been established. The caller assesses the filing and expiry of the
one-month window measured from receipt of the objection.
-/
def article1947ObjectionEffect (timelyApplicationFiled filingWindowExpired : Bool) :
    Article1947ObjectionEffect :=
  if timelyApplicationFiled then .timelyApplicationFiled
  else if filingWindowExpired then .renewedOnSameConditions
  else .filingWindowOpen

theorem article1947_sameConditions_iff (filed expired : Bool) :
    article1947ObjectionEffect filed expired = .renewedOnSameConditions ↔
      filed = false ∧ expired = true := by
  cases filed <;> cases expired <;> decide

/--
Effect of filing or failing to file a termination application after the lessee
refuses to leave following a sublease exceeding twelve months. The caller
determines access to the remedy and whether the one-month period from refusal
has expired.
-/
def article1947SubleaseFilingEffect (subleaseExceedsTwelveMonths lesseeRefusesToVacate
    timelyApplicationFiled filingWindowExpired : Bool) : Option Article1947ObjectionEffect :=
  if subleaseExceedsTwelveMonths && lesseeRefusesToVacate then
    some (article1947ObjectionEffect timelyApplicationFiled filingWindowExpired)
  else
    none

theorem article1947_subleaseSameConditions_iff (overTwelve refused filed expired : Bool) :
    article1947SubleaseFilingEffect overTwelve refused filed expired =
        some .renewedOnSameConditions ↔
      overTwelve = true ∧ refused = true ∧ filed = false ∧ expired = true := by
  cases overTwelve <;> cases refused <;> cases filed <;> cases expired <;> decide

inductive Article1947DismissalEffect where
  | renewedWithOneMonthFromFinalJudgmentToSeekNewRent
  deriving Repr, DecidableEq

/-- The special renewal and rent-fixing consequence of a late dismissal. -/
def article1947LateDismissalEffect (terminationApplicationDismissed
    decisionAfterModificationNoticeWindow : Bool) : Option Article1947DismissalEffect :=
  if terminationApplicationDismissed && decisionAfterModificationNoticeWindow then
    some .renewedWithOneMonthFromFinalJudgmentToSeekNewRent
  else
    none

theorem article1947_lateDismissalEffect_exists_iff (dismissed afterWindow : Bool) :
    (article1947LateDismissalEffect dismissed afterWindow).isSome = true ↔
      dismissed = true ∧ afterWindow = true := by
  cases dismissed <;> cases afterWindow <;> decide

end QuebecLaw.ResidentialLease
