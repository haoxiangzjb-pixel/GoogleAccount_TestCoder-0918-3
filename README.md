# Prolog Even Number Checker

This repository contains a simple Prolog predicate to check if a number is even.

## File Description

- `even_checker.pl`: Contains the `even/1` predicate that succeeds if a number is even.

## Usage

To use this predicate, you would typically:

1. Install a Prolog interpreter like SWI-Prolog
2. Load the file: `[even_checker].` or `consult('even_checker.pl').`
3. Query the predicate:
   - `?- even(4).` % Should return true
   - `?- even(5).` % Should return false

## Predicate Definition

```prolog
even(N) :-
    N mod 2 =:= 0.
```

This checks if the remainder of N divided by 2 is zero, which is the definition of an even number.