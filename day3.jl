using FetchPuzzle

function solve_part1(puzzle)
    rows = split(puzzle, '\n', keepempty=false)
    points = []
    for (y, row) in enumerate(rows)
        for (x, col) in enumerate(row)
            if col == '#'
                push!(points, (x, y))
            end
        end
    end

    total = 0
    for p in points
        set = get_set(p, points)
        total += count_square(p, set)
    end
    return total
end

function solve_part2(puzzle)

    return nothing
end

function get_set((x1, y1), points)
    set = []
    # find all points that their x is >= p1.x and y is >= p1.y
    for (x2, y2) in points
        if x1 == x2 && y1 == y2
            continue
        end
        if x2 >= x1 && y2 >= y1
            push!(set, (x2, y2))
        end
    end
    return set
end


function count_square(p1, set)
    count = 0
    for p2 in set
        ret = square_from_points(p1, p2)
        if ret !== nothing
            p3, p4 = ret
            if p3 ∈ set && p4 ∈ set
                count += 1
                filter!(!=(p3), set)
                filter!(!=(p4), set)
            end
        end

    end
    return count
end

function square_from_points(p1, p2)
    (x1, y1) = p1
    (x2, y2) = p2
    dx = x2-x1 # 4
    dy = y2-y1 # 4
    if dx == 0
        p3 = x1, y1 + dx
        p4 = x2, y2 + dx
        return p3, p4
    end
    if dy == 0
        p3 = x1 + dy, y1
        p4 = x2 + dy, y2
        return p3, p4
    end

    if dx != dy
        # would not be a square
        return nothing
    end

    # opposite points 
    p3 = x1, y2
    p4 = x2, y1
    return p3, p4
end


puzzle = fetchPuzzle(3)
println("part1 = ", solve_part1(puzzle))
println("part2 = ", solve_part2(puzzle))


using Test

@test solve_part1("""#...#
.....
.....
.....
#...#""") == 1

@test solve_part1(""".#..#
.....
.....
.#..#
.....""") == 1

@test solve_part1(""".....
.....
.##..
.##..
.....""") == 1

@test solve_part1("""#.###
.##.#
##.##
.#.#.
.##.#""") == 1


@test solve_part1("""#..#
.##.
.##.
#..#""") == 2

@test solve_part1("""#...#
.....
..#.#
.....
#.#.#""") == 2

@test solve_part1("""#...#..
.......
..#...#
.......
#...#..
.......
..#...#""") == 2

@test solve_part1(""".##..
.##.#
.....
#.##.
..##.""") == 2


@test solve_part1("""#.#.#
.....
#.#.#
.....
#.#.#""") == 5

@test solve_part1("""#####
#####
#####
#####
#####""") == 30
