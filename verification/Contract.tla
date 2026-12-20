---- MODULE Contract ----
\* sync: ba2318b21bfd493030c4b6f18d16f41cd9840a52
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ba2318b
\* anchor accepted: verification/model.k:5@ba2318b
\* anchor post: verification/model.k:5@ba2318b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6}
Observed == {4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ba2318b
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
