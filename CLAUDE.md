# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Common Lisp implementation of a logic programming inference engine with pattern matching and rule-based reasoning. The system implements a Prolog-like inference mechanism that can prove goals using forward and backward chaining.

## Running Code

This codebase uses **lambdalisp** (referenced by `**lambdalisp-suppress-repl**` parameter). The code can be executed with Common Lisp implementations:

```bash
# Run with clisp
clisp inference.cl

# Run the example file
clisp inference-example.cl
```

## Architecture

### Core Components

**Pattern Matching (`match` function at inference.cl:3-14)**
- Unifies two expressions with optional existing bindings
- Handles variables (symbols starting with `?`)
- Returns bindings and success status as multiple values
- Supports recursive matching for lists and atoms

**Rule Storage (`*rules*` hash table at inference.cl:27)**
- Rules stored by predicate name (first symbol of consequent)
- Each predicate maps to a list of (consequent . antecedent) pairs
- Defined using the `<-` macro (Prolog-style rule syntax)

**Inference Engine (`prove` family of functions at inference.cl:34-78)**
- `prove`: Main entry point, dispatches based on logical operator
- `prove-simple`: Matches against stored rules, recursively proves antecedents
- `prove-and`: Conjunctive goals (all must succeed)
- `prove-or`: Disjunctive goals (at least one must succeed)
- `prove-not`: Negation as failure
- Uses `change-vars` to rename variables in each rule to avoid collisions

**Query Interface (`with-answer` macro at inference.cl:81-87)**
- Executes body once for each solution to a query
- Binds query variables in the body's lexical scope
- Example: `(with-answer (parent ?x ?y) (format t "~A is parent of ~A~%" ?x ?y))`

### Key Design Patterns

**Variable Representation**: Symbols starting with `?` are treated as logic variables (checked by `var?` at inference.cl:16-18)

**Binding Resolution**: The `binding` function (inference.cl:20-24) follows chains of variable bindings transitively

**Variable Renaming**: Each rule application creates fresh variables via `change-vars` (inference.cl:53-56) to avoid variable capture

## Rule Definition Syntax

Rules are defined using the `<-` macro:

```lisp
(<- (consequent args...) antecedent)  ; Rule with condition
(<- (fact args...))                    ; Fact (no antecedent)
```

Examples from inference-example.cl:
- Facts: `(<- (parent donald nancy))`
- Rules: `(<- (father ?x ?y) (and (parent ?x ?y) (male ?x)))`
- Recursive: `(<- (child ?x ?y) (parent ?y ?x))`

## Testing and Verification

The `inference-example.cl` file serves as both examples and informal tests:
- Pattern matching tests (lines 7-17)
- Rule definition examples (lines 22-56)
- Query examples using `with-answer` (lines 24-25, 44-45, 58-62)
- Clear hash table between test sections: `(clrhash *rules*)`

To verify changes, run the example file and check output matches expected parent/child/sibling relationships.
