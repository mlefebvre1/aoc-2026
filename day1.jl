using Base: product
using FetchPuzzle

function solve_part1(puzzle)
    return solve(puzzle, true)
end



function solve_part2(puzzle)
    return solve(puzzle, false)
end

function solve(puzzle, rev)
    ids = parse.(Int64, split(puzzle, '\n', keepempty=false))
    counts = Dict{Int64,Int64}()
    for id in ids
        counts[id] = get(counts, id, 0) + 1
    end
    counts = sort(collect(counts), by=last, rev=rev)

    return map(x -> x[1], counts[1:3]) |> prod

end


puzzle = fetchPuzzle(1)
# puzzle="""57
# 57
# 55
# 57
# 76
# 78
# 57
# 45
# 43
# 78
# 43
# 76
# 43
# 78
# 57
# 45
# 57
# 76
# 43
# 43
# 76"""
println("part1 = ", solve_part1(puzzle))
println("part2 = ", solve_part2(puzzle))
