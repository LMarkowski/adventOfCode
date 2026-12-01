# Julia Cheat Sheet (AoC edition)

Run: `julia Day01.jl` · REPL: `julia` · Exit REPL: `Ctrl+D`

REPL modes: `?` help (`?gcd`) · `]` package manager (`]add DataStructures`) · `;` shell · Backspace to leave a mode.

---

## Basics

```julia
# line comment
#= block
   comment =#

println("hello")        # print + newline
print("no newline")
@show x                 # prints "x = 5" (great for debugging)
```

- **1-indexed.** `a[1]` is the first element, `a[end]` is the last.
- Blocks close with `end` (no braces, indentation not significant).
- Functions ending in `!` mutate their argument (`sort!`, `push!`).

---

## Variables & types

```julia
x = 5                   # type inferred (Int64)
y = 3.14                # Float64
name = "Ada"            # String
c = 'a'                 # Char (single quotes!)
ok = true               # Bool

const N = 100           # constant (use for globals - faster)

function f()
    z::Int = 10         # optional type annotation (mostly inside functions)
end

typeof(x)               # Int64
x isa Integer           # true
1_000_000               # underscores allowed in numbers
```

Number types worth knowing:

```julia
Int / Int64             # default integer. WRAPS on overflow: typemax(Int) + 1 == typemin(Int)
Int128(2)^100           # bigger fixed size, still fast
big(2)^200              # BigInt, arbitrary precision (slower)
big"123456789012345678901234567890"
1//3 + 1//6             # Rational: 1//2 (exact fractions, no float error)
1e9                     # Float64, not Int!
0xff                    # UInt8, not Int!
```

Conversions:

```julia
Int(3.0)                # 3
Int(3.5)                # ERROR: InexactError
floor(Int, 3.7)         # 3
ceil(Int, 3.2)          # 4
round(Int, 2.5)         # 2  (rounds half to even!)
trunc(Int, -3.7)        # -3
Float64(3)              # 3.0
string(42)              # "42"
parse(Int, "42")        # 42
parse(Float64, "1.5")   # 1.5
```

---

## Arithmetic

```julia
2 + 3, 5 - 2, 2 * 3     # usual
2^10                    # 1024 (power is ^, not **)
2x + 1                  # implicit multiplication with literals: 2*x + 1
x += 1; x *= 2          # in-place update
abs(-3), sign(-3)       # 3, -1
min(a, b), max(a, b)
```

Division - **the main gotcha**:

| Expr        | Result | Meaning                                 |
| ----------- | ------ | --------------------------------------- |
| `7 / 2`     | `3.5`  | always Float64                          |
| `7 ÷ 2`     | `3`    | integer division, truncates (`div`)     |
| `-7 ÷ 2`    | `-3`   | truncates toward zero                   |
| `fld(-7,2)` | `-4`   | floor division (rounds down)            |
| `cld(7,2)`  | `4`    | ceiling division (rounds up)            |
| `-7 % 3`    | `-1`   | remainder, sign of dividend (`rem`)     |
| `mod(-7,3)` | `2`    | true modulo, sign of divisor — use this |
| `7 // 2`    | `7//2` | exact Rational                          |

```julia
divrem(17, 5)           # (3, 2)
```

Comparison & logic:

```julia
==  !=  <  <=  >  >=    # also ≠ ≤ ≥
===                     # identity (same object)
&&  ||  !               # short-circuit logic
1 < x < 10              # chained comparisons work!
cond && println("yes")  # one-line "if"
```

Bitwise:

```julia
a & b,  a | b,  xor(a, b) (or a ⊻ b),  ~a
a << 2,  a >> 2
count_ones(0b1011)      # 3
```

---

## Math / number theory (built in)

```julia
gcd(12, 18), lcm(4, 6)       # 6, 12
lcm([4, 6, 10])              # works on collections
gcdx(240, 46)                # (2, -9, 47) -> 240*-9 + 46*47 == 2  (extended Euclid)
invmod(3, 7)                 # 5   (3*5 ≡ 1 mod 7)
powermod(2, 10, 1000)        # 24  (fast modular exponentiation)
isqrt(17)                    # 4   (integer square root)
sqrt(2)                      # 1.414... (Float64)
factorial(20)                # fits Int64; factorial(big(30)) for larger
binomial(5, 2)               # 10
digits(1234)                 # [4, 3, 2, 1]  (least significant first!)
ndigits(12345)               # 5
sum(1:100), prod(1:5)        # 5050, 120
cumsum([1, 2, 3])            # [1, 3, 6]
π, ℯ                         # constants (type \pi<TAB>, \euler<TAB>)
```

Primes need a package: `]add Primes` -> `using Primes; isprime(7); factor(60)`.

---

## Strings & chars

```julia
s = "hello"
"a" * "b"               # "ab"  (concatenation is *, not +)
"ab"^3                  # "ababab"
"x = $x, sum = $(a+b)"  # interpolation
length(s)               # 5
s[1]                    # 'h'   (Char)
s[2:4]                  # "ell" (String)
'c' - 'a'               # 2     (Char arithmetic -> Int)
'a' + 1                 # 'b'
isdigit('7'), isletter('x'), isuppercase('A')

split("a,b,c", ",")     # ["a", "b", "c"]
split("  a  b ")        # ["a", "b"]  (default: whitespace)
strip("  hi \n")        # "hi"
join(["a", "b"], "-")   # "a-b"
replace(s, "l" => "L")  # "heLLo"
occursin("ell", s)      # true
startswith(s, "he")     # true
collect(s)              # ['h', 'e', 'l', 'l', 'o']
reverse(s)              # "olleh"
```

Regex:

```julia
m = match(r"(\d+)-(\d+)", "10-20")
m.captures              # ["10", "20"]
nums = [parse(Int, m.match) for m in eachmatch(r"-?\d+", "x=3, y=-7")]  # [3, -7]
```

> String indexing is by **byte**. Fine for ASCII AoC input; for Unicode use `collect(s)`.

---

## Arrays (Vector)

```julia
a = [1, 2, 3]
b = Int[]               # empty, typed
zeros(Int, 5)           # [0, 0, 0, 0, 0]
fill(-1, 3)             # [-1, -1, -1]

a[1], a[end], a[end-1]  # first, last, second-to-last
a[2:end]                # slice (copies)
length(a)

push!(a, 4)             # append
pop!(a)                 # remove last
pushfirst!(a, 0)        # prepend
popfirst!(a)            # remove first (cheap - Vector works as a queue)
append!(a, [5, 6])      # extend
insert!(a, 2, 99)       # insert at index
deleteat!(a, 2)         # remove at index

sum(a), maximum(a), minimum(a), extrema(a)
argmax(a), argmin(a)    # index of max/min
sort(a), sort!(a)       # copy vs in place
sort(a, rev=true)
sort(pairs, by = p -> p[2])
reverse(a), unique(a)
3 in a                  # true  (also 3 ∈ a)
findfirst(==(3), a)     # index, or `nothing` if missing
findall(iseven, a)      # all matching indices
count(iseven, a)
any(x -> x > 2, a), all(x -> x > 0, a)
circshift(a, 1)         # rotate
```

Ranges:

```julia
1:5                     # 1,2,3,4,5 (inclusive!)
1:2:9                   # 1,3,5,7,9
10:-1:1                 # countdown
collect(1:3)            # [1, 2, 3]
```

---

## Broadcasting (the dot)

Put `.` before an operator or after a function name to apply it element-wise:

```julia
a .+ 1                  # [2, 3, 4]
a .* 2
a .^ 2
sqrt.(a)
parse.(Int, ["1", "2"]) # [1, 2]
a .> 1                  # [false, true, true]
sum(a .> 1)             # 2
@. a * 2 + 1            # dot everything in the expression
```

---

## Comprehensions & functional

```julia
[x^2 for x in 1:5]                     # [1, 4, 9, 16, 25]
[x for x in 1:10 if iseven(x)]         # filter
[(i, j) for i in 1:2 for j in 1:3]     # nested
[i * j for i in 1:3, j in 1:3]         # 3x3 Matrix!
sum(x^2 for x in 1:10)                 # generator, no array allocated

map(x -> x * 2, a)
filter(iseven, a)
reduce(+, a)
foldl((acc, x) -> acc * 10 + x, [1, 2, 3])   # 123

for (i, x) in enumerate(a) ... end
for (x, y) in zip(a, b) ... end
Iterators.product(1:2, 1:3)            # all pairs
```

---

## Matrices (2D grids & linear algebra)

```julia
M = [1 2; 3 4]          # 2x2 (spaces = columns, ; = rows)
M[1, 2]                 # 2   (row, column)
M[1, :]                 # first row
M[:, 2]                 # second column
size(M)                 # (2, 2)
zeros(Int, 3, 4)        # 3 rows x 4 cols
fill('.', 10, 10)
```

> Julia is **column-major**: loop `for c in 1:cols, r in 1:rows` for speed (rarely matters in AoC).

Linear algebra:

```julia
using LinearAlgebra
A = [94 22; 34 67]
b = [8400, 5400]
A \ b                   # solve Ax = b (Float64)
Rational{Int}.(A) \ b   # exact solve with fractions!
det(A), inv(A)
A * B                   # matrix product
A .* B                  # element-wise
A'                      # transpose
I                       # identity (size inferred)
```

---

## AoC grid toolkit

```julia
lines = readlines("input.txt")
grid = reduce(vcat, permutedims.(collect.(lines)))   # Matrix{Char}, grid[row, col]

start = findfirst(==('S'), grid)                    # CartesianIndex(r, c)
walls = findall(==('#'), grid)

DIRS = [CartesianIndex(-1, 0), CartesianIndex(0, 1),   # up, right,
        CartesianIndex(1, 0),  CartesianIndex(0, -1)]  # down, left

for d in DIRS
    nb = start + d
    checkbounds(Bool, grid, nb) || continue           # skip out-of-bounds
    grid[nb] == '#' && continue
    # ...
end

pos = CartesianIndex(3, 4)
pos[1], pos[2]          # row, col
Tuple(pos)              # (3, 4)
```

---

## Dict, Set, Tuple

```julia
d = Dict("a" => 1, "b" => 2)
d2 = Dict{Tuple{Int,Int}, Int}()      # typed, empty
d["c"] = 3
d["a"]                  # 1 (KeyError if missing)
get(d, "z", 0)          # default if missing
get!(d, "z", 0)         # default AND insert it
haskey(d, "a")
delete!(d, "a")
keys(d), values(d)
for (k, v) in d ... end

s = Set([1, 2, 3])
push!(s, 4)
2 in s
union(s, t),  intersect(s, t),  setdiff(s, t)   # also ∪ ∩

t = (1, "a", 3.0)       # tuple (immutable)
x, y = (3, 4)           # destructuring
p = (x = 1, y = 2)      # NamedTuple: p.x
```

---

## Control flow

```julia
if x > 0
    println("pos")
elseif x == 0
    println("zero")
else
    println("neg")
end

y = x > 0 ? "pos" : "non-pos"   # ternary

for i in 1:10
    i == 3 && continue
    i == 8 && break
end

while x > 0
    x -= 1
end

for i in 1:3, j in 1:3   # nested loop in one line
end
```

---

## Functions

```julia
function add(a, b)
    return a + b
end

add(a, b) = a + b                  # one-liner
square = x -> x^2                  # anonymous
greet(name; loud=false) = loud ? uppercase(name) : name   # keyword arg
greet("ada", loud=true)

function minmax(a)
    return minimum(a), maximum(a)  # multiple returns (a tuple)
end
lo, hi = minmax([3, 1, 2])

# multiple dispatch: same name, different types
describe(x::Int)    = "int"
describe(x::String) = "string"
```

---

## Structs

```julia
struct Point            # immutable
    x::Int
    y::Int
end
p = Point(1, 2)
p.x

mutable struct Counter
    n::Int
end

Base.:+(a::Point, b::Point) = Point(a.x + b.x, a.y + b.y)   # operator overloading
```

---

## Gotchas

- **Put code in `main()`.** In a script file, top-level loops can't modify top-level variables
  (`total += x` inside `for` errors with "soft scope" warning). Functions are also much faster
  than global code.
- `Int` overflow is **silent**. Suspicious huge/negative answers -> use `Int128` or `big`.
- `/` always gives a Float. Use `÷` or `div` for integers.
- `%` can be negative. Use `mod` for wrap-around (circular buffers, dials, grids).
- `1e9` is a Float, `0xff` is `UInt8`.
- `findfirst` returns `nothing` on miss, not `-1` or `0`. Check with `isnothing(i)`.
- `=` on arrays does not copy: `b = a` aliases. Use `copy(a)` / `deepcopy(a)`.
- First run is slow (compilation). Measure with `@time main()` and run it twice.

---

## Unicode shortcuts (type in REPL / VS Code then TAB)

```
\div  ÷      \ne   ≠      \le  ≤      \ge  ≥      \in  ∈      \notin  ∉
\cup  ∪      \cap  ∩      \pi  π      \xor ⊻      \sqrt √     \euler  ℯ
```

All have ASCII equivalents (`div`, `!=`, `<=`, `in`, `union`, ...). Use whichever you like.
