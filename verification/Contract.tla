---- MODULE Contract ----
\* sync: 1e50f8dbaa6a2d9214797dbfb7056efbe96f5061
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1e50f8d
\* anchor accepted: verification/model.k:5@1e50f8d
\* anchor post: verification/model.k:5@1e50f8d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6}
Observed == {4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1e50f8d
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
