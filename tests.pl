:- begin_tests(logic_exercises).
:- consult(logic_exercises).

test(router_direct) :- routers_connected(router1, router2).
test(router_one_hop) :- routers_connected(router1, router3).
test(computers_same_router) :- computers_connected(pc1, pc2).
test(computers_different_routers) :- computers_connected(pc1, pc3).
test(computers_isolated_pair) :- computers_connected(pc5, pc6).
test(values_filter) :- values_greater_than(3, [1, 5, 3, 8], [5, 8]).
test(pair_count) :- count_consecutive_pairs([a, a, a, a, b, b], 3).

:- end_tests(logic_exercises).
