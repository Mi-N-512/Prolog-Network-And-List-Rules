% A small network knowledge base and two recursive list utilities.

computer(pc1).
computer(pc2).
computer(pc3).
computer(pc4).
computer(pc5).
computer(pc6).

router(router1).
router(router2).
router(router3).

connection(pc1, router1).
connection(router1, pc2).
connection(router1, router2).
connection(router3, router2).
connection(router2, pc3).
connection(pc4, router3).
connection(pc5, pc6).

% Treat recorded links as bidirectional.
connected(X, Y) :- connection(X, Y).
connected(X, Y) :- connection(Y, X).

% Routers are considered linked directly or through exactly one router.
routers_connected(X, Y) :-
    router(X), router(Y),
    X \= Y,
    connected(X, Y).
routers_connected(X, Y) :-
    router(X), router(Y), router(Z),
    X \= Y, X \= Z, Y \= Z,
    connected(X, Z),
    connected(Z, Y).

computer_connected_to_router(Computer, Router) :-
    computer(Computer), router(Router),
    connected(Computer, Router).

% Computers are connected directly, through the same router, or through
% different routers that satisfy routers_connected/2.
computers_connected(X, Y) :-
    computer(X), computer(Y),
    X \= Y,
    connected(X, Y).
computers_connected(X, Y) :-
    computer(X), computer(Y),
    X \= Y,
    computer_connected_to_router(X, Router),
    computer_connected_to_router(Y, Router).
computers_connected(X, Y) :-
    computer(X), computer(Y),
    X \= Y,
    computer_connected_to_router(X, Router1),
    computer_connected_to_router(Y, Router2),
    routers_connected(Router1, Router2).

% Keep values strictly greater than Limit while preserving their order.
values_greater_than(_, [], []).
values_greater_than(Limit, [Head|Tail], [Head|Result]) :-
    Head > Limit,
    !,
    values_greater_than(Limit, Tail, Result).
values_greater_than(Limit, [_|Tail], Result) :-
    values_greater_than(Limit, Tail, Result).

% Count non-overlapping adjacent equal pairs.
count_consecutive_pairs([], 0).
count_consecutive_pairs([_], 0).
count_consecutive_pairs([Head, Head|Tail], Count) :-
    !,
    count_consecutive_pairs(Tail, TailCount),
    Count is TailCount + 1.
count_consecutive_pairs([_, Second|Tail], Count) :-
    count_consecutive_pairs([Second|Tail], Count).
