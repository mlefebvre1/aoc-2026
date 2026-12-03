module FetchPuzzle

using HTTP

export fetchPuzzle

function fetchPuzzle(day)
    token = ENV["AOC_TOKEN_2026"]
    resp = HTTP.get(
        "https://adventofcode.com/2026/day/$day/input";
        headers=["Cookie" => token],
    )
    return String(resp.body)
end

end
