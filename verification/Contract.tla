---- MODULE Contract ----
\* sync: eb15b0c58bd7bb6ea6834cca4afaeff23683b09b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@eb15b0c
\* anchor accepted: verification/model.k:5@eb15b0c
\* anchor post: verification/model.k:5@eb15b0c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,11,13}
Observed == {3,5,11,13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@eb15b0c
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
