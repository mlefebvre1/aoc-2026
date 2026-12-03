using FetchPuzzle


const s = Dict('r' => 1, 'o' => 2, 'y' => 3, 'g' => 4, 'b' => 5, 'v' => 6)

function solve_part1(puzzle)
    puzzle = filter(c -> c != '\n', puzzle)
    return calc_full_dist(puzzle)
end


function solve_part2(puzzle)
    puzzle = filter(c -> c != '\n', puzzle)
    # rearrange by counting occurences of each letter and sort them in reverse order, but starting from red
    counts = Dict{Char,Int64}()
    for wp in puzzle
        counts[wp] = get(counts, wp, 0) + 1
    end


    new_puzzle = join(c^get(counts, c, 0) for c in "rvbgyo")

    return calc_full_dist(new_puzzle)

end


function calc_full_dist(puzzle)
    pos = 'r'
    total = 0
    for wp in puzzle
        total += dist(pos, wp)
        pos = wp
    end
    return total
end

function dist(a, b)
    ai = s[a]
    bi = s[b]

    if ai == bi
        return 6
    end

    return mod(bi-ai, 6)
end




puzzle = fetchPuzzle(2)
println("part1 = ", solve_part1(puzzle))
println("part2 = ", solve_part2(puzzle))
