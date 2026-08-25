# Prolog Network and List Rules

A SWI-Prolog exercise suite containing:

- a bidirectional computer/router knowledge base;
- rules for direct and one-router-hop connectivity;
- a recursive filter that keeps numbers above a limit; and
- a recursive counter for non-overlapping consecutive equal pairs.

## Requirements

SWI-Prolog.

## Run

```sh
swipl -q -s logic_exercises.pl
```

Example queries:

```prolog
?- computers_connected(pc1, pc3).
true.

?- values_greater_than(3, [1, 5, 3, 8], Result).
Result = [5, 8].

?- count_consecutive_pairs([a, a, a, a, b, b], Count).
Count = 3.
```

Run the automated tests with:

```sh
swipl -q -s tests.pl -g run_tests,halt
```
