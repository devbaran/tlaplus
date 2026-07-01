--------------------------- MODULE DistributedStock ---------------------------
EXTENDS Integers

VARIABLES stock, processed_requests, network

\* 2 requests
REQS == {"req_id_1", "req_id_2"}

Init ==
    /\ stock = 1
    /\ processed_requests = {}
    /\ network = {}

SendRequest(r) ==
    /\ network' = network \cup {r} \* cup: merges two cluster
    /\ UNCHANGED <<stock, processed_requests>>

ProcessRequest(r) ==
    /\ r \in network
    /\ IF r \in processed_requests
          THEN \* it processed before!! (idempotency)
               /\ UNCHANGED <<stock, processed_requests, network>>
          ELSE
               IF stock > 0
               THEN /\ stock' = stock - 1
                    /\ processed_requests' = processed_requests \cup {r} \* İşlendi olarak işaretle
                    /\ UNCHANGED <<network>>
               ELSE
                    /\ processed_requests' = processed_requests \cup {r}
                    /\ UNCHANGED <<stock, network>>

\* for each r in REQS, run funcs  
Next == \E r \in REQS : \/ SendRequest(r) \/ ProcessRequest(r)
NoOverselling == stock >= 0
=============================================================================