--------------------------- MODULE Stock2 ---------------------------
EXTENDS Integers

VARIABLES stock, orders, req1_state, req2_state

Init ==
    /\ stock = 1
    /\ orders = 0
    /\ req1_state = "Ready"
    /\ req2_state = "Ready"

CheckStock1 ==
    /\ req1_state = "Ready"
    /\ stock > 0
    /\ req1_state' = "Checked"
    /\ UNCHANGED <<stock, orders, req2_state>>

DeductStock1 ==
    /\ req1_state = "Checked"
    /\ stock' = stock - 1
    /\ orders' = orders + 1
    /\ req1_state' = "Done"
    /\ UNCHANGED <<req2_state>>

CheckStock2 ==
    /\ req2_state = "Ready"
    /\ stock > 0
    /\ req2_state' = "Checked"
    /\ UNCHANGED <<stock, orders, req1_state>>

DeductStock2 ==
    /\ req2_state = "Checked"
    /\ stock' = stock - 1
    /\ orders' = orders + 1
    /\ req2_state' = "Done"
    /\ UNCHANGED <<req1_state>>

Next == \/ CheckStock1 \/ DeductStock1 
        \/ CheckStock2 \/ DeductStock2

NoOverselling == stock >= 0
=============================================================================