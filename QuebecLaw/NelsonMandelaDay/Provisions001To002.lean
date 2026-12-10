namespace QuebecLaw.NelsonMandelaDay.Provisions001To002

/-- J-1.02, s. 1. The June 12, 2015 commencement recorded by the publisher
    makes February 11, 2016 the first February 11 covered by the proclamation.
    Verify continued applicability of the source version for the relevant date. -/
def isNelsonMandelaDay (applicableEditionVerified : Prop) (year month day : Nat) : Prop :=
  applicableEditionVerified ∧ 2016 ≤ year ∧ month = 2 ∧ day = 11

end QuebecLaw.NelsonMandelaDay.Provisions001To002
