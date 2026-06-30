--------------------------- MODULE Stock ---------------------------
EXTENDS Integers

VARIABLES stock, orders, requests

Init ==
    /\ stock = 1
    /\ orders = 0
    /\ requests = 0

CreateRequest == 
    /\ requests < 3
    /\ requests' = requests + 1
    /\ UNCHANGED <<stock, orders>>

ProcessRequest ==
    /\ requests > 0
    /\ requests' = requests - 1
    /\ IF stock > 0
          THEN /\ stock' = stock - 1
               /\ orders' = orders + 1
          ELSE /\ UNCHANGED <<stock, orders>>

Next == \/ CreateRequest 
        \/ ProcessRequest

NoOverselling == stock >= 0
=============================================================================