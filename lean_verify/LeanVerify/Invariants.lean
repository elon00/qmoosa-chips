import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_chipsWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosa_chipsQuotaCap
end LeanVerify
