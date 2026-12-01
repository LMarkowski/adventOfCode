const DEBUG = false  # true for testing | false for the final run

function read_input(day::Int)
    name = DEBUG ? "day$(lpad(day, 2, '0'))-test.txt" : "day$(lpad(day, 2, '0')).txt"
    return readlines(joinpath(@__DIR__, "inputs", name))
end

function main()
    start = time()
    lines = read_input(1)
    ids = parse.(Int, lines)

    counts = Dict{Int, Int}()
    for id in ids
        counts[id] = get(counts, id, 0) + 1
    end

    pairs_ = collect(counts)
    top3 = partialsort(pairs_, 1:3; by=last, rev=true)
    println("Part1: ", prod(first.(top3)))

    bottom3 = partialsort(pairs_, 1:3; by=last, rev=false)
    println("Part2: ", prod(first.(bottom3)))

    println("\nFinished in $(round(time() - start, digits=5)) seconds.")
end

main()
