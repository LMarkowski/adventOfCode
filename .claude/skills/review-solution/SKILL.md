---
name: review-solution
description: Review the user's Advent of Code puzzle solution (default the latest 2026/DayNN.jl) for correctness, edge cases, algorithmic complexity and idiomatic Base Julia — as a teaching review, without rewriting their code. Triggers: /review-solution, "review my solution", "review day N", "check my code", "is my solution ok", "how can I improve this".
---

# Review a puzzle solution

The user solves AoC in Julia to learn algorithms and the language. The code is theirs; the review is
to teach. Do **not** edit the solution file unless the user asks.

## 1. Find the target

- Argument given (`3`, `Day03`, a path) → that file. Otherwise the most recently modified
  `2026/Day*.jl` (`ls -t 2026/Day*.jl | head -1`).
- Inputs: `2026/inputs/dayNN.txt` (real) and `2026/inputs/dayNN-test.txt` (sample). Both are
  gitignored — never print the real input, never commit it.
- Ask which part (1 or 2) if it is unclear and matters. Read the git log (`Day 9, p1.`) for hints.
- You do not know the puzzle text. If the review depends on the rules, ask the user to paste the
  relevant part or the sample answer rather than guessing.

## 2. Run it

Day files have `const DEBUG = false/true` choosing the input. Run both without touching the file:

```bash
# sample input
julia -e 'f=abspath(ARGS[1]); s=replace(read(f,String), r"const DEBUG = \w+" => "const DEBUG = true"); include_string(Main, s, f)' 2026/DayNN.jl
# real input
julia -e 'f=abspath(ARGS[1]); s=replace(read(f,String), r"const DEBUG = \w+" => "const DEBUG = false"); include_string(Main, s, f)' 2026/DayNN.jl
```

Report runtime. If something looks wrong, probe it with a small `julia -e` experiment and say what you
ran. Never claim behaviour you did not check.

## 3. What to look at (in this order)

1. **Correctness** — logic errors, off-by-one (1-based indexing, `end`, inclusive ranges `a:b`),
   integer overflow (`Int64` wraps silently — products and sums of big numbers; suggest `big()` or
   `Int128` only when it can actually overflow), `%` vs `mod` with negatives, `/` (float) vs `÷`,
   parsing (trailing newline, empty lines, `split` keeping empty strings).
2. **Edge cases** — ties and unspecified ordering (Dict iteration, `argmax`, `partialsort`), fewer
   items than assumed (`1:3` on 2 items), empty input, assumptions that hold for the sample but maybe
   not the real input. Say whether each case can actually happen in AoC input.
3. **Algorithm & complexity** — state the current big-O. If a better-known approach exists (hashing
   instead of nested loops, BFS/Dijkstra, DP/memoisation, math shortcut like CRT/gcd/lcm, prefix sums),
   name it and explain the idea. Say honestly when the current approach is fine at AoC sizes —
   a faster algorithm matters most when part 2 is likely to scale the input up.
4. **Julia idioms (Base only)** — repeated work (e.g. `parse` called twice per line), type-unstable
   globals, missing `main()` wrapper, untyped empty containers (`Dict()` vs `Dict{Int,Int}()`),
   broadcasting / comprehensions / `get!` / `count` / `sum(f, xs)` where they make it clearer.
   Never suggest an external package.
5. **Readability** — naming, dead code, leftover debug prints. Low priority; one or two lines max.

Skip categories with nothing to say.

## 4. Output

```markdown
**Day NN, part P** — sample: <answer> ✓/✗ · real: <answer> · <runtime>
Verdict: <one line — correct? main thing to learn?>

| #   | Line | Kind        | Finding                                  |
| --- | ---- | ----------- | ---------------------------------------- |
| 1   | 14   | correctness | parse called twice per line              |
| 2   | 17   | edge case   | partialsort 1:3 fails with < 3 distinct  |
```

Then, per finding worth more than the table row: what happens, why, and a **hint** or a small
Base-Julia snippet of the fix (not the whole solution rewritten). Explain any new syntax the
suggestion introduces (see the `explain-concept` skill rules: algorithm first, syntax unpacked,
complexity stated).

Table rule: pad cells so `|` line up in raw markdown and the `---` row spans full column width.

End with at most one "next thing to learn" pointer (a concept or algorithm relevant to this puzzle).
Offer to apply fixes; do not apply them unprompted.

## Spoilers

Do not reveal part 2 or solve parts the user hasn't attempted. If asked "will this scale for part 2?",
talk about complexity in general terms only.
