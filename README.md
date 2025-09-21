# Prolog Even Number Checker

This project contains a simple Prolog predicate to check if a number is even.

## Files

- `even_checker.pl`: The main Prolog file containing the `even/1` predicate

## Predicate

```prolog
even(N) :- N mod 2 =:= 0.
```

This predicate succeeds if N is an even number (i.e., N modulo 2 equals 0).

## Usage

To use this predicate:

1. Install SWI-Prolog:
   ```
   apt-get install swi-prolog
   ```

2. Load the file in Prolog:
   ```
   swipl -s even_checker.pl
   ```

3. Query the predicate:
   ```
   ?- even(4).
   true.
   
   ?- even(5).
   false.
   ```

Or from the command line:
```
swipl -q -s even_checker.pl -g "even(4)" -t "halt(0)" && echo "Even" || echo "Odd"
```