import LeanVerify.Transitions
namespace LeanVerify
def aerotrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= aerotrust_aiQuotaCap
end LeanVerify
