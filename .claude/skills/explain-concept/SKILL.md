---
name: explain-concept
description: Explain an algorithm, data structure or Julia language feature for Advent of Code work in this repo — algorithm-first, Base Julia only, every piece of syntax unpacked. Triggers: /explain-concept, "explain X", "how does X work", "what does X mean", "is X a keyword", "what's the best way to do X in Julia", "how do I do X without libraries".
---

# Explain a concept (AoC, Julia, algorithm-first)

The user does Advent of Code in Julia (`2026/`) to deepen their understanding of math and algorithms.
They know Python, C#, TS, but Julia is new to them. They want to understand the idea, not just get a
one-liner.

## Rules

1. **Base Julia only.** No `using StatsBase`, `DataStructures`, `Combinatorics`, etc. Standard-library
   modules shipped with Julia (`LinearAlgebra`, `Printf`) are fine but say they need `using`. If a
   package would be the "real world" answer, mention it in one line at the end at most. Never lead with it.
2. **Algorithm first, then code.** Start with the idea in plain words (what is being computed and how),
   then the Julia implementation. If there is a well-known algorithm behind it (quickselect, BFS,
   Dijkstra, CRT, sieve, DP…), name it.
3. **State complexity.** Time (and space when it matters) in big-O. Compare against the naive approach
   when there is a meaningful difference. Say when it does not matter at AoC input sizes.
4. **Unpack the syntax.** The user's follow-up questions are usually "is `last` a keyword?",
   "what does `collect(c)` do?", "why do keys have `:`?". Pre-empt those: for every non-obvious token in
   the code, say what it is:
   - keyword vs ordinary function vs macro (`@show`) vs operator
   - keyword argument (`by=`, `rev=`) vs the value passed to it
   - types involved: `Pair` (`a => b`), `Symbol` (`:a`), `Char` vs `String`, `Tuple`, `SubArray`/views, ranges
   - broadcasting dot (`first.(xs)`, `.+`), `!` suffix (mutates), `do` blocks, anonymous functions `x -> …`
   - what the function returns (type), not just what it does
   Keep each to one line. Skip things already explained earlier in the conversation.
5. **Python / C# bridge** when it helps: one line mapping the Julia idiom to what they would write in
   Python or C# (e.g. `get(d, k, 0)` ≈ `d.get(k, 0)`, 1-based indexing, `end` vs `-1`).
6. **Gotchas.** Call out traps relevant to the concept: ties / unspecified order, empty or too-small
   input (`partialsort(v, 1:3)` on fewer than 3 items), `Int` overflow (silent wrap), `%` vs `mod`
   with negatives, 1-based indexing off-by-one, integer vs float division (`/` vs `÷`), Dict iteration
   order.
7. **Verify by running.** Julia is installed. Run non-trivial snippets before showing them:
   `julia -e '<code>'`. When you checked something (a return type, an edge-case behaviour), say so.
   Never state output you did not run or are not sure of.
8. **Tie to the puzzle.** If the question comes from the current day file (`2026/DayNN.jl`), end with
   how the concept applies there — but do not solve the puzzle or edit the file unless asked.
9. **Cheat sheet.** If the concept is general and missing from `2026/JULIA_CHEATSHEET.md`, offer
   (don't just do it) to add a short entry.

## Shape of the answer

- Short heading or bold lead with the direct answer.
- Idea in 1–3 sentences.
- Code block (Base Julia, commented where tokens are non-obvious).
- Bullets: syntax unpacked, complexity, gotchas.
- Optional: "When to use X instead" in one or two lines.

Keep it tight. Small focused examples (`v = [5, 2, 9, 1, 7]`) beat long ones. If the user asks a
follow-up about one token, answer that token only — do not re-explain the whole thing.
