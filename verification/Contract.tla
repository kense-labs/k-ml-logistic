---- MODULE Contract ----
\* sync: 08e67b5415786796c2b61ec8ec0344367ba445b4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@08e67b5
\* anchor accepted: verification/model.k:5@08e67b5
\* anchor post: verification/model.k:5@08e67b5
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6}
Observed == {4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@08e67b5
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
